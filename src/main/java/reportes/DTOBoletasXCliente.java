package reportes;

import java.util.Date; 

public class DTOBoletasXCliente {
    // Atributos privados
    private int ID_BOLETA;
    private Date FECHA_EMISION; 
    private Double TOTAL;        
    private String NOMBREREAL;
    private int ID_DETALLE;
    private String NOMPRODUC;
    private int CANTIDAD;
    private Double PRECIO_UNITARIO; 
    private Double SUBTOTAL;        

   
    public DTOBoletasXCliente(
            int iD_BOLETA,
            Date fECHA_EMISION,     
            Double tOTAL,           
            String nOMBREREAL,
            int iD_DETALLE,
            String nOMPRODUC,
            int cANTIDAD,
            Double pRECIO_UNITARIO, 
            Double sUBTOTAL) {      
        super();
        ID_BOLETA = iD_BOLETA;
        FECHA_EMISION = fECHA_EMISION;
        TOTAL = tOTAL;
        NOMBREREAL = nOMBREREAL;
        ID_DETALLE = iD_DETALLE;
        NOMPRODUC = nOMPRODUC;
        CANTIDAD = cANTIDAD;
        PRECIO_UNITARIO = pRECIO_UNITARIO;
        SUBTOTAL = sUBTOTAL;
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
    public String getNOMBREREAL() {
        return NOMBREREAL;
    }
    public void setNOMBREREAL(String nOMBREREAL) {
        NOMBREREAL = nOMBREREAL;
    }
    public int getID_DETALLE() {
        return ID_DETALLE;
    }
    public void setID_DETALLE(int iD_DETALLE) {
        ID_DETALLE = iD_DETALLE;
    }
    public String getNOMPRODUC() {
        return NOMPRODUC;
    }
    public void setNOMPRODUC(String nOMPRODUC) {
        NOMPRODUC = nOMPRODUC;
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
