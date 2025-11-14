package interfaces;

import java.util.List;

import model.Sede;

public interface InterfaceSede {
	public List<Sede>ListarSedes();
	public Sede BuscarSedePorCodigo(int codsede);
	public void RegistrarSede(Sede objS);
	public void ActualizarSede(Sede objS);
	public void EliminarSede(int codsede);
	

}
