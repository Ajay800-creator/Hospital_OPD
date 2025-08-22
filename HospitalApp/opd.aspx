<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="opd.aspx.cs" Inherits="HospitalApp.opd" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
         body {
            background-color: #e8f0fe;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-container {
            background-color: white;
            padding: 60px 40px;
            border-radius: 20px;
            box-shadow: 0 0 25px rgba(0, 0, 0, 0.8);
            width: 100%;
            max-width: 600px;
        }

        .form-label {
            font-size: 18px;
            font-weight: 500;
        }

        .form-control {
            font-size: 17px;
            padding: 12px;
/*            padding-right:100px;*/
        }

        .btn-login {
            padding: 10px;
            font-size: 16px;
            width: 100%;
            margin-top: 10px;
            margin-left:45px;
        }

        .error {
            color: red;
            font-size: 15px;
        }

        @media (max-width: 576px) {
            .login-container {
                padding: 35px 25px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
         <div class="login-container">
            <h2 class="text-center mb-4">Login</h2>

            <div class="mb-3">
                <label for="txtUsername" class="form-label">User Name</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
                    ErrorMessage="User Name is required" CssClass="error" Display="Dynamic" />
            </div>

            <div class="mb-3">
                <label for="txtPassword" class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                    ErrorMessage="Password is required" CssClass="error" Display="Dynamic" />
            </div>

             <asp:Button ID="Button1" runat="server" CssClass="btn-login" BackColor="#0066ff"
                 ForeColor="White" Width="50%" BorderStyle="Groove"  Text="Login" OnClick="Button1_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="error mt-3 d-block"></asp:Label>
        </div>
    </form>
</body>
</html>
    