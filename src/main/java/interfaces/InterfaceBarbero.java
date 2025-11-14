package interfaces;

import java.util.List;

import model.Barbero;

public interface InterfaceBarbero {
	public List<Barbero>ListarBarberos();
	public Barbero BuscarBarberoPorCodigo(int codbar);
	public void RegistrarBarbero(Barbero objB);
	public void ActualizarBarbero(Barbero objB);
	public void EliminarBarbero(int codbarb);
	public List<Barbero> ListarBarberoXSede(int codsede);

}
