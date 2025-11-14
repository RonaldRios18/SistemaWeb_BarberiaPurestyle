package controlador;

import java.io.IOException;
import java.util.List;

import javax.persistence.Id;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Barbero;
import model.Sede;
import dao.DaoSede;
/**
 * Servlet implementation class ServletSede
 */
@WebServlet("/gestionSede")
public class ServletSede extends HttpServlet {
	private static final long serialVersionUID = 1L;
       DaoSede daos= new DaoSede();
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletSede() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		if(mimenu.equalsIgnoreCase("Sede")) {
			switch (miaccion) {
			case "Agregar":
				RegistrarSede(request, response);
				ListarSedes(request, response);		
				request.getRequestDispatcher("Mant/MantSede.jsp").forward(request, response);
				break;
			case "Actualizar":
				ActualizarSede(request, response);
				ListarSedes(request, response);	
				request.getRequestDispatcher("Mant/MantSede.jsp").forward(request, response);
				break;
			case "ListaSedes":
				ListarSedes(request, response);
				request.getRequestDispatcher("Mant/MantSede.jsp").forward(request, response);
				break;
			case "Editar":
				EditarSede(request, response);
				
				request.getRequestDispatcher("Mant/MantSede.jsp").forward(request, response);

				break;
			case "Eliminar":
				EliminarSede(request, response);
				request.getRequestDispatcher("Mant/MantSede.jsp").forward(request, response);
				break;
			
			case "ListaUbicaciones":
				ListarSedes(request, response);
			request.getRequestDispatcher("SeccionUbicaciones.jsp").forward(request, response);
			break;
			default:
			
				
				request.getRequestDispatcher("Index.jsp").forward(request, response);
				break;
			}
		}
		
		
		
		
		
		
	}

	private void EliminarSede(HttpServletRequest request, HttpServletResponse response) {
		int codibar=Integer.parseInt(request.getParameter("id_sede"));
		try {
			daos.EliminarSede(codibar);
		} catch (Exception e) {
			// TODO: handle exception
		}
		
		ListarSedes(request, response);
	}

	private void EditarSede(HttpServletRequest request, HttpServletResponse response) {
		int codisede=Integer.parseInt(request.getParameter("id_sede"));
		Sede obj=daos.BuscarSedePorCodigo(codisede);
		request.setAttribute("misede", obj);
	
		ListarSedes(request, response);
	}

	private void ActualizarSede(HttpServletRequest request, HttpServletResponse response) {
		Sede objse=new Sede();
		int IDSEDE;
		String IMGSEDE,NOMSEDE,direccion,UrlUbicacion;
	
		IDSEDE = Integer.parseInt(request.getParameter("id_sede"));
	IMGSEDE=request.getParameter("urlImagenSede");
	NOMSEDE=request.getParameter("nom_sede");
	direccion=request.getParameter("direccion");
	UrlUbicacion=request.getParameter("ubicacion");
		
	
		objse.setID_SEDE(IDSEDE);
		objse.setIMG_SEDE(IMGSEDE);
		objse.setNOM_SEDE(NOMSEDE);
		objse.setDireccion(direccion);
objse.setUrl_Ubicacion(UrlUbicacion);		
		
	daos.ActualizarSede(objse);
				
		
	}

	private void RegistrarSede(HttpServletRequest request, HttpServletResponse response) {
		Sede objse=new Sede();
	
		String IMGSEDE,NOMSEDE,direccion,UrlUbicacion;
	
	
	IMGSEDE=request.getParameter("urlImagenSede");
	NOMSEDE=request.getParameter("nom_sede");
	direccion=request.getParameter("direccion");
	UrlUbicacion=request.getParameter("ubicacion");
		
	
		
		objse.setIMG_SEDE(IMGSEDE);
		objse.setNOM_SEDE(NOMSEDE);
		objse.setDireccion(direccion);
objse.setUrl_Ubicacion(UrlUbicacion);		
		
	daos.RegistrarSede(objse);
	
		
	}

	private void ListarSedes(HttpServletRequest request, HttpServletResponse response) {
		List<Sede>listasede=daos.ListarSedes();
		try {
			request.setAttribute("listadsedes", listasede);
		} catch (Exception e) {
			System.out.println("Error al listar Barberos: " + e.getMessage());
		}
	}

}
