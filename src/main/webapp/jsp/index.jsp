<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>LADY'S SPA - Inicio</title>
  <link rel="stylesheet" href="../static/imagenes.css">
  <style>
    .header {
      background: #f06292;
      color: #fff;
      display: flex;
      align-items: center;
      padding: 20px 40px;
      justify-content: space-between;
    }
    .header img {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    .title {
      font-size: 2.2em;
      font-weight: bold;
      margin-bottom: 0;
    }
    .subtitle {
      font-size: 1.2em;
      color: #fff;
      margin-top: 0;
    }
    .nav {
      background: #f8bbd0;
      padding: 10px 0;
      text-align: center;
    }
    .nav a {
      color: #333;
      font-weight: bold;
      font-size: 1.1em;
      margin: 0 25px;
      text-decoration: none;
      padding: 8px 18px;
      border-radius: 20px;
      transition: background 0.2s;
    }
    .nav a:hover {
      background: #f06292;
      color: #fff;
    }
    .hero {
      background: #f5e1f2;
      padding: 60px 0 40px 0;
      text-align: center;
      border-radius: 0 0 40px 40px;
    }
    .hero h1 {
      color: #e91e63;
      font-size: 2.5em;
      margin-bottom: 10px;
    }
    .hero p {
      color: #ad1457;
      font-size: 1.3em;
      margin-bottom: 30px;
    }
    .hero img {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      margin-bottom: 20px;
    }
    .hero .btn {
      background: #e91e63;
      color: #fff;
      font-size: 1.1em;
      border: none;
      border-radius: 25px;
      padding: 15px 40px;
      cursor: pointer;
      transition: background 0.2s;
      margin-top: 20px;
    }
    .hero .btn:hover {
      background: #c2185b;
    }
  </style>
</head>
<body>
  <div class="header">
    <img src="../static/imagenes/logo-ladysspa.jpg" alt="Logo Lady's Spa" />
    <div>
      <div class="title">LADY'S SPA</div>
      <div class="subtitle">Luce siempre Bella</div>
    </div>
    <img src="../static/imagenes/logo-ladysspa.jpg" alt="Logo Lady's Spa" />
  </div>
  <div class="nav">
    <a href="/ladyspa/jsp/index.jsp">Inicio</a>
    <a href="/ladyspa/jsp/servicios.jsp">Servicios</a>
    <a href="/ladyspa/jsp/login.jsp">Iniciar Sesión</a>
    <a href="/ladyspa/jsp/registro.jsp">Registrarse</a>
    <a href="/ladyspa/reservas">Agendar Cita</a>
  </div>
  <div class="hero">
    <img src="../static/imagenes/logo-ladysspa.jpg" alt="Logo Lady's Spa" />
    <h1>Bienvenida a Lady's Spa</h1>
    <p>Tu espacio para consentirte y lucir siempre bella.</p>
    <a href="/ladyspa/jsp/servicios.jsp" class="btn">Ver Servicios</a>
  </div>
</body>
</html>
