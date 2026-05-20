<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"
import="java.sql.*,java.text.*"
isELIgnored="false"%>

<%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/sql"
prefix="sql"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<style>

body {
    font-family: Arial;
    background: #f2f2f2;
}

.container {
    width: 500px;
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

select,
input[type=text],
input[type=number],
input[type=datetime-local] {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    margin-bottom: 15px;
}

button {
    background: #28a745;
    color: white;
    padding: 10px;
    border: none;
    width: 100%;
    cursor: pointer;
}

button:hover {
    background: #218838;
}

.field-group {
    margin-bottom: 15px;
    border: 1px solid #ddd;
    padding: 10px;
    border-radius: 5px;
}

.success {
    color: green;
    text-align: center;
    font-size: 20px;
}

</style>

<script>

function toggleInput(id)
{
    let checkbox = document.getElementById(id + "Check");
    let input = document.getElementById(id + "Input");

    input.disabled = !checkbox.checked;
}

</script>

</head>

<body>

<div class="container">

<h2>Update Employee</h2>

<form method="post">

<!-- Employee ID Dropdown -->

<label>Select Employee ID:</label>

<select name="myId" required>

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

<!-- First Name -->

<div class="field-group">

<input type="checkbox"
id="firstNameCheck"
name="myField"
value="firstName"
onclick="toggleInput('firstName')">

<label>First Name</label>

<input type="text"
id="firstNameInput"
name="firstNameInput"
disabled>

</div>

<!-- Last Name -->

<div class="field-group">

<input type="checkbox"
id="lastNameCheck"
name="myField"
value="lastName"
onclick="toggleInput('lastName')">

<label>Last Name</label>

<input type="text"
id="lastNameInput"
name="lastNameInput"
disabled>

</div>

<!-- Phone Number -->

<div class="field-group">

<input type="checkbox"
id="phone_numberCheck"
name="myField"
value="phone_number"
onclick="toggleInput('phone_number')">

<label>Phone Number</label>

<input type="text"
id="phone_numberInput"
name="phone_numberInput"
disabled>

</div>

<!-- Age -->

<div class="field-group">

<input type="checkbox"
id="ageCheck"
name="myField"
value="age"
onclick="toggleInput('age')">

<label>Age</label>

<input type="number"
id="ageInput"
name="ageInput"
disabled>

</div>

<!-- Join Date -->

<div class="field-group">

<input type="checkbox"
id="join_dateCheck"
name="myField"
value="joindate"
onclick="toggleInput('join_date')">

<label>Join Date</label>

<input type="datetime-local"
id="join_dateInput"
name="join_dateInput"
disabled>

</div>

<button type="submit">
    Update Employee
</button>

</form>

<%

if(request.getMethod().equalsIgnoreCase("POST"))
{
    String[] myFieldArray =
    request.getParameterValues("myField");

    String myId =
    request.getParameter("myId");

    if(myFieldArray != null)
    {
        String myUpdateQuery =
        "UPDATE employeedata SET ";

        for(int i=0; i<myFieldArray.length; i++)
        {
            if(i < myFieldArray.length - 1)
            {
                myUpdateQuery +=
                myFieldArray[i] + "=?,";
            }
            else
            {
                myUpdateQuery +=
                myFieldArray[i] + "=? WHERE id=?";
            }
        }

%>

<sql:setDataSource var="myDB"
driver="com.mysql.cj.jdbc.Driver"
url="jdbc:mysql://localhost:3306/myschema"
user="root"
password="1Jesuschrist@nazareth"/>

<sql:update dataSource="${myDB}" var="count">

<%=myUpdateQuery%>

<%

for(int k=0; k<myFieldArray.length; k++)
{
    String fieldName =
    myFieldArray[k] + "Input";

    if(myFieldArray[k].equals("age"))
    {
        int ageValue =
        Integer.parseInt(
        request.getParameter(fieldName));
%>

<sql:param value="<%=ageValue%>" />

<%
    }

    else if(myFieldArray[k].equals("join_date"))
    {
        SimpleDateFormat s =
        new SimpleDateFormat(
        "yyyy-MM-dd'T'HH:mm"
        );

        java.util.Date joinDate = null;

        try
        {
            joinDate =
            s.parse(
            request.getParameter(fieldName)
            );
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
%>

<sql:param value="<%=joinDate%>" />

<%
    }

    else
    {
        String myValue =
        request.getParameter(fieldName);
%>

<sql:param value="<%=myValue%>" />

<%
    }
}
%>

<sql:param value="<%=myId%>" />

</sql:update>

<script>
    alert("Employee updated successfully!");
    window.location.href="index.jsp";
</script>

<%
    }
}
%>

</div>

</body>
</html>