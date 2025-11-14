package model;

import java.io.Serializable;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.NamedQuery;
import javax.persistence.Table;

@Entity
@Table(name="TB_ADMIN")
@NamedQuery(name="Admin.findAll",query="Select a from Admin a")
public class Admin implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id_admin;
	private String dni_admin;
	private String nombre_admin, ape_barbero,telefono_admin ,usuario,passw;
	
	public Admin() {
		
	}

	public int getId_admin() {
		return id_admin;
	}

	public void setId_admin(int id_admin) {
		this.id_admin = id_admin;
	}

	public String getDni_admin() {
		return dni_admin;
	}

	public void setDni_admin(String dni_admin) {
		this.dni_admin = dni_admin;
	}

	public String getNombre_admin() {
		return nombre_admin;
	}

	public void setNombre_admin(String nombre_admin) {
		this.nombre_admin = nombre_admin;
	}

	public String getApe_barbero() {
		return ape_barbero;
	}

	public void setApe_barbero(String ape_barbero) {
		this.ape_barbero = ape_barbero;
	}

	public String getTelefono_admin() {
		return telefono_admin;
	}

	public void setTelefono_admin(String telefono_admin) {
		this.telefono_admin = telefono_admin;
	}

	public String getUsuario() {
		return usuario;
	}

	public void setUsuario(String usuario) {
		this.usuario = usuario;
	}

	public String getPassw() {
		return passw;
	}

	public void setPassw(String passw) {
		this.passw = passw;
	}
	
	
	
	
}
