<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="ECommerce.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body style="font-family:calibri">
    <div style="padding:10px; border:solid 1pt wheat">
        <div><h3 style="color:white; background-color:tomato; padding: 5px; text-align:center">Shop-Tech Novice</h3></div>
        <hr />
        <div style="color:olivedrab">
            <h3>Welcome : <asp:Label ID="lblUser" runat="server" Text="Guest"></asp:Label></h3>
        </div>
        <form id="form1" runat="server">
            <div>
                <div style="width:60%; padding:5px; border:solid 1pt wheat; display:inline-block">
                    Product Category
                    <asp:DataList ID="DataList1" runat="server" CellPadding="4" ForeColor="#333333" RepeatColumns="5" RepeatDirection="Horizontal">
                        <AlternatingItemStyle BackColor="White" />
                        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <ItemStyle BackColor="#EFF3FB" />
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server" Height="135px" ImageUrl='<%# Eval("ImgUrl") %>' Width="127px"/>
                            <br />
                            <br />
                            <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("catid") %>' OnClick="LinkButton1_Click" Text='<%# Eval("Category") %>'></asp:LinkButton>
                        </ItemTemplate>
                        <SelectedItemStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                    </asp:DataList>
                </div>
                <div style="width:30%; padding:5px; border:solid 1pt wheat; float:right; height:auto; clear:both">
                    <div style="padding:5px">
                        <div>Email</div>
                        <div>
                            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></div>
                    </div>

                    <div style="padding:5px">
                        <div>Password</div>
                        <div>
                            <asp:TextBox ID="txtPassword" runat="server"></asp:TextBox></div>
                    </div>
                    <div style="padding:5px">
                        <div>
                            <asp:Button ID="btnLogin" runat="server" Text="Login" BackColor="#FF5050" OnClick="btnLogin_Click" /></div>
                    </div>
                    <div style="padding:5px">
                    <div>
                        <asp:Label ID="lblMsg" runat="server" Text="" ForeColor="Navy"></asp:Label></div>
                </div>
                </div>
            </div>
            <div>

            </div>
        </form>
    </div>
    <hr />
    <div style="text-align:center; padding:5px">Copy Rights &copy; All Rights are Reserved to Tech Novice Solution &trade;</div>
</body>
</html>
