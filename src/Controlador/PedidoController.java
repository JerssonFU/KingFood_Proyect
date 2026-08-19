package Controlador;

public class PedidoController {
    public PedidoController() {
        initController();
    }

    private void initController() {
        System.out.println("PedidoController inicializado");
    }

    public void handlePedido(int idSala, int numMesa, double total, String usuario) {
        System.out.println("Registrando pedido para sala " + idSala + " y mesa " + numMesa);
        System.out.println("Total: " + total + ", Usuario: " + usuario);
    }

}
