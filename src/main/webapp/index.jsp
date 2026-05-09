<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SHOWPASS - Sistema de Gestión de Eventos</title>
    <style>
        /* ============================================ */
        /* ESTILOS HEREDADOS DEL DISEÑO ORIGINAL        */
        /* ============================================ */
        
        :root {
            --color-primary: #f99aaa;
            --color-white: #ffffff;
            --color-light-gray: #f5f5f5;
            --color-black: #000000;
            --color-dark-gray: #777;
            --color-border: #e0e0e0;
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
        
        /* ============================================ */
        /* ENCABEZADO - MISMO ESTILO QUE EL ORIGINAL    */
        /* ============================================ */
        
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
        
        /* ============================================ */
        /* CONTENEDOR PRINCIPAL                         */
        /* ============================================ */
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            flex-grow: 1;
            width: 100%;
            padding: 0 25px;
        }
        
        /* ============================================ */
        /* PANEL DE BIENVENIDA / ÍNDICE                 */
        /* ============================================ */
        
        .welcome-panel {
            background-color: var(--color-primary);
            color: var(--color-black);
            padding: 50px 30px;
            border-radius: 12px;
            margin-bottom: 40px;
            text-align: center;
            width: 100%;
        }
        
        .welcome-panel h1 {
            font-size: 48px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        
        .welcome-panel h3 {
            font-size: 24px;
            font-weight: normal;
            margin-bottom: 30px;
        }
        
        /* ============================================ */
        /* TARJETAS DE OPCIONES (BOTONES)               */
        /* ============================================ */
        
        .cards-container {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
            margin-bottom: 50px;
        }
        
        .option-card {
            background-color: var(--color-white);
            border-radius: 12px;
            padding: 40px 30px;
            text-align: center;
            text-decoration: none;
            color: var(--color-black);
            transition: all 0.3s ease;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            flex: 1;
            min-width: 250px;
            max-width: 300px;
        }
        
        .option-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }
        
        .option-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }
        
        .option-card h3 {
            font-size: 24px;
            margin-bottom: 10px;
            color: var(--color-black);
        }
        
        .option-card p {
            color: var(--color-dark-gray);
            font-size: 14px;
        }
        
        /* ============================================ */
        /* FOOTER                                       */
        /* ============================================ */
        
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
        
        /* ============================================ */
        /* RESPONSIVE - VERSIÓN MÓVIL                   */
        /* ============================================ */
        
        @media (max-width: 768px) {
            .top-bar {
                padding: 15px 20px;
            }
            
            .welcome-panel h1 {
                font-size: 32px;
            }
            
            .welcome-panel h3 {
                font-size: 18px;
            }
            
            .breadcrumb {
                padding: 0 20px;
            }
            
            .container {
                padding: 0 20px;
            }
            
            .option-card {
                min-width: 200px;
                padding: 30px 20px;
            }
            
            footer {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

<!-- ============================================ -->
<!-- ENCABEZADO - MISMO ESTILO QUE EL HTML ORIGINAL -->
<!-- ============================================ -->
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

<!-- ============================================ -->
<!-- CONTENEDOR PRINCIPAL                         -->
<!-- ============================================ -->
<div class="container">
    
    <!-- PANEL PRINCIPAL DE BIENVENIDA -->
    <div class="welcome-panel">
        <h1>SHOWPASS</h1>
    </div>
    
    <!-- TARJETAS DE OPCIONES -->
    <div class="cards-container">
        
        <!-- NOTA: Este botón redirige al Servlet que lista todos los eventos -->
        <a class="option-card" href="EventoServlet">
            <div class="option-icon">📋</div>
            <h3>Ver Eventos</h3>
            <p>Consulta, edita y gestiona todos los eventos registrados</p>
        </a>
        
        <!-- NOTA: Este botón redirige al formulario para registrar nuevos eventos -->
        <a class="option-card" href="registrarEvento.jsp">
            <div class="option-icon">➕</div>
            <h3>Registrar Evento</h3>
            <p>Agrega nuevos eventos con todos sus detalles</p>
        </a>
        
    </div>
    
</div>

<!-- ============================================ -->
<!-- FOOTER                                       -->
<!-- ============================================ -->
<footer>
    <div class="footer-content">
        <div class="copyright">
            <p>&copy; 2025 SHOWPASS - Todos los derechos reservados.</p>
        </div>
    </div>
</footer>

</body>
</html>