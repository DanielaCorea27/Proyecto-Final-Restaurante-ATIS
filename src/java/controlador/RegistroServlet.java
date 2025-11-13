/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controlador;

import java.io.IOException;
import java.util.HashMap;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {

    // HashMap para simular almacenamiento temporal de usuarios
    // Clave: email, Valor: password
    private static final HashMap<String, String> usuarios = new HashMap<>();
    
    // HashMap para almacenar los nombres de los usuarios
    // Clave: email, Valor: nombre completo
    private static final HashMap<String, String> nombres = new HashMap<>();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Configurar codificación para caracteres especiales
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Obtener los parámetros del formulario
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validar que los campos no estén vacíos
        if (nombre == null || nombre.trim().isEmpty() || 
            email == null || email.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Por favor complete todos los campos");
            request.getRequestDispatcher("/vistas/login.jsp").forward(request, response);
            return;
        }

        // Validar formato de email
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            request.setAttribute("error", "El formato del correo no es válido");
            request.getRequestDispatcher("/vistas/login.jsp").forward(request, response);
            return;
        }

        // Validar longitud de contraseña
        if (password.length() < 8) {
            request.setAttribute("error", "La contraseña debe tener al menos 8 caracteres");
            request.getRequestDispatcher("/vistas/login.jsp").forward(request, response);
            return;
        }

        // Verificar si el usuario ya existe
        if (usuarios.containsKey(email)) {
            request.setAttribute("error", "El usuario ya existe. Por favor inicie sesión.");
            request.getRequestDispatcher("/vistas/login.jsp").forward(request, response);
        } else {
            // Registrar el nuevo usuario
            usuarios.put(email, password);
            nombres.put(email, nombre);
            
            request.setAttribute("mensaje", "¡Registro exitoso! Ahora puedes iniciar sesión.");
            request.getRequestDispatcher("/vistas/login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Si alguien intenta acceder por GET, redirigir al login
        response.sendRedirect(request.getContextPath() + "/vistas/login.jsp");
    }

    // Método público que puede usar LoginServlet para validar usuarios
    public static boolean validarUsuario(String email, String password) {
        if (email == null || password == null) {
            return false;
        }
        return usuarios.containsKey(email) && usuarios.get(email).equals(password);
    }

    // Método público para obtener el nombre del usuario
    public static String obtenerNombre(String email) {
        return nombres.get(email);
    }

    // Método público para verificar si un usuario existe
    public static boolean usuarioExiste(String email) {
        return usuarios.containsKey(email);
    }

    // Método público para obtener la cantidad de usuarios registrados
    public static int getCantidadUsuarios() {
        return usuarios.size();
    }
}