package dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceBoleta;
import model.BoletaPro;

public class DaoBoleta implements InterfaceBoleta{
	
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");

	@Override
	public void RegistrarBoleta(BoletaPro bp) {
		EntityManager em=fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(bp);
			em.getTransaction().commit();
		} catch (Exception e) {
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
	public BoletaPro BuscaBoletaxCodigo(int bp) {
		EntityManager em= fabrica.createEntityManager();
		BoletaPro busca = null;
        try {
            busca = em.find(BoletaPro.class, bp);
        } catch (RuntimeException e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return busca;
	}

}
