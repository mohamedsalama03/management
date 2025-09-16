using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class loginadminuser : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string sql = "select * from users where email=@em and password=@pass ";
        SqlCommand cmd = new SqlCommand(sql, con);

        cmd.Parameters.AddWithValue("@em", textemail.Text);
        cmd.Parameters.AddWithValue("@pass", textpass.Text);
        SqlDataReader read;
        con.Open();
        read = cmd.ExecuteReader();
        if (read.HasRows)
        {

            string type = "";
            while (read.Read())
                type = read["type"].ToString();
            con.Close();
            if (type == "1")
                Response.Redirect("~/ADMINaspx.aspx");
            if (type == "2")
                Response.Redirect("~/showorders.aspx");
            con.Close();

        }
        else
        {
            Label1.Text = "البيانات غير صحيحة";
            con.Close();
        }
    }
}
