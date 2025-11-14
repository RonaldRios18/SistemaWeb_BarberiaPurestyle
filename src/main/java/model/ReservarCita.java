package model;

import java.io.Serializable;
import java.util.Date;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
@Entity
@Table(name="TB_RESERVAR_CITAS")
@NamedQuery(name="ReservarCita.findAll", query = "select c from ReservarCita c")
public class ReservarCita implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_CITA;
	@Temporal(TemporalType.TIMESTAMP)
	private Date FECHA_HORA;
	
	private String ESTADO_CITA;
	
	@ManyToOne
	@JoinColumn(name = "ID_SERVICIO")
	private Servicio SERVICIO;
	@ManyToOne
	@JoinColumn(name = "ID_CLIENTE")
	private Cliente CLIENTE;
	@ManyToOne
	@JoinColumn(name = "ID_BARBERO")
	private Barbero BARBERO;
	@ManyToOne
	@JoinColumn(name = "ID_SEDE")
	private Sede SEDE;
	
	public ReservarCita() {
		
	}

	public int getID_CITA() {
		return ID_CITA;
	}

	public void setID_CITA(int iD_CITA) {
		ID_CITA = iD_CITA;
	}

	public Date getFECHA_HORA() {
		return FECHA_HORA;
	}

	public void setFECHA_HORA(Date fECHA_HORA) {
		FECHA_HORA = fECHA_HORA;
	}

	public String getESTADO_CITA() {
		return ESTADO_CITA;
	}

	public void setESTADO_CITA(String eSTADO_CITA) {
		ESTADO_CITA = eSTADO_CITA;
	}

	public Servicio getSERVICIO() {
		return SERVICIO;
	}

	public void setSERVICIO(Servicio sERVICIO) {
		SERVICIO = sERVICIO;
	}

	public Cliente getCLIENTE() {
		return CLIENTE;
	}

	public void setCLIENTE(Cliente cLIENTE) {
		CLIENTE = cLIENTE;
	}

	public Barbero getBARBERO() {
		return BARBERO;
	}

	public void setBARBERO(Barbero bARBERO) {
		BARBERO = bARBERO;
	}

	public Sede getSEDE() {
		return SEDE;
	}

	public void setSEDE(Sede sEDE) {
		SEDE = sEDE;
	}

	
	
}
