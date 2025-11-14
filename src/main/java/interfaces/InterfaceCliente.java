package interfaces;
import model.Cliente;

import java.util.List;
public interface InterfaceCliente {
	
	public void RegistrarCliente(Cliente clie);
	public void ActualizarCliente(Cliente clie);
	public void EliminarCliente(int codclie);
	public Cliente BuscaClientexCodigo(int clie);
	public List<Cliente>ListarClientes();
	public Cliente Acceder(String usuario, String contrasena);
	
}
