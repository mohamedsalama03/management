using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class updateuser : System.Web.UI.Page
{
    private string connectionString = "server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi";
    SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            string sql = "select * from users ";
            SqlDataAdapter da = new SqlDataAdapter(sql, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dropid.DataSource = dt;
            dropid.DataTextField = "user_id";
            dropid.DataValueField = "user_id";
            dropid.DataBind();


                BindData();
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string sql = "select * from users where user_id =@id ";
        SqlCommand cmd = new SqlCommand(sql, con);
        cmd.Parameters.AddWithValue("@id", dropid.SelectedValue);

        SqlDataReader r;
        con.Open();
        r = cmd.ExecuteReader();
        if (r.HasRows)
        {
            while (r.Read())
            {
                textname.Text = r["user_name"].ToString();
                textphone.Text = r["phone"].ToString();
                textemail0.Text = r["password"].ToString();
                textemail.Text = r["email"].ToString();
                textadd.Text = r["address"].ToString();
                texttype.Text = r["type"].ToString();
            }
            con.Close();
            Label1.Text = " ";
        }
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        string sql = "update users set user_name=@name,phone=@ph,type=@ty,address=@add,email=@email,password=@pass where user_id=@id";
        SqlCommand cmd = new SqlCommand(sql, con);
        cmd.Parameters.AddWithValue("@id", dropid.Text);
        cmd.Parameters.AddWithValue("@name", textname.Text);
        cmd.Parameters.AddWithValue("@ph", textphone.Text);
        cmd.Parameters.AddWithValue("@add", textadd.Text);
        cmd.Parameters.AddWithValue("@ty", texttype.Text);
        cmd.Parameters.AddWithValue("@email", textemail.Text);
        cmd.Parameters.AddWithValue("@pass", textemail0.Text);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        Label1.Text = "تم تعديل بنجاح";


     
            BindData();
        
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