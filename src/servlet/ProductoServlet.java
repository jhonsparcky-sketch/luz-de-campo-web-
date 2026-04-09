package servlet;

import dao.ProductoDAO;
import modelo.Producto;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Producto> listaProductos = dao.listarProductos();
        request.setAttribute("listaProductos", listaProductos);
        request.getRequestDispatcher("productos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nombre = request.getParameter("nombre");
            double precio = Double.parseDouble(request.getParameter("precio"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            Producto producto = new Producto(id, nombre, precio, cantidad);

            boolean guardado = dao.insertarProducto(producto);

            if (guardado) {
                request.setAttribute("mensaje", "Producto guardado correctamente");
            } else {
                request.setAttribute("mensaje", "Error al guardar el producto");
            }

        } catch (Exception e) {
            request.setAttribute("mensaje", "Error en los datos ingresados");
        }

        request.getRequestDispatcher("resultado.jsp").forward(request, response);
    }
}
