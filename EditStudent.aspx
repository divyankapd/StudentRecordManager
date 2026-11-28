
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditStudent.aspx.cs" Inherits="Student.EditStudent" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Edit Student Details</title>

    <style>
        body {
            font-family: Arial;
            background-color: #fdf2f8;
        }

        .container {
            width: 650px;
            margin: auto;
            background-color: white;
            padding: 30px;
            border: 2px solid pink;
        }

        h2 {
            text-align: center;
            color: #9d174d;
            text-decoration: underline;
        }

        label {
            display: block;
            margin-bottom: 5px;
            color: #831843;
        }

        input[type="text"] {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
        }

        .btn {
            background-color: #be185d;
            color: white;
            padding: 10px;
            border: none;
            width: 100%;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h2>EDIT STUDENT DETAILS</h2>

            <asp:Label ID="lblSearch" runat="server" Text="Enter Roll Number:" />
            <asp:TextBox ID="txtSearchRollNo" runat="server" />

            <br /><br />

            <asp:Button ID="btnSearch" runat="server"
                Text="Search Student"
                CssClass="btn"
                OnClick="btnSearch_Click" />

            <br /><br />

            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />

            <br /><br />

            <asp:Label Text="Full Name:" runat="server" />
            <asp:TextBox ID="txtFullName" runat="server" />

            <br /><br />

            <asp:Label Text="Email:" runat="server" />
            <asp:TextBox ID="txtEmail" runat="server" />

            <br /><br />

            <asp:Label Text="Branch:" runat="server" />
            <asp:TextBox ID="txtBranch" runat="server" />

            <br /><br />

            <asp:Label Text="Semester:" runat="server" />
            <asp:TextBox ID="txtSemester" runat="server" />

            <br /><br />

            <asp:Label Text="CGPA:" runat="server" />
            <asp:TextBox ID="txtCgpa" runat="server" />

            <br /><br />

            <asp:Label Text="Gender:" runat="server" />
            <asp:TextBox ID="txtGender" runat="server" />

            <br /><br />

            <asp:Label Text="Fee Paid (true/false):" runat="server" />
            <asp:TextBox ID="txtFeePaid" runat="server" />

            <br /><br />

            <asp:Button ID="btnUpdate" runat="server"
                Text="Update Student"
                CssClass="btn"
                OnClick="btnUpdate_Click" />

        </div>

    </form>
</body>
</html>
