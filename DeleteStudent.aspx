
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteStudent.aspx.cs" Inherits="Student.DeleteStudent" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Delete Student</title>

    <style>
        body {
            font-family: Arial;
            background-color: #fdf2f8;
            margin: 0;
            padding: 30px;
        }

        .container {
            width: 650px;
            margin: auto;
            background-color: white;
            padding: 30px;
            border: 2px solid #e9a9ca;
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            color: #9d174d;
            text-decoration: underline;
        }

        label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
            color: #831843;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            box-sizing: border-box;
            border: 1px solid #e9a9ca;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .btn {
            background-color: #be185d;
            color: white;
            border: none;
            padding: 12px;
            width: 100%;
            cursor: pointer;
            border-radius: 5px;
            font-size: 16px;
        }

        .message {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h2>DELETE STUDENT</h2>

            <asp:Label ID="lblRollNo" runat="server"
                Text="Enter Roll Number:" />

            <asp:TextBox ID="txtRollNo" runat="server" />

            <asp:Button ID="btnDelete" runat="server"
                Text="DELETE STUDENT"
                CssClass="btn"
                OnClick="btnDelete_Click"
                OnClientClick="return confirm('Are you sure you want to delete this student?');" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message"
                ForeColor="Red" />

        </div>

    </form>
</body>
</html>
