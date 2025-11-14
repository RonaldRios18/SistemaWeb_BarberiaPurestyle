package model;

import java.io.Serializable;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQuery;
import javax.persistence.Table;

@Entity
@Table(name = "DETALLE_BOLETA_PRO")
@NamedQuery(name = "DetalleBoletaPro.findAll", query = "SELECT D FROM DetalleBoletaPro D")
public class DetalleBoletaPro implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_DETALLE;
	
	@ManyToOne
	@JoinColumn(name = "ID_BOLETA")
	private BoletaPro ID_BOLETA;
	@ManyToOne
	@JoinColumn(name = "ID_PRODUCTO")
	private Producto ID_PRODUCTO;
	
	private int CANTIDAD;
	private Double PRECIO_UNITARIO;
	private Double SUBTOTAL;
	
	public DetalleBoletaPro() {
		
	}

	public int getID_DETALLE() {
		return ID_DETALLE;
	}

	public void setID_DETALLE(int iD_DETALLE) {
		ID_DETALLE = iD_DETALLE;
	}

	public BoletaPro getID_BOLETA() {
		return ID_BOLETA;
	}

	public void setID_BOLETA(BoletaPro iD_BOLETA) {
		ID_BOLETA = iD_BOLETA;
	}

	public Producto getID_PRODUCTO() {
		return ID_PRODUCTO;
	}

	public void setID_PRODUCTO(Producto iD_PRODUCTO) {
		ID_PRODUCTO = iD_PRODUCTO;
	}

	public int getCANTIDAD() {
		return CANTIDAD;
	}

	public void setCANTIDAD(int cANTIDAD) {
		CANTIDAD = cANTIDAD;
	}

	public Double getPRECIO_UNITARIO() {
		return PRECIO_UNITARIO;
	}

	public void setPRECIO_UNITARIO(Double pRECIO_UNITARIO) {
		PRECIO_UNITARIO = pRECIO_UNITARIO;
	}

	public Double getSUBTOTAL() {
		return SUBTOTAL;
	}

	public void setSUBTOTAL(Double sUBTOTAL) {
		SUBTOTAL = sUBTOTAL;
	}
	
	
	
	
}
