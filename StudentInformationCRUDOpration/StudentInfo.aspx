<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentInfo.aspx.cs" Inherits="StudentInformationCRUDOpration.StudentInfo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 204px;
        }
        .auto-style5 {
            width: 318px;
        }
        .auto-style7 {
            width: 204px;
            height: 38px;
        }
        .auto-style8 {
            width: 318px;
            height: 38px;
        }
        .auto-style9 {
            height: 38px;
        }
        .auto-style10 {
            width: 204px;
            height: 28px;
        }
        .auto-style11 {
            width: 318px;
            height: 28px;
        }
        .auto-style12 {
            height: 28px;
        }
        .auto-style13 {
            width: 204px;
            height: 41px;
        }
        .auto-style14 {
            width: 318px;
            height: 41px;
        }
        .auto-style15 {
            height: 41px;
        }
        .auto-style16 {
            width: 204px;
            height: 34px;
        }
        .auto-style17 {
            width: 318px;
            height: 34px;
        }
        .auto-style18 {
            height: 34px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div id="lblTitle">
            Student Information</div>
        <table class="auto-style1">
            <tr>
                <td class="auto-style2" id="lblName">
                    Name</td>
                <td class="auto-style5">
                    <asp:TextBox ID="tbName" runat="server" Width="241px" OnTextChanged="TextBox1_TextChanged"></asp:TextBox>
                </td>
                <td rowspan="8">
                    <asp:GridView ID="dgvViewStudent" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="StudentID" DataSourceID="SqlDataSource2" Height="113px" Width="412px" OnSelectedIndexChanged="dgvViewStudent_SelectedIndexChanged">
                        <Columns>
                            <asp:CommandField ShowSelectButton="True" />
                            <asp:BoundField DataField="StudentID" HeaderText="StudentID" ReadOnly="True" SortExpression="StudentID" />
                            <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                            <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                            <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
                            <asp:BoundField DataField="BirthDate" HeaderText="BirthDate" SortExpression="BirthDate" DataFormatString="{0:MM/dd/yyyy}" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:dbCon %>" SelectCommand="SELECT * FROM [Students]"></asp:SqlDataSource>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2" id="lblEmail">
                    Email</td>
                <td class="auto-style5">
                    <asp:TextBox ID="tbEmail" runat="server" Width="239px"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2" id="dbGender">
                    Gender</td>
                <td class="auto-style5">
                    <asp:DropDownList ID="dblGender" runat="server">
                        <asp:ListItem>Choose Any</asp:ListItem>
                        <asp:ListItem>Male</asp:ListItem>
                        <asp:ListItem>Female</asp:ListItem>
                        <asp:ListItem>Other</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style13" id="lblDOB">
                    Date Of Birth</td>
                <td class="auto-style14">
                    <asp:TextBox ID="tbDOF" runat="server" Width="239px" TextMode="Date"></asp:TextBox>
                </td>
                <td class="auto-style15"></td>
            </tr>
            <tr>
                <td class="auto-style16">
                    </td>
                <td class="auto-style17">
                    <asp:CheckBox ID="cbBoxAgree" runat="server" Text="Yes,I Agree!" />
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>
                </td>
                <td class="auto-style18"></td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style7">
                    &nbsp;</td>
                <td class="auto-style8">
                    <asp:Button ID="btnAdd" runat="server" Text="Add" OnClick="btnAdd_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
                   <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
                </td>
                <td class="auto-style9"></td>
            </tr>
            <tr>
                <td class="auto-style10">
                    <asp:Label ID="lblsid" runat="server" Visible="False"></asp:Label>
                </td>
                <td class="auto-style11">
                </td>
                <td class="auto-style12"></td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style5">
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel Opration" Width="188px" OnClick="btnCancel_Click" />
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>
