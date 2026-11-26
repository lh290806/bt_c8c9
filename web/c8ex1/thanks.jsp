<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/c8ex1/styles/main.css" type="text/css"/>    
</head>

<body>
    <h1>Thanks for joining our email list</h1>

        <p>Here is the information that you entered:</p>

        <label>Email:</label>
        <span>${requestScope.user.email}</span><br>
        <label>First Name:</label>
        <span>${requestScope.user.firstName}</span><br>
        <label>Last Name:</label>
        <span>${requestScope.user.lastName}</span><br>

        <p>This email address was added to our list on ${requestScope.currentDate}</p>

        <p>The first address on our list is ${sessionScope.users[0].email}<br>
           The second address on our list is ${sessionScope.users[1].email}
        </p>

        <p>For customer service, contact ${initParam.custServEmail}</p>
    
    <form action="${pageContext.request.contextPath}/emailList" method="get">
        <input type="hidden" name="action" value="join">
        <input type="submit" value="Return">
    </form>
</body>
</html>