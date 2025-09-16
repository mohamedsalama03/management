using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class view : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            string file_name = (string)Session["file_name"];

            if (!string.IsNullOrEmpty(file_name))
            {
                string pdfFilePath = Server.MapPath(file_name);

                if (System.IO.File.Exists(pdfFilePath))
                {
                    Response.ClearContent();
                    Response.ContentType = "application/pdf";
                    Response.TransmitFile(pdfFilePath);
                    Response.Flush();
                    Response.End();
                }
                else
                {
                    Response.Write("<script>alert('عذرًا، الملف المطلوب غير موجود.');</script>");
                }
            }
            else
            {
                Response.Write("<script>alert('عذرًا، لم يتم تحديد الملف.');</script>");
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('حدث خطأ: " + ex.Message + "');</script>");
        }

    }

}