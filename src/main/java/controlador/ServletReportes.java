package controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.DaoReportes;

import java.util.List;
import java.util.ArrayList;

import reportes.DTOBoletasXCliente;
import reportes.DTOXReportes;
import model.Barbero;
import model.Cliente;
import model.Sede;
import model.Servicio;
/**
 * Servlet implementation class ServletReportes
 */
@WebServlet("/gestionReportes")
public class ServletReportes extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	//declaramos y creamos un objeto de tipo daoListado
	DaoReportes daoR= new DaoReportes();
	
	
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletReportes() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String accion=request.getParameter("accion");
		
		
		
		switch(accion) {
		case "ListarReportes":
			listarReservas(request,response);
			request.getRequestDispatcher("ListaReservasXCliente.jsp").forward(request, response);
			break;
		case "listarBoletas":
			listarBoletas(request,response);
		
		}
		
		
		


	}

	private void listarBoletas(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String parametroCodCli = request.getParameter("codCli"); // Obtener codCli del parámetro
		int codCli = 0; // Inicializar codCli

		// Verificar si el parámetro no es nulo y no está vacío
		if(parametroCodCli != null && !parametroCodCli.isEmpty()) {
			codCli = Integer.parseInt(parametroCodCli); // Convertir a entero
			System.out.println("DEBUG: Listando boletas para cliente ID (desde parámetro): " + codCli);
		} else {
		    // Manejamos el caso donde no se proporciona codCli en el parámetro
		    System.out.println("DEBUG: No se encontró codCli para listar boletas en el parámetro.");
		    request.setAttribute("mensaje", "Por favor, especifique un código de cliente para listar boletas.");
		    request.getRequestDispatcher("error.jsp").forward(request, response); 
		    return; 
		}


		if(codCli >= 1000) { 
			List<DTOBoletasXCliente> listaBoletasConDetalle = daoR.listarBoletasConDetalleXCliente(codCli);
			System.out.println(" Número de líneas de detalle de boletas encontradas: " + (listaBoletasConDetalle != null ? listaBoletasConDetalle.size() : "0"));

			request.setAttribute("listaBoletasConDetalle", listaBoletasConDetalle);
			request.getRequestDispatcher("ListaBoletasXCliente.jsp").forward(request, response);
		} else {
            System.out.println(" ID de cliente de boleta inválido: " + codCli);
            request.setAttribute("mensaje", "El código de cliente proporcionado para boletas es inválido.");
            request.getRequestDispatcher("error.jsp").forward(request, response); 
        }
	}

	private void listarReservas(HttpServletRequest request, HttpServletResponse response) {
		String parametroCodCli=request.getParameter("codCli");
		int codCli=0;
		
		
		
		
		if(parametroCodCli!=null && !parametroCodCli.isEmpty()) {
			codCli=Integer.parseInt(parametroCodCli);
			
			
		}
		
		//validamos
		if(codCli>=1000) {
			List<DTOXReportes>listame=daoR.listacomprasXCliente(codCli);
		
		request.setAttribute("listaReservas",listame);
	
		}
		
	
		
		
	}
}
