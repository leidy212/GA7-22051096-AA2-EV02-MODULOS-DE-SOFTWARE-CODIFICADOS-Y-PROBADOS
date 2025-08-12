<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>Agendar Cita - LADY'S SPA</title>
  <link rel="stylesheet" href="/ladyspa/static/imagenes.css">
  <style>
    .main-container {
      display: flex;
      justify-content: center;
      gap: 40px;
      padding: 40px 0;
    }
    .form-container {
      max-width: 400px;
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
    input, select {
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
    .reservas-list {
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.08);
      border: 2px solid #f8bbd0;
      padding: 20px;
      min-width: 260px;
      max-height: 420px;
      overflow-y: auto;
    }
    .reservas-list h4 {
      color: #e91e63;
      margin-bottom: 15px;
      text-align: center;
    }
    .reservas-list ul {
      list-style: none;
      padding: 0;
      margin: 0;
    }
    .reservas-list li {
      margin-bottom: 10px;
      color: #ad1457;
      font-size: 1em;
      border-bottom: 1px solid #f8bbd0;
      padding-bottom: 6px;
    }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <div class="main-container">
    <section class="form-container">
      <div class="form-logo">
        <img src="../static/imagenes/logo-ladysspa.jpg" alt="Logo Lady's Spa" />
      </div>
      <h3>Agendar Cita</h3>
      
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
      
      <form method="post" action="/ladyspa/agendar">
        <label for="nombre">Nombre completo</label>
        <input type="text" id="nombre" name="nombre" required />
        <label for="email">Correo electrónico</label>
        <input type="email" id="email" name="email" required />
        <label for="servicio">Servicio</label>
        <select id="servicio" name="servicio" required>
          <option value="">Selecciona un servicio</option>
          <option value="Manicure y Pedicure">Manicure y Pedicure</option>
          <option value="Pestañas pelo a pelo">Pestañas pelo a pelo</option>
          <option value="Cejas">Cejas</option>
        </select>
        <label for="fecha">Fecha (YYYY/MM/DD)</label>
        <input type="text" id="fecha" name="fecha" maxlength="10" required pattern="\d{4}/\d{2}/\d{2}" placeholder="YYYY/MM/DD" />
        <label for="hora">Hora</label>
        <select id="hora" name="hora" required>
          <option value="09:00">09:00</option>
          <option value="10:00">10:00</option>
          <option value="11:00">11:00</option>
          <option value="12:00">12:00</option>
          <option value="14:00">14:00</option>
          <option value="15:00">15:00</option>
          <option value="16:00">16:00</option>
          <option value="17:00">17:00</option>
        </select>
        <button type="submit">Reservar Cita</button>
      </form>
    </section>
    <aside class="reservas-list">
      <h4>Reservas</h4>
      <ul>
        <%
          java.util.List<String> reservasInfo = (java.util.List<String>) request.getAttribute("reservasInfo");
          if (reservasInfo != null && !reservasInfo.isEmpty()) {
            for (String info : reservasInfo) {
        %>
          <li><%= info %></li>
        <%
            }
          } else {
        %>
          <li>No hay reservas disponibles</li>
        <%
          }
        %>
      </ul>
    </aside>
  </div>
</body>
</html>
