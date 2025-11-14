package controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONArray;
import org.json.JSONObject;

import dao.DaoBoleta;
import dao.DaoDetalleBoleta;
import dao.DaoProducto;
import model.BoletaPro;
import model.Cliente;
import model.DetalleBoletaPro;
import model.Producto;

/**
 * Servlet implementation class ServletBoleta
 */
@WebServlet("/gestionboleta")
public class ServletBoleta extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DaoBoleta daobo=new DaoBoleta();
	DaoDetalleBoleta detallebo=new DaoDetalleBoleta();
	DaoProducto dp=new DaoProducto();
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletBoleta() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		if (mimenu.equalsIgnoreCase("BoletaPro")) {
			switch (miaccion) {
			case "Registrar":
				RegistrarBoleta(request, response);
				break;
			case "RegistrarDetalle":
				RegistrarDetalleBoleta(request, response);
				break;
			default:
				request.getRequestDispatcher("Index.jsp").forward(request, response);
				break;
			}
		}
		
	}

	private void RegistrarDetalleBoleta(HttpServletRequest request, HttpServletResponse response) throws IOException {
		String detalleJson = request.getParameter("detalle");
	    int idBoleta = Integer.parseInt(request.getParameter("idBoleta"));
	    try {
	        JSONArray detalleArray = new JSONArray(detalleJson);

	        BoletaPro boleta = new BoletaPro();
	        boleta.setID_BOLETA(idBoleta);

	        for (int i = 0; i < detalleArray.length(); i++) {
	            JSONObject obj = detalleArray.getJSONObject(i);
	            int idProducto = obj.getInt("id");
	            int cantidad = obj.getInt("cantidad");
	            
	            Producto pro = dp.BuscarProductoPorCodigo(idProducto);
	            
	            double precioUnitario = pro.getPRECIO();
	            double subtotal = precioUnitario * cantidad;

	            DetalleBoletaPro db = new DetalleBoletaPro();
	            db.setID_BOLETA(boleta);
	            db.setID_PRODUCTO(pro);
	            db.setCANTIDAD(cantidad);
	            db.setPRECIO_UNITARIO(precioUnitario);
	            db.setSUBTOTAL(subtotal);

	            detallebo.RegistrarDetalleBoleta(db);
	        }

	        response.getWriter().write("Detalle registrado correctamente.");

	    } catch (Exception e) {
	        response.getWriter().write("Error: " + e.getMessage());
	        e.printStackTrace();
	    }
	}

	private void RegistrarBoleta(HttpServletRequest request, HttpServletResponse response) throws IOException {
		Double totalStr = Double.parseDouble(request.getParameter("total"));
        int idClienteStr = Integer.parseInt(request.getParameter("idCliente"));
        BoletaPro bp=new BoletaPro();
        Cliente clie = new Cliente();
        clie.setID_CLIENTE(idClienteStr);
        bp.setID_CLIENTE(clie);
        bp.setTOTAL(totalStr);
        daobo.RegistrarBoleta(bp);
        response.getWriter().write(String.valueOf(bp.getID_BOLETA()));
	}
	
	
	
	

}
