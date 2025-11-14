package dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import interfaces.InterfaceCategoria;
import model.Categoria;

public class DaoCategoria implements InterfaceCategoria{

	@Override
	public List<Categoria> ListarCategorias() {
		EntityManagerFactory fabrica= Persistence.createEntityManagerFactory("unidadpe");
		EntityManager em= fabrica.createEntityManager();
		List<Categoria>listCatego=null;
		try {
			em.getTransaction().begin();
			listCatego= em.createQuery("select c from Categoria c", Categoria.class).getResultList();
			em.getTransaction().commit();
		} catch (RuntimeException e) {
			e.printStackTrace();
		}
		finally {
			em.close();
		}
		return listCatego;
	}

}
