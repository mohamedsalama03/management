using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class showusers : System.Web.UI.Page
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
    protected void Chk_CheckedChanged(object sender, EventArgs e)
    {
        int rowind = ((GridViewRow)(sender as Control).NamingContainer).RowIndex;

        TextBox1.Text = GridView1.Rows[rowind].Cells[2].Text;//name
        TextBox2.Text = GridView1.Rows[rowind].Cells[3].Text;//add
        TextBox3.Text = GridView1.Rows[rowind].Cells[4].Text;//email
        TextBox4.Text = GridView1.Rows[rowind].Cells[5].Text;//phone
        TextBox5.Text = GridView1.Rows[rowind].Cells[6].Text;//job
        TextBox6.Text = GridView1.Rows[rowind].Cells[7].Text; //pass
       
        TextBox9.Text = GridView1.Rows[rowind].Cells[1].Text;

    }
    protected void buttonsearch_Click(object sender, EventArgs e)
    {
        string searchValue = search.Text.Trim();
        BindData("user_name", searchValue);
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