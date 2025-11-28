using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce
{
    public partial class Products : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            con.ConnectionString = WebConfigurationManager.ConnectionStrings["connectShop"].ToString();
            if(Request.QueryString["Category"]!=null)
            {
                lblCategory.Text = Request.QueryString["Category"].ToString();
                if(!IsPostBack)
                {
                    ListVendors(Convert.ToInt32(Request.QueryString["categoryId"]));
                    ListProducts(Convert.ToInt32(Request.QueryString["categoryId"]));

                    DataTable dtCart = new DataTable();
                    dtCart.Columns.Add("Pid", typeof(int));
                    dtCart.Columns.Add("Product", typeof(string));
                    dtCart.Columns.Add("Vendor", typeof(string));
                    dtCart.Columns.Add("Price", typeof(double));
                    dtCart.Columns.Add("Quantity", typeof(int));
                    dtCart.Columns.Add("Amount", typeof(double));
                    if(Session["cart"]==null)
                    {
                        Session["cart"] = dtCart;
                    }
                    else
                    {
                        lnkCartCount.Text=CartQuantity((DataTable)Session["cart"]).ToString();
                    }
                }
            }
        }

        void ListVendors(int catId)
        {
            SqlDataAdapter da = new SqlDataAdapter("Select * from Vendors where vendorid in (Select vendorid from Productmaster where catid=" + catId + ")",con);
            DataTable dtVendors = new DataTable();
            da.Fill(dtVendors);
            cblVendors.DataSource = dtVendors;
            cblVendors.DataTextField = "Vendor";
            cblVendors.DataValueField = "VendorId";
            cblVendors.DataBind();
        }

        void ListProducts(int catid)
        {
            SqlDataAdapter daProds = new SqlDataAdapter("Select p.Pid, p.Product, p.Price, p.Quantity, v.Vendor from ProductMaster p inner join Vendors v on v.vendorid=p.vendorid where p.catid=" +catid, con);
            DataTable dtProds = new DataTable();
            daProds.Fill(dtProds);
            listProducts.DataSource = dtProds;
            listProducts.DataBind();
        }

        void ListProducts(string vendorList, int catid)
        {
            SqlDataAdapter daProds = new SqlDataAdapter("Select p.Pid, p.Product, p.Price, p.Quantity, v.Vendor from ProductMaster p inner join Vendors v on v.vendorid=p.vendorid where p.catid=" + catid + " and p.vendorid in ("+vendorList+")", con);
            DataTable dtProds = new DataTable();
            daProds.Fill(dtProds);
            listProducts.DataSource = dtProds;
            listProducts.DataBind();
        }
        protected void listProducts_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void cblVendors_SelectedIndexChanged(object sender, EventArgs e)
        {
            string vendorList = "";
            foreach(ListItem v in cblVendors.Items)
            {
                if(v.Selected)
                {
                    vendorList = vendorList + v.Value + ",";
                }
            }
            if(vendorList.Length>0)
            {
                ListProducts(vendorList.Remove(vendorList.LastIndexOf(",")), Convert.ToInt32(Request.QueryString["categoryId"]));
            }
            else
            {
                ListProducts(Convert.ToInt32(Request.QueryString["categoryId"]));
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            DataListItem rowClickced = (DataListItem)btn.Parent;

            DataTable dtCart = (DataTable)Session["cart"];
            int pid = Convert.ToInt32(btn.CommandArgument);
            //Check this product is already added to cart
            DataRow[] itemFound = dtCart.Select("Pid=" + pid);
            if (itemFound.Length == 0) //if not added the add the product to cart
            {
                DataRow r = dtCart.NewRow();
                r[0] = pid;
                r[1] = ((Label)rowClickced.FindControl("lblProduct")).Text;
                r[2] = ((Label)rowClickced.FindControl("lblVendor")).Text;
                r[3] = Convert.ToDouble(((Label)rowClickced.FindControl("lblPrice")).Text);
                r[4] = 1;
                r[5] = Convert.ToDouble(((Label)rowClickced.FindControl("lblPrice")).Text);
                dtCart.Rows.Add(r);
            }
            else //if it is already added then increment the qty by 1 as well update amount
            {
                itemFound[0]["Quantity"]= Convert.ToInt32(itemFound[0]["Quantity"]) +1;
                itemFound[0]["Amount"] = Convert.ToInt32(itemFound[0]["Quantity"])* Convert.ToDouble(itemFound[0]["Price"]);
            }
            Session["cart"] = dtCart;
            //Display Cart Quantity;
            lnkCartCount.Text = CartQuantity(dtCart).ToString();
        }

        int CartQuantity(DataTable cart)
        {
            int totalQty = 0;
            foreach(DataRow r in cart.Rows)
            {
                totalQty = totalQty + Convert.ToInt32(r["Quantity"]);
            }
            return totalQty;
        }

        protected void lnkCartCount_Click(object sender, EventArgs e)
        {
            Response.Redirect("Cart.aspx");
        }

        protected void lnlCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("Cart.aspx");
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Home.aspx");
        }
    }
}