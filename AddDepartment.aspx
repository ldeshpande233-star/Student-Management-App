<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddDepartment.aspx.cs"
    Inherits="StudentApplication.AddDepartment" MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-container {
            max-width: 850px;
            margin: 40px auto;
            padding: 25px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-label {
            font-weight: bold;
            color: #34495e;
        }

        .message {
            font-weight: bold;
            margin-bottom: 10px;
            text-align: center;
        }

        /* Grid styling with Bootstrap */
        .table thead th {
            background-color: #3498db;
            color: #fff;
            text-transform: uppercase;
        }

        .table tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .table tbody tr:hover {
            background-color: #f1f1f1;
        }

        .gridview a {
            color: #3498db;
            font-weight: bold;
            text-decoration: none;
        }

        .gridview a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-container">
        <h2>Department Management</h2>

        <asp:Label ID="lblMessage" runat="server" CssClass="message text-danger"></asp:Label>

        <div class="form-group">
            <label class="form-label" for="txtDepartmentName">Department Name:</label>
            <asp:TextBox ID="txtDepartmentName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <asp:Button ID="btnAdd" runat="server" Text="Add Department" CssClass="btn btn-primary mb-3" OnClick="btnAdd_Click" />

        <div class="table-responsive">
            <asp:GridView ID="gvDepartments" runat="server" AutoGenerateColumns="False" DataKeyNames="DepartmentId"
                OnRowEditing="gvDepartments_RowEditing"
                OnRowCancelingEdit="gvDepartments_RowCancelingEdit"
                OnRowUpdating="gvDepartments_RowUpdating"
                CssClass="table table-bordered table-hover gridview">
                <Columns>
                    <asp:BoundField DataField="DisplayId" HeaderText="S.No" ReadOnly="True" />
                    <asp:BoundField DataField="DepartmentName" HeaderText="Department Name" />
                    <asp:CommandField ShowEditButton="True" EditText="✏️ Edit" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
