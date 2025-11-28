<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h3>Детали пользователя #${user.id}</h3>

<div class="card">
    <div class="card-body">
        <h5 class="card-title">${user.name}</h5>
        <p class="card-text">
            Email: ${user.email}<br>
            Адрес:
            <c:if test="${not empty user.address}">
                ${user.address.street}, ${user.address.city}
            </c:if>
        </p>
        <a href="/users" class="btn btn-secondary">Назад</a>
    </div>
</div>