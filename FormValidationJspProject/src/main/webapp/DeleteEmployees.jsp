<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Employee</title>

<style>

body {
    font-family: Arial;
    background: #f2f2f2;
}

.container {
    width: 400px;
    margin: auto;
    background: white;
    padding: 20px;
    margin-top: 50px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

select, button {
    width: 100%;
    padding: 10px;
    margin-top: 15px;
}

button {
    background: #dc3545;
    color: white;
    border: none;
    cursor: pointer;
}

button:hover {
    background: #c82333;
}

.success {
    color: green;
    text-align: center;
    margin-top: 20px;
}

.error {
    color: red;
    text-align: center;
    margin-top: 20px;
}

</style>
</head>

<body>

<div class="container">

<h2>Delete Employee</h2>

<form method="post">

<select name="id" required>

<option value="">-- Select Employee ID --</option>

<%
try
{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/myschema",
        "root",
        "1Jesuschrist@nazareth"
    );

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(
        "SELECT id FROM employeedata"
    );

    while(rs.next())
    {
%>

<option value="<%=rs.getInt("id")%>">
    Employee ID - <%=rs.getInt("id")%>
</option>

<%
    }

    con.close();
}
catch(Exception e)
{
    out.println(e);
}
%>

</select>

<button type="submit">
    Delete Employee
</button>

</form>

<%

String empId = request.getParameter("id");

if(empId != null)
{
    try
    {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/myschema",
            "root",
            "1Jesuschrist@nazareth"
        );

        PreparedStatement ps =
        con.prepareStatement(
            "DELETE FROM employeedata WHERE id=?"
        );

        ps.setInt(1, Integer.parseInt(empId));

        int rows = ps.executeUpdate();

        if(rows > 0)
        {
%>

<script>
    alert("Employee deleted successfully!");
    window.location.href="index.jsp";
</script>

<%
        }
        else
        {
%>

<p class="error">
    Delete failed!
</p>

<%
        }

        con.close();
    }
    catch(Exception e)
    {
        out.println(e);
    }
}
%>

</div>

</body>
</html>