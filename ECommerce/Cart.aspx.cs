using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DataTable dtCart = (DataTable)Session["cart"];
            if(!IsPostBack)
            {
                listProducts.DataSource = dtCart;
                listProducts.DataBind();

                lblTotalAmount.Text = CartAmount(dtCart).ToString();
            }
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Home.aspx");
        }

        double CartAmount(DataTable dtCart)
        {
            double cartAmount = 0.0D;
            foreach(DataRow r in dtCart.Rows)
            {
                cartAmount = cartAmount + Convert.ToDouble(r["Amount"]);
            }
            return cartAmount;
        }

        

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            //Increase the quantity
            int pid = Convert.ToInt32(((ImageButton)sender).CommandArgument);
            DataTable dtCart = (DataTable)Session["cart"];
            DataRow[] itemsInCart = dtCart.Select("Pid=" + pid);
            itemsInCart[0]["Quantity"] = Convert.ToInt32(itemsInCart[0]["Quantity"]) + 1;
            itemsInCart[0]["Amount"] = Convert.ToInt32(itemsInCart[0]["Quantity"])* Convert.ToDouble(itemsInCart[0]["Price"]);
            listProducts.DataSource = dtCart;
            listProducts.DataBind();
            Session["cart"] = dtCart;
            lblTotalAmount.Text = CartAmount(dtCart).ToString();
        }

        protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
        {
            int pid = Convert.ToInt32(((ImageButton)sender).CommandArgument);
            DataTable dtCart = (DataTable)Session["cart"];
            DataRow[] itemsInCart = dtCart.Select("Pid=" + pid);
            if(Convert.ToInt32(itemsInCart[0]["Quantity"]) == 1)
            {
                itemsInCart[0].Delete();
            }
            else
            {
                itemsInCart[0]["Quantity"] = Convert.ToInt32(itemsInCart[0]["Quantity"]) - 1;
                itemsInCart[0]["Amount"] = Convert.ToInt32(itemsInCart[0]["Quantity"]) * Convert.ToDouble(itemsInCart[0]["Price"]);
            }
            listProducts.DataSource = dtCart;
            listProducts.DataBind();
            Session["cart"] = dtCart;
            lblTotalAmount.Text = CartAmount(dtCart).ToString();
            if (dtCart.Rows.Count == 0)
                btnPayments.Visible = false;
        }

        protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
        {
            int pid = Convert.ToInt32(((ImageButton)sender).CommandArgument);
            DataTable dtCart = (DataTable)Session["cart"];
            DataRow[] itemsInCart = dtCart.Select("Pid=" + pid);
            itemsInCart[0].Delete();
                
            listProducts.DataSource = dtCart;
            listProducts.DataBind();
            Session["cart"] = dtCart;
            lblTotalAmount.Text = CartAmount(dtCart).ToString();
            if (dtCart.Rows.Count == 0)
                btnPayments.Visible = false;
        }

        protected void btnPayments_Click(object sender, EventArgs e)
        {
            DataTable dtCart = (DataTable)Session["cart"];
            if (dtCart.Rows.Count == 0)
            {
                ClientScript.RegisterClientScriptBlock(typeof(string), "payments", "alert('Your cart is Empty')", true);
            }
            else
            {
                if (Session["isLoggedIn"] != null && Convert.ToBoolean(Session["isLoggedIn"]))
                {
                    Response.Redirect("Payments.aspx");
                }
                Response.Redirect("Home.aspx?source=payments");
            }
        }

    }
}