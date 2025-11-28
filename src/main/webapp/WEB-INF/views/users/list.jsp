<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h2>Список пользователей</h2>

<table class="table table-striped">
    <thead>
        <tr>
            <th>ID</th>
            <th>Имя</th>
            <th>Email</th>
            <th>Действия</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach items="${users}" var="user">
        <tr>
            <td>${user.id}</td>
            <td>${user.name}</td>
            <td>${user.email}</td>
            <td>
                <a href="/users/${user.id}" class="btn btn-info btn-sm">
                    Подробнее
                </a>
            </td>
        </tr>
        </c:forEach>
    </tbody>
</table>