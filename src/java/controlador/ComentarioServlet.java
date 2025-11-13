/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controlador;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.google.gson.Gson;

@WebServlet(name = "ComentarioServlet", urlPatterns = {"/ComentarioServlet"})
public class ComentarioServlet extends HttpServlet {

    // Lista estática para almacenar comentarios (simula una BD)
    private static List<Comentario> comentarios = new ArrayList<>();
    private static int contadorId = 4;
    private static Gson gson = new Gson();

    // Inicializar comentarios predeterminados
    static {
        comentarios.add(new Comentario(1, "Gerardo V.", "Sabores únicos."));
        comentarios.add(new Comentario(2, "Daniel P.", "Burger top."));
        comentarios.add(new Comentario(3, "Edgar U.", "Postre inolvidable."));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Devolver todos los comentarios en formato JSON
            String json = gson.toJson(comentarios);
            out.print(json);
            out.flush();
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
            out.flush();
        } finally {
            out.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Configurar la respuesta como JSON
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String accion = request.getParameter("accion");
            
            if ("agregar".equals(accion)) {
                String nombre = request.getParameter("nombre");
                String texto = request.getParameter("texto");
                
                if (nombre != null && texto != null && !nombre.trim().isEmpty() && !texto.trim().isEmpty()) {
                    Comentario nuevo = new Comentario(contadorId++, nombre.trim(), texto.trim());
                    comentarios.add(nuevo);
                    out.print(gson.toJson(nuevo));
                } else {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Nombre y texto son requeridos\"}");
                }
                
            } else if ("editar".equals(accion)) {
                String idParam = request.getParameter("id");
                if (idParam == null || idParam.isEmpty()) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"ID es requerido\"}");
                    out.flush();
                    return;
                }
                
                int id = Integer.parseInt(idParam);
                String nombre = request.getParameter("nombre");
                String texto = request.getParameter("texto");
                
                boolean encontrado = false;
                for (Comentario c : comentarios) {
                    if (c.getId() == id) {
                        c.setNombre(nombre.trim());
                        c.setTexto(texto.trim());
                        out.print(gson.toJson(c));
                        encontrado = true;
                        break;
                    }
                }
                
                if (!encontrado) {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"error\":\"Comentario no encontrado\"}");
                }
                
            } else if ("eliminar".equals(accion)) {
                String idParam = request.getParameter("id");
                if (idParam == null || idParam.isEmpty()) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"ID es requerido\"}");
                    out.flush();
                    return;
                }
                
                int id = Integer.parseInt(idParam);
                boolean eliminado = comentarios.removeIf(c -> c.getId() == id);
                
                if (eliminado) {
                    out.print("{\"success\":true}");
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"error\":\"Comentario no encontrado\"}");
                }
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\":\"Acción no válida\"}");
            }
            
            out.flush();
            
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"error\":\"ID inválido\"}");
            out.flush();
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
            out.flush();
        } finally {
            out.close();
        }
    }

    // Clase interna para representar un Comentario
    public static class Comentario {
        private int id;
        private String nombre;
        private String texto;

        public Comentario(int id, String nombre, String texto) {
            this.id = id;
            this.nombre = nombre;
            this.texto = texto;
        }

        public int getId() {
            return id;
        }

        public void setId(int id) {
            this.id = id;
        }

        public String getNombre() {
            return nombre;
        }

        public void setNombre(String nombre) {
            this.nombre = nombre;
        }

        public String getTexto() {
            return texto;
        }

        public void setTexto(String texto) {
            this.texto = texto;
        }
    }
}