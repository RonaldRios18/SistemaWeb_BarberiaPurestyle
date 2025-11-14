package dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceBarbero;
import model.Barbero;

public class DaoBarbero implements InterfaceBarbero{
	
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
	
	@Override
	public List<Barbero> ListarBarberos() {
		EntityManager em = fabrica.createEntityManager();
		List<Barbero>listab=null;
		try {
			em.getTransaction().begin();
			listab=em.createQuery("select b from Barbero b", Barbero.class).getResultList();
			em.getTransaction().commit();
		} catch (Exception e) {
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
			e.printStackTrace();
		}
		return listab;
	}

	@Override
	public Barbero BuscarBarberoPorCodigo(int codbar) {
		EntityManager em= fabrica.createEntityManager();
		Barbero busca = null;
        try {
            busca = em.find(Barbero.class, codbar);
        } catch (RuntimeException e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return busca;
	}

	@Override
	public void RegistrarBarbero(Barbero objB) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(objB);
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
	public void ActualizarBarbero(Barbero objB) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.merge(objB);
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
	public void EliminarBarbero(int codbarb) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			Barbero found=em.find(Barbero.class, codbarb);
			if(found!=null) {
				em.remove(found);
			}else {
				System.out.println("Error: Codigo de Barbero No Existe");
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

	@Override
	public List<Barbero> ListarBarberoXSede(int codsede) {
		EntityManager em= fabrica.createEntityManager();
		List<Barbero>Listab=null;
		try {
			em.getTransaction().begin();
			Listab=em.createQuery("Select b From Barbero b where b.ID_SEDE.ID_SEDE=:codsede", Barbero.class).setParameter("codsede", codsede).getResultList();
			em.getTransaction().commit();
		} catch (Exception e) {
			e.printStackTrace();
		}
		finally {
			em.close();
		}
		return Listab;
	}
	
	
	
	
	

}
