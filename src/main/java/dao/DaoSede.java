package dao;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;


import model.Sede;
import interfaces.InterfaceSede;;


public class DaoSede  implements InterfaceSede {

	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
	
	
	
	@Override
	public List<Sede> ListarSedes() {
		EntityManager em = fabrica.createEntityManager();
		List<Sede>listas=null;
		try {
			em.getTransaction().begin();
			listas=em.createQuery("select s from Sede s", Sede.class).getResultList();
			em.getTransaction().commit();
		} catch (Exception e) {
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
			e.printStackTrace();
		}
		return listas;
	}

	@Override
	public Sede BuscarSedePorCodigo(int codsede) {
		EntityManager em= fabrica.createEntityManager();
		Sede busca = null;
        try {
            busca = em.find(Sede.class, codsede);
        } catch (RuntimeException e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return busca;
	}

	@Override
	public void RegistrarSede(Sede objS) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(objS);
			em.getTransaction().commit();
		} catch (RuntimeException e) {
			e.printStackTrace();
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
		}
		finally {
			em.close();
		}
	}

	@Override
	public void ActualizarSede(Sede objS) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.merge(objS);
			em.getTransaction().commit();
		} catch (RuntimeException e) {
			e.printStackTrace();
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
		}
		finally {
			em.close();
		}
	}

	@Override
	public void EliminarSede(int codsede) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			Sede found=em.find(Sede.class, codsede);
			if(found!=null) {
				em.remove(found);
			}else {
				System.out.println("Error: Codigo de Sede No Existe");
			}
			em.getTransaction().commit();
		} catch (RuntimeException e) {
			e.printStackTrace();
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
		}
		finally {
			em.close();
		}
	}

}
