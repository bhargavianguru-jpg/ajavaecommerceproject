package dao;

import model.Cart;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    // Add item to cart (if already exists, update quantity)
    public boolean addToCart(int userId, int productId, int quantity) {
        try (Connection con = DBConnection.getConnection()) {
            // First check if product is already in cart
            String checkSql = "SELECT id, quantity FROM cart WHERE user_id=? AND product_id=?";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            checkPs.setInt(1, userId);
            checkPs.setInt(2, productId);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                // Update existing quantity
                int cartId = rs.getInt("id");
                int oldQty = rs.getInt("quantity");
                String updateSql = "UPDATE cart SET quantity=? WHERE id=?";
                PreparedStatement updatePs = con.prepareStatement(updateSql);
                updatePs.setInt(1, oldQty + quantity);
                updatePs.setInt(2, cartId);
                return updatePs.executeUpdate() > 0;
            } else {
                // Insert new cart row
                String sql = "INSERT INTO cart(user_id, product_id, quantity) VALUES(?,?,?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setInt(2, productId);
                ps.setInt(3, quantity);
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get cart items (join with products to get name, price, image)
    public List<Cart> getCartItems(int userId) {
        List<Cart> cartItems = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT c.id, c.user_id, c.product_id, c.quantity, " +
                         "p.name, p.price, p.image_url " +
                         "FROM cart c JOIN products p ON c.product_id=p.id " +
                         "WHERE c.user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Cart cart = new Cart(
                        rs.getInt("id"),
                        rs.getInt("user_id"),
                        rs.getInt("product_id"),
                        rs.getInt("quantity")
                );
                cart.setProductName(rs.getString("name"));
                cart.setPrice(rs.getDouble("price"));
                cart.setImageUrl(rs.getString("image_url"));
                cartItems.add(cart);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartItems;
    }

    // Remove item from cart
    public boolean removeFromCart(int cartId) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM cart WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, cartId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Clear all items for user
    public boolean clearCart(int userId) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM cart WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
