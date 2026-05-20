<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"
import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<style>

body {
    font-family: Arial;
    background: #f2f2f2;
}

.container {
    width: 90%;
    margin: auto;
    background: white;
    padding: 20px;
    margin-top: 40px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

h2 {
    text-align: center;
}

table {
    width:100%;
    border-collapse: collapse;
    margin-top:20px;
}

th {
    background:#28a745;
    color:white;
}

th, td {
    border:1px solid black;
    padding:10px;
    text-align:center;
}

button {
    background:#28a745;
    color:white;
    padding:10px;
    border:none;
    cursor:pointer;
    margin-top:20px;
}

button:hover {
    background:#218838;
}

</style>

</head>

<body>

<div class="container">

<h2>Employee List</h2>

<table>

<tr>
    <th>ID</th>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Phone Number</th>
    <th>Age</th>
    <th>Join Date</th>
</tr>

<%

try
{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/myschema",
        "root",
        "1Jesuschrist@nazareth"
    );

    Statement st =
    con.createStatement();

    ResultSet rs =
    st.executeQuery(
        "SELECT * FROM employeedata"
    );

    while(rs.next())
    {
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("firstName")%></td>
    <td><%=rs.getString("lastName")%></td>
    <td><%=rs.getString("phone")%></td>
    <td><%=rs.getInt("age")%></td>
    <td><%=rs.getTimestamp("joindate")%></td>
</tr>

<%
    }

    con.close();
}
catch(Exception e)
{
%>

<tr>
<td colspan="6">

<%=e%>

</td>
</tr>

<%
}
%>

</table>

<center>

<button onclick="history.back()">
    Go Back
</button>

</center>

</div>

</body>
</html>