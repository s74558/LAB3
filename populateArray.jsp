<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Salesman's Sale</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #f8f9fa, #e0f7fa);
            text-align: center;
            padding: 30px;
        }

        h2 {
            color: #333;
        }

        table {
            margin: auto;
            border-collapse: collapse;
            width: 60%;
            background-color: white;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background-color: #007BFF;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #d1ecf1;
            transition: 0.3s;
        }
    </style>
</head>

<body>

<h2>Table 3.1: Salesman's Sale</h2>

<%
    String[] salesman = {"Salesman 1", "Salesman 2", "Salesman 3"};
    
    int[][] sales = {
        {2500, 2100, 2200},
        {2000, 1900, 2400},
        {1800, 2200, 2450}
    };
%>

<table>
    <tr>
        <th>Salesman</th>
        <th>Jan</th>
        <th>Feb</th>
        <th>Mar</th>
    </tr>

<%
    for(int i = 0; i < salesman.length; i++) {
%>
    <tr>
        <td><%= salesman[i] %></td>
        <td><%= sales[i][0] %></td>
        <td><%= sales[i][1] %></td>
        <td><%= sales[i][2] %></td>
    </tr>
<%
    }
%>

</table>

</body>
</html>