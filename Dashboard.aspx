<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CarRentalWeb.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - Car Rental System</title>
    <link href="/Styles/Navbar.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!-- 🔹 Fixed Navbar -->
        <div class="navbar">
            <div class="nav-logo">Car Rental System</div>

            <div class="nav-right">
                <div class="nav-links">
                    <a href="Dashboard.aspx" class="active">Dashboard</a>
                    <a href="Cars.aspx">Manage Cars</a>
                    <a href="Customers.aspx">Customers</a>
                    <a href="Rentals.aspx">Rentals</a>
                </div>

                <asp:LinkButton ID="btnLogout" runat="server" CssClass="logout-btn" OnClick="btnLogout_Click">
                    Logout
                </asp:LinkButton>
            </div>
        </div>

        <div class="dashboard-content">
            <h2>Welcome, <asp:Label ID="lblUser" runat="server"></asp:Label> 👋</h2>
            <p>Use the navigation bar above to manage cars, customers, and rental records.</p>

            <!-- Optional Dashboard Cards -->
            <div class="dashboard-cards">
                <div class="card">
                    <h3>Total Cars</h3>
                    <p>25</p>
                </div>
                <div class="card">
                    <h3>Customers</h3>
                    <p>142</p>
                </div>
                <div class="card">
                    <h3>Active Rentals</h3>
                    <p>18</p>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
