let carritoVisible=false;
if(document.readyState=='loading'){
    document.addEventListener('DOMContentLoaded',ready)
}else{
    ready();
}

function ready(){
	
	cargarCarritoDesdeLocalStorage();
	
    let botonesEliminarItem = document.getElementsByClassName('btn-eliminar');
    for(let i=0; i<botonesEliminarItem.length; i++){
        let button=botonesEliminarItem[i]
        button.addEventListener('click', EliminarItemCarrito);
    }

    let botonesSumarCantidad=document.getElementsByClassName('sumar-cantidad');
    for(let i=0; i<botonesSumarCantidad.length; i++){
        let button= botonesSumarCantidad[i];
        button.addEventListener('click', sumarCantidad);
    }
    
    let botonesRestarCantidad=document.getElementsByClassName('restar-cantidad');
    for(let i=0; i<botonesRestarCantidad.length; i++){
        let button= botonesRestarCantidad[i];
        button.addEventListener('click', restarCantidad);
    }

    let botonesAgregarAlCarrito=document.getElementsByClassName('boton-item');
    for(let i=0; i<botonesAgregarAlCarrito.length; i++){
        let button=botonesAgregarAlCarrito[i];
        button.addEventListener('click', AgregarAlCarritoClicked);
    }

    document.getElementsByClassName('btn-pagar')[0].addEventListener('click', pagarClicked);
}

function cargarCarritoDesdeLocalStorage() {
    const carrito = JSON.parse(localStorage.getItem('carrito')) || [];

    carrito.forEach(producto => {
        AgregarAlCarrito(producto.titulo, producto.precio, producto.imagen, producto.id, producto.cantidad);
    });

    if (carrito.length > 0) {
        HacerVisibleelCarrito();
        ActualizarTotalCarrito();
    }
}


function guardarCarritoEnLocalStorage() {
    const carritoItems = document.getElementsByClassName('carrito-item');
    let carrito = [];

    for (let item of carritoItems) {
        carrito.push({
            id: item.getAttribute('data-id'),
            titulo: item.getElementsByClassName('carrito-item-titulo')[0].innerText,
            precio: item.getElementsByClassName('carrito-item-precio')[0].innerText,
            imagen: item.getElementsByTagName('img')[0].src,
            cantidad: item.getElementsByClassName('carrito-item-cantidad')[0].value
        });
    }

    localStorage.setItem('carrito', JSON.stringify(carrito));
}


function EliminarItemCarrito(event){
    let buttonClicked = event.target;
    buttonClicked.parentElement.remove();

    ActualizarTotalCarrito();
	guardarCarritoEnLocalStorage();
    OcultarCarrito();
}

function ActualizarTotalCarrito(){
    let carritoConte= document.getElementsByClassName('carrito')[0];
    let carritoItems= carritoConte.getElementsByClassName('carrito-item');
    let total= 0;

    for(let i=0; i<carritoItems.length; i++){
        let item= carritoItems[i];
        let precioElemento= item.getElementsByClassName('carrito-item-precio')[0];
        console.log(precioElemento);

        let precio = parseFloat(precioElemento.innerText.replace('$', '').replace(',', '.'));
        console.log(precio);

        let cantidadItem= item.getElementsByClassName('carrito-item-cantidad')[0];
        let cantidad= cantidadItem.value;
        console.log(cantidad);
        total=total + (precio*cantidad);
    }
    total= Math.round(total*100)/100;
	document.getElementsByClassName('carrito-precio-total')[0].innerText = 
	        '$' + total.toLocaleString("es-ES", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}

function OcultarCarrito(){
    let carritoItems=document.getElementsByClassName('carrito-items')[0];
    if(carritoItems.childElementCount==0){
        let carrito=document.getElementsByClassName('carrito')[0];
        carrito.style.marginRight='-100%';
        carrito.style.opacity='0';
        carritoVisible=false;

        let items=document.getElementsByClassName('contenedor-Items')[0]
        items.style.width='100%';
    }
}

function sumarCantidad(event){
    let buttonClicked=event.target;
    let selector=buttonClicked.parentElement;
    let cantidadActual= selector.getElementsByClassName('carrito-item-cantidad')[0].value;
    console.log(cantidadActual);
    cantidadActual++;
    selector.getElementsByClassName('carrito-item-cantidad')[0].value=cantidadActual;

    ActualizarTotalCarrito();
	guardarCarritoEnLocalStorage();

}

function restarCantidad(event){
    let buttonClicked=event.target;
    let selector=buttonClicked.parentElement;
    let cantidadActual= selector.getElementsByClassName('carrito-item-cantidad')[0].value;
    console.log(cantidadActual);
    cantidadActual--;
    if(cantidadActual>=1){
        selector.getElementsByClassName('carrito-item-cantidad')[0].value=cantidadActual;
        ActualizarTotalCarrito();
		guardarCarritoEnLocalStorage();

    }

}

function AgregarAlCarritoClicked(event){
	let button = event.target;
	    let item = button.parentElement;
	    let titulo = item.getElementsByClassName('titulo-item')[0].innerText;
	    let precio = item.getElementsByClassName('precio-item')[0].innerText;
	    let imagenSrc = item.getElementsByClassName('img-item')[0].src;
	    let idProducto = button.getAttribute('data-id');

    AgregarAlCarrito(titulo, precio, imagenSrc, idProducto);

    HacerVisibleelCarrito();

    ActualizarTotalCarrito();
}

function AgregarAlCarrito(titulo, precio, imagenSrc, idProducto, cantidad = 1){
    let item = document.createElement('div');
    item.classList.add('item');
    let itemscarrito = document.getElementsByClassName('carrito-items')[0];
    
    let nombresItemsCarrito = itemscarrito.getElementsByClassName('carrito-item-titulo');
    for(let i=0; i<nombresItemsCarrito.length; i++){
        if(nombresItemsCarrito[i].innerText == titulo){
            alert("El Item ya se encuentra en el carrito");
            return;
        }
    }

    let itemCarritoContenido = `
        <div class="carrito-item" data-id="${idProducto}">
            <img src="${imagenSrc}" width="80px">
            <div class="carrito-item-detalles">
                <span class="carrito-item-titulo">${titulo}</span>
                <div class="selector-cantidad">
                    <i class="fa-solid fa-minus restar-cantidad"></i>
                    <input type="text" value="${cantidad}" class="carrito-item-cantidad" disabled>
                    <i class="fa-solid fa-plus sumar-cantidad"></i>
                </div>
                <span class="carrito-item-precio">${precio}</span>
            </div>
            <span class="btn-eliminar">
                <i class="fa-solid fa-trash"></i>
            </span>
        </div>
    `;
    item.innerHTML = itemCarritoContenido;
    itemscarrito.append(item);

    item.getElementsByClassName('btn-eliminar')[0].addEventListener('click', function(){
        EliminarItemCarrito(event);
        guardarCarritoEnLocalStorage();
    });

    item.getElementsByClassName('sumar-cantidad')[0].addEventListener('click', function(){
        sumarCantidad(event);
        guardarCarritoEnLocalStorage();
    });

    item.getElementsByClassName('restar-cantidad')[0].addEventListener('click', function(){
        restarCantidad(event);
        guardarCarritoEnLocalStorage();
    });

    guardarCarritoEnLocalStorage();
}

//piola
function pagarClicked(event) {
    let carritoItems = document.getElementsByClassName('carrito-item');
    let itemsData = [];
    let total = document.getElementsByClassName('carrito-precio-total')[0].innerText
        .replace('$', '').replace('.', '').replace(',', '.').replace('$', '');

    for (let i = 0; i < carritoItems.length; i++) {
        let item = carritoItems[i];
        let id = item.getAttribute('data-id');
        let cantidad = item.getElementsByClassName('carrito-item-cantidad')[0].value;

        itemsData.push({
            id: parseInt(id),
            cantidad: parseInt(cantidad)
        });
    }

    // Actualizar stock
    fetch('gestionproducto', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `menu=IndexProducto&accion=ActualizarStock&items=${encodeURIComponent(JSON.stringify(itemsData))}`
    })
    .then(response => {
        if (!response.ok) throw new Error('Error al actualizar el stock');
        return response.text();
    })
    .then(data => {
        console.log('Stock actualizado:', data);

        // Registrar la boleta
        return fetch('gestionboleta', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `menu=BoletaPro&accion=Registrar&total=${total}&idCliente=${clienteId}`
        });
    })
    .then(response => response.text())
    .then(idBoleta => {
        console.log('Boleta registrada con ID:', idBoleta);

        // Registrar detalle de boleta
        return fetch('gestionboleta', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `menu=BoletaPro&accion=RegistrarDetalle&idBoleta=${idBoleta}&detalle=${encodeURIComponent(JSON.stringify(itemsData))}`
        });
    })
    .then(response => {
        if (!response.ok) throw new Error('Error al registrar detalle');
        return response.text();
    })
    .then(data => {
        console.log('Detalle registrado:', data);

        Swal.fire({
            icon: 'success',
            title: '¡Compra realizada!',
            text: 'Gracias por tu compra.',
            timer: 3000
        });

        GenerarPDF();

        // Vaciar carrito
        let carritoItemsContainer = document.getElementsByClassName('carrito-items')[0];
        while (carritoItemsContainer.hasChildNodes()) {
            carritoItemsContainer.removeChild(carritoItemsContainer.firstChild);
        }

        localStorage.removeItem('carrito');
        ActualizarTotalCarrito();
        OcultarCarrito();
    })
    .catch((error) => {
        console.error('Error en el proceso de compra:', error);
        Swal.fire({
            icon: 'error',
            title: 'Error en la compra',
            text: error.message
        });
    });
}


function HacerVisibleelCarrito(event){
    carritoVisible=true;
    let carrito=document.getElementsByClassName('carrito')[0];
    carrito.style.marginRight='0';
    carrito.style.opacity = '1';
    let items = document.getElementsByClassName('contenedor-Items')[0];
    items.style.width= '60%';
}

function GenerarPDF(){
    let carritoItems = document.getElementsByClassName('carrito-item');
    let total = document.getElementsByClassName('carrito-precio-total')[0].innerText;
    
    let clienteNombre = window.clienteNombre || "Cliente no identificado";
    let clienteCorreo = window.clienteCorreo || "";
    let clienteTelefono = window.clienteTelefono || "";

    let { jsPDF } = window.jspdf;
    let doc = new jsPDF();

    doc.setFontSize(20);
    doc.text('Boleta de Compra - Pure Style', 10, 10);
    
    doc.setFontSize(12);
    doc.text(`Cliente: ${clienteNombre}`, 10, 20);
    doc.text(`Correo: ${clienteCorreo}`, 10, 25);
    doc.text(`Teléfono: ${clienteTelefono}`, 10, 30);

    doc.setFontSize(13);
    let ypos = 40;
    
    for(let i = 0; i < carritoItems.length; i++){
        let item = carritoItems[i];
        let nombreItem = item.getElementsByClassName('carrito-item-titulo')[0].innerText;
        let precioItem = item.getElementsByClassName('carrito-item-precio')[0].innerText;
        let cantidadItem = item.getElementsByClassName('carrito-item-cantidad')[0].value;
        
        doc.text(`Item: ${nombreItem} - Cantidad: ${cantidadItem} - Precio: ${precioItem}`, 10, ypos);
        ypos += 10;
    }
    
    doc.setFontSize(14);
    doc.text(`Total: ${total}`, 10, ypos + 10);

    doc.save('Boleta.pdf');
}