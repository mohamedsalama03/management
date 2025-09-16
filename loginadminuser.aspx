<%@ Page Language="C#" AutoEventWireup="true" CodeFile="loginadminuser.aspx.cs" Inherits="loginadminuser" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style type="text/css">
        /* Styling the container */
        .form-container {
            width: 400px;
            margin: 50px auto;
            padding: 20px;
            background: linear-gradient(145deg, #ffffff, #f1f1f1);
            border: 1px solid #ccc;
            border-radius: 12px;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1), 0 -3px 6px rgba(255, 255, 255, 0.6);
            font-family: 'Cairo', sans-serif;
            text-align: center;
            margin-top: 200px;
        }

        /* Centering the title */
        .form-container .title {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin-bottom: 30px;
            text-align: center; /* يجعل العنوان في المنتصف */
        }

        .form-group {
            display: flex;
            flex-direction: row-reverse; /* النص على يسار الحقل */
            align-items: center; /* محاذاة رأسية */
            justify-content: space-between; /* توزيع المسافة بين النصوص والحقول */
            margin-bottom: 15px;
            text-align: right; /* محاذاة النص */
        }

        .form-group label {
            font-weight: bold;
            color: #555;
            font-size: 14px;
            margin-left: 10px; /* مسافة بين النص والحقل */
            white-space: nowrap; /* منع التفاف النص */
        }

        .form-group input {
            flex: 1; /* يأخذ الحيز المتبقي */
            height: 40px;
            padding: 5px 10px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            background-color: #fdfdfd;
            text-align: left; /* محاذاة النص داخل الحقل لليسار */
            width: 100%; /* توحيد عرض جميع الحقول */
        }

        .form-group input:focus {
            border-color: #ff5722;
            box-shadow: 0 0 6px rgba(255, 87, 34, 0.6);
            background-color: #fffaf0;
        }

        .submit-btn {
            display: inline-block;
            background: linear-gradient(145deg, #4caf50, #388e3c);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 25px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s, box-shadow 0.3s, transform 0.2s ease-in-out;
            width: 150px;
            margin-top: 20px;
        }

        .submit-btn:hover {
            background: linear-gradient(145deg, #66bb6a, #43a047);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            transform: translateY(-3px);
        }
       
    </style>
    <title>Login</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <div class="title">
                <asp:Label ID="Label1" runat="server" Text="تسجيل الدخول إلى لوحة الإدارة"></asp:Label>
            </div>
            <div class="form-group">
                <label for="textemail">:البريد الإلكتروني</label>
                <asp:TextBox ID="textemail" runat="server" CssClass="auto-style6" TextMode="Email"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="textpass">:كلمة المرور</label>
                <asp:TextBox ID="textpass" runat="server" CssClass="auto-style6" TextMode="Password"></asp:TextBox>
            </div>
            <asp:Button ID="Button1" runat="server" CssClass="submit-btn" Text="تسجيل دخول" OnClick="Button1_Click" />
        </div>
    </form>
</body>
</html>
