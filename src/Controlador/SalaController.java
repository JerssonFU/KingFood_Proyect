package Controlador;

public class SalaController {
    public SalaController() {
        initController();
    }

    private void initController() {
        System.out.println("SalaController inicializado");
    }

    public void handleSala(String nombre, int mesas) {
        System.out.println("Registrando sala: " + nombre);
        System.out.println("Número de mesas: " + mesas);
    }

}
