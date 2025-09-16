<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageADMIN.master" AutoEventWireup="true" CodeFile="adduser.aspx.cs" Inherits="adduser" %>

<asp:Content ID="Content3" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
       /* Main container styling */
.auto-style2 {
    width: 80%;
    margin: 30px auto;
    padding: 20px 30px;
    background: #f9f9f9;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    font-family: 'Cairo', sans-serif;
    direction: ltr; /* مناسب للغة العربية */
    text-align: right;
    color: #333;
}

/* Header row styling */
.auto-style30 {
    font-size: 22px;
    font-weight: bold;
    color: #0056b3;
    text-align: center;
    padding-bottom: 15px;
}

/* Input field styling */
.auto-style5, .auto-style10, .auto-style13, .auto-style15, .auto-style16, .auto-style18, .auto-style23 {
    padding: 10px 0;
}

.auto-style5 input,
.auto-style10 input,
.auto-style13 input,
.auto-style15 input,
.auto-style16 select,
.auto-style18 select,
.auto-style23 textarea {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
    transition: border-color 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
}

.auto-style5 input:focus,
.auto-style10 input:focus,
.auto-style13 input:focus,
.auto-style15 input:focus,
.auto-style16 select:focus,
.auto-style18 select:focus,
.auto-style23 textarea:focus {
    border-color: #0056b3;
    box-shadow: 0 0 5px rgba(0, 86, 179, 0.3);
    outline: none;
}

/* Labels */
.auto-style25, .auto-style26, .auto-style27, .auto-style28, .auto-style14, .auto-style3 {
    font-size: 16px;
    font-weight: bold;
    color: #555;
}

/* Button styling */
.button {
    background: #0056b3;
    color: #fff;
    border: none;
    border-radius: 5px;
    padding: 10px 20px;
    cursor: pointer;
    transition: background 0.3s ease-in-out, transform 0.2s ease-in-out;
    font-size: 16px;
}

.button:hover {
    background: #004494;
    transform: translateY(-3px);
}

.button:active {
    transform: translateY(1px);
}

/* File Upload */
.auto-style18 input[type="file"] {
    border: none;
    font-size: 14px;
    padding: 0;
    margin: 5px 0;
}

/* Table general spacing */
.auto-style2 td {
    padding: 10px;
}

/* TextArea Styling */
.auto-style23 textarea {
    resize: vertical;
}

/* Responsive Design */
@media screen and (max-width: 768px) {
    .auto-style2 {
        width: 95%;
        padding: 20px;
    }

    .auto-style30 {
        font-size: 18px;
    }

    .button {
        width: 100%;
    }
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

        </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style2">
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style30"><strong>:ادخل بيانات المستخدم</strong></td>
        </tr>
        <tr>
            <td class="auto-style5">
                <asp:TextBox ID="textid" runat="server" Height="28px" Width="205px"></asp:TextBox>
            </td>
            <td class="auto-style25">:معرف المستخدم</td>
        </tr>
        <tr>
            <td class="auto-style5">
                <asp:TextBox ID="textname" runat="server" Height="28px" Width="205px"></asp:TextBox>
            </td>
            <td class="auto-style25">:الاسم الثلاثي</td>
        </tr>
        <tr>
            <td class="auto-style10">
                <asp:TextBox ID="textadd" runat="server" Height="28px" Width="205px"></asp:TextBox>
            </td>
            <td class="auto-style26">:العنوان</td>
        </tr>
        <tr>
            <td class="auto-style13">
                <asp:TextBox ID="textemail" runat="server" Height="28px" Width="205px" TextMode="Email"></asp:TextBox>
            </td>
            <td class="auto-style14"><span class="auto-style27">:البريد الاكتروني
                </span>
                <br class="auto-style27" />
            </td>
        </tr>
        <tr>
            <td class="auto-style5">
                <asp:TextBox ID="textemail0" runat="server" Height="28px" Width="205px" TextMode="Password"></asp:TextBox>
            </td>
            <td class="auto-style26">:رقم السري</td>
        </tr>
        <tr>
            <td class="auto-style5">
                <asp:TextBox ID="textphone" runat="server" Height="28px" Width="205px"></asp:TextBox>
            </td>
            <td class="auto-style26">:رقم الهاتف</td>
        </tr>
        <tr>
            <td class="auto-style15">
                <asp:TextBox ID="textbirth" runat="server" Height="28px" Width="210px" TextMode="Date"></asp:TextBox>
            </td>
            <td class="auto-style3">:تاريخ الميلاد</td>
        </tr>
        <tr>
            <td class="auto-style16">
                <asp:DropDownList ID="dropaq" runat="server" Height="48px" Width="237px">
                    <asp:ListItem Value="1">مسؤول</asp:ListItem>
                    <asp:ListItem Value="2">مستخدم</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="auto-style17"><strong>:نوع المستخدم</strong></td>
        </tr>
        <tr>
            <td class="auto-style18">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">
                <strong>
                <asp:Label ID="Label1" runat="server"></asp:Label>
                </strong>
            </td>
            <td class="auto-style28">
                <asp:Button ID="Button1" runat="server" Height="35px" Text="اضافة مستخدم" Width="141px" CssClass="button" Font-Size="Large" OnClick="Button1_Click" />
            </td>
        </tr>
        <tr>
            <td class="auto-style18">
                &nbsp;</td>
            <td class="auto-style28">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style18">
                &nbsp;</td>
            <td class="auto-style20">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style21">&nbsp;</td>
            <td class="auto-style29">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style23" colspan="2">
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
            </td>
        </tr>
        <tr>
            <td class="auto-style5"></td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style22">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style15"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>

