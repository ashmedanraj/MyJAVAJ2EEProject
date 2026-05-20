<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%> 

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Result</title>

<style>
#output {
    height:200px;
    width:80%;
    border:2px solid green;
    text-align:center;
    background-color:#d4edda;
    margin:auto;
    margin-top:50px;
    padding-top:50px;
}
</style>
</head>

<body>

<%
String firstName = request.getParameter("firstname");
String lastName = request.getParameter("lastname");
String jDate = request.getParameter("joindate");
String phone = request.getParameter("phone");

int age = 0;
try {
    age = Integer.parseInt(request.getParameter("age"));
} catch(Exception e) {
    age = 0;
}

// Date conversion
java.util.Date joinDate = null;
SimpleDateFormat inputFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

String formattedDate = "";

try {
    joinDate = inputFormat.parse(jDate);
    formattedDate = dbFormat.format(joinDate);
} catch(Exception e) {
    e.printStackTrace();
}
%>

<!-- DB Connection -->
<sql:setDataSource var="myDB"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/myschema"
    user="root"
    password="1Jesuschrist@nazareth"/>

<!-- Insert Query -->
<sql:update dataSource="${myDB}" var="count">
    INSERT INTO employeedata(firstName, lastName, age, joindate, phone)
VALUES (?, ?, ?, ?, ?)

	<sql:param value="<%=firstName%>" />
	<sql:param value="<%=lastName%>" />
	<sql:param value="<%=age%>" />
	<sql:param value="<%=formattedDate%>" />
	<sql:param value="<%=phone%>" />
</sql:update>

<!-- Output -->
<div id="output">
    <h1>
        <c:choose>
            <c:when test="${count > 0}">
                Record inserted successfully!
            </c:when>
            <c:otherwise>
                Insert failed!
            </c:otherwise>
        </c:choose>
    </h1>

    <button onclick="history.back()">Go Back</button>
</div>

</body>
</html>