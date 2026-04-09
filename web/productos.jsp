<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Producto" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Productos</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <h1>📦 Productos Registrados</h1>

    <table border="1" cellpadding="10">
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Precio</th>
            <th>Cantidad</th>
        </tr>

        <%
            List<Producto> lista = (List<Producto>) request.getAttribute("listaProductos");
            if (lista != null) {
                for (Producto p : lista) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getNombre() %></td>
            <td>$<%= p.getPrecio() %></td>
            <td><%= p.getCantidad() %></td>
        </tr>
        <%
                }
            }
        %>
    </table>

    <br>
    <a href="index.jsp">Volver al formulario</a>

</body>
</html>