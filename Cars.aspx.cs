using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CarRentalWeb
{
    public partial class Cars : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CarRentalDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBranches();
                LoadCars();
            }
        }

        private void LoadBranches()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT BranchId, BranchName FROM Branch";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlBranch.DataSource = dt;
                ddlBranch.DataTextField = "BranchName";
                ddlBranch.DataValueField = "BranchId";
                ddlBranch.DataBind();
            }
        }

        private void LoadCars()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT c.CarId, c.Model, c.CarType, c.Status, c.DailyRate, b.BranchName
                                 FROM Cars c
                                 INNER JOIN Branch b ON c.BranchId = b.BranchId
                                 ORDER BY c.CarId DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCars.DataSource = dt;
                gvCars.DataBind();
            }
        }

        protected void btnAddCar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtModel.Text))
            {
                Response.Write("<script>alert('Please enter car model.');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Cars (Model, CarType, Status, BranchId, DailyRate)
                                 VALUES (@Model, @CarType, @Status, @BranchId, @Rate)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Model", txtModel.Text);
                cmd.Parameters.AddWithValue("@CarType", txtType.Text);
                cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                cmd.Parameters.AddWithValue("@BranchId", ddlBranch.SelectedValue);
                cmd.Parameters.AddWithValue("@Rate", txtRate.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            txtModel.Text = "";
            txtType.Text = "";
            txtRate.Text = "";
            LoadCars();
        }

        protected void gvCars_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteCar")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                DeleteCar(id);
                LoadCars();
            }
        }

        private void DeleteCar(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Cars WHERE CarId = @id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
    }
}
