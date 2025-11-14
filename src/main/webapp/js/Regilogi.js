let contenedor= document.querySelector('.Contenedor');
let registerlink= document.querySelector('.register-link');
let loginlink= document.querySelector('.login-link');

registerlink.onclick = ()=>{
    contenedor.classList.add('active');
}
loginlink.onclick = ()=>{
    contenedor.classList.remove('active');
}

document.getElementById('reform').addEventListener('submit', function(event) {
    let usuario = document.querySelector('input[name="usuario"]');
    let email = document.querySelector('input[name="email"]');
    let telefono = document.querySelector('input[name="numerocell"]');
    let pass = document.querySelector('input[name="contrasena"]');
    let passConfirm = document.querySelector('input[name="confirmcontra"]');

    let valido = true;

    function limpiarErrores() {
        document.querySelectorAll('.error-msg').forEach(el => el.remove());
        document.querySelectorAll('.input-error').forEach(el => el.classList.remove('input-error'));
    }

    function mostrarError(input, mensaje) {
        let error = document.createElement('div');
        error.className = 'error-msg';
        error.textContent = mensaje;
        input.parentNode.appendChild(error);
        input.classList.add('input-error');
    }
    limpiarErrores();

    if (usuario.value.length < 4) {
        mostrarError(usuario, 'Debe tener al menos 4 caracteres');
        valido = false;
    }

    if (!email.value.includes('@')) {
        mostrarError(email, 'Correo inválido');
        valido = false;
    }

    if (!/^\d+$/.test(telefono.value)) {
        mostrarError(telefono, 'Número de teléfono no válido');
        valido = false;
    }

    if (pass.value.length < 4) {
        mostrarError(pass, 'Debe tener al menos 4 caracteres');
        valido = false;
    }

    if (pass.value !== passConfirm.value) {
        mostrarError(passConfirm, 'Las contraseñas no coinciden');
        valido = false;
    }

    if (!valido) {
        event.preventDefault();
    }
});