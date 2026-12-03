
package servlet;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;

import dao.DAOFactory;
import entidades.Sucursal;
import interfaces.SucursalInterface;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        listar(request, response);
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("txtNombre");
        String region = request.getParameter("txtRegion");
        String provincia = request.getParameter("txtProvincia");
        String distrito = request.getParameter("txtDistrito");
        String direccion = request.getParameter("txtDireccion");
        String gerente = request.getParameter("txtGerente");
        String dni = request.getParameter("txtDni");
        String estado = request.getParameter("cboEstado");

        // Validacion de campos obligatorios

        if (vacio(nombre) || vacio(region)
                || vacio(provincia) || vacio(distrito)
                || vacio(direccion) || vacio(gerente)
                || vacio(dni)) {

            request.setAttribute("error",
                    "Complete todos los campos obligatorios.");

            listar(request, response);
            return;
        }

        // Validacion del DNI

        if (!dni.matches("[0-9]{8}")) {

            request.setAttribute("error",
                    "El DNI debe tener 8 digitos numericos.");

            listar(request, response);
            return;
        }

        // Validacion de longitud

        if (nombre.length() > 100 || region.length() > 50
                || provincia.length() > 50
                || distrito.length() > 50
                || direccion.length() > 200
                || gerente.length() > 150) {

            request.setAttribute("error",
                    "Uno de los campos supera la longitud permitida.");

            listar(request, response);
            return;
        }

        // Validacion del estado

        if (!"true".equals(estado)
                && !"false".equals(estado)) {

            request.setAttribute("error",
                    "Seleccione el estado de la sucursal.");

            listar(request, response);
            return;
        }

        // Asignacion de datos a la entidad

        Sucursal sucursal = new Sucursal();

        sucursal.setNombre(nombre.trim());
        sucursal.setRegion(region.trim());
        sucursal.setProvincia(provincia.trim());
        sucursal.setDistrito(distrito.trim());
        sucursal.setDireccion(direccion.trim());
        sucursal.setGerente(gerente.trim());
        sucursal.setDniGerente(dni);

        sucursal.setFechaRegistro(
                Date.valueOf(LocalDate.now()));

        sucursal.setEstado(Boolean.parseBoolean(estado));

        // Implementacion del patron DAO

        DAOFactory dao = DAOFactory.getDaoFactory(
                DAOFactory.MYSQL);

        SucursalInterface sucursalInterface =
                dao.getSucursal();

        int resultado =
                sucursalInterface.registrar(sucursal);

        if (resultado == 1) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/SucursalServlet?registro=ok");

        } else {

            request.setAttribute("error",
                    "No se pudo registrar la sucursal.");

            listar(request, response);
        }
    }

    private void listar(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        DAOFactory dao = DAOFactory.getDaoFactory(
                DAOFactory.MYSQL);

        SucursalInterface sucursalInterface =
                dao.getSucursal();

        if ("ok".equals(request.getParameter("registro"))) {
            request.setAttribute("mensaje",
                    "Sucursal registrada correctamente.");
        }

        try {

            request.setAttribute("sucursales",
                    sucursalInterface.listar());

        } catch (Exception e) {

            request.setAttribute("error",
                    "No se pudo obtener el listado de sucursales.");
        }

        request.getRequestDispatcher("/sucursal.jsp")
                .forward(request, response);
    }

    private boolean vacio(String texto) {

        return texto == null || texto.trim().isEmpty();
    }
}
	