<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="bembos.model.Sucursal" %>
<%
    List<Sucursal> sucursales = (List<Sucursal>) request.getAttribute("sucursales");
    String error = (String) request.getAttribute("error");
    boolean guardado = "1".equals(request.getParameter("ok"));
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestión de sucursales | Bembos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark" style="background:#c8102e">
    <div class="container">
        <span class="navbar-brand fw-bold">BEMBOS | Gestión de sucursales</span>
    </div>
</nav>

<main class="container py-4">
    <div class="row mb-3">
        <div class="col">
            <h1 class="h3 fw-bold">Registro de sucursales</h1>
            <p class="text-secondary">Ingresa los datos de una nueva sucursal.</p>
        </div>
    </div>

    <% if (guardado) { %>
        <div class="alert alert-success">¡Sucursal registrada correctamente!</div>
    <% } %>
    <% if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
    <% } %>

    <div class="card shadow-sm mb-4">
        <div class="card-header bg-white fw-semibold">Datos de la sucursal</div>
        <div class="card-body">
            <form action="<%= request.getContextPath() %>/SucursalServlet" method="post">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Nombre de la sucursal *</label>
                        <input class="form-control" type="text" name="nombre" maxlength="100" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Región *</label>
                        <input class="form-control" type="text" name="region" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Provincia *</label>
                        <input class="form-control" type="text" name="provincia" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Distrito *</label>
                        <input class="form-control" type="text" name="distrito" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Dirección *</label>
                        <input class="form-control" type="text" name="direccion" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Gerente asignado *</label>
                        <input class="form-control" type="text" name="gerente" required>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">DNI del gerente *</label>
                        <input class="form-control" type="text" name="dniGerente"
                               inputmode="numeric" pattern="[0-9]{8}" maxlength="8"
                               minlength="8" placeholder="8 dígitos" required>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Estado *</label>
                        <select class="form-select" name="estado" required>
                            <option value="">Selecciona...</option>
                            <option value="true">Abierto</option>
                            <option value="false">Cerrado</option>
                        </select>
                    </div>
                </div>
                <div class="mt-4">
                    <button class="btn btn-danger px-4" type="submit">Registrar sucursal</button>
                    <button class="btn btn-outline-secondary" type="reset">Limpiar</button>
                </div>
                <small class="text-secondary d-block mt-2">* Campos obligatorios. La fecha se registra automáticamente.</small>
            </form>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white fw-semibold">Sucursales registradas</div>
        <div class="table-responsive">
            <table class="table table-striped table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th><th>Sucursal</th><th>Región</th><th>Provincia</th>
                        <th>Distrito</th><th>Dirección</th><th>Fecha</th>
                        <th>Gerente</th><th>DNI</th><th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                <% if (sucursales == null || sucursales.isEmpty()) { %>
                    <tr><td colspan="10" class="text-center text-secondary py-4">
                        Todavía no hay sucursales registradas.
                    </td></tr>
                <% } else { for (Sucursal s : sucursales) { %>
                    <tr>
                        <td><%= s.getIdSucursal() %></td>
                        <td><%= s.getNombre() %></td>
                        <td><%= s.getRegion() %></td>
                        <td><%= s.getProvincia() %></td>
                        <td><%= s.getDistrito() %></td>
                        <td><%= s.getDireccion() %></td>
                        <td><%= s.getFechaRegistro() == null ? "" : s.getFechaRegistro().toString().replace('T', ' ') %></td>
                        <td><%= s.getGerente() %></td>
                        <td><%= s.getDniGerente() %></td>
                        <td>
                            <% if (s.isEstado()) { %>
                                <span class="badge text-bg-success">Abierto</span>
                            <% } else { %>
                                <span class="badge text-bg-secondary">Cerrado</span>
                            <% } %>
                        </td>
                    </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </div>
</main>
</body>
</html>
