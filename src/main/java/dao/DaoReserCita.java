package dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceReserCita;
import model.ReservarCita;

public class DaoReserCita implements InterfaceReserCita{
	EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
	
	@Override
	public void RegistrarCita(ReservarCita cit) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(cit);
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
	public List<ReservarCita> ListarReservas() {
		EntityManager em= fabrica.createEntityManager();
		List<ReservarCita>listareservas=null;
		try {
			em.getTransaction().begin();
			String jpql = "SELECT c FROM ReservarCita c WHERE c.ESTADO_CITA = 'Abierto'";
			listareservas=em.createQuery(jpql,ReservarCita.class).getResultList();
			em.getTransaction().commit();
		} catch (Exception e) {
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
			e.printStackTrace();
		}
		finally {
			em.close();
		}
		return listareservas;
	}

	@Override
	public void citaAtendida(int codCita) {
	    EntityManager em = fabrica.createEntityManager();
        try {
            em.getTransaction().begin();
            ReservarCita cita = em.find(ReservarCita.class, codCita);
            if (cita != null) {         
                cita.setESTADO_CITA("Cerrado"); 
                em.merge(cita); 
                em.getTransaction().commit();
                System.out.println("Cita " + codCita + " actualizada a 'Atendida' correctamente.");
            } else {
                System.out.println("Error: No se encontró la cita con ID " + codCita);
                if(em.getTransaction().isActive()) {
                    em.getTransaction().rollback(); 
                }
            }
        } catch (RuntimeException e) {
            e.printStackTrace();
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
        } finally {
            em.close();
        }
	}

	@Override
	public void EliminarCita(int cit) {
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			ReservarCita found=em.find(ReservarCita.class, cit);
			if(found!=null) {
				em.remove(found);
			}else {
				System.out.println("Error: Codigo de la Cita No Existe");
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
