package Controlador;

import java.text.SimpleDateFormat;
import java.util.Date;

public class PlatoController {
    public PlatoController() {
        initController();
    }

    private void initController() {
        System.out.println("PlatoController inicializado");
    }

    public void handlePlato(String nombre, double precio) {
        String fecha = new SimpleDateFormat("yyyy-MM-dd").format(new Date());
        System.out.println("Registrando plato: " + nombre);
        System.out.println("Precio: " + precio + ", Fecha: " + fecha);
    }

}

