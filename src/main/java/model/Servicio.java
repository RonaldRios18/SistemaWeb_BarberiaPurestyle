package model;

import java.io.Serializable;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;
@Entity
@Table(name="SERVICIOS")
public class Servicio implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_SERVICIO;
	private String NOM_SERVICIO;
	private Double PRECIO;
	
	public Servicio() {
	}

	public int getID_SERVICIO() {
		return ID_SERVICIO;
	}

	public void setID_SERVICIO(int iD_SERVICIO) {
		ID_SERVICIO = iD_SERVICIO;
	}

	public String getNOM_SERVICIO() {
		return NOM_SERVICIO;
	}

	public void setNOM_SERVICIO(String nOM_SERVICIO) {
		NOM_SERVICIO = nOM_SERVICIO;
	}

	public Double getPRECIO() {
		return PRECIO;
	}

	public void setPRECIO(Double pRECIO) {
		PRECIO = pRECIO;
	}
	
	
	
}
