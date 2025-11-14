package dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceDetalleBoleta;
import model.DetalleBoletaPro;

public class DaoDetalleBoleta implements InterfaceDetalleBoleta{
	
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
	
	@Override
	public void RegistrarDetalleBoleta(DetalleBoletaPro dbp) {
		EntityManager em=fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(dbp);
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
	public DetalleBoletaPro BuscaDetalleBoletaxCodigo(int dbp) {
		EntityManager em= fabrica.createEntityManager();
		DetalleBoletaPro busca = null;
        try {
            busca = em.find(DetalleBoletaPro.class, dbp);
        } catch (RuntimeException e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return busca;
	}

}
