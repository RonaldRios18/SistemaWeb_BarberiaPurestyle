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
@Table(name = "PRODUCTO")
@NamedQuery(name = "Producto.findAll", query = "SELECT P FROM Producto P")
public class Producto implements Serializable{
	private static final long serialVersionUID = 1L;
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ID_PRODUCTO;
	
	
	@ManyToOne
	@JoinColumn(name = "ID_CATEGORIA")
	private Categoria Categoria;
	private String IMAGEN, NOMPRODUC, DESCRIPCION;
	private double PRECIO;
	private int STOCKACTUAL, STOCKMINIMO, STOCKMAXIMO;
	
	public Producto() {
		
	}
	
	
	public Categoria getCategoria() {
		return Categoria;
	}

	public void setCategoria(Categoria categoria) {
		Categoria = categoria;
	}

	public int getID_PRODUCTO() {
		return ID_PRODUCTO;
	}

	public void setID_PRODUCTO(int iD_PRODUCTO) {
		ID_PRODUCTO = iD_PRODUCTO;
	}

	public String getIMAGEN() {
		return IMAGEN;
	}

	public void setIMAGEN(String iMAGEN) {
		IMAGEN = iMAGEN;
	}

	public String getNOMPRODUC() {
		return NOMPRODUC;
	}

	public void setNOMPRODUC(String nOMPRODUC) {
		NOMPRODUC = nOMPRODUC;
	}

	public String getDESCRIPCION() {
		return DESCRIPCION;
	}

	public void setDESCRIPCION(String dESCRIPCION) {
		DESCRIPCION = dESCRIPCION;
	}

	public double getPRECIO() {
		return PRECIO;
	}

	public void setPRECIO(double pRECIO) {
		PRECIO = pRECIO;
	}

	public int getSTOCKACTUAL() {
		return STOCKACTUAL;
	}

	public void setSTOCKACTUAL(int sTOCKACTUAL) {
		STOCKACTUAL = sTOCKACTUAL;
	}

	public int getSTOCKMINIMO() {
		return STOCKMINIMO;
	}

	public void setSTOCKMINIMO(int sTOCKMINIMO) {
		STOCKMINIMO = sTOCKMINIMO;
	}

	public int getSTOCKMAXIMO() {
		return STOCKMAXIMO;
	}

	public void setSTOCKMAXIMO(int sTOCKMAXIMO) {
		STOCKMAXIMO = sTOCKMAXIMO;
	}
	

}
