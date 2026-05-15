<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="modelo.*,java.util.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Categorías - Sistema Cine</title>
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
        .card-modern:hover {
            transform: translateY(-2px);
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
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 sidebar d-md-block">
                <div class="position-sticky pt-3">
                    <div class="text-center mb-4">
                        <i class="fas fa-book-open fa-2x mb-2"></i>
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
                                <i class="fas fa-book me-2"></i>Peliculas
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="${pageContext.request.contextPath}/CategoriaServlet?accion=listar" class="nav-link active">
                                <i class="fas fa-tags me-2"></i>Categorías
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 main-content">
                <div class="container-fluid py-4">
                    <!-- Header -->
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <div>
                            <h1 class="h3 mb-0 text-gray-800 fw-bold">
                                <i class="fas fa-tags me-2 text-success"></i>Gestión de Categorías
                            </h1>
                            <p class="text-muted">Organice y clasifique las películas por categorías</p>
                        </div>
                        <%
                            List<Categoria> categorias = (List<Categoria>) request.getAttribute("categorias");
                            int totalCategorias = categorias != null ? categorias.size() : 0;
                        %>
                        <div class="category-badge">
                            <i class="fas fa-tag me-2"></i><%= totalCategorias %> Categorías
                        </div>
                    </div>

                    <!-- Add Category Card -->
                    <div class="card card-modern mb-4">
                        <div class="card-header bg-white py-3">
                            <h5 class="mb-0"><i class="fas fa-plus-circle me-2 text-success"></i>Agregar Nueva Categoría</h5>
                        </div>
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/CategoriaServlet" method="post" class="row g-3 align-items-end">
                                <div class="col-md-8">
                                    <label class="form-label fw-semibold">Nombre de la Categoría</label>
                                    <input type="text" name="nombre" class="form-control" placeholder="Ingrese nombre de categoría" required>
                                </div>
                                <div class="col-md-4">
                                    <button type="submit" class="btn btn-success btn-modern w-100">
                                        <i class="fas fa-save me-2"></i>Guardar Categoría
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Categories Table -->
                    <div class="card card-modern">
                        <div class="card-header bg-white py-3">
                            <h5 class="mb-0"><i class="fas fa-list me-2 text-success"></i>Lista de Categorías</h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-modern table-hover mb-0">
                                    <thead class="bg-light">
                                        <tr>
                                            <th class="px-4">ID</th>
                                            <th>Nombre de Categoría</th>
                                            <th class="text-center">Total de películas</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            if (categorias != null && !categorias.isEmpty()) {
                                                for (Categoria c : categorias) {
                                        %>
                                        <tr>
                                            <td class="px-4 fw-semibold text-success">#<%= c.getId() %></td>
                                            <td>
                                                <span class="fw-semibold fs-6"><%= c.getNombre() %></span>
                                            </td>
                                            <td class="text-center">
                                                <span class="badge bg-primary bg-opacity-10 text-primary fs-6">
                                                    <i class="fas fa-book me-1"></i>
                                                    <%= c.getPeliculas() != null ? c.getPeliculas().size() : 0 %> peliculas
                                                </span>
                                            </td>
                                        </tr>
                                        <%  }
                                            } else { %>
                                        <tr>
                                            <td colspan="3" class="text-center py-5">
                                                <i class="fas fa-tags fa-3x text-muted mb-3"></i>
                                                <p class="text-muted fs-5">No se encontraron categorías</p>
                                                <p class="text-muted">Agregue una nueva categoría para comenzar</p>
                                            </td>
                                        </tr>
                                        <% } %>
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
</body>
</html>