using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class shownotapprovedshow : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection("server=DESKTOP-AI0ATI0\\SQLEXPRESS01;database=project;integrated security=sspi");

    protected void Page_Load(object sender, EventArgs e)
    {
        string query = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM not_approved_orders";

        con.Open();

        SqlDataAdapter sda = new SqlDataAdapter(query, con);

        DataTable dt = new DataTable();

        sda.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();
        con.Close();


    }
    void bind_data_gv()
    {
        if (!string.IsNullOrEmpty(search.Text))
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }

            con.Open();
            SqlCommand cmd = con.CreateCommand();
            cmd.CommandType = CommandType.Text;
            cmd.CommandText = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM not_approved_orders WHERE name LIKE @name";
            cmd.Parameters.AddWithValue("@name", "%" + search.Text.Trim() + "%");

            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();

            con.Close();
        }
        else
        {
            GridView1.DataSource = null;
            GridView1.DataBind();

        }
    }
    protected void buttonsearch_Click(object sender, EventArgs e)
    {
        bind_data_gv();
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        
    }

    protected void buttonshow_Click(object sender, EventArgs e)
    {
        string query = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM not_approved_orders";

        con.Open();

        SqlDataAdapter sda = new SqlDataAdapter(query, con);

        DataTable dt = new DataTable();

        sda.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();
        con.Close();

        if (!Page.IsPostBack)
        {
            string sql = "select * from not_approved_orders ";
            SqlDataAdapter da = new SqlDataAdapter(sql, con);
            DataTable tt = new DataTable();
            da.Fill(tt);
            DropDownListadd.DataSource = tt;
            DropDownListadd.DataTextField = "address";
            DropDownListadd.DataValueField = "order_number";
            DropDownListadd.DataBind();

            DropDownListjob.DataSource = tt;
            DropDownListjob.DataTextField = "job";
            DropDownListjob.DataValueField = "order_number";
            DropDownListjob.DataBind();
        }
    }
    void bind_data_gv2()
    {

        if (con.State == ConnectionState.Open)
        {
            con.Close();
        }

        con.Open();
        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM not_approved_orders WHERE address LIKE @add  ";
        cmd.Parameters.AddWithValue("@add", "%" + DropDownListadd.Text.Trim() + "%");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        GridView1.DataSource = dt;
        GridView1.DataBind();

        con.Close();

    }
    protected void buttonfilter_Click(object sender, EventArgs e)
    {
        bind_data_gv2();
    }
    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {

    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        bind_data_gv();
    }
    void bind_data_gv3()
    {

        if (con.State == ConnectionState.Open)
        {
            con.Close();
        }

        con.Open();
        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "SELECT order_number, name, address, email, phone, aq, language, job, cv FROM not_approved_orders WHERE job LIKE @jo  ";
        cmd.Parameters.AddWithValue("@jo", "%" + DropDownListjob.Text.Trim() + "%");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        GridView1.DataSource = dt;
        GridView1.DataBind();

        con.Close();

    }

    protected void buttonfilter_Clickjob(object sender, EventArgs e)
    {
        bind_data_gv3();
    }
}