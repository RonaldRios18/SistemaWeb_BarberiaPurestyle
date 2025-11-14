package model;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

@Entity
@Table(name = "BOLETA_PRO")
@NamedQuery(name = "BoletaPro.findAll", query = "SELECT b FROM BoletaPro b")
public class BoletaPro implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_BOLETA;
	@Column(insertable = false, updatable = false)
	@Temporal(TemporalType.TIMESTAMP)
	private Date FECHA_EMISION;
	private Double TOTAL;
	@ManyToOne
	@JoinColumn(name = "ID_CLIENTE")
	private Cliente ID_CLIENTE;
	
	@Column(insertable = false)
	private String ESTADO;

	
	
	@OneToMany(mappedBy = "ID_BOLETA", cascade = javax.persistence.CascadeType.ALL, orphanRemoval = true)

	private List<DetalleBoletaPro> DETALLES_BOLETA; 
	
	
	public List<DetalleBoletaPro> getDETALLES_BOLETA() {
		return DETALLES_BOLETA;
	}

	public void setDETALLES_BOLETA(List<DetalleBoletaPro> dETALLES_BOLETA) {
		DETALLES_BOLETA = dETALLES_BOLETA;
	}

	public BoletaPro() {
		
	}

	public int getID_BOLETA() {
		return ID_BOLETA;
	}

	public void setID_BOLETA(int iD_BOLETA) {
		ID_BOLETA = iD_BOLETA;
	}

	public Date getFECHA_EMISION() {
		return FECHA_EMISION;
	}

	public void setFECHA_EMISION(Date fECHA_EMISION) {
		FECHA_EMISION = fECHA_EMISION;
	}

	public Double getTOTAL() {
		return TOTAL;
	}

	public void setTOTAL(Double tOTAL) {
		TOTAL = tOTAL;
	}

	public Cliente getID_CLIENTE() {
		return ID_CLIENTE;
	}

	public void setID_CLIENTE(Cliente iD_CLIENTE) {
		ID_CLIENTE = iD_CLIENTE;
	}

	public String getESTADO() {
		return ESTADO;
	}

	public void setESTADO(String eSTADO) {
		ESTADO = eSTADO;
	}
	
	
	
	
	
}
