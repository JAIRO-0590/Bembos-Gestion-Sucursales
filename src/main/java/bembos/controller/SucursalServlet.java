
package bembos.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

import bembos.dao.SucursalDAO;
import bembos.model.Sucursal;

@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {

    private final SucursalDAO dao = new SucursalDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        cargarListado(request);
        request.getRequestDispatcher("/index.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = limpiar(request.getParameter("nombre"));
        String region = limpiar(request.getParameter("region"));
        String provincia = limpiar(request.getParameter("provincia"));
        String distrito = limpiar(request.getParameter("distrito"));
        String direccion = limpiar(request.getParameter("direccion"));
        String gerente = limpiar(request.getParameter("gerente"));
        String dni = limpiar(request.getParameter("dniGerente"));
        String estadoTexto = request.getParameter("estado");

        if (nombre.isEmpty() || region.isEmpty()
                || provincia.isEmpty() || distrito.isEmpty()
                || direccion.isEmpty() || gerente.isEmpty()
                || dni.isEmpty() || estadoTexto == null
                || !dni.matches("[0-9]{8}")) {

            request.setAttribute("error",
                    "Completa todos los campos. El DNI debe contener exactamente 8 números.");

            cargarListado(request);

            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);

            return;
        }

        Sucursal s = new Sucursal();

        s.setNombre(nombre);
        s.setRegion(region);
        s.setProvincia(provincia);
        s.setDistrito(distrito);
        s.setDireccion(direccion);
        s.setGerente(gerente);
        s.setDniGerente(dni);
        s.setEstado(Boolean.parseBoolean(estadoTexto));

        if (dao.registrar(s)) {

            response.sendRedirect(
                    request.getContextPath() + "/SucursalServlet?ok=1");

        } else {

            request.setAttribute("error",
                    "No se pudo guardar. Revisa la conexión con MySQL.");

            cargarListado(request);

            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);
        }
    }

    private void cargarListado(HttpServletRequest request) {

        List<Sucursal> sucursales = dao.listar();
        request.setAttribute("sucursales", sucursales);
    }

    private String limpiar(String valor) {

        return valor == null ? "" : valor.trim();
    }
}
