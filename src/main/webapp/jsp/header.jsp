<%@ page contentType="text/html; charset=UTF-8" %>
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
  body {
    margin: 0;
    font-family: 'Arial', sans-serif;
    background: #fce4ec;
  }
</style>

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
