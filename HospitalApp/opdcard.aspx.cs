using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace HospitalApp
{
    public partial class opdcard : System.Web.UI.Page
    {
        string cs = "Data Source=.;Initial Catalog=LoginPage;Integrated Security=True"; // 🔁 Replace YourDB with actual DB name

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        // ✅ Bind GridView
        private void BindGrid()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM opdcard", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // ✅ Add Button Click
        protected void Button1_Click(object sender, EventArgs e)
        {

            if (string.IsNullOrWhiteSpace(txtname.Text) ||
      string.IsNullOrWhiteSpace(txtage.Text) ||
      string.IsNullOrWhiteSpace(txtmobile.Text))
            {
                // Optional: You can show a message too using Label
                // lblMessage.Text = "All fields are required.";
                return;
            }

                using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO opdcard (PatientName, PatientAge, Patientmob) VALUES (@name, @age, @mob)", con);
                cmd.Parameters.AddWithValue("@name", txtname.Text);
                cmd.Parameters.AddWithValue("@age", txtage.Text);
                cmd.Parameters.AddWithValue("@mob", txtmobile.Text);
                    con.Open();
                cmd.ExecuteNonQuery();
   
                }

            ClearForm();
            BindGrid();
        }

        // ✅ GridView Edit Button Click
        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                int id = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM opdcard WHERE id = @id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        txtname.Text = reader["PatientName"].ToString();
                        txtage.Text = reader["PatientAge"].ToString();
                        txtmobile.Text = reader["Patientmob"].ToString();
                        HiddenField1.Value = reader["id"].ToString(); // Set ID to hidden field
                    }
                }
            }
        }

        // ✅ Update Button Click
        protected void Button2_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(HiddenField1.Value))
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE opdcard SET PatientName = @name, PatientAge = @age, Patientmob = @mob WHERE id = @id", con);
                    cmd.Parameters.AddWithValue("@name", txtname.Text);
                    cmd.Parameters.AddWithValue("@age", txtage.Text);
                    cmd.Parameters.AddWithValue("@mob", txtmobile.Text);
                    cmd.Parameters.AddWithValue("@id", HiddenField1.Value);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                ClearForm();
                BindGrid();
            }
        }

        // ✅ Clear Form
        private void ClearForm()
        {
            txtname.Text = "";
            txtage.Text = "";
            txtmobile.Text = "";
            HiddenField1.Value = "";
        }
    }
}