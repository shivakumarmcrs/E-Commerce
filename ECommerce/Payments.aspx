<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payments.aspx.cs" Inherits="ECommerce.Payments" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</head>
<body style="font-family:Calibri">
    <form runat="server">
        <div style="padding:10px; border:solid 1pt wheat">
            <div><h3 style="color:white; background-color:tomato; padding:5px; text-align:center">Shop-Tech Novice</h3></div>
            <hr />
            <div>
                <div style="width:40%; padding-right:5px; display:inline-block">
                    <h3>
                        <asp:Label ID="lblCategory" runat="server" Text="Payments"></asp:Label></h3>
                </div>
                <div style="width:20%; float:right">
                    <asp:LinkButton ID="lnkCart" runat="server" OnClick="lnkCart_Click">Cart</asp:LinkButton></div>
                <div style="width:55%; padding:5px; vertical-align:middle; float:right">
                    <div style="float:right; padding:5px">
                    </div>
                    <div style="display:inline-block; padding:5px">
                        <asp:LinkButton ID="btnHome" runat="server" OnClick="btnHome_Click">Buy More Items</asp:LinkButton></div>
                </div>
            </div>
            <hr />
            <div>
               
                <div style="width:50%; padding:5px; border:solid 1pt wheat; display:inline-block; height:auto; clear: both; height:auto">
                    <div style="color:white; background-color:orangered; padding:3px; text-align:center; margin:3px; width:90%" >
                        <asp:DataList ID="listProducts" runat="server" CellPadding="4" ForeColor="#333333" Width="100%">
                            <AlternatingItemStyle BackColor="White" />
                            <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                            <ItemStyle BackColor="#EFF3FB" ForeColor="#333333"/>
                            <HeaderTemplate>
                                <div style="padding:2px; margin-bottom:3px; border-bottom:solid 1px red">
                                    <div style="display:inline-block; width:15%"><b>Product</b></div>
                                    <div style="display:inline-block; width:15%"><b>Vendor</b></div>
                                    <div style="display:inline-block; width:10%"><b>Price</b></div>
                                    <div style="display:inline-block; width:10%"><b>Quantity</b></div>
                                    <div style="display:inline-block; width:10%"><b>Amount</b></div>

                                </div>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <div class="auto-style1">                 
                                    <div style="display:inline-block; width:15%; margin:3px">
                                        <asp:Label ID="lblProduct" runat="server" Text='<%# Eval("Product") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:15%; margin:3px">
                                        <asp:Label ID="lblVendor" runat="server" Text='<%# Eval("Vendor") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:10%; margin:3px">
                                        <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:10%; margin:3px">
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:10%; margin:3px">
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Amount") %>'></asp:Label>
                                    </div>
                                    
                                </div>
                            </ItemTemplate>
                            <SelectedItemStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                        </asp:DataList>
                    </div>
                    <div style="height:70px; border-bottom:solid 1pt wheat; width:50%; float:right">
                        <h4 style="color:orange">Total Cart Amount : <asp:Label ID="lblTotalAmount" runat="server" Text="0"></asp:Label></h4>
                    </div>
                   
                </div>

                <div style="width:30%; margin-left:20px; padding:20px; float:right; border:solid 1pt wheat">
                    <div style="padding:10px">
                        <asp:Label ID="lblAddress" runat="server" Text=""></asp:Label>
                    </div>
                    <hr />
                    <div style="margin-top:10px; padding:10px">
                        <asp:RadioButtonList ID="RadioButtonList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="Mode" DataValueField="modeId"></asp:RadioButtonList>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MyShopConnectionString %>" SelectCommand="SELECT * FROM [PaymentMode]" ></asp:SqlDataSource>
                    </div>
                    <div>
                    <div style="margin-top:10px; padding:10px">
                        <asp:Button ID="btnPay" runat="server" Text="Pay and Checkout" OnClick="btnPay_Click" />
                    </div>
                    <div style="margin-top:10px; padding:10px">
                        <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>
                    </div>
                </div>
                </div>
            </div>
       </div>
       <hr />
       <div style="text-align:center; padding:5px">Copy Rights &copy; All Rights are Reserved to Tech Novice Solution &trade;</div>
       
    </form>
</body>
</html>

