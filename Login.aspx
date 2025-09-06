<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="StudentApplication.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        body {
            font-family: 'Times New Roman', Times, serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-container {
            max-width: 400px;
            width: 150%;
            background: #fff;
            padding: 30px;
            border-radius: 30px;
            box-shadow: 10px 0 15px rgba(0, 0, 0, 0.2);
            text-align: center;
            margin-left:0px;
            margin-right:150px;
        }

        h1 {
            margin-bottom: 25px;
            color: #333;
        }

        label {
            display: block;
            margin-top: 15px;
            font-size: 17px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"], input[type="password"] {
            width: 80%;
            padding: 12px;
            margin-top: 8px;
            border: 3px solid #ccc;
            border-radius: 30px;
            font-size: 16px;
            text-align: center;
        }

        .password-container {
            position: relative;
            width: 100%;
            margin: 0 auto;
            
        }

        .password-box {
            width: 100%;
            padding: 12px;
            border: 3px solid #ccc;
            border-radius: 30px;
            font-size: 16px;
            text-align: center;
        }

        .toggle-password {
            position: absolute;
            right: 50px;
            top: 50%;
            transform: translateY(-20%);
            cursor: pointer;
            font-size: 18px;
            color: #555;
        }

        .btn-container {
            margin-top: 20px;
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .btn {
            flex: 1;
            padding: 10px;
            background-color: #007bff;
            border: none;
            color: white;
            border-radius: 60px;
            cursor: pointer;
            font-size: 15px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .btn-cancel {
            background-color: #6c757d;
        }

        .btn-cancel:hover {
            background-color: #5a6268;
        }

        .change-pass {
            display: block;
            margin-top: 25px;
            color: #007bff;
            text-decoration: none;
        }

        .change-pass:hover {
            text-decoration: underline;
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 10px;
        }

        .captcha-container {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 15px;
        }

        .captcha-image {
            font-weight: bold;
            font-size: 22px;
            letter-spacing: 3px;
            background: #e0e0e0;
            padding: 5px 15px;
            border-radius: 8px;
            margin-right: 10px;
        }

        .refresh-btn {
            background: #28a745;
            color: white;
            border: none;
            border-radius: 50%;
            width: 35px;
            height: 35px;
            cursor: pointer;
            font-size: 18px;
        }

        .refresh-btn:hover {
            background: #218838;
        }
    </style>

    <script>
        function togglePassword() {
            var passwordField = document.getElementById("<%= txtPassword.ClientID %>");
            var toggleIcon = document.querySelector(".toggle-password");

            if (passwordField.type === "password") {
                passwordField.type = "text";
                toggleIcon.classList.remove("fa-eye");
                toggleIcon.classList.add("fa-eye-slash");
            } else {
                passwordField.type = "password";
                toggleIcon.classList.remove("fa-eye-slash");
                toggleIcon.classList.add("fa-eye");
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h1>Login</h1>
            <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>

            <label for="txtUsername">Username:</label>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server"
                ControlToValidate="txtUsername" ErrorMessage="* Required" ForeColor="Red" Display="Dynamic" />

            <label for="txtPassword">Password:</label>
            <div class="password-container">
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="password-box"></asp:TextBox>
                <i class="fa-solid fa-eye toggle-password" onclick="togglePassword()"></i>
            </div>
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                ControlToValidate="txtPassword" ErrorMessage="* Required" ForeColor="Red" Display="Dynamic" />

            <label for="txtCaptcha">Enter Captcha:</label>
            <div class="captcha-container">
                <asp:Label ID="imgCaptcha" runat="server" CssClass="captcha-image"></asp:Label>
                <asp:Button ID="btnRefreshCaptcha" runat="server" Text="↻" CssClass="refresh-btn" 
                    OnClick="btnRefreshCaptcha_Click" CausesValidation="False" />
            </div>
            <asp:TextBox ID="txtCaptcha" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCaptcha" runat="server"
                ControlToValidate="txtCaptcha" ErrorMessage="* Required"
                ForeColor="Red" Display="Dynamic" />

            <div class="btn-container">
                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-cancel" CausesValidation="False"
                    OnClientClick="this.form.reset(); return false;" />
            </div>

            <a href="ChangePassword.aspx" class="change-pass">Change Password</a>
        </div>
    </form>
</body>
</html>
