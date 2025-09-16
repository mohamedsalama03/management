<%@ Page Title="" Language="C#" MasterPageFile="~/main.master" AutoEventWireup="true" CodeFile="mainpage.aspx.cs" Inherits="mainpage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
       /* تنسيق الجدول */
.auto-style2 {
    width: 100%;
    border-collapse: collapse; /* إزالة الفراغ بين الخلايا */
}

/* تنسيق الخلايا */
.auto-style3 {
    text-align: center;
    height: 700px;
    padding: 0; /* إزالة المساحة الداخلية */
}

/* تنسيق العنوان الكبير */
.auto-style4 {
    font-size: x-large;
    color: #3399FF;
}

/* تنسيق الفقرة */
.auto-style8 {
    text-align: center;
    font-size: xx-large;
    height: 104px;
    padding-top:-40px;
   
}

/* تنسيق الصورة الأولى */
#Image4 {
    margin-left: 0px; /* إزالة المسافة من الصورة */
}

/* تحسين المسافات */
.auto-style11 {
    width: 673px;
    height: 22px;
}

.auto-style12 {
    height: 22px;
}

/* تنسيق النصوص الملونة */
.auto-style13 {
    color: #3399FF;
}
/* تنسيق الزر */
.button {
    background-color: #3399FF;
    border-style: none;
    font-size: large;
    height: 35px;
    width: 129px;
    border-radius: 10px; /* لجعل الزر له حواف دائرية */
    color: white;
    transition: all 0.3s ease; /* إضافة تأثيرات التغيير */
}

/* تأثير عند المرور على الزر */
.button:hover {
    background-color: darkblue; /* تغيير اللون عند المرور */
    transform: scale(1.1); /* تكبير الزر قليلاً */
}


/* تنسيق النصوص داخل الجدول */

/* تنسيق الصورة لتكون في المنتصف */
.center-img {
    display: block;
    margin: 0 auto;
    max-width: 100%; /* يجعل الصورة مرنة وتناسب العرض */
    height: auto; /* الحفاظ على نسبة العرض إلى الارتفاع */
    border-radius: 8px; /* إضافة حواف دائرية للصورة */
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1); /* إضافة ظلال للصورة */
}

/* تحسين الخطوط والمسافات */
.section-title {
    font-size: 32px;
    font-weight: bold;
    color: #333;
    text-align: center;
    margin-bottom: 20px;
}

.description {
    color: #555;
    font-size: 18px;
    text-align: center;
    line-height: 1.6;
    padding: 0 20px;
    max-width: 800px;
    margin: 0 auto;
}

/* استجابة الأجهزة المحمولة */
@media screen and (max-width: 768px) {
    .auto-style9, .auto-style10, .auto-style8 {
        width: 100%;
    }
    .section-title {
        font-size: 24px;
    }
    .description {
        font-size: 16px;
    }
}

        .auto-style14 {
            font-size: x-large;
            color: #000000;
        }
        .auto-style15 {
            color: #000000;
        }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style2">
        <tr>
            <td class="auto-style3" colspan="2" style="background-image: url(http://localhost:58988/NewFolder1/IMG_6819.JPEG); background-repeat: no-repeat; background-position: center; ">
            </td>
        </tr>
        <tr>
            <td class="auto-style9">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style10">
                <img src="NewFolder1/SAA23.jpg" class="center-img" />
            </td>
            <td class="auto-style8">
                <strong><span class="auto-style13">شركة بعد التقني<br />
                </span><br />
                </strong><span class="auto-style14">هي شركة رائدة في مجال الحلول التقنية الحديثة. تأسست بهدف تمكين المؤسسات والأفراد من تحقيق أقصى استفادة من التكنولوجيا لتطوير أعمالهم وتحقيق طموحاتهم. أن نصبح الشريك التقني الموثوق به الذي يُحدث نقلة نوعية في حياة عملائنا من خلال تقديم تقنيات متطورة وفعّالة.</span>
            </td>
        </tr>
        <tr>
            <td class="auto-style8">
                <strong><span class="auto-style13">توظيف في مجال تقنية المعلومات<br />
                </span><br class="auto-style13" />
                </strong><span class="auto-style14">هل أنت شغوف بالتكنولوجيا؟ <br />هل تبحث عن فرصة لتحقيق طموحاتك في عالم تقنية المعلومات؟<br />
                نحن في 
                </span>
                <span class="auto-style4"> <span class="auto-style15">البعد التقني</span></span><span class="auto-style14"> نبحث عن المواهب المبدعة والطموحة للانضمام إلى فريقنا المتميز<br />
                اذا كنت مستعدًا للانطلاق معنا في رحلتك المهنية. اضغط على الزر أدناه</span><span class="auto-style4"><br />
                <br />
                <asp:Button ID="Button1" runat="server" BackColor="#3399FF" Font-Size="Large" Height="35px" Text="توظيف" Width="129px" CssClass="button" BorderStyle="None" ForeColor="White" OnClick="Button1_Click" />
                </span>
            </td>
            <td class="auto-style10">
                <img src="NewFolder1/IMG_6811.JPG" class="center-img" />
            </td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style12"></td>
        </tr>
        <tr>
            <td class="auto-style9">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
