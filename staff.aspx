<%@ Page Title="" Language="C#" MasterPageFile="~/main.master" AutoEventWireup="true" CodeFile="staff.aspx.cs" Inherits="staff" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script type="text/javascript">
        function isLetterOrArabic(evt) {
            var charCode = evt.which || evt.keyCode;
            var charStr = String.fromCharCode(charCode);

          
            var regex = /^[a-zA-Z\u0600-\u06FF\s]+$/;

            if (regex.test(charStr)) {
                return true;
            }
            return false;
        }

        function limitTo10Digits(input) {
            if (input.value.length > 10) {
                input.value = input.value.slice(0, 10);
            }
        }
</script>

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

.req
{
    border-color:orangered;
   border:medium;
   border-radius:4px;
   color:red;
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

        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style2">
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style30"><strong>:قم بتعبئة هذا النموذج</strong></td>
        </tr>
        <tr>
            <td class="auto-style5">
               
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="textname" ErrorMessage="اجباري*" CssClass="req"></asp:RequiredFieldValidator>
               
                &nbsp;
               
                <asp:TextBox ID="textname" runat="server" Height="28px" Width="205px" onkeypress="return isLetterOrArabic(event);" OnTextChanged="textname_TextChanged"></asp:TextBox>

            </td>
            <td class="auto-style25">:الاسم الثلاثي</td>
        </tr>
        <tr>
            <td class="auto-style10">
               
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="textadd" ErrorMessage="اجباري*" CssClass="req"></asp:RequiredFieldValidator>
               
                &nbsp;<asp:TextBox ID="textadd" runat="server" Height="28px" Width="205px"></asp:TextBox>
            </td>
            <td class="auto-style26">:العنوان</td>
        </tr>
        <tr>
            <td class="auto-style13">
               
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="textemail" ErrorMessage="اجباري*" CssClass="req"></asp:RequiredFieldValidator>
               
                &nbsp;<asp:TextBox ID="textemail" runat="server" Height="28px" Width="205px" TextMode="Email"></asp:TextBox>
            </td>
            <td class="auto-style14"><span class="auto-style27">:البريد الاكتروني
                </span>
                <br class="auto-style27" />
            </td>
        </tr>
        <tr>
            <td class="auto-style5">
               
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="textphone" ErrorMessage="اجباري*" CssClass="req"></asp:RequiredFieldValidator>
               
                &nbsp;<asp:TextBox ID="textphone" runat="server" 
    Height="28px" Width="205px" 
    MaxLength="10" 
    TextMode="Number" 
    oninput="limitTo10Digits(this);" 
    onblur="validatePhoneLength(this);" 
    CssClass="input-box">
</asp:TextBox>
            </td>
            <td class="auto-style26">:رقم الهاتف</td>
        </tr>
        <tr>
            <td class="auto-style15">
                &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="textbirth" ErrorMessage="اجباري*" CssClass="req"></asp:RequiredFieldValidator>
               
                <asp:TextBox ID="textbirth" runat="server" Height="28px" Width="210px" TextMode="Date"></asp:TextBox>
            </td>
            <td class="auto-style3">:تاريخ الميلاد</td>
        </tr>
        <tr>
            <td class="auto-style16">
                <asp:DropDownList ID="dropaq" runat="server" Height="48px" Width="237px">
                    <asp:ListItem Value="1">شهادة الثانوية العامة أو مايعادلها</asp:ListItem>
                    <asp:ListItem Value="2">شهادة جامعية او مايعادلها</asp:ListItem>
                    <asp:ListItem Value="3">ماجستير</asp:ListItem>
                    <asp:ListItem Value="4">دكتوراء</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="auto-style17">:المؤهل العلمي</td>
        </tr>
        <tr>
            <td class="auto-style18">
                <asp:DropDownList ID="droplan" runat="server" Height="48px" Width="237px">
                    <asp:ListItem Value="1">اللغة العربية</asp:ListItem>
                    <asp:ListItem Value="2">اللغة الانجليزية</asp:ListItem>
                    <asp:ListItem Value="3">لغات اخرى</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="auto-style28">:اللغات المتقنة</td>
        </tr>
        <tr>
            <td class="auto-style5">
                <asp:DropDownList ID="dropjob" runat="server" Height="48px" Width="237px">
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
            <td class="auto-style28">:الوظيفة المراد التحاق بها</td>
        </tr>
        <tr>
            <td class="auto-style18">
                &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="textname" ErrorMessage="اجباري*" CssClass="req"></asp:RequiredFieldValidator>
               
                &nbsp;<asp:FileUpload ID="FileUpload1" runat="server" Width="187px" />
            </td>
            <td class="auto-style28">:(pdf)السيرة الذاتية</td>
        </tr>
        <tr>
            <td class="auto-style18">
            </td>
            <td class="auto-style20"></td>
        </tr>
        <tr>
            <td class="auto-style21">&nbsp;</td>
            <td class="auto-style29">:تحدث اكثر عن نفسك</td>
        </tr>
        <tr>
            <td class="auto-style23" colspan="2">
                <asp:TextBox ID="TextBox6" runat="server" Height="80px" TextMode="MultiLine" Width="391px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5"><strong>
                <asp:Label ID="Label1" runat="server"></asp:Label>
                </strong></td>
            <td class="auto-style22">
                <asp:Button ID="Button1" runat="server" Height="35px" Text="ارسال" Width="141px" CssClass="button" Font-Size="Large" OnClick="Button1_Click" />
            </td>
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

