package controlador;

import modelo.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

public class PeliculaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        if ("/".equals(path)) {
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/index.jsp");
            rd.forward(request, response);
            return;
        }

        String accion = request.getParameter("accion");
        PeliculaDAO peliculaDAO = new PeliculaDAO();
        ProtagonistaDAO protagonistaDAO = new ProtagonistaDAO();

        try {
            request.setAttribute("protagonistas", protagonistaDAO.listar());

            if (accion == null || accion.equals("listar")) {
                List<Pelicula> lista = peliculaDAO.listar();
                request.setAttribute("peliculas", lista);
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/peliculas.jsp");
                rd.forward(request, response);

            } else if (accion.equals("nuevo")) {
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/peliculas.jsp");
                rd.forward(request, response);

            } else if (accion.equals("editar")) {
                String idParam = request.getParameter("id");
                if (idParam == null || idParam.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Id de película faltante");
                    return;
                }
                int id;
                try {
                    id = Integer.parseInt(idParam);
                } catch (NumberFormatException ex) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Id de película inválido");
                    return;
                }
                Pelicula pelicula = peliculaDAO.buscar(id);
                if (pelicula == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Película no encontrada");
                    return;
                }
                request.setAttribute("pelicula", pelicula);
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/editarPelicula.jsp");
                rd.forward(request, response);

            } else if (accion.equals("eliminar")) {
                String idParam = request.getParameter("id");
                if (idParam != null && !idParam.trim().isEmpty()) {
                    try {
                        int id = Integer.parseInt(idParam);
                        peliculaDAO.eliminar(id);
                    } catch (NumberFormatException ex) {
                        // id inválido: ignorar o loguear
                    }
                }
                response.sendRedirect("PeliculaServlet?accion=listar");

            } else if (accion.equals("buscar")) {
                String criterio = request.getParameter("criterio");
                String valor = request.getParameter("valor");
                List<Pelicula> peliculas = buscarPeliculas(peliculaDAO, criterio, valor);
                request.setAttribute("peliculas", peliculas);
                request.setAttribute("criterioBusqueda", criterio);
                request.setAttribute("valorBusqueda", valor);
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/vistas/peliculas.jsp");
                rd.forward(request, response);
            }
        } finally {
            peliculaDAO.close();
            protagonistaDAO.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        PeliculaDAO peliculaDAO = new PeliculaDAO();
        ProtagonistaDAO protagonistaDAO = new ProtagonistaDAO();

        try {
            if ("editar".equals(accion)) {
                // ------------ VALIDAR ID --------------
                String idParam = request.getParameter("id");
                if (idParam == null || idParam.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Id de película faltante");
                    return;
                }

                int id;
                try {
                    id = Integer.parseInt(idParam);
                } catch (NumberFormatException ex) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Id de película inválido");
                    return;
                }

                // ------------ OBTENER CAMPOS --------------
                String titulo = request.getParameter("titulo");
                String director = request.getParameter("director");
                String escritor = request.getParameter("escritor");
                String fechaEstrenoStr = request.getParameter("fechaEstreno");
                String duracionStr = request.getParameter("duracionM");
                String calificacionStr = request.getParameter("calificacion");
                String sinopsis = request.getParameter("sinopsis");
                String clasificacion = request.getParameter("clasificacion");
                String paisOrigen = request.getParameter("paisOrigen");
                String categoria = request.getParameter("categoria");
                String idiomaOriginal = request.getParameter("idiomaOriginal");

                Pelicula pelicula = peliculaDAO.buscar(id);
                if (pelicula == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Película no encontrada");
                    return;
                }

                // ------------ Obtener protagonista --------------
                Protagonista protagonista = null;
                String protagonistaParam = request.getParameter("protagonista");

                if (protagonistaParam != null && !protagonistaParam.trim().isEmpty()) {
                    if ("nuevo".equalsIgnoreCase(protagonistaParam)) {
                        String nombre = request.getParameter("protagonistaNombre");
                        String apellido = request.getParameter("protagonistaApellido");

                        if (nombre != null && !nombre.trim().isEmpty()) {
                            protagonista = new Protagonista();
                            protagonista.setNombre(nombre.trim());
                            protagonista.setApellido(apellido != null ? apellido.trim() : null);
                            protagonistaDAO.guardar(protagonista);
                        }
                    } else {
                        try {
                            int protagonistaId = Integer.parseInt(protagonistaParam);
                            protagonista = protagonistaDAO.buscar(protagonistaId);
                        } catch (NumberFormatException ex) {
                            protagonista = null;
                        }
                    }
                }

                // ------------ Convertir valores --------------
                LocalDate fechaEstreno = null;
                if (fechaEstrenoStr != null && !fechaEstrenoStr.isEmpty()) {
                    fechaEstreno = LocalDate.parse(fechaEstrenoStr);
                }

                Integer duracionM = (duracionStr != null && !duracionStr.isEmpty())
                        ? Integer.parseInt(duracionStr)
                        : null;

                Integer calificacion = (calificacionStr != null && !calificacionStr.isEmpty())
                        ? Integer.parseInt(calificacionStr)
                        : null;

                // ------------ ACTUALIZAR PELÍCULA --------------
                if (titulo != null) {
                    pelicula.setTitulo(titulo.trim());
                }
                if (director != null) {
                    pelicula.setDirector(director.trim());
                }
                if (escritor != null) {
                    pelicula.setEscritor(escritor);
                }
                if (fechaEstreno != null) {
                    pelicula.setFechaEstreno(fechaEstreno);
                }
                if (duracionM != null) {
                    pelicula.setDuracionM(duracionM);
                }
                if (calificacion != null) {
                    pelicula.setCalificacion(calificacion);
                }
                if (sinopsis != null) {
                    pelicula.setSinopsis(sinopsis);
                }
                if (clasificacion != null) {
                    pelicula.setClasificacion(clasificacion);
                }
                if (paisOrigen != null) {
                    pelicula.setPaisOrigen(paisOrigen);
                }
                if (categoria != null) {
                    pelicula.setCategoria(categoria);
                }
                if (categoria != null) {
                    pelicula.setIdiomaOriginal(idiomaOriginal);
                }
                if (protagonista != null) {
                    pelicula.setProtagonista(protagonista);
                }

                peliculaDAO.actualizar(pelicula);
                response.sendRedirect("PeliculaServlet?accion=listar");
            } else {
                String titulo = request.getParameter("titulo");
                String director = request.getParameter("director");
                String escritor = request.getParameter("escritor");
                String fechaEstrenoStr = request.getParameter("fechaEstreno");
                String duracionStr = request.getParameter("duracionM");
                String calificacionStr = request.getParameter("calificacion");
                String sinopsis = request.getParameter("sinopsis");
                String clasificacion = request.getParameter("clasificacion");
                String paisOrigen = request.getParameter("paisOrigen");
                String categoria = request.getParameter("categoria");
                String idiomaOriginal = request.getParameter("idiomaOriginal");

                if (titulo == null || titulo.trim().isEmpty()
                        || director == null || director.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Título y director son obligatorios");
                    return;
                }

                // ------------ protagonista ----------------
                Protagonista protagonista = null;
                String protagonistaParam = request.getParameter("protagonista");

                if (protagonistaParam != null && !protagonistaParam.trim().isEmpty()) {
                    if ("nuevo".equalsIgnoreCase(protagonistaParam)) {
                        String nombre = request.getParameter("protagonistaNombre");
                        String apellido = request.getParameter("protagonistaApellido");
                        if (nombre != null && !nombre.trim().isEmpty()) {
                            protagonista = new Protagonista();
                            protagonista.setNombre(nombre.trim());
                            protagonista.setApellido(apellido != null ? apellido.trim() : null);
                            protagonistaDAO.guardar(protagonista);
                        }
                    } else {
                        try {
                            int protagonistaId = Integer.parseInt(protagonistaParam);
                            protagonista = protagonistaDAO.buscar(protagonistaId);
                        } catch (NumberFormatException ignored) {
                        }
                    }
                }

                // ------------ conversiones ----------------
                LocalDate fechaEstreno = null;
                if (fechaEstrenoStr != null && !fechaEstrenoStr.isEmpty()) {
                    fechaEstreno = LocalDate.parse(fechaEstrenoStr);
                }

                Integer duracionM = (duracionStr != null && !duracionStr.isEmpty())
                        ? Integer.parseInt(duracionStr)
                        : null;

                Integer calificacion = (calificacionStr != null && !calificacionStr.isEmpty())
                        ? Integer.parseInt(calificacionStr)
                        : null;

                // ------------ crear película  ----------------
                Pelicula pelicula = new Pelicula(
                        titulo.trim(),
                        director.trim(),
                        escritor,
                        fechaEstreno,
                        duracionM,
                        calificacion,
                        sinopsis,
                        clasificacion,
                        paisOrigen,
                        categoria,
                        idiomaOriginal,
                        protagonista
                );

                peliculaDAO.guardar(pelicula);
                response.sendRedirect("PeliculaServlet?accion=listar");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error interno: " + e.getMessage());
        } finally {
            peliculaDAO.close();
            protagonistaDAO.close();
        }
    }

    private List<Pelicula> buscarPeliculas(PeliculaDAO peliculaDAO, String criterio, String valor) {
        if (criterio == null || valor == null || valor.trim().isEmpty()) {
            return peliculaDAO.listar();
        }

        switch (criterio) {
            case "titulo":
                return peliculaDAO.buscarPorTitulo(valor);
            case "director":
                return peliculaDAO.buscarPorDirector(valor);
            case "categoria":
                return peliculaDAO.buscarPorCategoria(valor);
            case "protagonista":
                return peliculaDAO.buscarPorProtagonista(valor);
            default:
                return peliculaDAO.listar();
        }
    }
}
