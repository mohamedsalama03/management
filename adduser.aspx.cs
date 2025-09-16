using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class adduser : System.Web.UI.Page
{
    private string connectionString = "server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi";
    SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string checkSql = "SELECT COUNT(*) FROM users WHERE user_id = @id";
        SqlCommand checkCmd = new SqlCommand(checkSql, con);
        checkCmd.Parameters.AddWithValue("@id", textid.Text);

        con.Open();
        int count = (int)checkCmd.ExecuteScalar(); 
        con.Close();

        if (count > 0)
        {
            Label1.Text = "المعرّف موجود مسبقًا، الرجاء اختيار معرف آخر.";
        }
        else
        {
            
            string insertSql = "INSERT INTO users (user_id, user_name, phone, type, birth_date, address, email, password) " +
                               "VALUES (@id, @name, @ph, @ty, @birth, @add, @e, @pass)";
            SqlCommand insertCmd = new SqlCommand(insertSql, con);
            insertCmd.Parameters.AddWithValue("@id", textid.Text);
            insertCmd.Parameters.AddWithValue("@name", textname.Text);
            insertCmd.Parameters.AddWithValue("@add", textadd.Text);
            insertCmd.Parameters.AddWithValue("@e", textemail.Text);
            insertCmd.Parameters.AddWithValue("@ph", textphone.Text);
            insertCmd.Parameters.AddWithValue("@birth", textbirth.Text);
            insertCmd.Parameters.AddWithValue("@pass", textemail0.Text);
            insertCmd.Parameters.AddWithValue("@ty", dropaq.SelectedValue);

            con.Open();
            insertCmd.ExecuteNonQuery();
            con.Close();

            Label1.Text = "تمت الإضافة بنجاح.";
            
                BindData();
            
        }
    }




    private void BindData(string filterColumn = null, string filterValue = null)
    {
        string query = "SELECT user_id, user_name, phone, type, birth_date, address, email, password FROM users";

        if (!string.IsNullOrEmpty(filterColumn) && !string.IsNullOrEmpty(filterValue))
        {
            query += " WHERE " + filterColumn + " LIKE @filterValue";

        }

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(filterValue))
                {
                    cmd.Parameters.AddWithValue("@filterValue", "%" + filterValue + "%");
                }

                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        BindData();
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "SelectRow")
        {
            int orderId = Convert.ToInt32(e.CommandArgument);
            Session["order_id"] = orderId;
            Response.Redirect("master.aspx");
        }
    }


    protected void buttonshow_Click(object sender, EventArgs e)
    {
        string query = "SELECT user_id, user_name, phone, type, birth_date, address, email, password FROM users";

        con.Open();

        SqlDataAdapter sda = new SqlDataAdapter(query, con);

        DataTable dt = new DataTable();

        sda.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();
        con.Close();

    }
}