<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Evento" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SHOWPASS - Lista de Eventos</title>
    <style>
        :root {
            --color-primary: #f99aaa;
            --color-white: #ffffff;
            --color-light-gray: #f5f5f5;
            --color-black: #000000;
            --color-dark-gray: #777;
            --color-border: #e0e0e0;
            --color-success: #4caf50;
            --color-warning: #ff9800;
            --color-danger: #f44336;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: var(--color-light-gray);
            color: var(--color-black);
            line-height: 1.6;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        
        /* Encabezado */
        .top-bar {
            background-color: var(--color-black);
            color: var(--color-white);
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .showpass {
            font-weight: bold;
            font-size: 24px;
            letter-spacing: 1.5px;
            cursor: pointer;
        }
        
        .profile-section {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .notification-icon {
            width: 45px;
            height: 45px;
            background-color: var(--color-primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            position: relative;
            font-size: 20px;
        }
        
        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background-color: red;
            color: white;
            border-radius: 50%;
            width: 22px;
            height: 22px;
            font-size: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .profile {
            display: flex;
            align-items: center;
            gap: 15px;
            cursor: pointer;
        }
        
        .profile-icon {
            width: 45px;
            height: 45px;
            background-color: var(--color-primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
        }
    
        /* Contenedor principal */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            flex-grow: 1;
            width: 100%;
            padding: 0 25px;
        }
        
        /* Panel de boletería */
        .panel-header {
            background-color: var(--color-primary);
            color: var(--color-black);
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
            text-align: center;
            width: 100%;
        }
        
        .panel-header h2 {
            font-size: 36px;
            font-weight: bold;
        }
        
        .boleteria-container {
            background-color: var(--color-white);
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 50px;
        }
        
        /* Tabla de eventos */
        .table-container {
            overflow-x: auto;
        }
        
        .eventos-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        .eventos-table th {
            background-color: var(--color-primary);
            color: var(--color-black);
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }
        
        .eventos-table td {
            padding: 15px;
            border-bottom: 1px solid var(--color-border);
        }
        
        .eventos-table tr:hover {
            background-color: var(--color-light-gray);
        }
        
        /* Estados cliqueables como en el HTML original */
        .estado-activo {
            background-color: var(--color-success);
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            display: inline-block;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .estado-activo:hover {
            opacity: 0.8;
            transform: scale(1.05);
        }
        
        .estado-inactivo {
            background-color: var(--color-danger);
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            display: inline-block;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .estado-inactivo:hover {
            opacity: 0.8;
            transform: scale(1.05);
        }
        
        /* Botones de acciones */
        .acciones {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        
        .btn-editar {
            background-color: var(--color-warning);
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 12px;
            transition: all 0.3s;
            display: inline-block;
        }
        
        .btn-editar:hover {
            background-color: #e68a00;
            transform: translateY(-2px);
        }
        
        .btn-eliminar {
            background-color: var(--color-danger);
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 12px;
            transition: all 0.3s;
            display: inline-block;
        }
        
        .btn-eliminar:hover {
            background-color: #d32f2f;
            transform: translateY(-2px);
        }
        
        /* Botones de navegación */
        .nav-links {
            margin-top: 20px;
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        
        .btn-nav {
            background-color: var(--color-primary);
            color: var(--color-black);
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-block;
        }
        
        .btn-nav:hover {
            background-color: #f88a9d;
            transform: translateY(-2px);
        }
        
        /* Footer */
        footer {
            background-color: var(--color-primary);
            padding: 40px 30px;
            text-align: center;
            margin-top: 50px;
        }
        
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .copyright {
            color: var(--color-black);
            font-weight: 500;
            border-top: 2px solid var(--color-black);
            padding-top: 25px;
            width: 100%;
            font-size: 18px;
        }
        
        @media (max-width: 768px) {
            .top-bar {
                padding: 15px 20px;
            }
            
            .panel-header h2 {
                font-size: 28px;
            }
            
            .breadcrumb {
                padding: 0 20px;
            }
            
            .container {
                padding: 0 20px;
            }
            
            .boleteria-container {
                padding: 15px;
            }
            
            .acciones {
                flex-direction: column;
                gap: 5px;
            }
            
            footer {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

    <!-- Encabezado -->
    <div class="top-bar">
        <div class="showpass" onclick="window.location.href='index.jsp'">SHOWPASS</div>
        <div class="profile-section">
            <div class="notification-icon">
                🔔
                <div class="notification-badge">3</div>
            </div>
            <div class="profile">
                <div class="profile-icon">A</div>
                <span>Administrador</span>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="panel-header">
            <h2>📋 EVENTOS REGISTRADOS</h2>
        </div>

        <div class="boleteria-container">
            <div class="table-container">
                <table class="eventos-table">
                    <thead>
                        <tr>
                            <th>Nombre</th>
                            <th>Fecha</th>
                            <th>Lugar</th>
                            <th>Precio</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Evento> eventos = (List<Evento>) request.getAttribute("eventos");
                            if (eventos != null) {
                                for (Evento e : eventos) {
                                    // Determinar la clase CSS según el estado
                                    String estadoClass = "activo".equals(e.getEstado()) ? "estado-activo" : "estado-inactivo";
                                    String estadoTexto = "activo".equals(e.getEstado()) ? "Activo" : "Inactivo";
                                    // Determinar el valor contrario para cambiar
                                    String nuevoEstado = "activo".equals(e.getEstado()) ? "inactivo" : "activo";
                        %>
                            <tr>
                                <td><%= e.getNombre() %></td>
                                <td><%= e.getFecha() %></td>
                                <td><%= e.getLugar() %></td>
                                <td><%= e.getPrecio() %></td>
                                <!-- ESTADO CLIQUEABLE - Como en el HTML original -->
                                <td>
                                    <a href="EventoServlet?accion=estado&id=<%= e.getId() %>&valor=<%= nuevoEstado %>" 
                                       class="<%= estadoClass %>"
                                       onclick="return confirm('¿Cambiar estado a <%= nuevoEstado %>?')">
                                        <%= estadoTexto %>
                                    </a>
                                </td>
                                <!-- ACCIONES: Solo Editar y Eliminar -->
                                <td class="acciones">
                                    <a href="EventoServlet?accion=editar&id=<%= e.getId() %>" class="btn-editar">✏ Editar</a>
                                    <a href="EventoServlet?accion=eliminar&id=<%= e.getId() %>" class="btn-eliminar" onclick="return confirm('¿Eliminar este evento?')">❌ Eliminar</a>
                                </td>
                            </tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>
            </div>

            <div class="nav-links">
                <a href="registrarEvento.jsp" class="btn-nav">➕ Nuevo evento</a>
                <a href="index.jsp" class="btn-nav">⬅ Volver</a>
            </div>
        </div>
    </div>

    <footer>
        <div class="footer-content">
            <div class="copyright">
                <p>&copy; 2025 SHOWPASS - Todos los derechos reservados.</p>
            </div>
        </div>
    </footer>

</body>
</html>