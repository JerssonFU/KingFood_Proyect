package Controlador;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class UsuarioController {
    public UsuarioController() {
        initController();
    }

    private void initController() {
        System.out.println("UsuarioController inicializado");
    }

    public void handleLogin(String correo, String pass) {
        if (!"".equals(correo) && !"".equals(pass)) {
            System.out.println("Validando usuario con correo: " + correo);
            if ("admin".equals(correo) && "12345".equals(pass)) {
                System.out.println("Inicio de sesión exitoso");
            } else {
                System.out.println("Correo o contraseña incorrectos");
            }
        } else {
            System.out.println("Debe ingresar todos los datos");
        }
    }

}
