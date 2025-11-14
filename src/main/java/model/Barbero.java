package model;

import java.io.Serializable;
import java.time.LocalDate;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQuery;
import javax.persistence.Table;

@Entity
@Table(name="TB_BARBEROS")
@NamedQuery(name="Barbero.findAll", query = "select b from Barbero b")
public class Barbero implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_BARB;
	private String IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB;
	private String TELEFO_BARB, CORREO_BARB;
	private Double SALARIO_BARB;
	@Column(updatable = true)
	private String FECHA_CONTRATACION;
	@ManyToOne
	@JoinColumn(name = "ID_SEDE")
	private Sede ID_SEDE;
	
	public Barbero() {
		
	}

	public int getID_BARB() {
		return ID_BARB;
	}

	public void setID_BARB(int iD_BARB) {
		ID_BARB = iD_BARB;
	}

	public String getIMG_BARB() {
		return IMG_BARB;
	}

	public void setIMG_BARB(String iMG_BARB) {
		IMG_BARB = iMG_BARB;
	}

	public String getDNI_BARB() {
		return DNI_BARB;
	}

	public void setDNI_BARB(String dNI_BARB) {
		DNI_BARB = dNI_BARB;
	}

	public String getAPE_BARB() {
		return APE_BARB;
	}

	public void setAPE_BARB(String aPE_BARB) {
		APE_BARB = aPE_BARB;
	}

	public String getNOMB_BARB() {
		return NOMB_BARB;
	}

	public void setNOMB_BARB(String nOMB_BARB) {
		NOMB_BARB = nOMB_BARB;
	}

	public String getTELEFO_BARB() {
		return TELEFO_BARB;
	}

	public void setTELEFO_BARB(String tELEFO_BARB) {
		TELEFO_BARB = tELEFO_BARB;
	}

	public String getCORREO_BARB() {
		return CORREO_BARB;
	}

	public void setCORREO_BARB(String cORREO_BARB) {
		CORREO_BARB = cORREO_BARB;
	}

	public Double getSALARIO_BARB() {
		return SALARIO_BARB;
	}

	public void setSALARIO_BARB(Double sALARIO_BARB) {
		SALARIO_BARB = sALARIO_BARB;
	}

	

	public String getFECHA_CONTRATACION() {
		return FECHA_CONTRATACION;
	}

	public void setFECHA_CONTRATACION(String fECHA_CONTRATACION) {
		FECHA_CONTRATACION = fECHA_CONTRATACION;
	}

	public Sede getID_SEDE() {
		return ID_SEDE;
	}

	public void setID_SEDE(Sede iD_SEDE) {
		ID_SEDE = iD_SEDE;
	}


}
