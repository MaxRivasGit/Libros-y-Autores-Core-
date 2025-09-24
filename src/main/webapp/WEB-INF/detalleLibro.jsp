<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle Libro</title>
</head>
<body>
    <div class="container">
    <c:choose>
        <c:when test="${not empty error}">
            <h2 style="color: rgb(219, 11, 11);">${error}</h2>
        </c:when>

        <c:otherwise>
            <h1>Detalle del Libro</h1>
            <p><strong>Nombre del libro:</strong> ${nombre}</p>
            <p><strong>Autor:</strong> ${autor}</p>
        </c:otherwise>
    </c:choose>

    <p>
        <a href="<c:url value='/libros' />">
            <button type="button">Volver a la lista</button>
        </a>
    </p>
    </div>
</body>
</html>