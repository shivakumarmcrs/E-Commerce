using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace ECommerce
{
    public partial class Payments : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection();
        bool isPaymentModeSelected = false;
        int paymentModeId = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.ConnectionString = WebConfigurationManager.ConnectionStrings["ConnectShop"].ToString();
            DataTable dtCart = (DataTable)Session["cart"];
            if(dtCart != null)
            {
                listProducts.DataSource = dtCart;
                listProducts.DataBind();
                lblTotalAmount.Text = CartAmount(dtCart).ToString();
                if (con.State == ConnectionState.Closed)
                    con.Open();
                SqlCommand cmdAdd = new SqlCommand("Select Address from Customers where cid=" + Convert.ToInt32(Session["customerId"]), con);
                lblAddress.Text = cmdAdd.ExecuteScalar().ToString();
                con.Close();
            }
            else
            {
                Response.Redirect("Home.aspx");
            }
        }

        double CartAmount(DataTable dtCart)
        {
            double cartAmount = 0.0D;
            foreach (DataRow r in dtCart.Rows)
            {
                cartAmount = cartAmount + Convert.ToDouble(r["Amount"]);
            }
            return cartAmount;
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Home.aspx");
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            foreach(ListItem paymentMode in RadioButtonList1.Items)
            {
                if(paymentMode.Selected)
                {
                    paymentModeId = Convert.ToInt32(paymentMode.Value);
                    isPaymentModeSelected = true;
                    break;
                }
            }
            if(!isPaymentModeSelected)
            {
                lblMsg.Text = "Choose the mode of Payments";
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
            else
            {
                if (con.State == ConnectionState.Closed)
                    con.Open();
                SqlTransaction trans = con.BeginTransaction();
                lblMsg.Text = "";
                //generate the bill
                if (con.State == ConnectionState.Closed)
                    con.Open();
                try
                {
                    SqlCommand cmdNxtBill = new SqlCommand("Select max(billid)+1 from Billmaster", con);
                    cmdNxtBill.Transaction = trans;
                    int nxtBillId = Convert.ToInt32(cmdNxtBill.ExecuteScalar());
                    cmdNxtBill.Dispose();

                    SqlCommand cmdBill = new SqlCommand("insert into billmaster values(@billid, @cid, getdate(), @paymentMode)", con);
                    cmdBill.Transaction = trans;
                    cmdBill.Parameters.AddWithValue("@billid", nxtBillId);
                    cmdBill.Parameters.AddWithValue("@cid", Convert.ToInt32(Session["customerId"]));
                    cmdBill.Parameters.AddWithValue("@paymentMode", paymentModeId);
                    cmdBill.ExecuteNonQuery();

                    SqlCommand cmdSales= new SqlCommand("insert into Sales values(@pid, @qty, @billId)", con);
                    cmdSales.Transaction = trans;
                    SqlParameter paramPid = new SqlParameter("@pid", SqlDbType.Int);
                    SqlParameter paramQty = new SqlParameter("@qty", SqlDbType.Int);
                    SqlParameter paramBillId = new SqlParameter("@billId", SqlDbType.Int);

                    cmdSales.Parameters.Add(paramPid);
                    cmdSales.Parameters.Add(paramQty);
                    cmdSales.Parameters.Add(paramBillId);

                    SqlCommand cmdProductUpdate = new SqlCommand("Update productmaster set quantity=quantity-@qty where pid=@pid", con);
                    cmdProductUpdate.Transaction = trans;
                    SqlParameter paraProdId = new SqlParameter("@pid", SqlDbType.Int);
                    SqlParameter paraSoldQty = new SqlParameter("@qty", SqlDbType.Int);
                    cmdProductUpdate.Parameters.Add(paraProdId);
                    cmdProductUpdate.Parameters.Add(paraSoldQty);

                    DataTable dtCart = (DataTable)Session["cart"];
                    foreach(DataRow r in dtCart.Rows)
                    {
                        paramPid.Value = Convert.ToInt32(r["Pid"]);
                        paramQty.Value = Convert.ToInt32(r["Quantity"]);
                        paramBillId.Value = nxtBillId;
                        cmdSales.ExecuteNonQuery();

                        paraProdId.Value = Convert.ToInt32(r["Pid"]);
                        paraSoldQty.Value = Convert.ToInt32(r["Quantity"]);
                        cmdProductUpdate.ExecuteNonQuery();

                    }
                    trans.Commit();
                    lblMsg.Text = "Your Order is Successfully placed";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    Session.Clear();
                    btnPay.Enabled = false;
                }
                catch(Exception ex)
                {
                    trans.Rollback();
                    lblMsg.Text= "Your Order is declined";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Text = ex.Message;

                }
            }
        }

        protected void lnkCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("Cart.aspx");
        }
    }
}