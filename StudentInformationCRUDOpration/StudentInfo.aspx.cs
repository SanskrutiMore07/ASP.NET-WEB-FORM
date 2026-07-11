using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace StudentInformationCRUDOpration
{
    public partial class StudentInfo : System.Web.UI.Page
    {

        string cs = ConfigurationManager.ConnectionStrings["dbCon"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter adapter;
        DataTable dt;

        public void DataLoad()
        {
            if(Page.IsPostBack)
            {
                dgvViewStudent.DataBind();
            }
        }
        public void ClearControls()
        {
            tbName.Text = "";
            tbEmail.Text = "";
            tbDOF.Text = DateTime.Today.Date.ToString();
            dblGender.SelectedValue = dblGender.Items[0].ToString();
            cbBoxAgree.Checked = false;
            lblMessage.Text = "";
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void dgvViewStudent_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblsid.Text = dgvViewStudent.SelectedRow.Cells[1].Text;
            tbName.Text = dgvViewStudent.SelectedRow.Cells[2].Text;
            tbEmail.Text = dgvViewStudent.SelectedRow.Cells[3].Text;
            dblGender.Text = dgvViewStudent.SelectedRow.Cells[4].Text;
            tbDOF.Text = dgvViewStudent.SelectedRow.Cells[5].Text;
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if(tbName.Text!=""&& tbEmail.Text!=""&& cbBoxAgree.Checked)
            {
                using(con=new SqlConnection(cs))
                {
                    con.Open();
                    cmd = new SqlCommand("Insert into Students (Name,Email,Gender,BirthDate ) Values(@name,@email,@gender,@DB)", con);

                    cmd.Parameters.AddWithValue("@name", tbName.Text);
                    cmd.Parameters.AddWithValue("@email", tbEmail.Text);
                    cmd.Parameters.AddWithValue("@gender", dblGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@DB", tbDOF.Text);
                    cmd.ExecuteNonQuery();
                    con.Close();
                    DataLoad();
                    ClearControls();
                }

            }
            else
            {
                lblMessage.Text = "Fill All Information";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {

            if (tbName.Text != "" && tbEmail.Text != "" && cbBoxAgree.Checked)
            {
                using (con = new SqlConnection(cs))
                {
                    con.Open();
                    cmd = new SqlCommand(" Update Students set Name =@name ,Email = @email,Gender = @gender,BirthDate = @DB where StudentID = @studentid",con);

                    cmd.Parameters.AddWithValue("@name", tbName.Text);
                    cmd.Parameters.AddWithValue("@email", tbEmail.Text);
                    cmd.Parameters.AddWithValue("@gender", dblGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@DB", tbDOF.Text);
                    cmd.Parameters.AddWithValue("@studentid", lblsid.Text);
                    cmd.ExecuteNonQuery();
                    con.Close();
                    DataLoad();
                    ClearControls();
                }

            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearControls();
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            using(con = new SqlConnection(cs))
            {
                con.Open();
                cmd = new SqlCommand("Delete from Students where StudentID = @studentid", con);
                cmd.Parameters.AddWithValue("@studentid", lblsid.Text);
                cmd.ExecuteNonQuery();
                con.Close();
                DataLoad();
                ClearControls();
            }
        }
    }
}