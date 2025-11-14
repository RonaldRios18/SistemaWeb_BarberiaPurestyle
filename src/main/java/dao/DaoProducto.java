package dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceProducto;
import model.Producto;

public class DaoProducto implements InterfaceProducto{

	@Override
	public void RegistrarProducto(Producto objp) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.persist(objp);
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
	public void ActualizarProducto(Producto objp) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			em.merge(objp);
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
	public void EliminarProducto(int codpro) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		try {
			em.getTransaction().begin();
			Producto found=em.find(Producto.class, codpro);
			if(found!=null) {
				em.remove(found);
			}else {
				System.out.println("Error: Codigo de Producto No Existe");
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
	public Producto BuscarProductoPorCodigo(int codpro) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		Producto busca = null;
        try {
        	String jpql ="SELECT P FROM Producto P JOIN FETCH P.Categoria WHERE P.ID_PRODUCTO=:codpro";
            busca = em.createQuery(jpql, Producto.class).setParameter("codpro", codpro).getSingleResult();
        } catch (RuntimeException e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return busca;
	}

	@Override
	public List<Producto> listadoproductos() {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		List<Producto>listape=null;
		try {
			em.getTransaction().begin();
			listape= em.createQuery("select p from Producto p", Producto.class).getResultList();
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
	public int ActualizarStock(int codpro, int cantidad) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		int nuevoStock=0;
		try {
			em.getTransaction().begin();
			String jpql="UPDATE Producto P SET P.STOCKACTUAL = P.STOCKACTUAL - :cantidad WHERE P.ID_PRODUCTO=:codpro";
			nuevoStock=em.createQuery(jpql).setParameter("codpro", codpro).setParameter("cantidad", cantidad).executeUpdate();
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
		return nuevoStock;
	}

	@Override
	public List<Producto> ListarProductoXCategoria(String catego) {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		List<Producto>listacategope=null;
		try {
			em.getTransaction().begin();
			String jpql="Select p From Producto p JOIN p.Categoria c WHERE C.nomCategoria=:catego";
			listacategope=em.createQuery(jpql, Producto.class).setParameter("catego", catego).getResultList();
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
		return listacategope;
	}
	
	
	
	

}
