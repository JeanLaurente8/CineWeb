<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="modelo.*,java.util.*" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar Película - Sistema Cine</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary: #4e73df;
                --success: #1cc88a;
                --warning: #f6c23e;
            }
            .edit-container {
                min-height: 100vh;
                background: linear-gradient(135deg, #f8f9fc 0%, #e9ecef 100%);
                display: flex;
                align-items: center;
            }
            .edit-card {
                border: none;
                border-radius: 15px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.1);
                background: white;
                transition: transform 0.3s ease;
            }
            .edit-card:hover {
                transform: translateY(-5px);
            }
            .form-control-modern {
                border: 2px solid #e9ecef;
                border-radius: 10px;
                padding: 12px 15px;
                transition: all 0.3s ease;
            }
            .form-control-modern:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 0.2rem rgba(78, 115, 223, 0.25);
            }
            .btn-modern {
                border-radius: 10px;
                padding: 12px 30px;
                font-weight: 600;
                transition: all 0.3s ease;
                border: none;
            }
            .btn-primary-modern {
                background: linear-gradient(45deg, var(--primary), #2e59d9);
                color: white;
            }
            .btn-secondary-modern {
                background: linear-gradient(45deg, #6c757d, #5a6268);
                color: white;
            }
            .header-icon {
                width: 80px;
                height: 80px;
                background: linear-gradient(45deg, var(--warning), #f4b619);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 20px;
            }
            .form-label {
                font-weight: 600;
                color: #495057;
                margin-bottom: 8px;
            }
        </style>
    </head>
    <body>
        <div class="edit-container">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-8 col-md-10">
                        <div class="edit-card p-5">
                            <!-- Header -->
                            <div class="text-center mb-4">
                                <div class="header-icon">
                                    <i class="fas fa-edit fa-2x text-white"></i>
                                </div>
                                <h2 class="fw-bold text-gray-800">Editar Película</h2>
                                <p class="text-muted">Modifique la información de la película seleccionada</p>
                            </div>

                            <%
                                Pelicula pelicula = (Pelicula) request.getAttribute("pelicula");
                                List<Protagonista> protagonistas = (List<Protagonista>) request.getAttribute("protagonistas");
                                if (pelicula == null) {
                                    out.print("<div class='alert alert-danger'>Película no encontrada.</div>");
                                } else {
                                    String categoriaActual = pelicula.getCategoria();
                                    Protagonista protagonistaActual = pelicula.getProtagonista();
                                    Integer protagonistaActualId = protagonistaActual != null ? protagonistaActual.getId() : null;
                            %>

                            <form action="${pageContext.request.contextPath}/PeliculaServlet" method="post">
                                <input type="hidden" name="accion" value="editar">
                                <input type="hidden" name="id" value="<%= pelicula.getId()%>">

                                <!-- TÍTULO -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-heading me-2 text-primary"></i>Título</label>
                                    <input type="text" name="titulo" class="form-control form-control-modern"
                                           value="<%= pelicula.getTitulo()%>" required maxlength="150">
                                </div>

                                <!-- DIRECTOR -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-user-edit me-2 text-primary"></i>Director</label>
                                    <input type="text" name="director" class="form-control form-control-modern"
                                           value="<%= pelicula.getDirector()%>" required maxlength="150">
                                </div>

                                <!-- ESCRITOR -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-pen-nib me-2 text-primary"></i>Escritor</label>
                                    <input type="text" name="escritor" class="form-control form-control-modern"
                                           value="<%= pelicula.getEscritor() != null ? pelicula.getEscritor() : ""%>" maxlength="150">
                                </div>

                                <!-- FECHA DE ESTRENO -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-calendar me-2 text-primary"></i>Fecha de Estreno</label>
                                    <input type="date" name="fechaEstreno" class="form-control form-control-modern"
                                           value="<%= pelicula.getFechaEstreno() != null ? pelicula.getFechaEstreno() : ""%>">
                                </div>

                                <!-- DURACIÓN -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-clock me-2 text-primary"></i>Duración (minutos)</label>
                                    <input type="number" name="duracionM" class="form-control form-control-modern"
                                           min="1" max="500" value="<%= pelicula.getDuracionM() != null ? pelicula.getDuracionM() : ""%>">
                                </div>

                                <!-- CALIFICACIÓN -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-star me-2 text-primary"></i>Calificación (0–10)</label>
                                    <input type="number" name="calificacion" class="form-control form-control-modern"
                                           min="0" max="10" value="<%= pelicula.getCalificacion() != null ? pelicula.getCalificacion() : ""%>">
                                </div>

                                <!-- SINOPSIS -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-align-left me-2 text-primary"></i>Sinopsis</label>
                                    <textarea name="sinopsis" class="form-control form-control-modern" rows="3" maxlength="1000"><%= pelicula.getSinopsis() != null ? pelicula.getSinopsis() : ""%></textarea>
                                </div>

                                <!-- CLASIFICACIÓN -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-ticket me-2 text-primary"></i>Clasificación</label>
                                    <input type="text" name="clasificacion" class="form-control form-control-modern"
                                           value="<%= pelicula.getClasificacion() != null ? pelicula.getClasificacion() : ""%>" maxlength="50">
                                </div>

                                <!-- PAÍS DE ORIGEN -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-flag me-2 text-primary"></i>País de Origen</label>
                                    <input type="text" name="paisOrigen" class="form-control form-control-modern"
                                           value="<%= pelicula.getPaisOrigen() != null ? pelicula.getPaisOrigen() : ""%>" maxlength="100">
                                </div>

                                <!-- CATEGORÍA -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-tags me-2 text-primary"></i>Categoría</label>
                                    <input type="text" name="categoria" class="form-control form-control-modern"
                                           value="<%= pelicula.getCategoria() != null ? pelicula.getCategoria() : ""%>" maxlength="100">
                                </div>

                                <!-- IDIOMA ORIGINAL -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-language me-2 text-primary"></i>Idioma Original</label>
                                    <input type="text" name="idiomaOriginal" class="form-control form-control-modern"
                                           value="<%= pelicula.getIdiomaOriginal() != null ? pelicula.getIdiomaOriginal() : ""%>" maxlength="100">
                                </div>

                                <!-- PROTAGONISTA -->
                                <div class="mb-4">
                                    <label class="form-label"><i class="fas fa-user me-2 text-primary"></i>Protagonista</label>
                                    <select name="protagonista" id="protagonistaSelect" class="form-select form-control-modern">
                                        <option value="">-- Ninguno --</option>
                                        <%
                                            if (protagonistas != null) {
                                                for (Protagonista pr : protagonistas) {
                                                    String sel = (protagonistaActualId != null && protagonistaActualId.equals(pr.getId())) ? "selected" : "";
                                        %>
                                        <option value="<%= pr.getId()%>" <%= sel%>><%= pr.getNombre()%> <%= pr.getApellido()%></option>
                                        <%      }
                                            }
                                        %>
                                        <option value="nuevo">-- Nuevo protagonista --</option>
                                    </select>
                                </div>

                                <!-- CAMPOS NUEVO PROTAGONISTA -->
                                <div id="nuevoProtagonistaFields" style="display:none;">
                                    <div class="row g-3 mb-3">
                                        <div class="col-md-6">
                                            <label class="form-label">Nombre protagonista</label>
                                            <input type="text" name="protagonistaNombre" class="form-control form-control-modern" maxlength="100" />
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Apellido protagonista</label>
                                            <input type="text" name="protagonistaApellido" class="form-control form-control-modern" maxlength="100" />
                                        </div>
                                    </div>
                                </div>

                                <!-- BOTONES -->
                                <div class="d-flex gap-3 mt-4">
                                    <button type="submit" class="btn btn-primary-modern btn-modern flex-fill">
                                        <i class="fas fa-save me-2"></i>Guardar Cambios
                                    </button>
                                    <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=listar"
                                       class="btn btn-secondary-modern btn-modern flex-fill">
                                        <i class="fas fa-times me-2"></i>Cancelar
                                    </a>
                                </div>
                            </form>


                            <%
                                }
                            %>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            (function () {
                var select = document.getElementById('protagonistaSelect');
                var nuevoFields = document.getElementById('nuevoProtagonistaFields');
                if (!select)
                    return;
                function toggle() {
                    if (select.value === 'nuevo') {
                        nuevoFields.style.display = 'block';
                    } else {
                        nuevoFields.style.display = 'none';
                    }
                }
                select.addEventListener('change', toggle);
                toggle();
            })();

            document.addEventListener('DOMContentLoaded', function () {
                var inputs = document.querySelectorAll('.form-control-modern, .form-select');
                inputs.forEach(function (input) {
                    input.addEventListener('focus', function () {
                        this.classList.add('focus');
                    });
                    input.addEventListener('blur', function () {
                        this.classList.remove('focus');
                    });
                });
            });
        </script>
    </body>
</html>