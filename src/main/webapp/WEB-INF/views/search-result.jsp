<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><title>Search Result</title></head>
<body>
    <h2>Search Result</h2>
    <c:if test="${not empty student}">
        ID: ${student.id}<br>
        Name: ${student.name}<br>
        Email: ${student.email}<br>
        Course: ${student.course}<br>
    </c:if>
    <c:if test="${empty student}">
        <p>Student not found.</p>
    </c:if>
    <br><a href="${pageContext.request.contextPath}/search">Search Again</a>
    <br><a href="${pageContext.request.contextPath}/">Home</a>
</body>
</html>
