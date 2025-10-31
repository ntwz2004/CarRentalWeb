<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Rentals.aspx.cs" Inherits="CarRentalWeb.Rental" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Rentals - Car Rental System</title>
    <link href="/Styles/Navbar.css" rel="stylesheet" />
    <link href="/Styles/Rental.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!-- 🔹 Navbar -->
        <div class="navbar">
            <div class="nav-logo">Car Rental System</div>
            <div class="nav-links">
                <a href="Dashboard.aspx">Dashboard</a>
                <a href="Cars.aspx">Manage Cars</a>
                <a href="Customers.aspx">Customers</a>
                <a href="Rental.aspx" class="active">Rentals</a>
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="logout-btn" OnClick="btnLogout_Click">Logout</asp:LinkButton>
            </div>
        </div>

        <!-- 🔹 Main Content -->
        <div class="rental-container">
            <h2>Rental Records</h2>
            <asp:GridView ID="gvRentals" runat="server" CssClass="grid" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="RentalId" HeaderText="Rental ID" />
                    <asp:BoundField DataField="CustomerName" HeaderText="Customer Name" />
                    <asp:BoundField DataField="CarName" HeaderText="Car" />
                    <asp:BoundField DataField="RentDate" HeaderText="Rent Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="ReturnDate" HeaderText="Return Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
