<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Student Home</title></head>
<body>
    <h1>Student Management Application</h1>
    <h3>Select an Operation</h3>
    <ul>
        <li><a href="${pageContext.request.contextPath}/insert">Insert Student</a></li>
        <li><a href="${pageContext.request.contextPath}/display">Display All Students</a></li>
        <li><a href="${pageContext.request.contextPath}/search">Search Student</a></li>
    </ul>
    <p>Update and Delete options are available from the student list.</p>
</body>
</html>
