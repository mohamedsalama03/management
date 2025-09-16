<%@ Page Title="" Language="C#" MasterPageFile="~/main.master" AutoEventWireup="true" CodeFile="aboutus.aspx.cs" Inherits="aboutus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* Main container */
        .auto-style2 {
            width: 80%;
            margin: 50px auto;
            padding: 30px;
            background: linear-gradient(145deg, #ffffff, #f2f2f2);
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            font-family: 'Cairo', sans-serif;
            direction: rtl;
            text-align: center;
            position: relative; /* لتحديد النص فوق الصورة */
        }

        /* Image Styling */
        .auto-style7 {
            position: relative;
        }

        .auto-style7 img {
            width: 100%;
            height: auto;
            border-radius: 12px;
            opacity: 0.7; /* شفافية الصورة */
            transition: opacity 0.3s ease-in-out, transform 0.3s ease-in-out;
        }

        .auto-style7 img:hover {
            opacity: 1; /* إزالة الشفافية عند التمرير */
            transform: scale(1.05);
        }

        /* Text Styling - Overlay */
        .auto-style-text {
            position: absolute;
            top: 50%; /* منتصف الصورة من الأعلى */
            left: 50%; /* منتصف الصورة من اليسار */
            transform: translate(-50%, -50%); /* تحريك النص ليكون في المنتصف تماماً */
            color: white;
            text-align: center;
            background: rgba(0, 0, 0, 0.6); /* خلفية شفافة سوداء */
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
            width: 70%; /* تحديد عرض النص */
        }

        .auto-style-text h1 {
            font-size: 28px;
            margin: 0;
            font-weight: bold;
        }

        .auto-style-text p {
            font-size: 18px;
            margin-top: 10px;
        }

        /* Contact Information Section */
        .info-section {
            margin: 50px auto;
            padding: 30px;
            background-color: #f9f9f9;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            font-size: 18px;
            color: #333;
            text-align: right;
        }

        .info-section h2 {
            font-size: 24px;
            color: #3399FF;
            margin-bottom: 20px;
            text-align: center;
        }

        .info-section ul {
            list-style-type: none;
            padding: 0;
        }

        .info-section ul li {
            margin: 10px 0;
        }

        /* Responsive Adjustments */
        @media screen and (max-width: 768px) {
            .auto-style2 {
                width: 95%;
            }

            .auto-style-text h1 {
                font-size: 24px;
            }

            .auto-style-text p {
                font-size: 16px;
            }

            .info-section {
                width: 90%;
                padding: 20px;
            }

            .info-section h3 {
                font-size: 20px;
            }

            .info-section ul li {
                font-size: 16px;
            }
        }

    .auto-style8 {
        font-size: xx-large;
        color: #3399FF;
    }
    .auto-style9 {
        font-size: x-large;
    }

     /* ... (الكود الحالي موجود هنا) ... */

        /* زر توظيف في الأسفل */
        .apply-button {
            display: block;
            width: 200px;
            height: 50px;
            margin: 30px auto;
            background-color: #3399FF;
            color: white;
            font-size: 20px;
            font-weight: bold;
            text-align: center;
            line-height: 50px;
            border-radius: 25px;
            border: none;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            transition: background-color 0.3s, transform 0.3s ease;
            text-decoration:none;
        }

        .apply-button:hover {
            background-color: #0066cc;
            transform: translateY(-5px);
        }

        .apply-button:active {
            background-color: #005bb5;
            transform: translateY(2px);
        }

        .apply-link {
    text-decoration: none; /* إزالة الخط السفلي */
    display: inline-block; /* ضمان أن يتم عرض العنصر ككتلة */
}

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style2">
        <!-- Title Section -->
        <tr>
            <td class="auto-style3" colspan="2">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4" colspan="2">
                <strong><span class="auto-style8">من نحن</span><br />
                </strong><span class="auto-style9">في البعد التقني</span><span class="auto-style5"><span class="auto-style9">، نحن أكثر من مجرد شركة تقنية معلومات؛</span><br class="auto-style9" />
                <span class="auto-style9">&nbsp;نحن شركاء نجاح لعملائنا. تأسست شركتنا على رؤية واضحة:</span><br class="auto-style9" />
                <span class="auto-style9">&nbsp;تسخير أحدث الابتكارات التقنية لتقديم حلول متكاملة تلبي احتياجات الأعمال وتعزز من قدرتها على التنافس في عصر التحول الرقمي</span></span>
                <br />
                <br />
            </td>
        </tr>

        <!-- Image Section -->
        <tr>
            <td class="auto-style7" colspan="2"><img src="NewFolder1/IMG_6813.JPG" /></td>
        </tr>

        <!-- Add Contact Information Section -->
        <tr>
            <td colspan="2" class="auto-style9">
                <div class="info-section">
                    <h2>🔹 مجالات العمل لدينا تشمل:</h2>
                    <ul class="auto-style9">
                        <li>• تطوير البرمجيات</li>
                        <li>• إدارة الأنظمة والشبكات</li>
                        <li>• تحليل البيانات والذكاء الاصطناعي</li>
                        <li>• تصميم واجهات وتجربة المستخدم (UI/UX)</li>
                        <li>• الأمن السيبراني</li>
                    </ul>
                    <h2>🔹 لماذا تنضم إلينا؟</h2>
                    <ul class="auto-style9">
                        <li>• بيئة عمل محفزة للإبداع والتطور</li>
                        <li>• فرص تدريب مستمرة على أحدث التقنيات</li>
                        <li>• مشاريع متنوعة تسهم في بناء مستقبلك المهني</li>
                        <li>• فريق عمل متعاون يقدّر الابتكار</li>
                    </ul>
                    
                   
                
               <a href="staff.aspx" class="apply-link">
    <button class="apply-button">انضم الآن</button>
</a>
            
                </div>
           
        </tr>
    </table>
</asp:Content>
