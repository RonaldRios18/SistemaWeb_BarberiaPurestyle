package interfaces;
import reportes.DTOBoletasXCliente;
import reportes.DTOXReportes;
import java.util.List;
public interface InterfaceReportes {

	List<DTOXReportes>listacomprasXCliente(int codCli);
	 List<DTOBoletasXCliente> listarBoletasConDetalleXCliente(int codCli);
}
