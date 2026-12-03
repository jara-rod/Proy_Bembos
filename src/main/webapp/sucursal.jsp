
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="entidades.Sucursal" %>
<%@ page import="java.time.LocalDate" %>

<%!
    private String escapar(String texto) {
        if (texto == null) return "";
        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Bembos - Gestion de Sucursales</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f5f5f5;
        }

        .encabezado {
            background-color: #163e85;
            color: white;
        }

        .marca {
            color: #ffd325;
            font-size: 32px;
            font-weight: bold;
        }

        .titulo {
            color: #163e85;
        }

        .btn-bembos {
            background-color: #ffd325;
            color: #163e85;
            font-weight: bold;
        }

        .btn-bembos:hover {
            background-color: #edbd00;
            color: #163e85;
        }

        .tabla-bembos th {
            background-color: #163e85;
            color: white;
            white-space: nowrap;
        }
    </style>
</head>

<body>

    <nav class="navbar encabezado">
        <div class="container">
            <span class="marca">BEMBOS</span>
            <span>Gestion de sucursales</span>
        </div>
    </nav>

    <div class="container-fluid px-4 mt-4">

        <div class="card shadow-sm mb-4">

            <div class="card-body">

                <h4 class="titulo">Registro de sucursal</h4>

                <p class="text-muted">
                    Complete los datos solicitados.
                </p>

                <hr>

                <% if (request.getAttribute("mensaje") != null) { %>

                    <div class="alert alert-success">
                        <%= escapar((String) request.getAttribute("mensaje")) %>
                    </div>

                <% } %>

                <% if (request.getAttribute("error") != null) { %>

                    <div class="alert alert-danger">
                        <%= escapar((String) request.getAttribute("error")) %>
                    </div>

                <% } %>

                <form action="${pageContext.request.contextPath}/SucursalServlet"
                      method="post">

                    <div class="row">

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Nombre de la sucursal *
                            </label>
                            <input type="text"
                                   name="txtNombre"
                                   class="form-control"
                                   maxlength="100"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Region *
                            </label>
                            <input type="text"
                                   name="txtRegion"
                                   class="form-control"
                                   maxlength="50"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Provincia *
                            </label>
                            <input type="text"
                                   name="txtProvincia"
                                   class="form-control"
                                   maxlength="50"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Distrito *
                            </label>
                            <input type="text"
                                   name="txtDistrito"
                                   class="form-control"
                                   maxlength="50"
                                   required>
                        </div>

                        <div class="col-md-12 mb-3">
                            <label class="form-label">
                                Direccion *
                            </label>
                            <input type="text"
                                   name="txtDireccion"
                                   class="form-control"
                                   maxlength="200"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Gerente asignado *
                            </label>
                            <input type="text"
                                   name="txtGerente"
                                   class="form-control"
                                   maxlength="150"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                DNI del gerente *
                            </label>
                            <input type="text"
                                   name="txtDni"
                                   class="form-control"
                                   maxlength="8"
                                   minlength="8"
                                   pattern="[0-9]{8}"
                                   inputmode="numeric"
                                   title="Ingrese 8 digitos numericos"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Fecha de registro
                            </label>
                            <input type="date"
                                   class="form-control"
                                   value="<%= LocalDate.now() %>"
                                   readonly>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                Estado de la sucursal *
                            </label>

                            <select name="cboEstado"
                                    class="form-select"
                                    required>

                                <option value="">
                                    Seleccione estado
                                </option>

                                <option value="true">
                                    Abierto
                                </option>

                                <option value="false">
                                    Cerrado
                                </option>

                            </select>
                        </div>

                    </div>

                    <button type="submit"
                            class="btn btn-bembos">
                        Registrar sucursal
                    </button>

                    <button type="reset"
                            class="btn btn-secondary">
                        Limpiar
                    </button>

                </form>

            </div>

        </div>

        <div class="card shadow-sm mb-4">

            <div class="card-body">

                <h4 class="titulo">
                    Sucursales registradas
                </h4>

                <hr>

                <div class="table-responsive">

                    <table class="table table-bordered
                                  table-striped table-hover
                                  tabla-bembos">

                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Region</th>
                                <th>Provincia</th>
                                <th>Distrito</th>
                                <th>Direccion</th>
                                <th>Fecha de registro</th>
                                <th>Gerente</th>
                                <th>DNI</th>
                                <th>Estado</th>
                            </tr>
                        </thead>

                        <tbody>

                        <%
                            List<Sucursal> lista =
                                (List<Sucursal>)
                                request.getAttribute("sucursales");

                            if (lista != null && !lista.isEmpty()) {

                                for (Sucursal s : lista) {
                        %>

                            <tr>
                                <td><%= s.getIdSucursal() %></td>
                                <td><%= escapar(s.getNombre()) %></td>
                                <td><%= escapar(s.getRegion()) %></td>
                                <td><%= escapar(s.getProvincia()) %></td>
                                <td><%= escapar(s.getDistrito()) %></td>
                                <td><%= escapar(s.getDireccion()) %></td>
                                <td><%= s.getFechaRegistro() %></td>
                                <td><%= escapar(s.getGerente()) %></td>
                                <td><%= escapar(s.getDniGerente()) %></td>

                                <td>

                                    <% if (s.isEstado()) { %>

                                        <span class="badge bg-success">
                                            Abierto
                                        </span>

                                    <% } else { %>

                                        <span class="badge bg-danger">
                                            Cerrado
                                        </span>

                                    <% } %>

                                </td>
                            </tr>

                        <%
                                }
                            } else {
                        %>

                            <tr>
                                <td colspan="10" class="text-center">
                                    <% if (lista == null) { %>
                                        Listado no disponible.
                                    <% } else { %>
                                        No hay sucursales registradas.
                                    <% } %>
                                </td>
                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

            </div>

        </div>

    </div>

    <footer class="encabezado text-center py-3">

        Sistema de Gestion de Sucursales - Bembos

    </footer>

</body>
</html>
