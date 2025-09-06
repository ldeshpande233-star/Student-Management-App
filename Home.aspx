<%@ Page Title="Home - Student Application" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="StudentApplication.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .header {
            background: #007bff;
            color: white;
            text-align: center;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
        }

        .header img {
            width: 60px;
            height: 60px;
            vertical-align: middle;
            margin-right: 15px;
        }

        .header h1 {
            display: inline-block;
            font-size: 28px;
            margin: 0;
            vertical-align: middle;
        }

        .content {
            max-width: 800px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .content h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .content p {
            font-size: 18px;
            color: #555;
            line-height: 1.6;
        }

        .btn-container {
            margin-top: 30px;
        }

        .btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            border-radius: 25px;
            cursor: pointer;
            margin: 10px;
            transition: background 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .logout-btn {
            background-color: #dc3545;
        }

        .logout-btn:hover {
            background-color: #a71d2a;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Logo -->
    <div class="header">
        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135755.png" alt="Logo" />
        <h1>Student Management System</h1>
    </div>

    <!-- Main Content -->
    <div class="content">
        <h2>Welcome, <asp:Label ID="lblUser" runat="server" Text=""></asp:Label>!</h2>
        <p>
            You are successfully logged in.  
            Use the options below to manage student details, departments, and other modules.
        </p>

        <div class="btn-container">
            <a href="Students.aspx" class="btn">Manage Students</a>
            <a href="AddDepartment.aspx" class="btn">Manage Departments</a>
            <a href="AddStudent.aspx" class="btn">Add Students</a>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn logout-btn" OnClick="btnLogout_Click" />
        </div>
    </div>
</asp:Content>
