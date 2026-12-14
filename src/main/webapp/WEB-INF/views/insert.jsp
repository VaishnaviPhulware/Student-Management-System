<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Insert Student</title></head>
<body>
    <h2>Insert Student Details</h2>
    <form action="${pageContext.request.contextPath}/save" method="post">
        Name: <input type="text" name="name" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        Course: <input type="text" name="course" required><br><br>
        <input type="submit" value="Insert">
    </form>
    <br><a href="${pageContext.request.contextPath}/">Home</a>
</body>
</html>
