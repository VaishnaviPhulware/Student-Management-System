<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Search Student</title></head>
<body>
    <h2>Search Student By ID</h2>
    <form action="${pageContext.request.contextPath}/find" method="get">
        Enter ID: <input type="number" name="id" required>
        <input type="submit" value="Search">
    </form>
    <br><a href="${pageContext.request.contextPath}/">Home</a>
</body>
</html>
