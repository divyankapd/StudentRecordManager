
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddStudent.aspx.cs" Inherits="Student.AddStudent" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Student</title>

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

        .field {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #831843;
        }

        input, select {
            width: 100%;
            padding: 10px;
            box-sizing: border-box;
            border: 1px solid #e9a9ca;
            border-radius: 5px;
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
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h2>ADD NEW STUDENT</h2>

            <div class="field">
                <label>Roll Number</label>
                <asp:TextBox ID="txtRollNo" runat="server"></asp:TextBox>
            </div>

            <div class="field">
                <label>Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server"></asp:TextBox>
            </div>

            <div class="field">
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            </div>

            <div class="field">
                <label>Branch</label>
                <asp:TextBox ID="txtBranch" runat="server"></asp:TextBox>
            </div>

            <div class="field">
                <label>Semester</label>
                <asp:DropDownList ID="ddlSemester" runat="server">
                    <asp:ListItem Value="">Select Semester</asp:ListItem>
                    <asp:ListItem>1</asp:ListItem>
                    <asp:ListItem>2</asp:ListItem>
                    <asp:ListItem>3</asp:ListItem>
                    <asp:ListItem>4</asp:ListItem>
                    <asp:ListItem>5</asp:ListItem>
                    <asp:ListItem>6</asp:ListItem>
                    <asp:ListItem>7</asp:ListItem>
                    <asp:ListItem>8</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="field">
                <label>CGPA</label>
                <asp:TextBox ID="txtCgpa" runat="server"></asp:TextBox>
            </div>

            <div class="field">
                <label>Gender</label>
                <asp:DropDownList ID="ddlGender" runat="server">
                    <asp:ListItem Value="">Select Gender</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Other</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="field">
                <label>Fee Paid</label>
                <asp:DropDownList ID="ddlFeePaid" runat="server">
                    <asp:ListItem Value="1">Yes</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="field">
                <label>Admission Date</label>
                <asp:TextBox ID="txtAdmissionDate"
                    runat="server" TextMode="Date">
                </asp:TextBox>
            </div>

            <asp:Button ID="btnSave" runat="server"
                Text="ADD STUDENT"
                CssClass="btn"
                OnClick="btnSave_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

        </div>

    </form>
</body>
</html>
