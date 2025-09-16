<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageADMIN.master" AutoEventWireup="true" CodeFile="showusers.aspx.cs" Inherits="showusers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">




        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 247px;
        }
        .search-box {
    padding: 10px;
    font-size: 16px;
    width: 80%;
    max-width: 300px;
    border: 1px solid #ddd;
    border-radius: 5px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    outline: none;
    transition: border-color 0.3s, box-shadow 0.3s;

}

        .auto-style3 {
            width: 157px;
        }

        .search-button {
    
    padding: 10px 20px;
    font-size: 16px;
    color: white;
    background-color: #007BFF;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background-color 0.3s, transform 0.2s;
    margin-top:30px;
    margin-right:30px;
}

        .custom-gridview {
    width: 100%;
    border-collapse: collapse; /* إزالة الفراغات بين الحدود */
    margin: 20px 0;
    font-size: 18px;
    text-align: left;
    border: 1px solid #ddd; /* يمكن تغييرها أو إزالتها */
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

        .custom-gridview th {
    font-family: 'Arial', sans-serif;
    font-size: 16px;
}

        .custom-gridview th {
    background-color: #007BFF; /* لون أزرق */
    color: white;
    padding: 10px;
    text-transform: uppercase;
    border: none; /* إزالة الفواصل بين الأعمدة */
}

        .custom-gridview td {
    font-family: 'Arial', sans-serif;
    font-size: 16px;
}

        .custom-gridview td {
    padding: 10px;
    background-color: #f9f9f9;
    border: none; /* إزالة الفواصل بين الأعمدة */
}

        .auto-style4 {
            width: 172px;
        }
        .auto-style5 {
        width: 172px;
        height: 33px;
    }
    .auto-style6 {
        height: 33px;
    }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">البحث بالأسم:<asp:TextBox ID="search" runat="server" CssClass="search-box"></asp:TextBox>
            </td>
            <td class="auto-style3">
                <asp:Button ID="buttonsearch" runat="server" Text="البحث" CssClass="search-button" OnClick="buttonsearch_Click" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Button ID="buttonshow" runat="server" Text="عرض كل موظفين" CssClass="search-button" OnClick="buttonshow_Click" />
            </td>
        </tr>
    </table>
    <asp:GridView ID="GridView1" runat="server" CssClass="custom-gridview" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand" AllowPaging="True" PageSize="3" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" OnPageIndexChanging="GridView1_PageIndexChanging">
        <Columns>
            <asp:BoundField DataField="user_id" HeaderText="رقم المسخدم" />
            <asp:BoundField DataField="user_name" HeaderText="الاسم" />
            <asp:BoundField DataField="address" HeaderText="العنوان" />
            <asp:BoundField DataField="email" HeaderText="البريد الكتروني" />
            <asp:BoundField DataField="phone" HeaderText="رقم الهاتف" />
            <asp:BoundField DataField="type" HeaderText="الوظيفة " />
            <asp:BoundField DataField="password" HeaderText="الرقم السري" />
        </Columns>
    </asp:GridView>
    <table class="auto-style1">
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox7" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style5"></td>
            <td class="auto-style6">
                <asp:TextBox ID="TextBox8" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"  Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox5" runat="server"  Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox6" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
    </table>
    <asp:TextBox ID="TextBox9" runat="server" Visible="False"></asp:TextBox>
    <br />
</asp:Content>

