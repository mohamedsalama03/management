using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class showorders : System.Web.UI.Page
{
    private string connectionString = "server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
        }
    }

    private void BindData(string filterColumn = null, string filterValue = null)
    {
        string query = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM employment";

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

    protected void buttonshow_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");
        string query = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM employment";

        con.Open();

        SqlDataAdapter sda = new SqlDataAdapter(query, con);

        DataTable dt = new DataTable();

        sda.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();
        con.Close();
    }


    protected void buttonsearch_Click(object sender, EventArgs e)
    {
        string searchValue = search.Text.Trim();
        BindData("name", searchValue);
    }

    protected void buttonfilter_Click(object sender, EventArgs e)
    {
        string filterValue = DropDownListadd.SelectedItem.Text.Trim();
        BindData("address", filterValue);
    }

    protected void buttonfilter_ClickJOB(object sender, EventArgs e)
    {
        string filterValue = DropDownListjob.SelectedItem.Text.Trim();
        BindData("job", filterValue);
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        BindData();
    }

    protected void Download_click(object sender, EventArgs e)
    {
        string file = (sender as Button).CommandArgument;

        if (!string.IsNullOrEmpty(file))
        {
            Session["file_name"] = file;
            Response.Redirect("view.aspx");
        }
        else
        {
            Response.Write("<script>alert('عذرًا، لم يتم العثور على الملف.');</script>");
        }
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



    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void Chk_CheckedChanged(object sender, EventArgs e)
    {
        int rowind =((GridViewRow)(sender as Control).NamingContainer).RowIndex;

        TextBox1.Text = GridView1.Rows[rowind].Cells[2].Text;//name
        TextBox2.Text = GridView1.Rows[rowind].Cells[3].Text;//add
        TextBox3.Text = GridView1.Rows[rowind].Cells[4].Text;//email
        TextBox4.Text = GridView1.Rows[rowind].Cells[5].Text;//phone
        TextBox5.Text = GridView1.Rows[rowind].Cells[6].Text;//aq
        TextBox6.Text = GridView1.Rows[rowind].Cells[7].Text; //lan
        TextBox7.Text = GridView1.Rows[rowind].Cells[8].Text;//job
        TextBox8.Text = GridView1.Rows[rowind].Cells[9].Text;//cv
        TextBox9.Text = GridView1.Rows[rowind].Cells[1].Text;

    }

    protected void TextBox1_TextChanged(object sender, EventArgs e)
    {

    }

    protected void buttonapprove_Click(object sender, EventArgs e)
    {

        string sql = "insert into approved_orders (name, address, email, phone, aq, language, job, cv) values (@name, @add, @e, @ph, @aq, @language, @job, @cv)";
        string sql2 = "delete from employment where order_number =@id";
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {

                cmd.Parameters.AddWithValue("@name", TextBox1.Text);
                cmd.Parameters.AddWithValue("@add", TextBox2.Text);
                cmd.Parameters.AddWithValue("@e", TextBox3.Text);
                cmd.Parameters.AddWithValue("@ph", TextBox4.Text);
                cmd.Parameters.AddWithValue("@aq", TextBox5.Text);
                cmd.Parameters.AddWithValue("@language", TextBox6.Text);
                cmd.Parameters.AddWithValue("@job", TextBox7.Text);
                cmd.Parameters.AddWithValue("@cv", TextBox8.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(sql2, con))
            {

                cmd.Parameters.AddWithValue("@id", TextBox9.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                BindData();
            }
        }
    }
    protected void TextBox5_TextChanged(object sender, EventArgs e)
    {

    }

    protected void buttonnotapprove_Click(object sender, EventArgs e)
    {
        string sql = "insert into not_approved_orders (name, address, email, phone, aq, language, job, cv) values (@name, @add, @e, @ph, @aq, @language, @job, @cv)";
        string sql2 = "delete from employment where order_number =@id";
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {

                cmd.Parameters.AddWithValue("@name", TextBox1.Text);
                cmd.Parameters.AddWithValue("@add", TextBox2.Text);
                cmd.Parameters.AddWithValue("@e", TextBox3.Text);
                cmd.Parameters.AddWithValue("@ph", TextBox4.Text);
                cmd.Parameters.AddWithValue("@aq", TextBox5.Text);
                cmd.Parameters.AddWithValue("@language", TextBox6.Text);
                cmd.Parameters.AddWithValue("@job", TextBox7.Text);
                cmd.Parameters.AddWithValue("@cv", TextBox8.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(sql2, con))
            {

                cmd.Parameters.AddWithValue("@id", TextBox9.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                BindData();
            }
        }
    }


    
}
