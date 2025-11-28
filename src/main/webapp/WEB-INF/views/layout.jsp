<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title><c:out value="${pageTitle}"/></title>
    <link rel="stylesheet" href="/static/css/bootstrap.min.css">
</head>
<body>
    <%@ include file="fragments/navbar.jsp" %>

    <div class="container mt-4">
        <jsp:include page="${contentPage}"/>
    </div>

    <%@ include file="fragments/footer.jsp" %>
</body>
</html>