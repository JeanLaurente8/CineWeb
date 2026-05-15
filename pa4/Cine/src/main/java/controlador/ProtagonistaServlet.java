package controlador;

import modelo.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "ProtagonistaServlet", urlPatterns = {"/ProtagonistaServlet"})
public class ProtagonistaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        ProtagonistaDAO protagonistaDAO = new ProtagonistaDAO();

        try {
            if (accion == null || accion.equals("listar")) {
                List<Protagonista> lista = protagonistaDAO.listar();
                request.setAttribute("protagonistas", lista);
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/protagonistas.jsp");
                rd.forward(request, response);

            } else if ("nuevo".equals(accion)) {
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/nuevoProtagonista.jsp");
                rd.forward(request, response);

            } else if ("editar".equals(accion)) {
                String idParam = request.getParameter("id");
                if (idParam != null && !idParam.trim().isEmpty()) {
                    try {
                        int id = Integer.parseInt(idParam);
                        Protagonista p = protagonistaDAO.buscar(id);
                        request.setAttribute("protagonista", p);
                    } catch (NumberFormatException ex) {
                    }
                }
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/editarProtagonista.jsp");
                rd.forward(request, response);

            } else if ("eliminar".equals(accion)) {
                String idParam = request.getParameter("id");
                if (idParam != null && !idParam.trim().isEmpty()) {
                    try {
                        int id = Integer.parseInt(idParam);
                        protagonistaDAO.eliminar(id);
                    } catch (NumberFormatException ex) {
                    }
                }
                response.sendRedirect(request.getContextPath() + "/ProtagonistaServlet?accion=listar");

            } else {
                response.sendRedirect(request.getContextPath() + "/ProtagonistaServlet?accion=listar");
            }
        } finally {
            protagonistaDAO.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        ProtagonistaDAO protagonistaDAO = new ProtagonistaDAO();

        try {
            if ("editar".equals(accion)) {
                String idParam = request.getParameter("id");
                String nombre = request.getParameter("nombre");
                String apellido = request.getParameter("apellido");

                if (idParam != null && !idParam.trim().isEmpty()) {
                    try {
                        int id = Integer.parseInt(idParam);
                        Protagonista p = protagonistaDAO.buscar(id);
                        if (p != null) {
                            if (nombre != null) {
                                p.setNombre(nombre.trim());
                            }
                            if (apellido != null) {
                                p.setApellido(apellido.trim());
                            }
                            
                            p.setNacionalidad(request.getParameter("nacionalidad"));
                            p.setEstadoCivil(request.getParameter("estadoCivil"));
                            p.setPremios(request.getParameter("premios"));
                            p.setBiografia(request.getParameter("biografia"));

                            // Fecha
                            String fechaStr = request.getParameter("fechaNacimiento");
                            if (fechaStr != null && !fechaStr.isEmpty()) {
                                p.setFechaNacimiento(LocalDate.parse(fechaStr));
                            }

                            // Altura
                            String alturaStr = request.getParameter("altura");
                            if (alturaStr != null && !alturaStr.isEmpty()) {
                                p.setAltura(Double.valueOf(alturaStr));
                            }

                            // Peso
                            String pesoStr = request.getParameter("peso");
                            if (pesoStr != null && !pesoStr.isEmpty()) {
                                p.setPeso(Double.valueOf(pesoStr));
                            }
                            protagonistaDAO.actualizar(p);
                        }
                    } catch (NumberFormatException ex) {
                        // id inválido
                    }
                }
                response.sendRedirect(request.getContextPath() + "/ProtagonistaServlet?accion=listar");

            } else {
                String nombre = request.getParameter("nombre");
                String apellido = request.getParameter("apellido");

                if (nombre == null || nombre.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "El nombre es obligatorio");
                    return;
                }

                Protagonista p = new Protagonista();
                p.setNombre(nombre.trim());
                p.setApellido(apellido != null ? apellido.trim() : null);
                p.setNacionalidad(request.getParameter("nacionalidad"));
                p.setEstadoCivil(request.getParameter("estadoCivil"));
                p.setPremios(request.getParameter("premios"));
                p.setBiografia(request.getParameter("biografia"));

                // Fecha
                String fechaStr = request.getParameter("fechaNacimiento");
                if (fechaStr != null && !fechaStr.isEmpty()) {
                    p.setFechaNacimiento(LocalDate.parse(fechaStr));
                }

                // Altura
                String alturaStr = request.getParameter("altura");
                if (alturaStr != null && !alturaStr.isEmpty()) {
                    p.setAltura(Double.valueOf(alturaStr));
                }

                // Peso
                String pesoStr = request.getParameter("peso");
                if (pesoStr != null && !pesoStr.isEmpty()) {
                    p.setPeso(Double.valueOf(pesoStr));
                }

                protagonistaDAO.guardar(p);
                response.sendRedirect(request.getContextPath() + "/ProtagonistaServlet?accion=listar");
            }
        } finally {
            protagonistaDAO.close();
        }
    }
}
