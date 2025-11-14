let dropdown=document.querySelectorAll('.contendor-dropdown');
        dropdown.forEach(dropdownpee=>{
            let select=dropdownpee.querySelector('.seleccionar');
            let caret=dropdownpee.querySelector('.caret');
            let menu=dropdownpee.querySelector('.menu');
            let opciones =dropdownpee.querySelectorAll('.menu li');
            let seleccionado=dropdownpee.querySelector('.seleccionado');

            select.addEventListener('click', ()=> {
                select.classList.toggle('seleccionar-clicked')
                caret.classList.toggle('caret-rotate');
                menu.classList.toggle('menu-abierto')
            });
            opciones.forEach(option=>{
                option.addEventListener('click', ()=>{
                    seleccionado.innerText=option.innerText;
                    select.classList.remove('seleccionar-clicked');
                    caret.classList.remove('caret-rotate')
                    menu.classList.remove('menu-abierto')
                    opciones.forEach(option=> {
                        option.classList.remove('active');
                    });
                    option.classList.add('active');
                });
            });
            document.addEventListener('click', (event) => {
            if (!dropdownpee.contains(event.target)) {
                menu.classList.remove('menu-abierto');
                caret.classList.remove('caret-rotate');
                select.classList.remove('seleccionar-clicked');
            }
        });
        });