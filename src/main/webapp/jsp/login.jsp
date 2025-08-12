<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>Iniciar Sesión - LADY'S SPA</title>
  <link rel="stylesheet" href="/ladyspa/static/imagenes.css">
  <style>
    .form-container {
      max-width: 400px;
      margin: 50px auto;
      background: #fff;
      padding: 30px;
      border-radius: 20px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.08);
      border: 2px solid #f8bbd0;
    }
    .form-logo {
      text-align: center;
      margin-bottom: 15px;
    }
    .form-logo img {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      object-fit: cover;
    }
    h3 {
      text-align: center;
      color: #e91e63;
      margin-bottom: 25px;
    }
    label {
      font-weight: bold;
      color: #ad1457;
    }
    input {
      padding: 10px 15px;
      border-radius: 10px;
      border: 1px solid #ccc;
      width: 100%;
      margin-bottom: 15px;
    }
    button {
      background: #e91e63;
      color: white;
      border: none;
      padding: 12px;
      border-radius: 25px;
      font-size: 1em;
      width: 100%;
      margin-bottom: 10px;
    }
    button:hover {
      background: #c2185b;
    }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <section class="form-container">
    <div class="form-logo">
      <img src="../static/imagenes/logo-ladysspa.jpg" alt="Logo Lady's Spa" />
    </div>
    <h3>Iniciar Sesión</h3>
    
    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %>
      <div style="color: red; text-align: center; margin-bottom: 15px; padding: 10px; background: #ffebee; border-radius: 5px;">
        <%= error %>
      </div>
    <% } %>
    
    <% String mensaje = (String) request.getAttribute("mensaje"); %>
    <% if (mensaje != null) { %>
      <div style="color: green; text-align: center; margin-bottom: 15px; padding: 10px; background: #e8f5e8; border-radius: 5px;">
        <%= mensaje %>
      </div>
    <% } %>
    
    <form method="post" action="/ladyspa/login">
      <label for="email">Correo electrónico</label>
      <input type="email" id="email" name="email" required />
      <label for="password">Contraseña</label>
      <input type="password" id="password" name="password" required />
      <button type="submit">Ingresar</button>
    </form>
  </section>
</body>
</html>
