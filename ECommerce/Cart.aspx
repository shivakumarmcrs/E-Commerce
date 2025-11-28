<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ECommerce.Cart" %>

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
                        <asp:Label ID="lblCategory" runat="server" Text="Cart"></asp:Label></h3>
                </div>
                <div style="width:55%; padding:5px; vertical-align:middle; float:right">
                    <div style="display:inline-block; padding:5px">
                        <asp:LinkButton ID="btnHome" runat="server" OnClick="btnHome_Click">Buy More Items</asp:LinkButton></div>
                </div>
            </div>
            <hr />
            <div>
               
                <div style="width:90%; padding:5px; border:solid 1pt wheat; float:right; height:auto; clear: both; height:auto">
                    <div style="color:white; background-color:orangered; padding:3px; text-align:center; margin:3px; " class="auto-style1">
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
                                    <div style="display:inline-block; width:10%"><b>Add</b></div>
                                    <div style="display:inline-block; width:10%"><b>Remove</b></div>
                                    <div style="display:inline-block; width:10%"><b>Delete</b></div>

                                </div>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <div style="width:100%">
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
                                    <div style="display:inline-block; width:10%; margin:3px">
                                        <asp:ImageButton ID="ImageButton1" runat="server" Height="22px" ImageUrl="~/images/Add.jpg" Width="30px" CommandArgument='<%# Eval("Pid") %>' OnClick="ImageButton1_Click"/>
                                    </div>
                                    <div style="display:inline-block; width:10%; margin:3px">
                                        <asp:ImageButton ID="ImageButton2" runat="server" Height="19px" ImageUrl="~/images/Remove.png" Width="16px" CommandArgument='<%# Eval("Pid") %>' OnClick="ImageButton2_Click"/>
                                    </div>
                                    <div style="display:inline-block; width:10%; margin:3px">
                                        <asp:ImageButton ID="ImageButton3" runat="server" Height="19px" ImageUrl="~/images/delete.jpg" Width="16px" CommandArgument='<%# Eval("Pid") %>' OnClick="ImageButton3_Click"  OnClientClick="return confirm('Are you sure you want to remove this item? ')"/>
                                    </div>
                                </div>
                            </ItemTemplate>
                            <SelectedItemStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                        </asp:DataList>
                    </div>
                    <div style="height:70px; border-bottom:solid 1pt wheat; width:50%; float:right">
                        <h4 style="color:orange">Total Cart Amount : <asp:Label ID="lblTotalAmount" runat="server" Text="0"></asp:Label></h4>
                    </div>

                    <div style="height:70px; border-bottom:solid 1pt wheat; width:50%; float:right">
                        <asp:Button ID="btnPayments" runat="server" Text="Proceed to Payments" OnClick="btnPayments_Click"/>
                    </div>
                </div>

            </div>
       </div>
       <hr />
       <div style="text-align:center; padding:5px">Copy Rights &copy; All Rights are Reserved to Tech Novice Solution &trade;</div>
       
    </form>
</body>
</html>
