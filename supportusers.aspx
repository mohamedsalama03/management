<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageUSERS.master" AutoEventWireup="true" CodeFile="supportusers.aspx.cs" Inherits="supportusers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
    .auto-style1 {
        width: 100%;
    }
    .auto-style2 {
        color: #3366FF;
        font-size: x-large;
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

    .auto-style3 {
        height: 32px;
    }
    .auto-style4 {
        height: 234px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style1">
    <tr>
        <td class="auto-style2"><strong>الاستفسارات:</strong></td>
    </tr>
    <tr>
        <td class="auto-style4">
   <asp:GridView ID="GridView1" runat="server" CssClass="custom-gridview" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand" AllowPaging="True" PageSize="3" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" OnPageIndexChanging="GridView1_PageIndexChanging">
       <Columns>
           <asp:BoundField DataField="id" HeaderText="رقم الاستفسار" />
           <asp:BoundField DataField="name" HeaderText="الاسم" />
           <asp:BoundField DataField="email" HeaderText="البريد الالكتروني" />
           <asp:BoundField DataField="description" HeaderText="الاستفسار" />
           
       </Columns>

</asp:GridView>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">&nbsp;</td>
    </tr>
</table>
</asp:Content>

