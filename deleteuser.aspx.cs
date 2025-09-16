using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class deleteuser : System.Web.UI.Page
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
        string sql = "delete from users where user_id = @id";
        SqlCommand cmd = new SqlCommand(sql, con);
        cmd.Parameters.AddWithValue("@id", textid.Text);

        con.Open();
        int rowsAffected = cmd.ExecuteNonQuery(); 
        con.Close();

        if (rowsAffected > 0)
        {
            Label1.Text = "تم الحذف بنجاح";
            BindData();
        }
        else
            Label1.Text = "المعرف ليس موجود";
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