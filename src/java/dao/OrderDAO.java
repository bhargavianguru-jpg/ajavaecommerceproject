package dao;

import model.Order;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class OrderDAO {

    // Save new order
    public boolean placeOrder(Order order) {
        String sql = "INSERT INTO orders(user_id, total, address, contact, status, payment_method, order_date) VALUES (?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, order.getUserId());
            ps.setDouble(2, order.getTotal());
            ps.setString(3, order.getAddress());
            ps.setString(4, order.getContact());
            ps.setString(5, order.getStatus());
            ps.setString(6, order.getPaymentMethod());
            ps.setTimestamp(7, new Timestamp(order.getOrderDate().getTime())); // save as Timestamp

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Fetch all orders for a user
    public List<Order> getOrdersByUser(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id=? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Date orderDate = rs.getTimestamp("order_date") != null
                        ? new Date(rs.getTimestamp("order_date").getTime())
                        : null;

                Order order = new Order(
                        rs.getInt("id"),
                        rs.getInt("user_id"),
                        rs.getDouble("total"),
                        rs.getString("status"),
                        orderDate,
                        rs.getString("payment_method")
                );
                order.setAddress(rs.getString("address"));
                order.setContact(rs.getString("contact"));
                orders.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }

    // Update order status
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public List<Order> getAllOrders() {
    List<Order> orders = new ArrayList<>();
    try (Connection con = DBConnection.getConnection()) {
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Order order = new Order(
                rs.getInt("id"),
                rs.getInt("user_id"),
                rs.getDouble("total"),
                rs.getString("status"),
                rs.getTimestamp("order_date"),
                rs.getString("payment_method")
            );
            order.setAddress(rs.getString("address"));
            order.setContact(rs.getString("contact"));
            orders.add(order);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return orders;
}


}
