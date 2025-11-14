package model;

import java.io.Serializable;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.NamedQuery;
import javax.persistence.Table;

@Entity
@Table(name ="CLIENTE")
@NamedQuery(name="CLIENTE.findAll", query = "select c from Cliente c")
public class Cliente implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_CLIENTE;
	//private String DNI;
	private String NOMBREREAL, USUARIO, CORREO, NRO_CEL, CONTRASEÑA, IMAGENCLI;
	@Column(name = "FECHA_REGISTRO", insertable = false, updatable = false)
	private String FECHA_REGISTRO;
	
	public Cliente() {
		
	}

	public int getID_CLIENTE() {
		return ID_CLIENTE;
	}

	public void setID_CLIENTE(int iD_CLIENTE) {
		ID_CLIENTE = iD_CLIENTE;
	}

	public String getNOMBREREAL() {
		return NOMBREREAL;
	}

	public void setNOMBREREAL(String nOMBREREAL) {
		NOMBREREAL = nOMBREREAL;
	}

	public String getUSUARIO() {
		return USUARIO;
	}

	public void setUSUARIO(String uSUARIO) {
		USUARIO = uSUARIO;
	}

	public String getCORREO() {
		return CORREO;
	}

	public void setCORREO(String cORREO) {
		CORREO = cORREO;
	}

	public String getNRO_CEL() {
		return NRO_CEL;
	}

	public void setNRO_CEL(String nRO_CEL) {
		NRO_CEL = nRO_CEL;
	}

	public String getCONTRASEÑA() {
		return CONTRASEÑA;
	}

	public void setCONTRASEÑA(String cONTRASEÑA) {
		CONTRASEÑA = cONTRASEÑA;
	}

	public String getFECHA_REGISTRO() {
		return FECHA_REGISTRO;
	}

	public void setFECHA_REGISTRO(String fECHA_REGISTRO) {
		FECHA_REGISTRO = fECHA_REGISTRO;
	}

	public String getIMAGENCLI() {
		return IMAGENCLI;
	}

	public void setIMAGENCLI(String iMAGENCLI) {
		IMAGENCLI = iMAGENCLI;
	}
	
	

	
	
	
	
}
