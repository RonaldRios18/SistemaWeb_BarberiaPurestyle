package model;

import java.io.Serializable;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="SEDES")
public class Sede implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_SEDE;
	private String IMG_SEDE;
	private String NOM_SEDE;
	private String direccion;
	private String Url_Ubicacion;
	
	


	public Sede() {
		
	}

	public int getID_SEDE() {
		return ID_SEDE;
	}
	public void setID_SEDE(int iD_SEDE) {
		ID_SEDE = iD_SEDE;
	}
	public String getIMG_SEDE() {
		return IMG_SEDE;
	}

	public void setIMG_SEDE(String iMG_SEDE) {
		IMG_SEDE = iMG_SEDE;
	}
	
	

	public String getNOM_SEDE() {
		return NOM_SEDE;
	}

	public void setNOM_SEDE(String nOM_SEDE) {
		NOM_SEDE = nOM_SEDE;
	}



	public String getDireccion() {
		return direccion;
	}

	public void setDireccion(String direccion) {
		this.direccion = direccion;
	}

	public String getUrl_Ubicacion() {
		return Url_Ubicacion;
	}

	public void setUrl_Ubicacion(String url_Ubicacion) {
		Url_Ubicacion = url_Ubicacion;
	}
	
	
}
