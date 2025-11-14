package controlador;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DaoBarbero;
import dao.DaoListado;
import dao.DaoReserCita;
import model.Barbero;
import model.Cliente;
import model.ReservarCita;
import model.Sede;
import model.Servicio;

import com.google.protobuf.StringValue;
import com.google.protobuf.StringValueOrBuilder;
//Librerias para PDF
import com.lowagie.text.*;
import com.lowagie.text.pdf.*;

//Libreria para excel
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;



/**
 * Servlet implementation class ServletCita
 */
@WebServlet("/gestioncita")
public class ServletCita extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DaoReserCita daocita= new DaoReserCita();
	DaoListado daoli=new DaoListado();
	DaoBarbero daob=new DaoBarbero();
     
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletCita() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		
		
		
		
		
		if(mimenu.equalsIgnoreCase("Cita")) {
			switch (miaccion) {
			case "Reservar":
				RegistrarCita(request, response);
				break;
			case "ListarSede":
				ListarSedes(request, response);
				break;
			case "Sedeseleccionada":
				ListarBarXSede(request, response);
				break;
			case "BarberoSeleccionado":
				ListarTodo(request, response);
				break;
			case "Cancelar":
				CancerlarReserva(request, response);
				break;
			default:
				request.getRequestDispatcher("Index.jsp").forward(request, response);
				break;
			}
		}
		
		if(mimenu.equalsIgnoreCase("Reserva")) {
			switch (miaccion) {
			case "Principal":
				request.getRequestDispatcher("Mant/Principal.jsp").forward(request, response);
				break;
			case "ListaReserva":
				ListarReservasPendientes(request,response);
				
				break;
			case "reservaAtendida":
				ReservaAtendida(request, response);
				ListarReservasPendientes(request, response);
				break;
			case "reservaEliminada":
				ReservaEliminada(request, response);
				ListarReservasPendientes(request, response);
				break;
				
			case "pdf":
			
					List<ReservarCita>listado=daocita.ListarReservas();
					generarPDF(listado, response);
					return;
				
			case "excel":
				
				List<ReservarCita>lista=daocita.ListarReservas();
				generarExcel(lista, response);
				return;
			default:
				break;
			}
		
		}
		
		
	
		
	}

	private void ReservaEliminada(HttpServletRequest request, HttpServletResponse response) {
		int codicita=Integer.parseInt(request.getParameter("id_cita"));
		try {
			daocita.EliminarCita(codicita);
		} catch (Exception e) {
		e.printStackTrace();
		}
	}

	private void ReservaAtendida(HttpServletRequest request, HttpServletResponse response) {
		try {
	        int codcita;
	        codcita = Integer.parseInt(request.getParameter("id_cita"));
	        daocita.citaAtendida(codcita); // Llama al DAO con el ID
	     
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

	private void ListarReservasPendientes(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		List<ReservarCita>listareservas=daocita.ListarReservas();
		try {
			request.setAttribute("listareservas", listareservas);
		} catch (Exception e) {
		e.printStackTrace();
		}
		request.getRequestDispatcher("Mant/ListaReservas.jsp").forward(request, response);
	}

	private void CancerlarReserva(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getSession().removeAttribute("sedeselect");
		ListarSedes(request, response);
	}

	private void ListarTodo(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int codbar=Integer.parseInt(request.getParameter("id"));
		List<Servicio>listservicio=daoli.ListarServicios();
		Barbero objb=daob.BuscarBarberoPorCodigo(codbar);
		request.setAttribute("barbero", objb);
		request.setAttribute("serviciolista", listservicio);
		request.getRequestDispatcher("ReservarCita.jsp").forward(request, response);
	}

	private void ListarBarXSede(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int codsede=Integer.parseInt(request.getParameter("id"));
		List<Barbero>Listab=daob.ListarBarberoXSede(codsede);
		request.getSession().setAttribute("sedeselect", codsede);
		request.setAttribute("Listxsedebar", Listab);
		request.getRequestDispatcher("ListarBarbero.jsp").forward(request, response);
	}

	private void ListarSedes(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		List<Sede>listasedepe=daoli.ListarSedes();
		try {
			request.setAttribute("listasede", listasedepe);
		} catch (Exception e) {
			e.printStackTrace();
		}
		request.getRequestDispatcher("ListarSede.jsp").forward(request, response);
	}

	private void RegistrarCita(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			Cliente objclie= (Cliente) request.getSession().getAttribute("usuario");
			int codservi=Integer.parseInt(request.getParameter("servicio"));
			Servicio servici=new  Servicio();
			servici.setID_SERVICIO(codservi);
			int codsede=Integer.parseInt(request.getParameter("sede"));
			Sede sede= new Sede();
			sede.setID_SEDE(codsede);
			int codbarbe=Integer.parseInt(request.getParameter("idbarbe"));
			Barbero bar = new Barbero();
			bar.setID_BARB(codbarbe);
			String fechaHoraStr = request.getParameter("fechaHora");
	        SimpleDateFormat formato = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
	        Date fechaHora = formato.parse(fechaHoraStr);
	        
	        ReservarCita cita= new ReservarCita();
	        cita.setFECHA_HORA(fechaHora);
	        cita.setSERVICIO(servici);
	        cita.setCLIENTE(objclie);
	        cita.setSEDE(sede);
	        cita.setBARBERO(bar);
	        cita.setESTADO_CITA("Abierto");
	        daocita.RegistrarCita(cita);
	        request.getSession().removeAttribute("sedeselect");
	        request.getRequestDispatcher("Index.jsp").forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	
	private void generarPDF(List<ReservarCita> lista, HttpServletResponse response) throws IOException {
	    response.setContentType("application/pdf");
	    response.setHeader("Content-Disposition", "attachment;filename=ReservasPendientes.pdf");
	    try {
	        Document midoc=new Document();
	        // ESTA ES LA LÍNEA CRÍTICA QUE DEBES DESCOMENTAR
	        PdfWriter.getInstance(midoc, response.getOutputStream()); // <-- ¡Descomenta esta línea!
	        //vamos a abrir el documento
	        midoc.open();
	        //poner el titulo del documento
	        midoc.add(new Paragraph("Listado de Reservas Pendientes"));

	        //dejando un espacio
	        midoc.add(new Paragraph(""));
	        //crear un objeto para la tabla
	        PdfPTable mitablita=new PdfPTable(7);
	        //agregar los titulos o encabezados a la tabla
	        mitablita.addCell("ID_Reserva");
	        mitablita.addCell("Fecha");
	        mitablita.addCell("Estado");
	        mitablita.addCell("ID_Servicio");
	        mitablita.addCell("ID_Cliente");
	        mitablita.addCell("ID_Barbero");
	        mitablita.addCell("SEDE");

	        for(ReservarCita datos:lista) {
	            mitablita.addCell(String.valueOf(datos.getID_CITA()));
	            mitablita.addCell(String.valueOf(datos.getFECHA_HORA()));
	            mitablita.addCell(String.valueOf(datos.getESTADO_CITA()));
	            mitablita.addCell(String.valueOf(datos.getSERVICIO().getID_SERVICIO()));
	            mitablita.addCell(String.valueOf(datos.getCLIENTE().getID_CLIENTE()));
	            mitablita.addCell(String.valueOf(datos.getBARBERO().getID_BARB()));
	            mitablita.addCell(String.valueOf(datos.getSEDE().getNOM_SEDE()));
	        }
	        midoc.add(mitablita);
	        midoc.close(); // Importante cerrar el documento para que todo se escriba.
	    }
	    catch (DocumentException e) {
	        e.printStackTrace(); // Siempre maneja las excepciones, quizás logueándolas.
	    }
	}

private void generarExcel(List<ReservarCita> lista, HttpServletResponse response) throws IOException {
		response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
		response.setHeader("Content-Disposition", "attachment; filename=ReservasPendientes.xlsx");
		Workbook milibro=new XSSFWorkbook();
		//CREANDO LA HOJA
		Sheet mihoja=milibro.createSheet("Reservas");
		//declarar un objeto fila
		org.apache.poi.ss.usermodel.Row encabezado=mihoja.createRow(0);
		//crear las columnas
		String columnas[]={"ID_Reserva","Fecha","Estado","ID_Servicio","ID_Cliente","ID_Barbero","SEDE"};
		//mediante un recorrido, vamos contar la cantidad de columnas
		for(int x=0;x<columnas.length;x++) {
		    encabezado.createCell(x).setCellValue(columnas[x]);
		}

		//declarar una variable contador sumar las filas
		int numfila=1;
		//hacer uso del foreach para recoger los datos
		for(ReservarCita datos:lista) {
			//declarando un objeto para la fila
			org.apache.poi.ss.usermodel.Row filita=mihoja.createRow(numfila++);
			//asignar los datos a filita
			filita.createCell(0).setCellValue(datos.getID_CITA());
			filita.createCell(1).setCellValue(datos.getFECHA_HORA());
			filita.createCell(2).setCellValue(datos.getESTADO_CITA());
			filita.createCell(3).setCellValue(datos.getSERVICIO().getID_SERVICIO());
			filita.createCell(4).setCellValue(datos.getCLIENTE().getID_CLIENTE());
			filita.createCell(5).setCellValue(datos.getBARBERO().getID_BARB());
			filita.createCell(6).setCellValue(datos.getSEDE().getNOM_SEDE());
			
		}
		
		//vamos a escribir el libro
		milibro.write(response.getOutputStream());
		//cerrar el libro
		milibro.close();
		
		
		
		
	}

	
	
}
