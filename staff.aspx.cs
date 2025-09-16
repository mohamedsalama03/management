using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class staff : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            con.Open();

            string pdf_file1 = System.IO.Path.GetFileName(FileUpload1.FileName);
            FileUpload1.SaveAs(Server.MapPath("~\\pdf\\") + pdf_file1);
            string pdf_path1 = "~\\pdf\\" + pdf_file1;

            string sql = "insert into employment (name, address, email, phone, birth_date, aq, language, job, cv, description) values (@name, @add, @e, @ph, @birth, @aq, @language, @job, @cv, @dec)";
            SqlCommand cmd = new SqlCommand(sql, con);

            cmd.Parameters.AddWithValue("@name", textname.Text);
            cmd.Parameters.AddWithValue("@add", textadd.Text);
            cmd.Parameters.AddWithValue("@e", textemail.Text);
            cmd.Parameters.AddWithValue("@ph", textphone.Text);
            cmd.Parameters.AddWithValue("@birth", textbirth.Text);
            cmd.Parameters.AddWithValue("@aq", dropaq.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@language", droplan.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@job", dropjob.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@cv", pdf_path1);
            cmd.Parameters.AddWithValue("@dec", TextBox6.Text);
            con.Close();
            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                Label1.Text = " تم الإرسال بنجاح سيتم تواصل معك عبر الايميل";
            }
            catch (Exception ex)
            {
                Label1.Text = "حدث خطأ: " + ex.Message;
            }
            finally
            {
                con.Close();
            }

        }
    }

    protected void textname_TextChanged(object sender, EventArgs e)
    {

    }
}