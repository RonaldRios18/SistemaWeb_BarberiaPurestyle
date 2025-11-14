package dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceAdminEmple;
import model.Admin;

public class DaoAdmin implements InterfaceAdminEmple{
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");

	@Override
	public Admin accediendoAlSistema(String usu, String pass) {
		EntityManager em = fabrica.createEntityManager();
        Admin consulta=null;
        try {
        	//iniciamos la transaccion
        	em.getTransaction().begin();
        	//buscamos por el nombre y clave de usuario, usando una consula JPQL
        	String jpql="SELECT a from Admin a where a.usuario=:usu AND a.passw=:pass";
        	//crear la consulta jqpl
        	consulta=em.createQuery(jpql,Admin.class).setParameter("usu", usu).setParameter("pass",pass).getSingleResult();
        	//confirmando la transaccion
        	em.getTransaction().commit();
		} catch (Exception e) {
			//aplicamos rollback en caso de error
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
			
		}
        finally {
			em.close();
		}
       
		return consulta;
	}

}
