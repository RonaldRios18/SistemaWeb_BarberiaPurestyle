package interfaces;

import java.util.List;

import model.Producto;

public interface InterfaceProducto {
	public void RegistrarProducto(Producto objp);
	public void ActualizarProducto(Producto objp);
	public void EliminarProducto(int codpro);
	public Producto BuscarProductoPorCodigo(int codpro);
	public List<Producto>listadoproductos();
	public int ActualizarStock(int codpro, int cantidad);
	public List<Producto>ListarProductoXCategoria(String catego);
}
