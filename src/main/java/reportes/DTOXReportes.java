package reportes;



public class DTOXReportes {

	private int ID_CITA;
	private String FECHA_HORA;
	private String ESTADO_CITA;
	private String NOM_SERVICIO;
	private String NOMB_BARB;
	private String NOM_SEDE;
	public DTOXReportes(int iD_CITA, String fECHA_HORA, String eSTADO_CITA, String nOM_SERVICIO, String nOMB_BARB,
			String nOM_SEDE) {
		super();
		ID_CITA = iD_CITA;
		FECHA_HORA = fECHA_HORA;
		ESTADO_CITA = eSTADO_CITA;
		NOM_SERVICIO = nOM_SERVICIO;
		NOMB_BARB = nOMB_BARB;
		NOM_SEDE = nOM_SEDE;
	}
	public int getID_CITA() {
		return ID_CITA;
	}
	public void setID_CITA(int iD_CITA) {
		ID_CITA = iD_CITA;
	}
	public String getFECHA_HORA() {
		return FECHA_HORA;
	}
	public void setFECHA_HORA(String fECHA_HORA) {
		FECHA_HORA = fECHA_HORA;
	}
	public String getESTADO_CITA() {
		return ESTADO_CITA;
	}
	public void setESTADO_CITA(String eSTADO_CITA) {
		ESTADO_CITA = eSTADO_CITA;
	}
	public String getNOM_SERVICIO() {
		return NOM_SERVICIO;
	}
	public void setNOM_SERVICIO(String nOM_SERVICIO) {
		NOM_SERVICIO = nOM_SERVICIO;
	}
	public String getNOMB_BARB() {
		return NOMB_BARB;
	}
	public void setNOMB_BARB(String nOMB_BARB) {
		NOMB_BARB = nOMB_BARB;
	}
	public String getNOM_SEDE() {
		return NOM_SEDE;
	}
	public void setNOM_SEDE(String nOM_SEDE) {
		NOM_SEDE = nOM_SEDE;
	}
	
	
	
	
	
}
