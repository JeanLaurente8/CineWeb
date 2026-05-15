<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="modelo.*,java.util.*" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de Películas - Sistema de Cine</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary: #4e73df;
                --success: #1cc88a;
                --warning: #f6c23e;
                --danger: #e74a3b;
            }
            .sidebar {
                background: linear-gradient(180deg, var(--primary) 0%, #224abe 100%);
                min-height: 100vh;
                color: white;
            }
            .sidebar .nav-link {
                color: rgba(255,255,255,0.8);
                padding: 12px 20px;
                margin: 5px 0;
                border-radius: 8px;
                transition: all 0.3s;
            }
            .sidebar .nav-link:hover, .sidebar .nav-link.active {
                background: rgba(255,255,255,0.1);
                color: white;
            }
            .main-content {
                background-color: #f8f9fc;
            }
            .card-modern {
                border: none;
                border-radius: 12px;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
                transition: transform 0.2s;
            }
            .card-modern:hover {
                transform: translateY(-2px);
            }
            .stat-card {
                border-left: 4px solid;
            }
            .stat-card.primary {
                border-left-color: var(--primary);
            }
            .stat-card.success {
                border-left-color: var(--success);
            }
            .btn-modern {
                border-radius: 8px;
                font-weight: 600;
                padding: 10px 20px;
                transition: all 0.3s;
            }
            .table-modern {
                background: white;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            }
            .search-box {
                border-radius: 25px;
                border: 1px solid #e3e6f0;
                padding: 10px 20px;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar -->
                <div class="col-md-3 col-lg-2 sidebar d-md-block">
                    <div class="position-sticky pt-3">
                        <div class="text-center mb-4">
                            <i class="fas fa-film fa-2x mb-2"></i>
                            <h5 class="fw-bold">Sistema de Cine</h5>
                        </div>
                        <ul class="nav flex-column">
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/" class="nav-link">
                                    <i class="fas fa-home me-2"></i>Inicio
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=listar" class="nav-link active">
                                    <i class="fas fa-film me-2"></i>Películas
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/ProtagonistaServlet?accion=listar" class="nav-link">
                                    <i class="fas fa-user me-2"></i>Protagonistas
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/CategoriaServlet?accion=listar" class="nav-link">
                                    <i class="fas fa-tags me-2"></i>Categorías
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>

                <div class="col-md-9 col-lg-10 main-content">
                    <div class="container-fluid py-4">
                        <!-- Header -->
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <h1 class="h3 mb-0 text-gray-800 fw-bold">
                                    <i class="fas fa-film me-2 text-primary"></i>Gestión de Películas
                                </h1>
                                <p class="text-muted">Administre el inventario de películas del cine</p>
                            </div>
                            <%
                                List<Pelicula> pelicula = (List<Pelicula>) request.getAttribute("peliculas");
                                int totalPeliculas = pelicula != null ? pelicula.size() : 0;
                            %>
                            <div class="badge bg-primary bg-opacity-10 text-primary fs-6 p-3">
                                <i class="fas fa-film me-2"></i><%= totalPeliculas%> Películas
                            </div>
                        </div>

                        <div class="card card-modern mb-4">
                            <div class="card-header bg-white py-3">
                                <h5 class="mb-0"><i class="fas fa-search me-2 text-primary"></i>Buscar Películas</h5>
                            </div>
                            <div class="card-body">
                                <form action="${pageContext.request.contextPath}/PeliculaServlet" method="get" class="row g-3">
                                    <input type="hidden" name="accion" value="buscar">
                                    <div class="col-md-4">
                                        <select name="criterio" class="form-select search-box">
                                            <option value="titulo">Título</option>
                                            <option value="director">Director</option>
                                            <option value="categoria">Categoría</option>
                                            <option value="protagonista">Protagonista</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <input type="text" name="valor" class="form-control search-box"
                                               placeholder="Ingrese texto para buscar..." value="${param.valorBusqueda}">
                                    </div>
                                    <div class="col-md-2">
                                        <button type="submit" class="btn btn-primary btn-modern w-100">
                                            <i class="fas fa-search me-2"></i>Buscar
                                        </button>
                                    </div>
                                </form>
                                <div class="mt-3">
                                    <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=listar"
                                       class="btn btn-outline-secondary btn-sm">
                                        <i class="fas fa-sync-alt me-1"></i>Ver Todos
                                    </a>
                                </div>
                            </div>
                        </div>

                        <div class="card card-modern mb-4">
                            <div class="card-header bg-white py-3">
                                <h5 class="mb-0"><i class="fas fa-plus-circle me-2 text-success"></i>Agregar Nueva Película</h5>
                            </div>
                            <div class="card-body">
                                <form action="${pageContext.request.contextPath}/PeliculaServlet" method="post">
                                    <input type="hidden" name="accion" value="crear" />

                                    <div class="row g-3">

                                        <!-- Título -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Título</label>
                                            <input type="text" name="titulo" class="form-control"
                                                   required minlength="2" maxlength="100"
                                                   pattern="[A-Za-z0-9ÁÉÍÓÚáéíóúÑñ ]{2,100}"
                                                   title="Ingrese un título válido (solo letras, números y espacios, mínimo 2 caracteres)">

                                        </div>

                                        <!-- Director -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Director</label>
                                            <input type="text" name="director" class="form-control"
                                                   required minlength="3" maxlength="60"
                                                   pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,60}"
                                                   title="Ingrese un director válido (solo letras y mínimo 3 caracteres)">
                                        </div>

                                        <!-- Escritor -->
                                        <div class="col-md-4">
                                            <input type="text" name="escritor" class="form-control"
                                                   minlength="3" maxlength="60"
                                                   pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,60}"
                                                   title="Ingrese un escritor válido (solo letras)">
                                        </div>

                                        <!-- Fecha Estreno -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Fecha de Estreno</label>
                                            <input type="date" name="fechaEstreno" class="form-control"
                                                   max="<%= java.time.LocalDate.now()%>"
                                                   title="La fecha no puede ser futura">
                                        </div>

                                        <!-- Duración -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Duración (minutos)</label>
                                            <input type="number" name="duracionM" class="form-control"
                                                   min="1" max="500"
                                                   required
                                                   title="Duración entre 1 y 500 minutos">
                                        </div>

                                        <!-- Calificación -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Calificación (0-5)</label>
                                            <input type="number" name="calificacion" class="form-control"
                                                   min="0" max="5" step="0.1"
                                                   required
                                                   title="Calificación entre 0 y 5">
                                        </div>

                                        <!-- Sinopsis -->
                                        <div class="col-md-12">
                                            <label class="form-label fw-semibold">Descripción / Sinopsis</label>
                                            <textarea name="sinopsis" class="form-control" rows="3"
                                                      required minlength="10" maxlength="500"
                                                      title="La sinopsis debe tener entre 10 y 500 caracteres"></textarea>
                                        </div>

                                        <!-- Clasificación -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Clasificación</label>
                                            <input type="text" name="clasificacion" class="form-control"
                                                   required minlength="2" maxlength="10"
                                                   pattern="[A-Za-z0-9+ ]{2,10}"
                                                   title="Ejemplo: PG-13, +14, APTA">
                                        </div>

                                        <!-- País Origen -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">País de Origen</label>
                                            <input type="text" name="paisOrigen" class="form-control"
                                                   minlength="3" maxlength="40"
                                                   pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,40}"
                                                   title="Ingrese un país válido (solo letras)">

                                        </div>

                                        <!-- Categoría -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Categoría</label>
                                            <input type="text" name="categoria" class="form-control"
                                                   minlength="3" maxlength="40"
                                                   pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,40}"
                                                   title="Ejemplo: Acción, Comedia, Romance">
                                        </div>

                                        <!-- Idioma Original -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Idioma Original</label>
                                            <input type="text" name="idiomaOriginal" class="form-control"
                                                   minlength="2" maxlength="40"
                                                   pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{2,40}"
                                                   title="Ejemplo: Inglés, Español, Coreano">
                                        </div>

                                        <!-- Protagonista -->
                                        <div class="col-md-4">
                                            <label class="form-label fw-semibold">Protagonista</label>
                                            <select name="protagonista" class="form-select">
                                                <option value="">-- Ninguno --</option>
                                                <%
                                                    List<Protagonista> protagonistas2
                                                            = (List<Protagonista>) request.getAttribute("protagonistas");
                                                    if (protagonistas2 != null) {
                                                        for (Protagonista pr : protagonistas2) {
                                                %>
                                                <option value="<%= pr.getId()%>">
                                                    <%= pr.getNombre()%> <%= pr.getApellido()%>
                                                </option>
                                                <%      }
                                                    }
                                                %>
                                            </select>
                                        </div>

                                        <!-- Botón Guardar -->
                                        <div class="col-md-4">
                                            <button type="submit" class="btn btn-success btn-modern w-100 mt-4">
                                                <i class="fas fa-save me-2"></i>Guardar
                                            </button>
                                        </div>

                                    </div>
                                </form>
                            </div>
                        </div>

                        <div class="card card-modern">
                            <div class="card-header bg-white py-3">
                                <h5 class="mb-0"><i class="fas fa-list me-2 text-primary"></i>Lista de Películas</h5>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-modern table-hover mb-0">
                                        <thead class="bg-light">
                                            <tr>
                                                <th class="px-4">ID</th>
                                                <th>Título</th>
                                                <th>Director</th>
                                                <th>Escritor</th>
                                                <th>Fecha Estreno</th>
                                                <th>Duración</th>
                                                <th>Calificación</th>
                                                <th>Categoría</th>
                                                <th>Clasificación</th>
                                                <th>Idioma</th>
                                                <th>País</th>
                                                <th>Sinopsis</th>
                                                <th>Protagonista</th>
                                                <th class="text-center">Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                if (pelicula != null && !pelicula.isEmpty()) {
                                                    for (Pelicula l : pelicula) {
                                            %>
                                            <tr>
                                                <td class="px-4 fw-semibold text-primary">#<%= l.getId()%></td>
                                                <td class="fw-semibold"><%= l.getTitulo()%></td>
                                                <td><%= l.getDirector()%></td>
                                                <td><%= l.getEscritor() != null ? l.getEscritor() : "-"%></td>
                                                <td><%= l.getFechaEstreno() != null ? l.getFechaEstreno() : "-"%></td>
                                                <td><%= l.getDuracionM() != null ? l.getDuracionM() + " min" : "-"%></td>
                                                <td><%= l.getCalificacion() != null ? l.getCalificacion() : "-"%></td>
                                                <td><%= l.getCategoria() != null ? l.getCategoria() : "-"%></td>
                                                <td><%= l.getClasificacion() != null ? l.getClasificacion() : "-"%></td>
                                                <td><%= l.getIdiomaOriginal() != null ? l.getIdiomaOriginal() : "-"%></td>
                                                <td><%= l.getPaisOrigen() != null ? l.getPaisOrigen() : "-"%></td>
                                                <td style="max-width: 200px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                                    <%= l.getSinopsis() != null ? l.getSinopsis() : "-"%>
                                                </td>
                                                <td>
                                                    <%
                                                        Protagonista pr = l.getProtagonista();
                                                        if (pr != null) {
                                                            out.print(pr.getNombre() + (pr.getApellido() != null ? " " + pr.getApellido() : ""));
                                                        } else {
                                                            out.print("-");
                                                        }
                                                    %>
                                                </td>

                                                <td class="text-center">
                                                    <div class="btn-group" role="group">
                                                        <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=editar&id=<%= l.getId()%>"
                                                           class="btn btn-warning btn-sm btn-modern mx-1"
                                                           data-bs-toggle="tooltip" title="Editar película">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=eliminar&id=<%= l.getId()%>"
                                                           class="btn btn-danger btn-sm btn-modern mx-1"
                                                           onclick="return confirm('¿Está seguro de eliminar la película <%= l.getTitulo()%>?')"
                                                           data-bs-toggle="tooltip" title="Eliminar película">
                                                            <i class="fas fa-trash"></i>
                                                        </a>
                                                    </div>
                                                </td>
                                            </tr>
                                            <%
                                                }
                                            } else {
                                            %>
                                            <tr>
                                                <td colspan="14" class="text-center py-5">
                                                    <i class="fas fa-film fa-3x text-muted mb-3"></i>
                                                    <p class="text-muted fs-5">No se encontraron películas</p>
                                                    <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=listar"
                                                       class="btn btn-primary btn-modern">
                                                        <i class="fas fa-refresh me-2"></i>Recargar Lista
                                                    </a>
                                                </td>
                                            </tr>
                                            <% }%>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                                               // Initialize tooltips
                                                               var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
                                                               var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                                                                   return new bootstrap.Tooltip(tooltipTriggerEl)
                                                               })

                                                               // Mostrar/ocultar campos para nuevo protagonista
                                                               var protagonistaSelect = document.querySelector('select[name="protagonista"]');
                                                               var nuevoFields = document.getElementById('nuevoProtagonistaFields');
                                                               if (protagonistaSelect) {
                                                                   protagonistaSelect.addEventListener('change', function () {
                                                                       if (this.value === 'nuevo') {
                                                                           nuevoFields.style.display = 'flex';
                                                                       } else {
                                                                           nuevoFields.style.display = 'none';
                                                                       }
                                                                   });
                                                                   // inicializar visibilidad si la opción por defecto es 'nuevo'
                                                                   if (protagonistaSelect.value === 'nuevo') {
                                                                       nuevoFields.style.display = 'flex';
                                                                   }
                                                               }
        </script>
    </body>
</html>