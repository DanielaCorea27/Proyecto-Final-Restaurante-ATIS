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
import javax.servlet.http.HttpSession;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;

@WebServlet(name = "OrderServlet", urlPatterns = {"/OrderServlet"})
public class OrderServlet extends HttpServlet {

    // Historial global de pedidos (compartido entre usuarios)
    private static List<Pedido> historialPedidos = new ArrayList<>();
    private static Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String accion = request.getParameter("accion");
            HttpSession session = request.getSession();
            
            if ("obtenerCarrito".equals(accion)) {
                // Obtener carrito de la sesión del usuario
                List<ItemCarrito> carrito = (List<ItemCarrito>) session.getAttribute("carrito");
                if (carrito == null) {
                    carrito = new ArrayList<>();
                }
                out.print(gson.toJson(carrito));
                
            } else if ("obtenerHistorial".equals(accion)) {
                // Devolver historial de pedidos
                out.print(gson.toJson(historialPedidos));
                
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\":\"Acción no válida\"}");
            }
            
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
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String accion = request.getParameter("accion");
            HttpSession session = request.getSession();
            
            if ("guardarCarrito".equals(accion)) {
                // Guardar carrito en sesión
                String carritoJson = request.getParameter("carrito");
                if (carritoJson != null) {
                    Type listType = new TypeToken<List<ItemCarrito>>(){}.getType();
                    List<ItemCarrito> carrito = gson.fromJson(carritoJson, listType);
                    session.setAttribute("carrito", carrito);
                    out.print("{\"success\":true}");
                } else {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Carrito no válido\"}");
                }
                
            } else if ("confirmarPedido".equals(accion)) {
                // Confirmar y guardar pedido en historial
                String pedidoJson = request.getParameter("pedido");
                if (pedidoJson != null) {
                    Pedido pedido = gson.fromJson(pedidoJson, Pedido.class);
                    historialPedidos.add(pedido);
                    
                    // Limpiar carrito de la sesión
                    session.setAttribute("carrito", new ArrayList<>());
                    
                    out.print(gson.toJson(pedido));
                } else {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Pedido no válido\"}");
                }
                
            } else if ("eliminarPedido".equals(accion)) {
                String indexParam = request.getParameter("index");
                if (indexParam == null || indexParam.isEmpty()) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\":\"Índice es requerido\"}");
                    out.flush();
                    return;
                }
                
                int index = Integer.parseInt(indexParam);
                
                if (index >= 0 && index < historialPedidos.size()) {
                    historialPedidos.remove(index);
                    out.print("{\"success\":true}");
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"error\":\"Pedido no encontrado\"}");
                }
                
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\":\"Acción no válida\"}");
            }
            
            out.flush();
            
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
            out.flush();
        } finally {
            out.close();
        }
    }

    // ========== CLASES INTERNAS ==========
    
    public static class ItemCarrito {
        private String id;
        private String cat;
        private String name;
        private String desc;
        private double price;
        private String img;
        private int qty;

        // Getters y Setters
        public String getId() { return id; }
        public void setId(String id) { this.id = id; }
        
        public String getCat() { return cat; }
        public void setCat(String cat) { this.cat = cat; }
        
        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        
        public String getDesc() { return desc; }
        public void setDesc(String desc) { this.desc = desc; }
        
        public double getPrice() { return price; }
        public void setPrice(double price) { this.price = price; }
        
        public String getImg() { return img; }
        public void setImg(String img) { this.img = img; }
        
        public int getQty() { return qty; }
        public void setQty(int qty) { this.qty = qty; }
    }
    
    public static class Pedido {
        private String date;
        private String method;
        private List<ItemPedido> items;
        private Totales totals;

        // Getters y Setters
        public String getDate() { return date; }
        public void setDate(String date) { this.date = date; }
        
        public String getMethod() { return method; }
        public void setMethod(String method) { this.method = method; }
        
        public List<ItemPedido> getItems() { return items; }
        public void setItems(List<ItemPedido> items) { this.items = items; }
        
        public Totales getTotals() { return totals; }
        public void setTotals(Totales totals) { this.totals = totals; }
    }
    
    public static class ItemPedido {
        private String id;
        private String name;
        private int qty;
        private double price;

        // Getters y Setters
        public String getId() { return id; }
        public void setId(String id) { this.id = id; }
        
        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        
        public int getQty() { return qty; }
        public void setQty(int qty) { this.qty = qty; }
        
        public double getPrice() { return price; }
        public void setPrice(double price) { this.price = price; }
    }
    
    public static class Totales {
        private double subtotal;
        private double delivery;
        private double total;

        // Getters y Setters
        public double getSubtotal() { return subtotal; }
        public void setSubtotal(double subtotal) { this.subtotal = subtotal; }
        
        public double getDelivery() { return delivery; }
        public void setDelivery(double delivery) { this.delivery = delivery; }
        
        public double getTotal() { return total; }
        public void setTotal(double total) { this.total = total; }
    }
}