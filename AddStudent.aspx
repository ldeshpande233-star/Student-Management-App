<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddStudent.aspx.cs" 
    Inherits="StudentApplication.AddStudent" MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container {
            background: #fff;
            padding: 30px;
            margin: 20px auto;
            max-width: 520px;
            border-radius: 15px;
            box-shadow: 4px 8px 25px rgba(0,0,0,0.15);
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
            font-size: 28px;
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #007bff;
            font-size: 16px;
        }

        .input-icon input,
        .input-icon select {
            padding-left: 35px;
        }

        .btn {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
            border-radius: 20px;
            font-weight: bold;
        }

        .success {
            color: green;
            text-align: center;
            font-weight: bold;
            margin-top: 15px;
        }

        .error {
            color: red;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <h2><i class="fas fa-user-graduate"></i> Add Student</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="success"></asp:Label>

        <!-- Department -->
        <div class="mb-3">
            <label for="ddlDepartment">Department:</label>
            <div class="input-icon">
                <i class="fas fa-building"></i>
                <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-select" AppendDataBoundItems="true"></asp:DropDownList>
            </div>
            <asp:RequiredFieldValidator ID="rfvDepartment" runat="server" ControlToValidate="ddlDepartment"
                InitialValue="" ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
        </div>

        <!-- Student Unique ID -->
        <div class="mb-3">
            <label for="txtStudentUniqueId">Student Unique ID:</label>
            <div class="input-icon">
                <i class="fas fa-id-card"></i>
                <asp:TextBox ID="txtStudentUniqueId" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <asp:RequiredFieldValidator ID="rfvStudentId" runat="server" ControlToValidate="txtStudentUniqueId"
                ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
        </div>

        <!-- Full Name -->
        <div class="mb-3">
            <label for="txtName">Full Name:</label>
            <div class="input-icon">
                <i class="fas fa-user"></i>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revName" runat="server" ControlToValidate="txtName"
                ValidationExpression="^[a-zA-Z\s]+$" ErrorMessage="* Only letters and spaces allowed" CssClass="error" Display="Dynamic" />
        </div>

        <!-- Gender -->
        <div class="mb-3">
            <label for="ddlGender">Gender:</label>
            <div class="input-icon">
                <i class="fas fa-venus-mars"></i>
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Select Gender" Value="" />
                    <asp:ListItem Text="Male" Value="Male" />
                    <asp:ListItem Text="Female" Value="Female" />
                    <asp:ListItem Text="Other" Value="Other" />
                </asp:DropDownList>
            </div>
            <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="ddlGender"
                InitialValue="" ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
        </div>

        <!-- DOB -->
        <div class="mb-3">
            <label for="txtDOB">Date of Birth:</label>
            <div class="input-icon">
                <i class="fas fa-calendar-alt"></i>
                <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </div>
            <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ControlToValidate="txtDOB"
                ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
        </div>

        <!-- Email -->
        <div class="mb-3">
            <label for="txtEmail">Email:</label>
            <div class="input-icon">
                <i class="fas fa-envelope"></i>
                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control"></asp:TextBox>
            </div>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
                ErrorMessage="* Invalid Email" CssClass="error" Display="Dynamic" />
        </div>

        <!-- Phone -->
        <div class="mb-3">
            <label for="txtPhone">Phone:</label>
            <div class="d-flex gap-2">
                <asp:DropDownList ID="ddlCountryCode" runat="server" CssClass="form-select flex-shrink-1">
                    <asp:ListItem Value="+91">IND +91</asp:ListItem>
                    <asp:ListItem Value="+1">US +1</asp:ListItem>
                    <asp:ListItem Value="+44">UK +44</asp:ListItem>
                    <asp:ListItem Value="+61">AU +61</asp:ListItem>
                </asp:DropDownList>
                <asp:TextBox ID="txtPhone" runat="server" MaxLength="10" CssClass="form-control flex-grow-1"></asp:TextBox>
            </div>
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                ErrorMessage="* Required" CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                ValidationExpression="^[0-9]{6,15}$" ErrorMessage="* Invalid Phone" CssClass="error" Display="Dynamic" />
        </div>

        <!-- Submit -->
        <asp:Button ID="btnAddStudent" runat="server" Text="Add Student" CssClass="btn btn-primary" OnClick="btnAddStudent_Click" />
    </div>
</asp:Content>
