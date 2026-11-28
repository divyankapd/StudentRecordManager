<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Student._Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Record Portal</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 35px 15px;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #fff0f6, #fce0ef);
        }

        .main-box {
            width: 95%;
            max-width: 1100px;
            min-height: 850px;
            margin: 0 auto;
            padding: 55px 70px;
            background: white;
            border: 2px solid #efb6d2;
            border-radius: 30px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(150, 50, 100, 0.10);
        }

        h1 {
            color: #941747;
            font-size: 48px;
            white-space: nowrap;
            margin: 25px 0;
        }

        .line {
            width: 130px;
            height: 6px;
            background: #df4c9b;
            border-radius: 10px;
            margin: 25px auto 35px;
        }

        .subtitle {
            color: #987887;
            font-size: 22px;
            margin-bottom: 55px;
        }

        .menu {
            max-width: 750px;
            margin: auto;
        }

        .menu a {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 35px;
            margin: 22px 0;
            background: #fcf1f7;
            border: 2px solid #f2d5e6;
            border-radius: 20px;
            color: #941747;
            text-decoration: none;
            font-size: 23px;
            font-weight: bold;
            transition: 0.3s;
        }

        .menu a:hover {
            background: #941747;
            color: white;
            transform: translateY(-3px);
        }

        .arrow {
            color: #df4c9b;
            font-size: 28px;
        }

        .menu a:hover .arrow {
            color: white;
        }

        .footer {
            margin-top: 55px;
            color: #a04c76;
            font-size: 18px;
        }

        @media (max-width: 700px) {
            .main-box {
                width: 100%;
                padding: 35px 18px;
            }

            h1 {
                font-size: 32px;
                white-space: normal;
            }

            .menu a {
                font-size: 19px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="main-box">

            <h1>Student Record Portal</h1>

            <div class="line"></div>

            <p class="subtitle">
              Select an action below to manage student records.
            </p>

            <div class="menu">

                <asp:HyperLink runat="server"
                    NavigateUrl="AddStudent.aspx">
                    <span>Add Student</span>
                    <span class="arrow">→</span>
                </asp:HyperLink>

                <asp:HyperLink runat="server"
                    NavigateUrl="ViewStudents.aspx">
                    <span>View Students</span>
                    <span class="arrow">→</span>
                </asp:HyperLink>

                <asp:HyperLink runat="server"
                    NavigateUrl="EditStudent.aspx">
                    <span>Edit Student</span>
                    <span class="arrow">→</span>
                </asp:HyperLink>

                <asp:HyperLink runat="server"
                    NavigateUrl="DeleteStudent.aspx">
                    <span>Delete Student</span>
                    <span class="arrow">→</span>
                </asp:HyperLink>

            </div>

            <div class="footer">
                © 2026 Student Record Management System
            </div>

        </div>

    </form>
</body>
</html>