package interfaces;

import java.util.List;

import model.ReservarCita;


public interface InterfaceReserCita {
	public void RegistrarCita(ReservarCita cit);
	//public void ActualizarCita(ReservarCita cit);
	public void EliminarCita(int cit);
	//public ReservarCita BuscaCitaxCodigo(int cit);
	//public List<ReservarCita>ListarCitas();
	public List<ReservarCita>ListarReservas();
	public void citaAtendida(int codCita);
}
