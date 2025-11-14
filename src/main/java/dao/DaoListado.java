package dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceListado;
import model.Sede;
import model.Servicio;

public class DaoListado implements InterfaceListado{
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
	
	@Override
	public List<Servicio> ListarServicios() {
		EntityManager em= fabrica.createEntityManager();
		List<Servicio>listserv=null;
		try {
			em.getTransaction().begin();
			listserv= em.createQuery("select s from Servicio s", Servicio.class).getResultList();
			em.getTransaction().commit();
		} catch (RuntimeException e) {
			e.printStackTrace();
		}
		finally {
			em.close();
		}
		return listserv;
	}

	@Override
	public List<Sede> ListarSedes() {
		EntityManager em= fabrica.createEntityManager();
		List<Sede>listsede=null;
		try {
			em.getTransaction().begin();
			listsede=em.createQuery("select s from Sede s", Sede.class).getResultList();
			em.getTransaction().commit();
		} catch (Exception e) {
			e.printStackTrace();
		}
		finally {
			em.close();
		}
		return listsede;
	}

}
