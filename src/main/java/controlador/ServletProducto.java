package controlador;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONArray;
import org.json.JSONObject;

import dao.DaoCategoria;
import dao.DaoProducto;
import model.Categoria;
import model.Producto;

/**
 * Servlet implementation class ServletProducto
 */
@WebServlet("/gestionproducto")
public class ServletProducto extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DaoProducto crud= new DaoProducto();
	DaoCategoria cat= new DaoCategoria();
	int codipro;
	int codicatego;
	int cantidad;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletProducto() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		if(mimenu.equalsIgnoreCase("IndexProducto")) {
			switch (miaccion) {
			case "ListaPro":
				ListarProductos(request, response);
				request.getRequestDispatcher("IndexProducto.jsp").forward(request, response);
				break;
			case "ListaXcatego":
				ListarProductosXCategoria(request, response);
				request.getRequestDispatcher("IndexProducto.jsp").forward(request, response);
				break;	
			case "ActualizarStock":
				ActualizarStockA(request, response);
				break;
			default:
				request.getRequestDispatcher("Index.jsp").forward(request, response);
				break;
			}
		}
		
		
		if(mimenu.equalsIgnoreCase("Producto")) {
			switch (miaccion) {
			case "Listarproducto":
				ListarCategorias(request, response);
				ListarProductos(request, response);
				request.getRequestDispatcher("Mant/RegistrarProducto.jsp").forward(request, response);
				break;
			case "Agregar":
				RegistrarProductos(request, response);
				break;
			case "Actualizar":
				ActualizarProduco(request, response);
				break;
			case "Editar":
				EditarProducto(request, response);
				break;
			case "eliminar":
				EliminarProducto(request, response);
				break;
			default:
				request.getRequestDispatcher("Index.jsp").forward(request, response);
				break;
			}
		}
		
		
		
		
	}
	
	
	

	private void ListarProductosXCategoria(HttpServletRequest request, HttpServletResponse response) {
		String catego=request.getParameter("catego");
		List<Producto>listaXcatego=crud.ListarProductoXCategoria(catego);
		try {
			request.setAttribute("misdatitos", listaXcatego);
		} catch (Exception e) {
			System.out.println("Error al listar productos por categoría: " + e.getMessage());
		}
	}

	private void ListarCategorias(HttpServletRequest request, HttpServletResponse response) {
		List<Categoria>listacat=cat.ListarCategorias();
		try {
			request.setAttribute("miscategos", listacat);
		} catch (Exception e) {
			System.out.println("Error al Listar Categorías: " + e.getMessage());
		}
	}

	private void ActualizarStockA(HttpServletRequest request, HttpServletResponse response) throws IOException {
		String itemsJson = request.getParameter("items");
	    JSONArray itemsArray = new JSONArray(itemsJson);
	    try {
	    	for (int i = 0; i < itemsArray.length(); i++) {
		        JSONObject item = itemsArray.getJSONObject(i);
		        int idProducto = item.getInt("id");
		        int cantidad = item.getInt("cantidad");
		        Producto pro = crud.BuscarProductoPorCodigo(idProducto);
		        
		        if (cantidad > pro.getSTOCKACTUAL()) {
		            throw new Exception("Stock insuficiente para el producto ID: " + idProducto + 
		                             ". Stock disponible: " + pro.getSTOCKACTUAL());
		        }
		        crud.ActualizarStock(idProducto, cantidad);
		    }
		    response.setContentType("text/plain");
		    response.setCharacterEncoding("UTF-8");
		    response.getWriter().write("Stock actualizado correctamente");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	private void EditarProducto(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		codipro=Integer.parseInt(request.getParameter("id"));
		ListarCategorias(request, response);
		Producto obj = crud.BuscarProductoPorCodigo(codipro);
		request.setAttribute("miproducto", obj);
		System.out.println("Editar: Codigo De Categoria es: "+obj.getCategoria().getIdCategoria());
		System.out.println("========================================");
		ListarProductos(request, response);
		request.getRequestDispatcher("Mant/RegistrarProducto.jsp").forward(request, response);
	}

	private void ActualizarProduco(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		codicatego=Integer.parseInt(request.getParameter("idCat"));
		Producto objp1 = new Producto();
		Categoria objcat1= new Categoria();
		String imagen1= request.getParameter("img");
		String nomp1 = request.getParameter("nombproduc");
	    String descrip1 = request.getParameter("descripprodu");
	    String precio1 = request.getParameter("preciopro");
	    String stockA1 = request.getParameter("stockAct");
	    String stockmin1 = request.getParameter("StockMini");
	    String stockmax1 = request.getParameter("StockMaxim");
	    
	    double precioConvertido1 = Double.parseDouble(precio1);
	    int stockAConvertido1 = Integer.parseInt(stockA1);
	    int stockminConvertido1 = Integer.parseInt(stockmin1);
	    int stockmaxConvertido1 = Integer.parseInt(stockmax1);
	    
	    objcat1.setIdCategoria(codicatego);
	    
	    objp1.setID_PRODUCTO(codipro);
	    objp1.setCategoria(objcat1);
	    objp1.setIMAGEN(imagen1);
	    objp1.setNOMPRODUC(nomp1);
	    objp1.setDESCRIPCION(descrip1);
	    objp1.setPRECIO(precioConvertido1);
	    objp1.setSTOCKACTUAL(stockAConvertido1);
	    objp1.setSTOCKMINIMO(stockminConvertido1);
	    objp1.setSTOCKMAXIMO(stockmaxConvertido1);
	    crud.ActualizarProducto(objp1);
	    System.out.println("Actualizar: Codigo De Categoria es: "+objcat1.getIdCategoria());
	    System.out.println("Producto Actualizado Correctamente");
	    System.out.println("========================================");
	    ListarCategorias(request, response);
	    ListarProductos(request, response);
	    request.getRequestDispatcher("Mant/RegistrarProducto.jsp").forward(request, response);
	}

	private void EliminarProducto(HttpServletRequest request, HttpServletResponse response) {
		codipro=Integer.parseInt(request.getParameter("id"));
		try {
			crud.EliminarProducto(codipro);
			System.out.println("Producto Eliminado Correctamente");
			System.out.println("========================================");
			ListarCategorias(request, response);
			ListarProductos(request, response);
			request.getRequestDispatcher("Mant/RegistrarProducto.jsp").forward(request, response);
		} catch (Exception e) {
			System.out.println("Error al Eliminar Producto: " + e.getMessage());
		}
	}

	private void RegistrarProductos(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		codicatego=Integer.parseInt(request.getParameter("idCat"));
		Categoria objcat= new Categoria();
		Producto objp = new Producto();
		String imagen= request.getParameter("img");
		String nomp = request.getParameter("nombproduc");
	    String descrip = request.getParameter("descripprodu");
	    String precio = request.getParameter("preciopro");
	    String stockA = request.getParameter("stockAct");
	    String stockmin = request.getParameter("StockMini");
	    String stockmax = request.getParameter("StockMaxim");
	    
	    double precioConvertido = Double.parseDouble(precio);
	    int stockAConvertido = Integer.parseInt(stockA);
	    int stockminConvertido = Integer.parseInt(stockmin);
	    int stockmaxConvertido = Integer.parseInt(stockmax);
	    
	    objcat.setIdCategoria(codicatego);
	    
	    objp.setCategoria(objcat);
	    objp.setIMAGEN(imagen);
	    objp.setNOMPRODUC(nomp);
	    objp.setDESCRIPCION(descrip);
	    objp.setPRECIO(precioConvertido);
	    objp.setSTOCKACTUAL(stockAConvertido);
	    objp.setSTOCKMINIMO(stockminConvertido);
	    objp.setSTOCKMAXIMO(stockmaxConvertido);
	    crud.RegistrarProducto(objp);
	    System.out.println("Producto Registrado Correctamente");
	    System.out.println("========================================");
	    ListarCategorias(request, response);
	    ListarProductos(request, response);
	    request.getRequestDispatcher("Mant/RegistrarProducto.jsp").forward(request, response);
	}

	private void ListarProductos(HttpServletRequest request, HttpServletResponse response) {
		List<Producto>listapro=crud.listadoproductos();
		try {
			request.setAttribute("misdatitos", listapro);
		} catch (Exception e) {
			System.out.println("Error al listar Los Productos: " + e.getMessage());
		}
	}

}
