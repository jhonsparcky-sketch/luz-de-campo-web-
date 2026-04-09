<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <h1>📢 Resultado del Registro</h1>

    <p><strong><%= request.getAttribute("mensaje") %></strong></p>

    <br>
    <a href="index.jsp">Registrar otro producto</a><br><br>
    <a href="ProductoServlet">Ver productos</a>

</body>
</html>