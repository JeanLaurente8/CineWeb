package controlador;

import modelo.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class CategoriaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        CategoriaDAO categoriaDAO = new CategoriaDAO();

        try {
            if (accion == null || accion.equals("listar")) {
                List<Categoria> lista = categoriaDAO.listar();
                request.setAttribute("categorias", lista);
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/categorias.jsp");
                rd.forward(request, response);
            }
        } finally {
            categoriaDAO.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        CategoriaDAO categoriaDAO = new CategoriaDAO();
        
        try {
            Categoria categoria = new Categoria(nombre);
            categoriaDAO.guardar(categoria);
            response.sendRedirect("CategoriaServlet?accion=listar");
        } finally {
            categoriaDAO.close();
        }
    }
}
