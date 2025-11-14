package controlador;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DaoCliente;
import model.Cliente;

/**
 * Servlet implementation class ServletCliente
 */
@WebServlet("/gestioncliente")
public class ServletCliente extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DaoCliente dao= new DaoCliente();
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletCliente() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		if(mimenu.equalsIgnoreCase("cliente")) {
			switch (miaccion) {
			case "Listar":
				ListarClientes(request, response);
				break;
			case "Crear":
				RegistrarCliente(request, response);
				break;
			case "eliminar":
				EliminarCliente(request, response);
				break;
			case "Editar":
				EditarCliente(request, response);
				break;
			case "Actualizar":
				ActualizarCliente(request, response);
				break;
			}
		}
		
		if(mimenu.equalsIgnoreCase("iniciarsesion")) {
			switch (miaccion) {
			case "login":
				IniciarSesion(request, response);
				break;
			case "Salir":
				CerrarSesion(request, response);
				break;
			}
		}
		
		
	}

	private void ActualizarCliente(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Cliente obj = new Cliente();
		int codi=Integer.parseInt(request.getParameter("id"));
		String nomreal,usu,corre,cell,contrase,img;
		nomreal=request.getParameter("nomreal");
		usu=request.getParameter("usuario");
		corre=request.getParameter("email");
		cell=request.getParameter("numerocell");
		contrase=request.getParameter("contrasena");
		img=request.getParameter("imagen");
		obj.setID_CLIENTE(codi);
		obj.setIMAGENCLI(img);
		obj.setNOMBREREAL(nomreal);
		obj.setUSUARIO(usu);
		obj.setCORREO(corre);
		obj.setNRO_CEL(cell);
		obj.setCONTRASEÑA(contrase);
		dao.ActualizarCliente(obj);
		ListarClientes(request, response);
	}

	private void EditarCliente(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int codi = Integer.parseInt(request.getParameter("id"));
		Cliente obj = dao.BuscaClientexCodigo(codi);
		request.setAttribute("micliente", obj);
		Cliente usuarioSesion = (Cliente) request.getSession().getAttribute("usuario");
		if (usuarioSesion != null && usuarioSesion.getID_CLIENTE() == codi) {
			request.getRequestDispatcher("EditarPerfil.jsp").forward(request, response);
			return;
		}
		ListarClientes(request, response);
	}

	private void CerrarSesion(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getSession().invalidate();
		request.getRequestDispatcher("RegiLogi.jsp").forward(request, response);
	}

	private void IniciarSesion(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String usu, pass;
		usu=request.getParameter("Loginname");
		pass=request.getParameter("Logincontrasena");
		if(usu==null || pass==null) {
			request.setAttribute("error", "Error: Campos Vacios");
			request.getRequestDispatcher("RegiLogi.jsp").forward(request, response);
			return;
		}
		
		Cliente CA= dao.Acceder(usu, pass);
		if(CA != null) {
			request.getSession().setAttribute("usuario", CA);
			request.getRequestDispatcher("Index.jsp").forward(request, response);
		}else {
			request.getSession().setAttribute("titulo", "ERROR");
			request.getSession().setAttribute("mensaje", "Usuario o contraseña incorrecto");
			request.getSession().setAttribute("icon", "error");
			System.out.println("Error al Iniciar Sesion");
			request.getRequestDispatcher("RegiLogi.jsp").forward(request, response);
		}
	}

	private void EliminarCliente(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int codi=Integer.parseInt(request.getParameter("id"));
		try {
			dao.EliminarCliente(codi);
		} catch (Exception e) {
			// TODO: handle exception
		}
		request.setAttribute("MENSAJE", "Cliente Eliminado Correctamente");
		ListarClientes(request, response);
	}

	private void ListarClientes(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		List<Cliente>Listaoe=dao.ListarClientes();
		try {
			request.setAttribute("datoscliente", Listaoe);
		} catch (Exception e) {
			// TODO: handle exception
		}
		request.getRequestDispatcher("Mant/ListaClientes.jsp").forward(request, response);
	}

	private void RegistrarCliente(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
		Cliente obj = new Cliente();
		String nomreal,usu,corre,cell,contrase,img;
		nomreal=request.getParameter("nomreal");
		usu=request.getParameter("usuario");
		corre=request.getParameter("email");
		cell=request.getParameter("numerocell");
		contrase=request.getParameter("contrasena");
		img=request.getParameter("imagen");
		obj.setIMAGENCLI(img);
		obj.setNOMBREREAL(nomreal);
		obj.setUSUARIO(usu);
		obj.setCORREO(corre);
		obj.setNRO_CEL(cell);
		obj.setCONTRASEÑA(contrase);
		try {
			dao.RegistrarCliente(obj);
			response.sendRedirect("Verdecomplete.jsp");
		} catch (Exception e) {
			request.getSession().setAttribute("titulo", "ERROR");
			request.getSession().setAttribute("mensaje", "Error: No se Pudo Registrar el Cliente");
			request.getSession().setAttribute("icon", "error");
			System.out.println("Error al Registrar Cliente" + e.getMessage());
			request.getRequestDispatcher("RegiLogi.jsp").forward(request, response);
		}
	}
	
	
	
	

}
