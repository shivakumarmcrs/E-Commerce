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
    public partial class Home : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            con.ConnectionString = WebConfigurationManager.ConnectionStrings["connectShop"].ToString();
            if(!IsPostBack)
            {
                LoadCategories();
            }

            if(Session["isLoggedIn"]!=null && Convert.ToBoolean(Session["isLoggedIn"]))
            {
                lblUser.Text = Session["customerName"].ToString();
            }
            if(Request.QueryString["source"] != null && Request.QueryString["source"].ToString().Equals("payments"))
            {
                ClientScript.RegisterClientScriptBlock(typeof(string), "payments", "alert('Login before you could complete your payments')", true);
            }
        }
        void LoadCategories()
        {
            SqlDataAdapter da = new SqlDataAdapter("Select catid, category, '~/Images/'+category+'.jpg' as [ImgUrl] from CategoryList",con);
            DataTable dtCategories = new DataTable();
            da.Fill(dtCategories);
            DataList1.DataSource = dtCategories;
            DataList1.DataBind();
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            Response.Redirect("Products.aspx?Category="+btn.Text+ "&categoryId="+btn.CommandArgument);
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlCommand cmdLogin = new SqlCommand("Select cid, Name, Password from customers where email='" + txtEmail.Text + "'", con);
            if (con.State == ConnectionState.Closed)
                con.Open();
            SqlDataReader dr = cmdLogin.ExecuteReader();
            if(dr.HasRows)
            {
                dr.Read();
                if(dr["Password"].Equals(txtPassword.Text.Trim()))
                {
                    btnLogin.Enabled = false;
                    Session["customerId"] = dr[0];
                    Session["customerName"] = dr[1];
                    Session["isLoggedIn"] = true;
                    lblUser.Text = dr[1].ToString();

                    if (Request.QueryString["source"] != null && Request.QueryString["source"].ToString().Equals("payments"))
                    {
                        Response.Redirect("Payments.aspx");
                    }
                }
                else
                {
                    lblMsg.Text = "Invalid email or Password";
                }
            }
            else
            {
                lblMsg.Text = "Invalid email or Password";
            }
        }
    }
}