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
<title>Employee Management System</title>

<style>

*{
    box-sizing:border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f2f2f2;
    margin: 0;
    padding: 0;
}

.container {
    width: 90%;
    max-width: 500px;
    margin: 40px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

label {
    font-weight: bold;
    display: block;
    margin-top: 10px;
}

input,
select {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
}

input:focus,
select:focus {
    outline: none;
    border: 1px solid #28a745;
}

button {
    background: #28a745;
    color: white;
    padding: 12px;
    border: none;
    width: 100%;
    cursor: pointer;
    border-radius: 5px;
    font-size: 15px;
    margin-top: 20px;
}

button:hover {
    background: #218838;
}

.field-group {
    margin-top: 15px;
    border: 1px solid #ddd;
    padding: 10px;
    border-radius: 5px;
}

.success {
    color: green;
    text-align: center;
    font-size: 18px;
    margin-top: 15px;
}

</style>

<script>

function validateForm() {

    let fname = document.forms["insertForm"]["firstname"].value;
    let lname = document.forms["insertForm"]["lastname"].value;
    let age = document.forms["insertForm"]["age"].value;
    let phone = document.forms["insertForm"]["phone"].value;
    let date = document.forms["insertForm"]["joindate"].value;

    if (fname === "" || lname === "" || age === "" || phone === "" || date === "") {
        alert("All fields are required!");
        return false;
    }

    if (!/^[A-Za-z]+$/.test(fname)) {
        alert("Firstname must contain only letters");
        return false;
    }

    if (!/^[A-Za-z]+$/.test(lname)) {
        alert("Lastname must contain only letters");
        return false;
    }

    if (age < 1 || age > 120) {
        alert("Enter valid age");
        return false;
    }

    if (!/^\d{10}$/.test(phone)) {
        alert("Phone number must be 10 digits");
        return false;
    }

    return true;
}

function toggleInput(id)
{
    let checkbox = document.getElementById(id + "Check");
    let input = document.getElementById(id + "Input");

    input.disabled = !checkbox.checked;
}

</script>

</head>

<body>

<!-- INSERT EMPLOYEE -->

<div class="container">

<h2>Insert Employee</h2>

<form name="insertForm"
action="InsertEmployees.jsp"
method="post"
onsubmit="return validateForm()">

<label>First Name</label>
<input type="text" name="firstname" />

<label>Last Name</label>
<input type="text" name="lastname" />

<label>Age</label>
<input type="number" name="age" />

<label>Phone Number</label>
<input type="text" name="phone" />

<label>Join Date</label>
<input type="datetime-local" name="joindate" />

<button type="submit">
    Insert Employee
</button>

</form>

</div>


<!-- UPDATE EMPLOYEE -->

<div class="container">

<h2>Update Employee</h2>

<form method="post">

<input type="hidden"
name="formType"
value="update">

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
id="joindateCheck"
name="myField"
value="joindate"
onclick="toggleInput('joindate')">

<label>Join Date</label>

<input type="datetime-local"
id="joindateInput"
name="joindateInput"
disabled>

</div>

<button type="submit">
    Update Employee
</button>

</form>

<%

if("update".equals(request.getParameter("formType")))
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

    else if(myFieldArray[k].equals("joindate"))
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


<!-- DELETE EMPLOYEE -->

<div class="container">

<h2>Delete Employee</h2>

<form action="DeleteEmployees.jsp" method="post">

<label>Employee ID</label>
<input type="number" name="id" required>

<button type="submit">
    Delete Employee
</button>

</form>

</div>


<!-- LIST EMPLOYEES -->

<div class="container">

<h2>Employee Records</h2>

<form action="ListEmployees.jsp">

<button type="submit">
    Show Employees
</button>

</form>

</div>

</body>
</html>