<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ViewStudents.aspx.cs"
    Inherits="Student.ViewStudents" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Students - Student Record Portal</title>

    <style>
        body {
            margin: 0;
            padding: 35px 15px;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #fff0f6, #fce0ef);
        }

        .main-box {
            width: 95%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px;
            background: white;
            border: 2px solid #efb6d2;
            border-radius: 25px;
            box-shadow: 0 8px 30px rgba(150, 50, 100, 0.10);
        }

        h2 {
            text-align: center;
            color: #941747;
            font-size: 36px;
            margin-top: 10px;
            margin-bottom: 15px;
        }

        .heading-line {
            width: 130px;
            height: 6px;
            background: #df4c9b;
            border-radius: 10px;
            margin: 0 auto 35px;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        .student-grid {
            width: 100%;
            border-collapse: collapse;
            color: #66334d;
        }

        .student-grid th {
            background: #941747;
            color: white;
            padding: 14px 10px;
            text-align: center;
        }

        .student-grid td {
            padding: 12px 10px;
            text-align: center;
            border-bottom: 1px solid #f2d5e6;
        }

        .student-grid tr:nth-child(even) {
            background: #fcf1f7;
        }

        .student-grid tr:hover {
            background: #f8dfed;
        }

        .back-link {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 22px;
            background: #941747;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: bold;
        }

        .back-link:hover {
            background: #df4c9b;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="main-box">

            <h2>VIEW STUDENTS</h2>

            <div class="heading-line"></div>

            <div class="table-container">

                <asp:GridView ID="gvStudents" runat="server"
                    AutoGenerateColumns="true"
                    CssClass="student-grid"
                    GridLines="None"
                    CellPadding="8"
                    Width="100%">
                </asp:GridView>

            </div>

            <a href="Default.aspx" class="back-link">
                ← Back to Home
            </a>

        </div>

    </form>
</body>
</html>