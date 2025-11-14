package interfaces;

import model.BoletaPro;


public interface InterfaceBoleta {
	public void RegistrarBoleta(BoletaPro bp);
	//public void ActualizarBoleta(BoletaPro bp);
	//public void EliminarCliente(int codclie);
	public BoletaPro BuscaBoletaxCodigo(int bp);
	//public List<BoletaPro>ListarBoletas();
}
