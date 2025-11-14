package dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceCliente;
import model.Cliente;

public class DaoCliente implements InterfaceCliente{

	@Override
	public void RegistrarCliente(Cliente clie) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(clie);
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
	public void EliminarCliente(int codclie) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			Cliente found=em.find(Cliente.class, codclie);
			if(found!=null) {
				em.remove(found);
				System.out.println("Cliente Eliminado Correctamente");
			}else {
				System.out.println("Error: Codigo de Cliente No Existe");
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
	public List<Cliente> ListarClientes() {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		List<Cliente>listape=null;
		try {
			em.getTransaction().begin();
			listape= em.createQuery("select c from Cliente c", Cliente.class).getResultList();
			em.getTransaction().commit();
		} catch (RuntimeException e) {
			e.printStackTrace();
		}
		finally {
			em.close();
		}
		return listape;
	}

	@Override
	public void ActualizarCliente(Cliente clie) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.merge(clie);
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
	public Cliente BuscaClientexCodigo(int clie) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
        Cliente busca = null;
        try {
            busca = em.find(Cliente.class, clie);
        } catch (RuntimeException e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return busca;
	}

	@Override
	public Cliente Acceder(String usuario, String contrasena) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		Cliente consulta=null;
		try {
			em.getTransaction().begin();
			String jpql="SELECT C FROM Cliente C WHERE C.USUARIO=:usuario AND C.CONTRASEÑA=:contrasena";
			consulta=em.createQuery(jpql, Cliente.class).setParameter("usuario", usuario).setParameter("contrasena", contrasena).getSingleResult();
			em.getTransaction().commit();
		} catch (Exception e) {
			if(em.getTransaction().isActive()) {
				em.getTransaction().rollback();
			}
		}
		return consulta;
	}

}
