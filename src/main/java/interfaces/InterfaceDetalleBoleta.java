package interfaces;

import model.DetalleBoletaPro;

public interface InterfaceDetalleBoleta {
	public void RegistrarDetalleBoleta(DetalleBoletaPro dbp);
	//public void ActualizarBoleta(BoletaPro bp);
	//public void EliminarCliente(int codclie);
	public DetalleBoletaPro BuscaDetalleBoletaxCodigo(int dbp);
	//public List<BoletaPro>ListarBoletas();
}
