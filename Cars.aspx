<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cars.aspx.cs" Inherits="CarRentalWeb.Cars" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Cars - Car Rental System</title>
    <link href="/Styles/Navbar.css" rel="stylesheet" />
    <link href="/Styles/Cars.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">

    <!-- 🔹 Navbar -->
    <div class="navbar">
        <div class="nav-logo">Car Rental System</div>
        <div class="nav-links">
            <a href="Dashboard.aspx">Dashboard</a>
            <a href="Cars.aspx" class="active">Manage Cars</a>
            <a href="Customers.aspx">Customers</a>
            <a href="Rentals.aspx">Rentals</a>
            <asp:LinkButton ID="btnLogout" runat="server" CssClass="logout-btn" OnClick="btnLogout_Click">Logout</asp:LinkButton>
        </div>
    </div>

    <!-- 🔹 Main Content -->
    <div class="cars-container">
        <h2>Manage Cars</h2>

        <div class="form-section">
            <h3>Add New Car</h3>

            <div class="form-group">
                <label>Model:</label>
                <asp:TextBox ID="txtModel" runat="server" CssClass="input-field" />
            </div>

            <div class="form-group">
                <label>Car Type:</label>
                <asp:TextBox ID="txtType" runat="server" CssClass="input-field" />
            </div>

            <div class="form-group">
                <label>Daily Rate (THB):</label>
                <asp:TextBox ID="txtRate" runat="server" CssClass="input-field" />
            </div>

            <div class="form-group">
                <label>Branch:</label>
                <asp:DropDownList ID="ddlBranch" runat="server" CssClass="input-field"></asp:DropDownList>
            </div>

            <div class="form-group">
                <label>Status:</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="input-field">
                    <asp:ListItem>Available</asp:ListItem>
                    <asp:ListItem>Rented</asp:ListItem>
                    <asp:ListItem>Maintenance</asp:ListItem>
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnAddCar" runat="server" Text="Add Car" CssClass="btn" OnClick="btnAddCar_Click" />
        </div>

        <hr />

        <h3>Car List</h3>
        <asp:GridView ID="gvCars" runat="server" CssClass="table" AutoGenerateColumns="False" OnRowCommand="gvCars_RowCommand">
            <Columns>
                <asp:BoundField DataField="CarId" HeaderText="ID" />
                <asp:BoundField DataField="Model" HeaderText="Model" />
                <asp:BoundField DataField="CarType" HeaderText="Type" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:BoundField DataField="BranchName" HeaderText="Branch" />
                <asp:BoundField DataField="DailyRate" HeaderText="Rate (THB)" DataFormatString="{0:N2}" />
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteCar"
                            CommandArgument='<%# Eval("CarId") %>' CssClass="delete-btn" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

</form>
</body>
</html>
