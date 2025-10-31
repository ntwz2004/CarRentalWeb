using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace CarRentalWeb
{
    public partial class Rental : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CarRentalDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRentals();
            }
        }

        private void LoadRentals()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // 👇 เปลี่ยน CustomerName -> c.Name และ CarName -> car.Model ให้ตรงกับ DB จริง
                string query = @"
                    SELECT 
                        r.RentalId,
                        c.FullName AS CustomerName,
                        car.Model AS CarName,
                        r.RentDate,
                        r.ReturnDate,
                        r.Status
                    FROM Rentals r
                    INNER JOIN Customers c ON r.CustomerId = c.CustomerId
                    INNER JOIN Cars car ON r.CarId = car.CarId
                    ORDER BY r.RentalId DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRentals.DataSource = dt;
                gvRentals.DataBind();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}
