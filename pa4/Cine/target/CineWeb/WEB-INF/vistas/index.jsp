<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Cine - Inicio</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .feature-card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: none;
            border-radius: 15px;
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        .icon-container {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        .btn-modern {
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
    </style>
</head>
<body>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 text-center text-white">
                    <i class="fas fa-book-open fa-4x mb-4"></i>
                    <h1 class="display-4 fw-bold mb-4">Sistema de Gestión de Cine</h1>
                    <p class="lead mb-5">Gestione su colección de películas y categorías de manera eficiente y profesional</p>
                    
                    <div class="row g-4 justify-content-center">
                        <div class="col-md-5">
                            <div class="card feature-card h-100">
                                <div class="card-body text-center p-4">
                                    <div class="icon-container bg-primary bg-opacity-10 text-primary">
                                        <i class="fas fa-book fa-2x"></i>
                                    </div>
                                    <h5 class="card-title fw-bold">Gestión de Películas</h5>
                                    <p class="card-text text-muted">Administre su inventario de películas, directores y categorías</p>
                                    <a href="${pageContext.request.contextPath}/PeliculaServlet?accion=listar" 
                                       class="btn btn-primary btn-modern mt-3">
                                        <i class="fas fa-arrow-right me-2"></i>Acceder
                                    </a>
                                </div>
                            </div>
                        </div>
                        
                        <div class="col-md-5">
                            <div class="card feature-card h-100">
                                <div class="card-body text-center p-4">
                                    <div class="icon-container bg-success bg-opacity-10 text-success">
                                        <i class="fas fa-tags fa-2x"></i>
                                    </div>
                                    <h5 class="card-title fw-bold">Categorías</h5>
                                    <p class="card-text text-muted">Organice y clasifique sus películas por categorías</p>
                                    <a href="${pageContext.request.contextPath}/CategoriaServlet?accion=listar" 
                                       class="btn btn-success btn-modern mt-3">
                                        <i class="fas fa-arrow-right me-2"></i>Acceder
                                    </a>
                                </div>
                            </div>
                        </div>
                                       
                        <div class="col-md-5">
                            <div class="card feature-card h-100">
                                <div class="card-body text-center p-4">
                                    <div class="icon-container bg-success bg-opacity-10 text-success">
                                        <i class="fas fa-user fa-2x"></i>
                                    </div>
                                    <h5 class="card-title fw-bold">Protagonistas</h5>
                                    <p class="card-text text-muted">Administre los protagonistas y sus datos</p>
                                    <a href="${pageContext.request.contextPath}/ProtagonistaServlet?accion=listar" 
                                       class="btn btn-success btn-modern mt-3">
                                        <i class="fas fa-arrow-right me-2"></i>Acceder
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mt-5">
                        <p class="text-light opacity-75">
                            <i class="fas fa-info-circle me-2"></i>
                            Sistema desarrollado con Java EE, JPA y Bootstrap 5
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
