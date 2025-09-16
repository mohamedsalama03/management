<%@ Page Title="" Language="C#" MasterPageFile="~/main.master" AutoEventWireup="true" CodeFile="aboutus.aspx.cs" Inherits="aboutus" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Data" %>
<script runat="server">
    SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");

    protected void Button2_Click1(object sender, EventArgs e)
    {
        string sql = "insert into contact_us (name,email,description) values (@n,@e,@d)";
        SqlCommand cmd = new SqlCommand(sql, con);
        cmd.Parameters.AddWithValue("@n", textname.Text);
        cmd.Parameters.AddWithValue("@e", textemail.Text);
        cmd.Parameters.AddWithValue("@d", textdesc.Text);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        Label1.Text = "تم الارسال. سيتم تواصل معك في اقرب وقت ممكن";
    }

    protected void TextBox1_TextChanged(object sender, EventArgs e)
    {

    }
</script>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* Main container */
        .auto-style2 {
            width: 100%;
            padding: 20px;
            background-color: #f4f4f9; /* خلفية ناعمة */
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            font-family: 'Cairo', sans-serif;
        }

        /* Spacing row */
        
        /* Heading styles */
        .auto-style4 {
            font-size: 36px;
            font-weight: bold;
            color: #3399FF; /* الأزرق الجذاب */
            text-align: center;
            margin-bottom: 20px;
            letter-spacing: 1px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1); /* تأثير الظل */
        }

        /* Subheading styling */
        .auto-style6 {
            font-size: 24px;
            color: #555; /* لون نص معتدل */
            text-align: center;
            margin-bottom: 15px;
            font-weight: 300;
        }

        /* Content section */
        .auto-style7 {
            text-align: center;
            margin-top: 30px;
        }

        /* Text Styling */
        
        /* Spacer styling */
        .auto-style9 {
            height: 30px;
        }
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
        /* Centered text and alignment */
        
        /* Hover effects for interactive elements */
        .auto-style4:hover {
            color: #0066cc;
            transform: scale(1.05);
            transition: color 0.3s ease, transform 0.3s ease;
        }

        .auto-style6:hover {
            color: #007bff;
            transition: color 0.3s ease;
        }

        /* Contact form */
        .contact-form {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            margin: 0 auto;
        }

        .contact-form input, .contact-form textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
        }

        .contact-form textarea {
            height: 150px;
        }

        .contact-form button {
            background-color: #3399FF;
            color: white;
            font-size: 16px;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        .contact-form button:hover {
            background-color: darkblue;
            transform: scale(1.05);
        }

        /* Responsive Design */
        @media screen and (max-width: 768px) {
            .auto-style4 {
                font-size: 30px;
            }

            .auto-style6 {
                font-size: 20px;
            }

            .contact-form {
                padding: 20px;
            }
        }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style2">
        <!-- Title Section -->
        <tr>
            <td class="auto-style4" colspan="2">
                <strong>تواصل</strong> <strong>معنا<br /></strong>
                <span class="auto-style6">نسعد بالتواصل معك والرد على جميع استفساراتك.</span>
            </td>
        </tr>

        <!-- Image Section -->
        <tr>
            <td class="auto-style7" colspan="2">
                <img src="NewFolder1/IMG_6816.JPG" alt="Contact Image" style="max-width: 100%; border-radius: 8px; box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);" />
            </td>
        </tr>

     

        <!-- Contact Form Section -->
        <!-- Contact Form Section -->
<tr>
    <td colspan="2" class="auto-style9">
        <div class="contact-form">
            <h3 style="text-align: center; color: #3399FF;">نموذج التواصل</h3>
            <form>
                <!-- حقل الاسم -->
                <label for="textname" style="font-size: 16px; color: #555; font-weight: bold;">الاسم:</label>
                <asp:TextBox ID="textname" runat="server"></asp:TextBox>
                <br />

                <!-- حقل البريد الإلكتروني -->
                <label for="textemail" style="font-size: 16px; color: #555; font-weight: bold;">البريد الإلكتروني:</label>
                <asp:TextBox ID="textemail" runat="server"></asp:TextBox>
                <br />

                <!-- حقل الوصف -->
                <label for="textdesc" style="font-size: 16px; color: #555; font-weight: bold;">الوصف:</label>
                <asp:TextBox ID="textdesc" runat="server" OnTextChanged="TextBox1_TextChanged" TextMode="MultiLine"></asp:TextBox>
                <br />

                <!-- زر الإرسال -->
                <asp:Button ID="Button1" runat="server" Text="ارسال" Width="115px" CssClass="button" OnClick="Button2_Click1" />
            </form>
            
            <!-- رسالة التأكيد -->
            <asp:Label ID="Label1" runat="server" Style="display:block; margin-top:10px;"></asp:Label>
        </div>
    </td>
</tr>

    </table>
</asp:Content>
