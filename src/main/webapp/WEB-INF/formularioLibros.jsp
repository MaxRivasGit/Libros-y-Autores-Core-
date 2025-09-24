<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario</title>
</head>
<body>
    <form action="/procesa/libro" method="post">
        <label for="nombreLibro">Nombre del libro:</label>
        <input type="text" id="nombre" name="nombreLibro" required>
        <br>
        <label for="nombreAutor">Autor del libro:</label>
        <input type="text" id="autor" name="nombreAutor" required>
        <br>
        <button type="submit">Agregar Libro</button>
    </form>

    <p>
        <a href="<c:url value='/libros' />">
            <button type="button">Volver a la lista</button>
        </a>
</body>
</html>