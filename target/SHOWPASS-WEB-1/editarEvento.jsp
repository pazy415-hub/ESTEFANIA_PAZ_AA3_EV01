<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.Evento" %>

<%
    Evento e = (Evento) request.getAttribute("evento");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SHOWPASS - Editar Evento</title>
    <style>
        :root {
            --color-primary: #f99aaa;
            --color-white: #ffffff;
            --color-light-gray: #f5f5f5;
            --color-black: #000000;
            --color-dark-gray: #777;
            --color-border: #e0e0e0;
            --color-warning: #ff9800;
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
            min-height: 100vh;
        }
        
        .top-bar {
            background-color: var(--color-black);
            color: var(--color-white);
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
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
        .container {
            max-width: 600px;
            margin: 0 auto;
            padding: 0 25px;
        }
        
        .editar-container {
            background-color: var(--color-white);
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 50px;
            text-align: center;
        }
        
        .editar-container h2 {
            margin-bottom: 25px;
            color: var(--color-black);
            font-size: 28px;
        }
        
        input {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid var(--color-border);
            border-radius: 6px;
            font-size: 14px;
            box-sizing: border-box;
        }
        
        input:focus {
            outline: none;
            border-color: var(--color-primary);
            box-shadow: 0 0 0 3px rgba(249, 154, 170, 0.2);
        }
        
        button {
            width: 100%;
            padding: 12px;
            background-color: var(--color-primary);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            margin-top: 10px;
            transition: all 0.3s;
        }
        
        button:hover {
            background-color: var(--color-primary);
            transform: translateY(-2px);
        }
        
        .link-volver {
            display: block;
            margin-top: 20px;
            color: var(--color-primary);
            text-decoration: none;
            font-size: 14px;
        }
        
        .link-volver:hover {
            text-decoration: underline;
        }
        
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
            padding-top: 25px;
            width: 100%;
            font-size: 18px;
        }
        
        @media (max-width: 768px) {
            .top-bar {
                padding: 15px 20px;
            }
            
            .showpass {
                font-size: 20px;
            }
            
            .breadcrumb {
                padding: 0 20px;
            }
            
            .container {
                padding: 0 20px;
            }
            
            .editar-container {
                padding: 25px;
            }
        }
    </style>
</head>
<body>

    <div class="top-bar">
        <div class="showpass">SHOWPASS</div>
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
        <div class="editar-container">
            <h2>✏ Editar Evento</h2>

            <!-- FORMULARIO ORIGINAL SIN NINGÚN CAMBIO -->
            <form action="EventoServlet" method="post">

                <!-- ID oculto -->
                <input type="hidden" name="id" value="<%= e.getId() %>">

                <input type="text" name="nombre" value="<%= e.getNombre() %>" placeholder="Nombre del evento" required>
                <input type="date" name="fecha" value="<%= e.getFecha() %>" required>
                <input type="text" name="lugar" value="<%= e.getLugar() %>" placeholder="Lugar" required>
                <input type="text" name="precio" value="<%= e.getPrecio() %>" placeholder="Precio" required>

                <button type="submit">Actualizar</button>

            </form>

            <a href="EventoServlet" class="link-volver">⬅ Volver</a>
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