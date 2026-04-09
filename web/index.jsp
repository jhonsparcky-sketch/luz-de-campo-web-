<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Luz del Campo - Registro de Productos</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <h1>🌾 Luz del Campo</h1>
    <h2>Registro de Productos</h2>

    <form action="ProductoServlet" method="post">
        <label>ID:</label><br>
        <input type="number" name="id" required><br><br>

        <label>Nombre:</label><br>
        <input type="text" name="nombre" required><br><br>

        <label>Precio:</label><br>
        <input type="number" step="0.01" name="precio" required><br><br>

        <label>Cantidad:</label><br>
        <input type="number" name="cantidad" required><br><br>

        <button type="submit">Guardar Producto</button>
    </form>

    <br>
    <a href="ProductoServlet">Ver Productos Registrados</a>

</body>
</html>