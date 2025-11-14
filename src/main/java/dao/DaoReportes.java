package dao;
import reportes.DTOBoletasXCliente;
import reportes.DTOXReportes;
import interfaces.InterfaceReportes;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import java.util.ArrayList;
public class DaoReportes implements InterfaceReportes{
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
	
	@Override
	public List<DTOXReportes> listacomprasXCliente(int codCli) {
	       EntityManager em = fabrica.createEntityManager();
	        List<DTOXReportes> listame = null; // Se asignará el resultado de getResultList()

	        try {
	            String jpql = "SELECT new reportes.DTOXReportes("
	                        + "z.ID_CITA, "          
	                        + "FUNCTION('DATE_FORMAT', z.FECHA_HORA, '%Y-%m-%d %H:%i:%s'), " 
	                        
	                        + "z.ESTADO_CITA, "      
	                        + "s.NOM_SERVICIO, "      
	                        + "b.NOMB_BARB, "         
	                        + "a.NOM_SEDE) "         
	                        + "FROM ReservarCita z "
	                        + "JOIN z.SERVICIO s "    
	                        + "JOIN z.BARBERO b "   
	                        + "JOIN z.SEDE a "       
	                        + "JOIN z.CLIENTE c "     
	                        + "WHERE c.ID_CLIENTE = :codCli"; 

	            listame = em.createQuery(jpql, DTOXReportes.class)
	                        .setParameter("codCli", codCli)
	                        .getResultList();

	        } catch (Exception e) {
	            e.printStackTrace();
	        } finally {
	            if (em != null && em.isOpen()) {
	                em.close();
	            }
	        }
	        return listame;
	}

	@Override
	public List<DTOBoletasXCliente> listarBoletasConDetalleXCliente(int codCli) {
	      EntityManager em = fabrica.createEntityManager();
	        List<DTOBoletasXCliente> listaBoletas = null;

	        try {
	           
	            String jpql = "SELECT new reportes.DTOBoletasXCliente("
	                        + "b.ID_BOLETA, "            
	                        + "b.FECHA_EMISION, "       
	                        + "b.TOTAL, "                
	                        + "cli.NOMBREREAL, "        
	                        + "d.ID_DETALLE, "           
	                        + "prod.NOMPRODUC, "        
	                        + "d.CANTIDAD, "             
	                        + "d.PRECIO_UNITARIO, "     
	                        + "d.SUBTOTAL) "            
	                        + "FROM BoletaPro b "
	                        + "JOIN b.DETALLES_BOLETA d " 
	                        + "JOIN b.ID_CLIENTE cli "  
	                        + "JOIN d.ID_PRODUCTO prod " 
	                        + "WHERE cli.ID_CLIENTE = :codCli " 
	                        + "ORDER BY b.FECHA_EMISION DESC, b.ID_BOLETA DESC, d.ID_DETALLE ASC"; 

	            listaBoletas = em.createQuery(jpql, DTOBoletasXCliente.class)
	                             .setParameter("codCli", codCli)
	                             .getResultList();

	        } catch (Exception e) {
	            e.printStackTrace(); 
	        } finally {
	            if (em != null && em.isOpen()) {
	                em.close();
	            }
	        }
	        return listaBoletas;
	}

	
	
}
