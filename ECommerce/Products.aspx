<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="ECommerce.Products" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body style="font-family:Calibri">
    <form runat="server">
        <div style="padding:10px; border:solid 1pt wheat">
            <div><h3 style="color:white; background-color:tomato; padding:5px; text-align:center">Shop-Tech Novice</h3></div>
            <hr />
            <div>
                <div style="width:40%; padding-right:5px; display:inline-block">
                    <h3><asp:Label ID="lblCategory" runat="server" Text=""></asp:Label></h3>
                </div>
                <div style="width:55%; padding:5px; vertical-align:middle; float:right">
                    <div style="float:right; padding:5px">
                        <asp:LinkButton ID="lnlCart" runat="server" OnClick="lnlCart_Click">Cart</asp:LinkButton>
                        <asp:LinkButton ID="lnkCartCount" runat="server" OnClick="lnkCartCount_Click">0</asp:LinkButton>
                    </div>
                    <div style="display:inline-block; padding:5px">
                        <asp:LinkButton ID="btnHome" runat="server" OnClick="btnHome_Click">Buy More Items</asp:LinkButton></div>
                </div>
            </div>
            <hr />
            <div>
                <div style="width:30%; padding:5px; border:solid 1pt wheat; display:inline-block">
                    <div style="color:white; background-color:orangered; padding:3px; text-align:center; margin:3px">Vendors</div>
                    <div>
                        <asp:CheckBoxList ID="cblVendors" runat="server" AutoPostBack="True" OnSelectedIndexChanged="cblVendors_SelectedIndexChanged"></asp:CheckBoxList>
                    </div>
                </div>
                <div style="width:60%; padding:5px; border:solid 1pt wheat; float:right; height:auto; clear: both; height:auto">
                    <div style="color:white; background-color:orangered; padding:3px; text-align:center; margin:3px; width:100%">
                        <asp:DataList ID="listProducts" runat="server" CellPadding="4" ForeColor="#333333" Width="100%" Height="104px" OnSelectedIndexChanged="listProducts_SelectedIndexChanged">
                            <AlternatingItemStyle BackColor="White" />
                            <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                            <ItemStyle BackColor="#EFF3FB" ForeColor="#333333"/>
                            <ItemTemplate>
                                <div style="width:100%">
                                    <div style="display:inline-block; width:23%; margin:3px">
                                        <asp:Label ID="lblProduct" runat="server" Text='<%# Eval("Product") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:23%; margin:3px">
                                        <asp:Label ID="lblVendor" runat="server" Text='<%# Eval("Vendor") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:23%; margin:3px">
                                        <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                                    </div>
                                    <div style="display:inline-block; width:23%; margin:3px">
                                        <asp:LinkButton ID="btnAddToCart" runat="server" CommandArgument='<%# Eval("Pid") %>' OnClick="btnAddToCart_Click">Add To Cart</asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                            <SelectedItemStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                        </asp:DataList>
                    </div>
                </div>
            </div>
       </div>
       <hr />
       <div style="text-align:center; padding:5px">Copy Rights &copy; All Rights are Reserved to Tech Novice Solution &trade;</div>
       
    </form>
</body>
</html>
