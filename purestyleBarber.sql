-- ===============================================
-- CREACIÓN DE BASE DE DATOS Y ESQUEMA (BD_PURESTYLE1)
-- ===============================================
CREATE DATABASE BD_PURESTYLE1;
USE BD_PURESTYLE1;

-- -----------------------------------------------
-- TABLA: CLIENTE (Almacena datos de los usuarios del sistema)
-- ID_CLIENTE comienza en 1000.
-- -----------------------------------------------
CREATE TABLE CLIENTE
(
ID_CLIENTE	INT(11) NOT NULL AUTO_INCREMENT,
IMAGENCLI VARCHAR(255),
NOMBREREAL	VARCHAR(30) NOT NULL,
USUARIO		VARCHAR(30) NOT NULL,
CORREO		VARCHAR(40) NOT NULL,
NRO_CEL		VARCHAR(11) NOT NULL,
CONTRASEÑA VARCHAR(40) NOT NULL,
FECHA_REGISTRO DATE DEFAULT (CURRENT_DATE),
PRIMARY KEY (ID_CLIENTE)
);
ALTER TABLE CLIENTE AUTO_INCREMENT = 1000;
SELECT * FROM CLIENTE;

-- -----------------------------------------------
-- TABLA: CATEGORIA (Clasificación de productos: Barba, Perfume, Afeitado)
-- -----------------------------------------------
CREATE TABLE CATEGORIA (
ID_CATEGORIA INT(11) NOT NULL AUTO_INCREMENT,
NOMCATEGO VARCHAR(50) NOT NULL,
PRIMARY KEY (ID_CATEGORIA)
);
SELECT * FROM CATEGORIA;

-- INSERCIÓN DE CATEGORÍAS
INSERT INTO CATEGORIA VALUE(NULL,"Cuidado De Barba");
INSERT INTO CATEGORIA VALUE(NULL,"Perfume");
INSERT INTO CATEGORIA VALUE(NULL,"Afeitado");

-- -----------------------------------------------
-- TABLA: PRODUCTO (Almacena el catálogo y stock de artículos a la venta)
-- ID_PRODUCTO comienza en 2000.
-- -----------------------------------------------
CREATE TABLE PRODUCTO(
ID_PRODUCTO INT(11) NOT NULL AUTO_INCREMENT,
ID_CATEGORIA INT(11),
IMAGEN VARCHAR(255),
NOMPRODUC VARCHAR(50) NOT NULL,
DESCRIPCION VARCHAR(200),
PRECIO DECIMAL(10,2) NOT NULL,
STOCKACTUAL INT NOT NULL,
STOCKMINIMO INT NOT NULL,
STOCKMAXIMO INT NOT NULL,
PRIMARY KEY (ID_PRODUCTO)
);
ALTER TABLE PRODUCTO AUTO_INCREMENT = 2000;

SELECT * FROM PRODUCTO;

-- RELACIÓN FK: PRODUCTO con CATEGORIA
ALTER TABLE PRODUCTO
ADD CONSTRAINT FK_PRODUCTO_CATEGORIA
FOREIGN KEY (ID_CATEGORIA)
REFERENCES CATEGORIA(ID_CATEGORIA);

-- -----------------------------------------------
-- TABLA: BOLETA_PRO (Cabecera de las transacciones de venta de productos)
-- -----------------------------------------------
CREATE TABLE BOLETA_PRO(
ID_BOLETA INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
FECHA_EMISION DATETIME DEFAULT CURRENT_TIMESTAMP,
TOTAL DECIMAL(10,2) NOT NULL,
ID_CLIENTE INT,
ESTADO ENUM('Pagado', 'Pendiente', 'Anulado') DEFAULT 'Pagado',
FOREIGN KEY (ID_CLIENTE) REFERENCES CLIENTE(ID_CLIENTE)
);
SELECT * FROM BOLETA_PRO;

-- -----------------------------------------------
-- TABLA: DETALLE_BOLETA_PRO (Detalle de los productos incluidos en cada boleta)
-- -----------------------------------------------
CREATE TABLE DETALLE_BOLETA_PRO(
ID_DETALLE INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
ID_BOLETA INT(11) NOT NULL,
ID_PRODUCTO INT(11) NOT NULL,
CANTIDAD INT NOT NULL,
PRECIO_UNITARIO DECIMAL(10,2) NOT NULL,
SUBTOTAL DECIMAL(10,2) NOT NULL,
FOREIGN KEY (ID_BOLETA) REFERENCES BOLETA_PRO(ID_BOLETA),
FOREIGN KEY (ID_PRODUCTO) REFERENCES PRODUCTO(ID_PRODUCTO)
);
SELECT * FROM DETALLE_BOLETA_PRO;


-- CONSULTA JOIN: Información completa de las ventas (Detalle + Boleta + Producto + Cliente)
SELECT db.ID_DETALLE, db.ID_BOLETA, db.ID_PRODUCTO, p.NOMPRODUC AS NOMBRE_PRODUCTO, db.CANTIDAD, db.PRECIO_UNITARIO, db.SUBTOTAL,
b.FECHA_EMISION, b.TOTAL, c.ID_CLIENTE, c.NOMBREREAL AS NOMBRE_CLIENTE, c.CORREO, c.NRO_CEL
FROM DETALLE_BOLETA_PRO db JOIN BOLETA_PRO b ON db.ID_BOLETA = b.ID_BOLETA
JOIN PRODUCTO p ON db.ID_PRODUCTO = p.ID_PRODUCTO
JOIN CLIENTE c ON b.ID_CLIENTE = c.ID_CLIENTE;

-- -----------------------------------------------
-- TABLA: SEDES (Ubicaciones físicas de las barberías)
-- -----------------------------------------------
CREATE TABLE SEDES(
ID_SEDE INT PRIMARY KEY AUTO_INCREMENT,
IMG_SEDE VARCHAR(255),
NOM_SEDE VARCHAR(50) NOT NULL,
DIRECCION VARCHAR (200) NOT NULL,
URL_UBICACION VARCHAR(1000) NOT NULL
);
-- INSERCIÓN DE DATOS EN SEDES
INSERT INTO SEDES VALUE(NULL,"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6QWFZaQ5GmDGZvKuMNPdK7hCGySaYKH3-3w&s","S.J.L","Jr, Rio Huallaga Mz. M Lte. 18, San Juan de Lurigancho 15434.","https://www.google.com.pe/maps/place/Barber%C3%ADa+y+Estilos+al+Rostro/@-11.977897,-77.0057342,16.5z/data=!4m10!1m2!2m1!1sbarber%C3%ADa+cerca+de+San+Juan+de+Lurigancho!3m6!1s0x9105c5fae0a60dd5:0xd8e9ea64d17bbb89!8m2!3d-11.978506!4d-76.9997048!15sCiliYXJiZXLDrWEgY2VyY2EgZGUgU2FuIEp1YW4gZGUgTHVyaWdhbmNob1orIiliYXJiZXLDrWEgY2VyY2EgZGUgc2FuIGp1YW4gZGUgbHVyaWdhbmNob5IBC2JhcmJlcl9zaG9wmgEjQ2haRFNVaE5NRzluUzBWSlEwRm5TVVJVYW5GUE1sVlJFQUWqAXgKCS9tLzAxMnF5YgoJL20vMDZtd2RfEAEqDSIJYmFyYmVyw61hKA4yIBABIhy0xbmCtCgNBszeRVs2ESWLSQAEBRkrr1z9PpuMMi0QAiIpYmFyYmVyw61hIGNlcmNhIGRlIHNhbiBqdWFuIGRlIGx1cmlnYW5jaG_gAQD6AQQIFxAv!16s%2Fg%2F11vxtr1x9r?hl=es-419&entry=ttu&g_ep=EgoyMDI1MDYyMi4wIKXMDSoASAFQAw%3D%3D");
INSERT INTO SEDES VALUE(NULL,"https://images.fresha.com/locations/location-profile-images/1236185/1699857/cdceaf57-ad04-4e9b-87fb-efdde910b168-MonarcaBarberShop-SanIsidro-PE-ProvinciaDeLima-LIMA-Sanisidro-Fresha.jpg","Centro de Lima","Jirón Ica 181, Lima 15001","https://www.google.com.pe/maps/place/Barber%C3%ADa+MASCHIO/@-12.050457,-77.1865372,12z/data=!4m10!1m2!2m1!1sbarber%C3%ADa+cerca+de+CENTRO+DE+LIMA!3m6!1s0x9105c9a3491d8b1d:0x2b5a04003a928d4a!8m2!3d-12.0467266!4d-77.0329701!15sCiFiYXJiZXLDrWEgY2VyY2EgZGUgQ0VOVFJPIERFIExJTUFaIyIhYmFyYmVyw61hIGNlcmNhIGRlIGNlbnRybyBkZSBsaW1hkgELYmFyYmVyX3Nob3CaASRDaGREU1VoTk1HOW5TMFZKUTBGblNVUmtlWFYyVVc5blJSQUKqAXkKCS9tLzAxMnF5YgoJL20vMDVmbXFiCggvbS8wbHBmaBABKg0iCWJhcmJlcsOtYSgOMh8QASIb198Fm8AabuArZLw7hPWTpILjaoS8Ja18szPvMiUQAiIhYmFyYmVyw61hIGNlcmNhIGRlIGNlbnRybyBkZSBsaW1h4AEA-gEECAAQPg!16s%2Fg%2F11lkg79_hq?hl=es-419&entry=ttu&g_ep=EgoyMDI1MDYyMi4wIKXMDSoASAFQAw%3D%3D");
INSERT INTO SEDES VALUE(NULL,"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiMv40DYSO1cWMMGtQhWkfXCzZoEIj6GKXFA&s","Agustino","Jose Riva Aguero 1862, El Agustino 15006","https://www.google.com.pe/maps/place/Av.+Riva+Ag%C3%BCero+1862,+El+Agustino+15006/@-12.0409203,-76.999983,17z/data=!3m1!4b1!4m6!3m5!1s0x9105c6086a0008bd:0x28b15ad5f1224cfc!8m2!3d-12.0409203!4d-76.9974081!16s%2Fg%2F11ghnn4f43?hl=es-419&entry=ttu&g_ep=EgoyMDI1MDYyMi4wIKXMDSoASAFQAw%3D%3D");
INSERT INTO SEDES VALUE(NULL,"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqeE4ly_IqPO0EMGwMMz_GztGnZi2TBKPr5g&s","La Victoria","Ignacio Cossio 2102, La Victoria 15034","https://www.google.com.pe/maps/place/Tatto+And+Barber+New+Style/@-12.0754293,-77.0542363,14z/data=!4m10!1m2!2m1!1sbarber%C3%ADa+cerca+de+LA+VICTORIA!3m6!1s0x9105c980a582bb07:0xd3626c1d8b0e9d6d!8m2!3d-12.077997!4d-77.0132166!15sCh5iYXJiZXLDrWEgY2VyY2EgZGUgTEEgVklDVE9SSUFaICIeYmFyYmVyw61hIGNlcmNhIGRlIGxhIHZpY3RvcmlhkgELYmFyYmVyX3Nob3CaASRDaGREU1VoTk1HOW5TMFZKUTBGblNVTXllWFZNVm5wUlJSQUKqAWEKCS9tLzAxMnF5YhABKg0iCWJhcmJlcsOtYSgOMh8QASIb1881fC4B7l85cCWQ_flxPZh2hu4y7pgu8LHjMiIQAiIeYmFyYmVyw61hIGNlcmNhIGRlIGxhIHZpY3Rvcmlh4AEA-gEECAAQEQ!16s%2Fg%2F11pgvgh9dp?hl=es-419&entry=ttu&g_ep=EgoyMDI1MDYyMi4wIKXMDSoASAFQAw%3D%3D");
INSERT INTO SEDES VALUE(NULL,"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZCIwtj-WQ7unAoLYJLdDv-xi2TBK7nvzSew&s","Miraflores","C. Berlín 149, Miraflores 15074","https://www.google.com.pe/maps/place/Classic+Man+Barbershop/@-12.1195262,-77.0382361,15.75z/data=!4m10!1m2!2m1!1sbarber%C3%ADa+cerca+de+MIRAFLORES!3m6!1s0x9105c977cad38a87:0x965bdd02533efe94!8m2!3d-12.1223676!4d-77.031719!15sCh1iYXJiZXLDrWEgY2VyY2EgZGUgTUlSQUZMT1JFU5IBC2JhcmJlcl9zaG9wqgFgCgkvbS8wMTJxeWIQASoNIgliYXJiZXLDrWEoDjIfEAEiG9rPyiGvWyWVXNsqNKgu8ALvDGTaKhaO3r_9HTIhEAIiHWJhcmJlcsOtYSBjZXJjYSBkZSBtaXJhZmxvcmVz4AEA!16s%2Fg%2F11t_wgbf5j?hl=es-419&entry=ttu&g_ep=EgoyMDI1MDYyMi4wIKXMDSoASAFQAw%3D%3D");
SELECT * FROM SEDES;

-- -----------------------------------------------
-- TABLA: TB_BARBEROS (Almacena datos de los empleados barberos)
-- ID_BARB comienza en 3000.
-- -----------------------------------------------
CREATE TABLE TB_BARBEROS(
ID_BARB INT PRIMARY KEY AUTO_INCREMENT,
IMG_BARB VARCHAR(1000) NOT NULL,
DNI_BARB CHAR(8) NOT NULL,
APE_BARB VARCHAR(40) NOT NULL,
NOMB_BARB VARCHAR(40) NOT NULL,
TELEFO_BARB VARCHAR(20) NOT NULL,
CORREO_BARB VARCHAR (80) NOT NULL,
SALARIO_BARB DECIMAL(10,2) NOT NULL,
FECHA_CONTRATACION DATE DEFAULT (CURRENT_DATE),
ID_SEDE INT NOT NULL,
FOREIGN KEY (ID_SEDE) REFERENCES SEDES(ID_SEDE)
);
ALTER TABLE TB_BARBEROS AUTO_INCREMENT = 3000;

-- INSERCIÓN DE DATOS EN TB_BARBEROS
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://www.blogdelfotografo.com/wp-content/uploads/2022/01/retrato-anillo-luz.webp", 98685474, "ESPINOZA", "JUAN", "991640584", "juan@gmail.com", 1800, 3);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://media.gq.com.mx/photos/67e2e0ced89a1ddf0a935ad1/master/w_1920,c_limit/Hombres%20alfa.jpg", 85632548, "Gonzales Almada", "Franco Javier", "986574852", "franco14@gmail.com", 1500, 1);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://media.istockphoto.com/id/1335941248/es/foto/foto-de-un-joven-guapo-de-pie-sobre-un-fondo-gris.jpg?s=2048x2048&w=is&k=20&c=hZ2hYmOPWoY8qt0Oy2kmUsoPVgjVkW-9fnY98RFOu_Q=", 35687859, "Mendoza Saccatoma", "Elvis Marco", "968574745", "elvis@gmail.com", 1600, 2);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://tse1.mm.bing.net/th?id=OIP.T7iuDOMsd7w56STDmS0vZgHaJ4&pid=Api&P=0&h=180", 23569874, "García Hernández", "Thiago David", "968547589", "thiago@gmail.com", 1400, 2);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://tse3.mm.bing.net/th?id=OIP.HLs803NmwIfrxfX8OUAXGwHaJ7&pid=Api&P=0&h=180", 25369857, "Rodríguez Fernández", "Matías Gael", "985632544", "matias@gmail.com", 1400, 3);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://media.istockphoto.com/photos/serious-man-picture-id178899391?k=6&m=178899391&s=612x612&w=0&h=VvdkSD2bNzAOhqEGQmJ1epzwAjPwNmq-ma_GuTowgHA=", 24859678, "Torres Rivera", "Bruno Fabián", "968523564", "bruno@gmail.com", 1600, 1);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://tse2.mm.bing.net/th?id=OIP.iVrQaFYfyI-t3YiEoioFaQHaKO&pid=Api&P=0&h=180", 53654787, "Díaz Morales", "Maximiliano Daniel", "987564289", "daniel@gmail.com", 1600, 3);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://i.pinimg.com/736x/1d/ad/23/1dad231e553a19bb7764bc151212dfd7.jpg", 25898784, "Moreno Castro", "Jorge Eduardo", "963814523", "jorge@gmail.com", 1400, 1);
INSERT INTO TB_BARBEROS (IMG_BARB, DNI_BARB, APE_BARB, NOMB_BARB, TELEFO_BARB, CORREO_BARB, SALARIO_BARB, ID_SEDE)
VALUES ("https://media.istockphoto.com/photos/thirty-something-man-picture-id180746433?k=20&m=180746433&s=612x612&w=0&h=dpRsAJICnGqLxYkVIRd8KEwxCwBzxamPZZbmn9XKb-g=", 36589874, "Jiménez Rojas", "Manuel Alejandro", "978254635", "manuel@gmail.com", 1500, 2);


SELECT * FROM TB_BARBEROS;


-- -----------------------------------------------
-- TABLA: SERVICIOS (Catálogo de servicios de barbería con precios)
-- -----------------------------------------------
CREATE TABLE SERVICIOS(
ID_SERVICIO INT PRIMARY KEY AUTO_INCREMENT,
NOM_SERVICIO VARCHAR(50) NOT NULL,
PRECIO DECIMAL(10,2) NOT NULL
);
SELECT * FROM SERVICIOS;

-- INSERCIÓN DE SERVICIOS
INSERT INTO SERVICIOS VALUE(NULL,"Arreglo/Afeitado De Barba",35.00);
INSERT INTO SERVICIOS VALUE(NULL,"Corte de Pelo",45.00);
INSERT INTO SERVICIOS VALUE(NULL,"Limpieza Facil",70.00);

-- -----------------------------------------------
-- TABLA: TB_RESERVAR_CITAS (Registra las citas agendadas por los clientes)
-- ID_CITA comienza en 4000.
-- -----------------------------------------------
CREATE TABLE TB_RESERVAR_CITAS(
ID_CITA INT PRIMARY KEY AUTO_INCREMENT,
FECHA_HORA DATETIME,
ESTADO_CITA ENUM('Abierto', 'Cerrado') DEFAULT 'Abierto',
ID_SERVICIO INT,
ID_CLIENTE INT,
ID_BARBERO INT,
ID_SEDE INT,
FOREIGN KEY (ID_CLIENTE) REFERENCES CLIENTE(ID_CLIENTE),
FOREIGN KEY (ID_BARBERO) REFERENCES TB_BARBEROS(ID_BARB),
FOREIGN KEY (ID_SERVICIO) REFERENCES SERVICIOS(ID_SERVICIO),
FOREIGN KEY (ID_SEDE) REFERENCES SEDES(ID_SEDE)
);
ALTER TABLE TB_RESERVAR_CITAS AUTO_INCREMENT = 4000;
SELECT * FROM TB_RESERVAR_CITAS;


-- -----------------------------------------------
-- TABLA: TB_ADMIN (Almacena los datos de los administradores del sistema)
-- -----------------------------------------------
CREATE TABLE TB_ADMIN(
ID_ADMIN INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
DNI_ADMIN CHAR(8) NOT NULL,
NOMBRE_ADMIN VARCHAR(40) NOT NULL,
APE_BARBERO VARCHAR(40) NOT NULL, -- NOTA: Considerar renombrar a APE_ADMIN
TELEFONO_ADMIN CHAR(9) NOT NULL,
USUARIO VARCHAR (100) NOT NULL,
PASSW VARCHAR(30) NOT NULL
);
-- INSERCIÓN DE DATOS EN TB_ADMIN
INSERT INTO TB_ADMIN VALUES(1,25369878,'Francisco','Estrada','986936589','admin1','admin1');
SELECT * FROM TB_ADMIN;


-- ===============================================
-- PROCEDIMIENTOS ALMACENADOS
-- ===============================================

-- SP: RegistrarCliente (Inserta un nuevo registro en la tabla CLIENTE)
CREATE PROCEDURE RegistrarCliente(
IN CODCLIE		INT,
IN IMG VARCHAR(255),
IN NOMB			VARCHAR(30),
IN USU			VARCHAR(30),
IN CORREO		VARCHAR(40),
IN NROCEL		VARCHAR(10),
IN PASS         VARCHAR(40)
)
INSERT INTO CLIENTE (IMAGENCLI,NOMBREREAL, USUARIO, CORREO, NRO_CEL, CONTRASEÑA)
VALUES (IMG, NOMB, USU, CORREO, NROCEL, PASS);

-- LLAMADAS AL PROCEDIMIENTO RegistrarCliente (Inserción de Clientes de ejemplo)
CALL RegistrarCliente(NULL, 'https://i.pinimg.com/236x/3c/e3/b2/3ce3b22de4faab2e29b3d6704aa40cd5.jpg', 'Dayana Gabriela', 'Dayma12', 'Daawr@gmail.com', '991549567', 'sqlmp12');
CALL RegistrarCliente(NULL, 'https://i.pinimg.com/originals/a7/23/9b/a7239bfbe691b515e3243a34734dcaaf.jpg', 'Carlos', 'Carlos123', 'carlos@gmail.com', '987654321', 'password1');
CALL RegistrarCliente(NULL, 'https://i.pinimg.com/236x/e0/0a/df/e00adfcbe2baab031ba8002dc0ef3b62.jpg','Maria', 'Maria2024', 'maria@gmail.com', '912345678', 'password2');
CALL RegistrarCliente(NULL, 'https://sharedp.com/wp-content/uploads/2024/09/fotos-de-anime-para-perfil-1024x1024.jpg','Joel', 'Joel567', 'pedro@gmail.com', '923456789', 'password3');
CALL RegistrarCliente(NULL, 'https://i.pinimg.com/originals/14/e6/2f/14e62fc271f351304c8b3986cea179e6.jpg','Ana', 'AnaCool', 'ana@gmail.com', '934567890', 'password4');
CALL RegistrarCliente(NULL, 'https://sharedp.com/wp-content/uploads/2024/09/perfil-de-anime-1024x1024.jpg','Luis', 'Mater2023', 'mass@gmail.com', '945678901', 'password5');
CALL RegistrarCliente(NULL, 'https://i.pinimg.com/474x/90/e1/1a/90e11a7ca20b547d9ad681bc699b80c1.jpg','Laura', 'Laura89', 'laura@gmail.com', '990123456', 'password10');
CALL RegistrarCliente(NULL, 'https://i.pinimg.com/originals/0b/31/08/0b3108ea930248949d6ec76f7848e9a2.jpg','Elena', 'Elena98', 'elena@gmail.com', '978901234', 'password7');


-- SP: RegistrarProducto (Inserta un nuevo registro de producto en la tabla PRODUCTO)
CREATE PROCEDURE RegistrarProducto(
IN CODPRO		INT,
IN CODCATEGO	INT,
IN IMG VARCHAR(255),
IN NOMPRO		VARCHAR(50),
IN DESCRIP      VARCHAR(200),
IN PRECIO		DECIMAL(10,2),
IN STOCKA       INT,
IN STOCKMIN     INT,
IN STOCKMAX     INT
)
INSERT INTO PRODUCTO VALUES (CODPRO,CODCATEGO,IMG,NOMPRO,DESCRIP,PRECIO,STOCKA,STOCKMIN,STOCKMAX);

-- LLAMADAS AL PROCEDIMIENTO RegistrarProducto (Inserción de Productos de ejemplo)
CALL RegistrarProducto(NULL, 1,'https://thebarbercompany.pe/wp-content/uploads/2022/08/foto-producto-12082020145110-full.jpg', 'Beard Serum', 'Fórmula ligera y de rápida absorción', 85.00, 50, 10, 130);
CALL RegistrarProducto(NULL, 2,'https://thebarbercompany.pe/wp-content/uploads/2022/08/foto-producto-12082020150216-full-300x300.png', 'NINE Fragrance', 'perfume masculino formulado para atraer a las mujeres', 140.00, 15, 10, 50);
CALL RegistrarProducto(NULL, 3,'https://thebarbercompany.pe/wp-content/uploads/2022/08/foto-producto-01092020225237-full.jpg', 'Revit Toner', 'Suaviza la piel después de afeitar.', 80.00, 20, 5, 80);
CALL RegistrarProducto(NULL, 1,'https://thebarbercompany.pe/wp-content/uploads/2022/08/foto-producto-01092020225327-full.jpg', 'Shave Gel', 'Gel sin espuma diseñado para una afeitada al raz', 80.00, 13, 10, 10);

-- Productos para Cuidado De Barba (ID_CATEGORIA = 1)
CALL RegistrarProducto(NULL, 1, 'https://images-na.ssl-images-amazon.com/images/I/71wKkDXftIL._AC_SL1500_.jpg', 'Aceite para Barba "Elixir del Bosque"', 'Nutre e hidrata la barba, dejándola suave y brillante. Aroma amaderado.', 65.50, 40, 8, 100);
CALL RegistrarProducto(NULL, 1, 'https://i5.walmartimages.com.mx/gr/images/product-images/img_large/00750043521884L.jpg', 'Bálsamo para Barba "Fuerza y Estilo"', 'Controla y moldea la barba, proporcionando una fijación ligera y acondicionamiento.', 75.00, 30, 7, 80);
CALL RegistrarProducto(NULL, 1, 'https://tse3.mm.bing.net/th?id=OIP.HbNwrO9PxZAz_pHFQlyQGgHaHa&pid=Api&P=0&h=180', 'Champú para Barba "Limpieza Profunda"', 'Limpieza suave para barba y piel, eliminando residuos sin resecar.', 50.00, 55, 10, 120);

-- Productos para Perfume (ID_CATEGORIA = 2)
CALL RegistrarProducto(NULL, 2, 'https://farmacityar.vtexassets.com/arquivos/ids/165002-800-auto?v=636670334224600000&width=800&height=auto&aspect=true', 'Eau de Toilette "Esencia Urbana"', 'Fragancia fresca y moderna para el hombre contemporáneo. Notas cítricas y amaderadas.', 180.00, 25, 5, 60);
CALL RegistrarProducto(NULL, 2, 'https://m.media-amazon.com/images/I/51328MRso+L._AC_SL1000_.jpg', 'Loción After Shave "Refrescante Post-Afeitado"', 'Calma la piel irritada después del afeitado y deja una sensación de frescura duradera.', 95.50, 35, 10, 90);
CALL RegistrarProducto(NULL, 2, 'https://m.media-amazon.com/images/I/71h8ef6z2qL._AC_SL1500_.jpg', 'Agua de Colonia "Viento Marino"', 'Aroma ligero y revitalizante con toques marinos y cítricos, ideal para el día a día.', 110.00, 20, 5, 40);

-- Productos para Afeitado (ID_CATEGORIA = 3)
CALL RegistrarProducto(NULL, 3, 'https://www.sephora.com/productimages/sku/s51029-main-zoom.jpg', 'Crema de Afeitar "Suave Afeitado Clásico"', 'Proporciona una espuma rica y densa para un afeitado extremadamente suave y sin irritaciones.', 55.00, 60, 12, 150);
CALL RegistrarProducto(NULL, 3, 'https://tse1.mm.bing.net/th?id=OIP.AN0IIirRGEYp_25M7GEkSAHaJ1&pid=Api&P=0&h=180', 'Brocha de Afeitar de Pelo Sintético', 'Ideal para aplicar la crema de afeitar, creando una espuma densa y levantando el vello facial.', 120.00, 18, 3, 40);
CALL RegistrarProducto(NULL, 3, 'https://mensandbeauty.com/wp-content/uploads/2020/11/mejores-navajas-afeitar-cuchillas-hombre-facon.jpg', 'Navaja de Afeitar Clásica', 'Para un afeitado apurado y preciso, proporciona un control excepcional.', 250.00, 10, 2, 20);