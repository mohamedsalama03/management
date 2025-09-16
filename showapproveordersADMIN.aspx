<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageADMIN.master" AutoEventWireup="true" CodeFile="showapproveordersADMIN.aspx.cs" Inherits="showapproveorders" %>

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

.search-box2 {
    padding: 10px;
    font-size: 16px;
    width: 80%;
    max-width: 300px;
    border: 1px solid #ddd;
    border-radius: 5px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    outline: none;
    transition: border-color 0.3s, box-shadow 0.3s;
    margin-top:5px;
    margin-right:10px;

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
    background-color: #007BFF; /* لون أزرق */
    color: white;
    padding: 10px;
    text-transform: uppercase;
    border: none; /* إزالة الفواصل بين الأعمدة */
}

.custom-gridview th {
    font-family: 'Arial', sans-serif;
    font-size: 16px;
}

        .custom-gridview td {
    padding: 10px;
    background-color: #f9f9f9;
    border: none; /* إزالة الفواصل بين الأعمدة */
}

        .custom-gridview td {
    font-family: 'Arial', sans-serif;
    font-size: 16px;
}

        .auto-style7 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            background-color: #007BFF;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            margin-top: 30px;
            margin-right: 30px;
            margin-left: 0px;
        }
        .auto-style8 {
            padding: 10px;
            font-size: 16px;
            max-width: 300px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            outline: none;
            transition: border-color 0.3s, box-shadow 0.3s;
            margin-top: 5px;
            margin-right: 10px;
        }
        .auto-style4 {
            width: 172px;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style1">
    <tr>
        <td class="auto-style2">البحث بالأسم:<asp:TextBox ID="search" runat="server" CssClass="search-box"></asp:TextBox>
        </td>
        <td class="auto-style3" colspan="3">
            <asp:Button ID="buttonsearch" runat="server" Text="البحث" CssClass="search-button" OnClick="buttonsearch_Click" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2">العنوان:<asp:DropDownList ID="DropDownListadd" runat="server" CssClass="auto-style8" Width="176px">
            <asp:ListItem Value="1">مصراتة</asp:ListItem>
            <asp:ListItem Value="2">طرابلس</asp:ListItem>
            <asp:ListItem Value="3">بنغازي </asp:ListItem>
            <asp:ListItem Value="4">سبها</asp:ListItem>
                </asp:DropDownList>
        </td>
        <td class="auto-style2">
            <asp:Button ID="buttonsearch0" runat="server" Text="تصفية على حسب العنوان" CssClass="search-button" OnClick="buttonfilter_Click" />
        </td>
        <td class="auto-style3">
            &nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td>الوظيفة:<asp:DropDownList ID="DropDownListjob" runat="server" CssClass="auto-style8" Width="175px">
            <asp:ListItem Value="1">مطور واجهات الخلفية - back end Developer</asp:ListItem>
            <asp:ListItem Value="2">مطور واجهات امامية-front end developer</asp:ListItem>
            <asp:ListItem Value="3">مطور شامل-full stack</asp:ListItem>
            <asp:ListItem Value="4">مطور نظم معلومات جغرافيةGIS Developer</asp:ListItem>
            <asp:ListItem Value="5">مطور تطبيقات هواتف ذكية-Mopile Developer </asp:ListItem>
            <asp:ListItem Value="6">مصمم واجهات وتجربة المستخدم- UI &amp; UX Designer</asp:ListItem>
            <asp:ListItem Value="7">مدير تسويق الرقمي-Degital Marketing Manager</asp:ListItem>
            <asp:ListItem Value="8">كاتب محتوى-Content Writer</asp:ListItem>
            <asp:ListItem Value="9">مدير مشاريع تقنية-Technical Project Manager</asp:ListItem>
                </asp:DropDownList>
            </td>
        <td>
            <asp:Button ID="buttonsearch3" runat="server" Text="تصفية على حسب الوظيفة" CssClass="auto-style7" OnClick="buttonfilter_ClickJOB" />
        </td>
        <td>&nbsp;</td>
        <td>
            <asp:Button ID="buttonshow" runat="server" Text="عرض كل طلبات" CssClass="search-button" OnClick="buttonshow_Click" />
        </td>
        <td>&nbsp;</td>
    </tr>
</table>
<asp:GridView ID="GridView1" runat="server" CssClass="custom-gridview" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand" AllowPaging="True" PageSize="3" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" OnPageIndexChanging="GridView1_PageIndexChanging">
    <Columns>
        <asp:BoundField DataField="order_number" HeaderText="رقم طلب" />
        <asp:BoundField DataField="name" HeaderText="الاسم" />
        <asp:BoundField DataField="address" HeaderText="العنوان" />
        <asp:BoundField DataField="email" HeaderText="البريد الكتروني" />
        <asp:BoundField DataField="phone" HeaderText="رقم الهاتف" />
        <asp:BoundField DataField="aq" HeaderText="التخصص" />
        <asp:BoundField DataField="language" HeaderText="اللغة" />
        <asp:BoundField DataField="job" HeaderText="الوظيفة " />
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
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox8" runat="server" Visible="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" OnTextChanged="TextBox1_TextChanged" Visible="False"></asp:TextBox>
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
                <asp:TextBox ID="TextBox5" runat="server" OnTextChanged="TextBox5_TextChanged" Visible="False"></asp:TextBox>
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

