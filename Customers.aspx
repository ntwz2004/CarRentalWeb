<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Customers.aspx.cs" Inherits="CarRentalWeb.Customers" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Customers - Car Rental System</title>
    <link href="/Styles/Navbar.css" rel="stylesheet" />
    <link href="/Styles/Customers.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!-- 🔹 Navbar -->
        <div class="navbar">
            <div class="nav-logo">Car Rental System</div>
            <div class="nav-links">
                <a href="Dashboard.aspx">Dashboard</a>
                <a href="Cars.aspx">Manage Cars</a>
                <a href="Customers.aspx" class="active">Customers</a>
                <a href="Rentals.aspx">Rentals</a>
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="logout-btn" OnClick="btnLogout_Click">Logout</asp:LinkButton>
            </div>
        </div>

        <!-- 🔹 Main Content -->
        <div class="customers-container">
            <h2>Manage Customers</h2>

            <div class="form-section">
                <h3>Add New Customer</h3>
                <div class="form-group">
                    <label for="txtName">Full Name:</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="input-field" />
                </div>

                <div class="form-group">
                    <label for="txtPhone">Phone Number:</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="input-field" />
                </div>

                <div class="form-group">
                    <label for="txtEmail">Email:</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" />
                </div>

                <div class="form-group">
                    <label for="txtAddress">Address:</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="input-field" />
                </div>

                <asp:Button ID="btnAddCustomer" runat="server" Text="Add Customer" CssClass="btn" OnClick="btnAddCustomer_Click" />
            </div>

            <hr />

            <!-- 🔹 Customers Table -->
            <h3>Customer List</h3>
            <asp:GridView ID="gvCustomers" runat="server" CssClass="table" AutoGenerateColumns="False" OnRowCommand="gvCustomers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="CustomerId" HeaderText="ID" />
                    <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Address" HeaderText="Address" />
                    <asp:BoundField DataField="CarModel" HeaderText="Car Borrowed" />
                    <asp:BoundField DataField="RentDate" HeaderText="Rent Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteCustomer" CommandArgument='<%# Eval("CustomerId") %>' CssClass="delete-btn" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

    </form>
</body>
</html>
