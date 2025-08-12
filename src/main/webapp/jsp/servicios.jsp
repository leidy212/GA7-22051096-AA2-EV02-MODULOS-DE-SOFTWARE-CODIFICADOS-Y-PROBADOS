<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>Servicios - LADY'S SPA</title>
  <link rel="stylesheet" href="/ladyspa/static/imagenes.css">
  <style>
    .servicios-container {
      background: #f5e1f2;
      padding: 40px 0;
      display: flex;
      justify-content: center;
      gap: 30px;
    }
    .servicio-card {
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.08);
      padding: 30px 20px;
      width: 260px;
      text-align: center;
      border: 2px solid #f8bbd0;
    }
    .servicio-card img {
      width: 120px;
      height: 120px;
      border-radius: 20px;
      object-fit: cover;
      margin-bottom: 15px;
    }
    .servicio-card h3 {
      color: #e91e63;
      font-size: 1.3em;
      margin-bottom: 10px;
    }
    .servicio-card p {
      color: #ad1457;
      font-size: 1em;
      margin-bottom: 0;
    }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <div class="servicios-container">
    <div class="servicio-card">
      <img src="../static/imagenes/cejas.jpg" alt="Cejas" />
      <h3>Laminado de Cejas</h3>
      <p>Cejas perfectas y definidas.</p>
    </div>
    <div class="servicio-card">
      <img src="../static/imagenes/manicure-pedicure.jpg" alt="Manicure y Pedicure" />
      <h3>Manicure y Pedicure</h3>
      <p>Cuidado y embellecimiento de tus manos y pies.</p>
    </div>
    <div class="servicio-card">
      <img src="../static/imagenes/pestanas.jpg" alt="Pestañas" />
      <h3>Lifting de Pestañas</h3>
      <p>Luce una mirada perfecta.</p>
    </div>
  </div>
</body>
</html>
