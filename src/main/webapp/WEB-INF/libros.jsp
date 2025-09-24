<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Libros</title>
</head>
<body>
    <h1>Lista de Libros</h1>
    <ul>
        <c:forEach var="entry" items="${libros}">
            <a href="<c:url value='/libros/${entry.key}' />">${entry.key}</a> - 
        </c:forEach>
    </ul>
    <a href="/libros/formulario">Agregar un nuevo libro</a>

</body>
</html>