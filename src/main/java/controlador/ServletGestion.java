package controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DaoAdmin;
import model.Admin;

/**
 * Servlet implementation class ServletGestion
 */
@WebServlet("/gestionadmin")
public class ServletGestion extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DaoAdmin da=new DaoAdmin();
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletGestion() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		if(mimenu.equalsIgnoreCase("Acceder")) {
			switch (miaccion) {
			case "Login":
				IniciarSesion(request, response);
				break;
			case "Salir":
				CerrarSesion(request, response);
				break;
			default:
				break;
			}
		}
		

		
		
		
		
		
	}


	
	
	private void CerrarSesion(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getSession().invalidate();
		request.getRequestDispatcher("LoginGestion.jsp").forward(request, response);
	}

	private void IniciarSesion(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String  usua, passa;
		usua=request.getParameter("txtUsuario");
		passa=request.getParameter("txtPassword");
		if(usua==null || usua==null) {
			request.setAttribute("error", "Error: Campos Vacios");
			request.getRequestDispatcher("LoginGestion.jsp").forward(request, response);
			return;
		}
		Admin ad =da.accediendoAlSistema(usua, passa);
		if(ad!=null) {
			request.getSession().setAttribute("admin", ad);
			request.getRequestDispatcher("Mant/Principal.jsp").forward(request, response);
		}else
		{
			  //mensaje de error
				request.getSession().setAttribute("titulo", "ERROR");
				request.getSession().setAttribute("mensaje", "Usuario o contrase�a incorrecto");
				request.getSession().setAttribute("icon", "error");
				System.out.println("Error");
				request.getRequestDispatcher("LoginGestion.jsp").forward(request, response);
			}
				
			}
			
			
		
	}

	
	
	
	
	
	

