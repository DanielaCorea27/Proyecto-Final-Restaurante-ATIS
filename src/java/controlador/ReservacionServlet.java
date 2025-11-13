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

@WebServlet(name = "ReservacionServlet", urlPatterns = {"/ReservacionServlet"})
public class ReservacionServlet extends HttpServlet {

    // Lista estática para almacenar reservaciones (simula una BD)
    private static List<Reservacion> reservaciones = new ArrayList<>();
    private static Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Devolver todas las reservaciones en formato JSON
            String json = gson.toJson(reservaciones);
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
        
        // Configurar encoding para recibir parámetros correctamente
        request.setCharacterEncoding("UTF-8");
        
        // Configurar la respuesta SIEMPRE como JSON
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String accion = request.getParameter("accion");
            
            if ("agregar".equals(accion)) {
                String nombre = request.getParameter("nombre");
                String correo = request.getParameter("correo");
                String telefono = request.getParameter("telefono");
                String personas = request.getParameter("personas");
                String fecha = request.getParameter("fecha");
                String hora = request.getParameter("hora");
                
                if (nombre != null && correo != null && telefono != null && 
                    personas != null && fecha != null && hora != null) {
                    
                    Reservacion nueva = new Reservacion(
                        reservaciones.size(),
                        nombre.trim(),
                        correo.trim(),
                        telefono.trim(),
                        personas.trim(),
                        fecha.trim(),
                        hora.trim()
                    );
                    reservaciones.add(nueva);
                    out.print(gson.toJson(nueva));
                } else {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Todos los campos son requeridos\"}");
                }
                
            } else if ("editar".equals(accion)) {
                String indexParam = request.getParameter("index");
                if (indexParam == null || indexParam.isEmpty()) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Índice es requerido\"}");
                    out.flush();
                    return;
                }
                
                int index = Integer.parseInt(indexParam);
                
                if (index >= 0 && index < reservaciones.size()) {
                    Reservacion r = reservaciones.get(index);
                    r.setNombre(request.getParameter("nombre").trim());
                    r.setCorreo(request.getParameter("correo").trim());
                    r.setTelefono(request.getParameter("telefono").trim());
                    r.setPersonas(request.getParameter("personas").trim());
                    r.setFecha(request.getParameter("fecha").trim());
                    r.setHora(request.getParameter("hora").trim());
                    
                    out.print(gson.toJson(r));
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"error\":\"Reservación no encontrada\"}");
                }
                
            } else if ("eliminar".equals(accion)) {
                String indexParam = request.getParameter("index");
                if (indexParam == null || indexParam.isEmpty()) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Índice es requerido\"}");
                    out.flush();
                    return;
                }
                
                int index = Integer.parseInt(indexParam);
                
                if (index >= 0 && index < reservaciones.size()) {
                    reservaciones.remove(index);
                    // Reindexar después de eliminar
                    for (int i = 0; i < reservaciones.size(); i++) {
                        reservaciones.get(i).setIndex(i);
                    }
                    out.print("{\"success\":true}");
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"error\":\"Reservación no encontrada\"}");
                }
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\":\"Acción no válida\"}");
            }
            
            out.flush();
            
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"error\":\"Índice inválido\"}");
            out.flush();
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
            out.flush();
        } finally {
            out.close();
        }
    }

    // Clase interna para representar una Reservación
    public static class Reservacion {
        private int index;
        private String nombre;
        private String correo;
        private String telefono;
        private String personas;
        private String fecha;
        private String hora;

        public Reservacion(int index, String nombre, String correo, String telefono, 
                          String personas, String fecha, String hora) {
            this.index = index;
            this.nombre = nombre;
            this.correo = correo;
            this.telefono = telefono;
            this.personas = personas;
            this.fecha = fecha;
            this.hora = hora;
        }

        // Getters y Setters
        public int getIndex() {
            return index;
        }

        public void setIndex(int index) {
            this.index = index;
        }

        public String getNombre() {
            return nombre;
        }

        public void setNombre(String nombre) {
            this.nombre = nombre;
        }

        public String getCorreo() {
            return correo;
        }

        public void setCorreo(String correo) {
            this.correo = correo;
        }

        public String getTelefono() {
            return telefono;
        }

        public void setTelefono(String telefono) {
            this.telefono = telefono;
        }

        public String getPersonas() {
            return personas;
        }

        public void setPersonas(String personas) {
            this.personas = personas;
        }

        public String getFecha() {
            return fecha;
        }

        public void setFecha(String fecha) {
            this.fecha = fecha;
        }

        public String getHora() {
            return hora;
        }

        public void setHora(String hora) {
            this.hora = hora;
        }
    }
}