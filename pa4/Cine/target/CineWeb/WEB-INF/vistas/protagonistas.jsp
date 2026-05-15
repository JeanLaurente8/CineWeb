<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="modelo.*,java.util.*" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de Protagonistas - Sistema Cine</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary: #4e73df;
                --success: #1cc88a;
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
            .category-badge {
                background: linear-gradient(45deg, var(--success), #17a673);
                color: white;
                padding: 8px 16px;
                border-radius: 20px;
                font-weight: 600;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-3 col-lg-2 sidebar d-md-block">
                    <div class="position-sticky pt-3">
                        <div class="text-center mb-4">
                            <i class="fas fa-film fa-2x mb-2"></i>
                            <h5 class="fw-bold">Sistema Cine</h5>
                        </div>
                        <ul class="nav flex-column">
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/" class="nav-link">
                                    <i class="fas fa-home me-2"></i>Inicio
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=listar" class="nav-link">
                                    <i class="fas fa-film me-2"></i>Películas
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="${pageContext.request.contextPath}/ProtagonistaServlet?accion=listar" class="nav-link active">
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
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <h1 class="h3 mb-0 text-gray-800 fw-bold">
                                    <i class="fas fa-user me-2 text-success"></i>Gestión de Protagonistas
                                </h1>
                                <p class="text-muted">Administre los protagonistas del catálogo</p>
                            </div>
                            <%
                                List<Protagonista> protagonistas = (List<Protagonista>) request.getAttribute("protagonistas");
                                int total = protagonistas != null ? protagonistas.size() : 0;
                            %>
                            <div class="category-badge">
                                <i class="fas fa-user me-2"></i><%= total%> Protagonistas
                            </div>
                        </div>

                        <div class="card card-modern mb-4">
                            <div class="card-header bg-white py-3">
                                <h5 class="mb-0"><i class="fas fa-plus-circle me-2 text-success"></i>Agregar Nuevo Protagonista</h5>
                            </div>
                            <div class="card-body">
                                <form action="${pageContext.request.contextPath}/ProtagonistaServlet" method="post" class="row g-3">
                                    <input type="hidden" name="accion" value="crear" />

                                    <!-- Nombre -->
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Nombre</label>
                                        <input type="text" name="nombre" class="form-control needs-validation"
                                               required minlength="2" maxlength="100"
                                               pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{2,100}"
                                               title="El nombre debe contener solo letras y mínimo 2 caracteres.">
                                    </div>

                                    <!-- Apellido -->
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Apellido</label>
                                        <input type="text" name="apellido" class="form-control"
                                               required minlength="2" maxlength="100"
                                               pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{2,100}"
                                               title="El apellido debe contener solo letras.">
                                    </div>

                                    <!-- Nacionalidad -->
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Nacionalidad</label>
                                        <input type="text" name="nacionalidad" class="form-control"
                                               required minlength="3" maxlength="100"
                                               pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,100}"
                                               title="Ingrese una nacionalidad válida.">
                                    </div>

                                    <!-- Fecha de nacimiento -->
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Fecha de Nacimiento</label>
                                        <input type="date" name="fechaNacimiento" class="form-control"
                                               required max="<%= java.time.LocalDate.now()%>"
                                               title="La fecha de nacimiento no puede ser futura.">
                                    </div>

                                    <!-- Estado civil -->
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Estado Civil</label>
                                        <input type="text" name="estadoCivil" class="form-control"
                                               required minlength="4" maxlength="50"
                                               pattern="[A-Za-zÁÉÍÓÚáéíóúÑñ ]{4,50}"
                                               placeholder="Ej: Soltero, Casado"
                                               title="El estado civil debe ser texto con mínimo 4 caracteres.">
                                    </div>

                                    <!-- Premios -->
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Premios</label>
                                        <input type="text" name="premios" class="form-control"
                                               required maxlength="500"
                                               title="Máximo 500 caracteres.">
                                    </div>

                                    <!-- Biografía -->
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Biografía</label>
                                        <textarea name="biografia" class="form-control"
                                                  required minlength="10" maxlength="1000" rows="3"
                                                  title="La biografía debe tener entre 10 y 1000 caracteres."></textarea>
                                    </div>

                                    <!-- Altura -->
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Altura (m)</label>
                                        <input type="number" step="0.01" name="altura" class="form-control"
                                               required min="0.50" max="2.50"
                                               title="Altura entre 0.50 y 2.50 metros.">
                                    </div>

                                    <!-- Peso -->
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Peso (kg)</label>
                                        <input type="number" step="0.1" name="peso" class="form-control"
                                               required min="25" max="300"
                                               title="Peso entre 25 y 300 kg.">
                                    </div>

                                    <!-- Botón -->
                                    <div class="col-12">
                                        <button type="submit" class="btn btn-success btn-modern">
                                            <i class="fas fa-save me-2"></i>Guardar Protagonista
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <div class="card card-modern">
                            <div class="card-header bg-white py-3">
                                <h5 class="mb-0"><i class="fas fa-list me-2 text-success"></i>Lista de Protagonistas</h5>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-modern table-hover mb-0">
                                        <thead class="bg-light">
                                            <tr>
                                                <th class="px-4">ID</th>
                                                <th>Nombre</th>
                                                <th>Nacionalidad</th>
                                                <th>Fecha Nac.</th>
                                                <th>Estado Civil</th>
                                                <th>Premios</th>
                                                <th>Altura</th>
                                                <th>Peso</th>
                                                <th>Biografía</th>
                                                <th>Películas</th>
                                                <th class="text-center">Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                if (protagonistas != null && !protagonistas.isEmpty()) {
                                                    for (Protagonista p : protagonistas) {
                                            %>
                                            <tr>
                                                <td class="px-4 fw-semibold text-success">#<%= p.getId()%></td>
                                                <td class="fw-semibold"><%= p.getNombre()%> <%= p.getApellido() != null ? p.getApellido() : ""%></td>
                                                <td><%= p.getNacionalidad() != null ? p.getNacionalidad() : "-"%></td>
                                                <td><%= p.getFechaNacimiento() != null ? p.getFechaNacimiento() : "-"%></td>
                                                <td><%= p.getEstadoCivil() != null ? p.getEstadoCivil() : "-"%></td>
                                                <td><%= p.getPremios() != null ? p.getPremios() : "-"%></td>
                                                <td><%= p.getAltura() != null ? p.getAltura() + " m" : "-"%></td>
                                                <td><%= p.getPeso() != null ? p.getPeso() + " kg" : "-"%></td>
                                                <td style="max-width: 200px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                                    <%= p.getBiografia() != null ? p.getBiografia() : "-"%>
                                                </td>
                                                <td class="text-center">
                                                    <span class="badge bg-primary bg-opacity-10 text-primary">
                                                        <i class="fas fa-film me-1"></i>
                                                        <%= p.getPeliculas() != null ? p.getPeliculas().size() : 0%>
                                                    </span>
                                                </td>

                                                <td class="text-center">
                                                    <div class="btn-group">
                                                        <a href="${pageContext.request.contextPath}/ProtagonistaServlet?accion=editar&id=<%= p.getId()%>"
                                                           class="btn btn-warning btn-sm btn-modern mx-1">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/ProtagonistaServlet?accion=eliminar&id=<%= p.getId()%>"
                                                           class="btn btn-danger btn-sm btn-modern mx-1"
                                                           onclick="return confirm('¿Eliminar protagonista <%= p.getNombre()%>?')">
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
                                                <td colspan="11" class="text-center py-5">
                                                    <i class="fas fa-user fa-3x text-muted mb-3"></i>
                                                    <p class="text-muted fs-5">No se encontraron protagonistas</p>
                                                    <a href="${pageContext.request.contextPath}/ProtagonistaServlet?accion=listar" class="btn btn-primary btn-modern">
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
                                                               var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
                                                               var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                                                                   return new bootstrap.Tooltip(tooltipTriggerEl)
                                                               })
        </script>
    </body>
</html>