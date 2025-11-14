package controlador;

import java.io.IOException;


import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DaoBarbero;
import dao.DaoListado;
import model.Barbero;
import model.Sede;

/**
 * Servlet implementation class ServletBarbero
 */
@WebServlet("/gestionbarbero")
public class ServletBarbero extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DaoBarbero daob= new DaoBarbero();
	DaoListado daolis=new DaoListado();
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletBarbero() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		if(mimenu.equalsIgnoreCase("Barbero")) {
			switch (miaccion) {
			case "Agregar":
				RegistrarBarbero(request, response);
				ListarBarberos(request, response);
				ListarSedes(request, response);
				request.getRequestDispatcher("Mant/MantBarbero.jsp").forward(request, response);
				break;
			case "Actualizar":
				ActualizarBarbero(request, response);
				ListarBarberos(request, response);
				ListarSedes(request, response);
				request.getRequestDispatcher("Mant/MantBarbero.jsp").forward(request, response);
				break;
			case "ListaGestion":
				ListarBarberos(request, response);
				ListarSedes(request, response);
				request.getRequestDispatcher("Mant/MantBarbero.jsp").forward(request, response);
				break;
			case "Editar":
				EditarBarbero(request, response);
				request.getRequestDispatcher("Mant/MantBarbero.jsp").forward(request, response);
				break;
			case "Eliminar":
				EliminarBarbero(request, response);
				request.getRequestDispatcher("Mant/MantBarbero.jsp").forward(request, response);
				break;
			default:
				request.getRequestDispatcher("Index.jsp").forward(request, response);
				break;
			}
		}
		
		
		
		
	}

	private void ActualizarBarbero(HttpServletRequest request, HttpServletResponse response) {
		Barbero objbarbe=new Barbero();
		Sede objse=new Sede();
		int codbar, codsede;
		String imgb, dni, apeb, nomb, telefob, correo;
		Double salario;
		codbar=Integer.parseInt(request.getParameter("id_barbero"));
		imgb=request.getParameter("urlimagenBarb");
		dni=request.getParameter("dni_barbero");
		apeb=request.getParameter("ape_barb");
		nomb=request.getParameter("nom_barb");
		telefob=request.getParameter("telefo_barb");
		correo=request.getParameter("correo_barb");
		salario=Double.parseDouble(request.getParameter("salario_barb"));
		codsede=Integer.parseInt(request.getParameter("idsede"));
		objse.setID_SEDE(codsede);
		objbarbe.setID_BARB(codbar);
		objbarbe.setIMG_BARB(imgb);
		objbarbe.setDNI_BARB(dni);
		objbarbe.setAPE_BARB(apeb);
		objbarbe.setNOMB_BARB(nomb);
		objbarbe.setTELEFO_BARB(telefob);
		objbarbe.setCORREO_BARB(correo);
		objbarbe.setSALARIO_BARB(salario);
		objbarbe.setID_SEDE(objse);
		daob.ActualizarBarbero(objbarbe);
	}

	private void ListarSedes(HttpServletRequest request, HttpServletResponse response) {
		List<Sede>sedeli=daolis.ListarSedes();
		try {
			request.setAttribute("Listasede", sedeli);
		} catch (Exception e) {
			System.out.println("Error al listar Sede: " + e.getMessage());
		}
	}

	private void RegistrarBarbero(HttpServletRequest request, HttpServletResponse response) {
		Barbero objbarbe=new Barbero();
		Sede objse=new Sede();
		int codsede;
		String imgb, dni, apeb, nomb, telefob, correo;
		Double salario;
		imgb=request.getParameter("urlimagenBarb");
		dni=request.getParameter("dni_barbero");
		apeb=request.getParameter("ape_barb");
		nomb=request.getParameter("nom_barb");
		telefob=request.getParameter("telefo_barb");
		correo=request.getParameter("correo_barb");
		salario=Double.parseDouble(request.getParameter("salario_barb"));
		codsede=Integer.parseInt(request.getParameter("idsede"));
		objse.setID_SEDE(codsede);
		
		objbarbe.setIMG_BARB(imgb);
		objbarbe.setDNI_BARB(dni);
		objbarbe.setAPE_BARB(apeb);
		objbarbe.setNOMB_BARB(nomb);
		objbarbe.setTELEFO_BARB(telefob);
		objbarbe.setCORREO_BARB(correo);
		objbarbe.setSALARIO_BARB(salario);
		objbarbe.setID_SEDE(objse);
		
		  // Establecer la fecha actual
		objbarbe.setFECHA_CONTRATACION(java.time.LocalDate.now().toString());
	
		daob.RegistrarBarbero(objbarbe);
	}

	private void EliminarBarbero(HttpServletRequest request, HttpServletResponse response) {
		int codibar=Integer.parseInt(request.getParameter("id"));
		try {
			daob.EliminarBarbero(codibar);
		} catch (Exception e) {
			// TODO: handle exception
		}
		ListarBarberos(request, response);
		ListarSedes(request, response);
	}

	private void EditarBarbero(HttpServletRequest request, HttpServletResponse response) {
		int codibar=Integer.parseInt(request.getParameter("id"));
		Barbero obj=daob.BuscarBarberoPorCodigo(codibar);
		request.setAttribute("mibarbero", obj);
		ListarBarberos(request, response);
		ListarSedes(request, response);
	}


	private void ListarBarberos(HttpServletRequest request, HttpServletResponse response) {
		List<Barbero>listabar=daob.ListarBarberos();
		try {
			request.setAttribute("Listabarberos", listabar);
		} catch (Exception e) {
			System.out.println("Error al listar Barberos: " + e.getMessage());
		}
	}

	
	
	
	
	
	
}
