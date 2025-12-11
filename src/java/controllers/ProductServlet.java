/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controllers;

import models.DBConnection;
import models.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

/**
 * ProductServlet handles all product-related requests (CRUD).
 * 
 * @author FAJAR
 */
@WebServlet("/product")
public class ProductServlet extends HttpServlet {
    private DBConnection db;

    @Override
    public void init() throws ServletException {
        // Determine DB file location
        String realDbPath = getServletContext().getRealPath("/WEB-INF/data/product.db");
        if (realDbPath != null) {
            // Fix for Windows paths in SQLite JDBC usage
            realDbPath = realDbPath.replace('\\', '/');
        }
        System.out.println("[ProductServlet] DB path = " + realDbPath);
        db = new DBConnection(realDbPath);

        // Create schema if not exists
        try (Connection conn = db.connect();
                Statement st = conn.createStatement()) {
            st.executeUpdate("""
                        CREATE TABLE IF NOT EXISTS products (
                          id INTEGER PRIMARY KEY AUTOINCREMENT,
                          name TEXT NOT NULL,
                          category TEXT NOT NULL,
                          price REAL NOT NULL CHECK (price >= 0),
                          stock INTEGER NOT NULL CHECK (stock >= 0),
                          description TEXT
                        )
                    """);
        } catch (SQLException e) {
            throw new ServletException("Gagal inisialisasi DB", e);
        }
    }

    // === GET: list, search, add (form), edit (prefill), custom (aggregation) ===
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String menu = req.getParameter("menu");
        if (menu == null)
            menu = "list";

        try {
            switch (menu) {
                case "list":
                    List<Product> products = Product.get(db);
                    req.setAttribute("products", products);
                    req.getRequestDispatcher("/views/list_product.jsp").forward(req, resp);
                    break;

                case "search":
                    String keyword = trim(req.getParameter("keyword"));
                    // Using simple LIKE as per requirements
                    String sql = "SELECT id, name, category, price, stock, description FROM products " +
                            "WHERE LOWER(name) LIKE '%" + esc(keyword.toLowerCase()) + "%' " +
                            "OR LOWER(category) LIKE '%" + esc(keyword.toLowerCase()) + "%'";
                    req.setAttribute("products", Product.queryToModels(db, sql));
                    req.setAttribute("keyword", keyword);
                    req.getRequestDispatcher("/views/list_product.jsp").forward(req, resp);
                    break;

                case "add":
                    req.getRequestDispatcher("/views/form_product.jsp").forward(req, resp);
                    break;

                case "edit":
                    int id = parseInt(req.getParameter("id"), -1);
                    Product p = Product.find(db, id);
                    if (p == null) {
                        resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Produk tidak ditemukan");
                        return;
                    }
                    req.setAttribute("product", p);
                    req.getRequestDispatcher("/views/form_product.jsp").forward(req, resp);
                    break;

                case "custom":
                    // Example aggregation: COUNT & AVG
                    var rows = Product.query(db, "SELECT COUNT(*), AVG(price) FROM products");
                    req.setAttribute("rows", rows);
                    req.getRequestDispatcher("/views/view_custom.jsp").forward(req, resp);
                    break;

                default:
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Menu " + menu + " tidak dikenali");
            }
        } catch (SQLException e) {
            throw new ServletException("Kesalahan DB: " + e.getMessage(), e);
        }
    }

    // === POST: add (submit), edit (submit), delete ===
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String menu = req.getParameter("menu");
        if (menu == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Menu parameter is invalid");
            return;
        }

        try {
            switch (menu) {
                case "add": {
                    Product p = buildFromReq(req);
                    String err = validate(p);
                    if (err != null) {
                        req.setAttribute("error", err);
                        req.setAttribute("product", p);
                        req.getRequestDispatcher("/views/form_product.jsp").forward(req, resp);
                        return;
                    }
                    Product.insert(db, p);
                    req.setAttribute("message", "Produk berhasil ditambahkan");
                    req.setAttribute("products", Product.get(db));
                    req.getRequestDispatcher("/views/list_product.jsp").forward(req, resp);
                    break;
                }
                case "edit": {
                    int id = parseInt(req.getParameter("id"), -1);
                    Product p = buildFromReq(req);
                    p.setId(id);
                    String err = validate(p);
                    if (err != null) {
                        req.setAttribute("error", err);
                        req.setAttribute("product", p);
                        req.getRequestDispatcher("/views/form_product.jsp").forward(req, resp);
                        return;
                    }
                    boolean ok = Product.update(db, p);
                    if (!ok) {
                        resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Produk tidak ditemukan untuk diubah");
                        return;
                    }
                    req.setAttribute("message", "Produk berhasil diubah");
                    req.setAttribute("products", Product.get(db));
                    req.getRequestDispatcher("/views/list_product.jsp").forward(req, resp);
                    break;
                }
                case "delete": {
                    int id = parseInt(req.getParameter("id"), -1);
                    boolean ok = Product.delete(db, id);
                    req.setAttribute("message", ok ? "Produk berhasil dihapus" : "Produk tidak ditemukan");
                    req.setAttribute("products", Product.get(db));
                    req.getRequestDispatcher("/views/list_product.jsp").forward(req, resp);
                    break;
                }
                default:
                    resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "Menu POST tidak dikenali");
            }
        } catch (SQLException e) {
            throw new ServletException("Kesalahan DB: " + e.getMessage(), e);
        }
    }

    // ==== Util ====
    private Product buildFromReq(HttpServletRequest r) {
        String name = trim(r.getParameter("name"));
        String category = trim(r.getParameter("category"));
        double price = parseDouble(r.getParameter("price"), 0.0);
        int stock = parseInt(r.getParameter("stock"), 0);
        String description = trim(r.getParameter("description"));
        return new Product(0, name, category, price, stock, description);
    }

    private String validate(Product p) {
        if (p.getName() == null || p.getName().isBlank())
            return "Nama tidak boleh kosong";
        if (p.getCategory() == null || p.getCategory().isBlank())
            return "Kategori tidak boleh kosong";
        if (p.getPrice() < 0)
            return "Harga harus ≥ 0";
        if (p.getStock() < 0)
            return "Stock harus ≥ 0";
        return null;
    }

    private static int parseInt(String s, int def) {
        try {
            return Integer.parseInt(s);
        } catch (Exception e) {
            return def;
        }
    }

    private static double parseDouble(String s, double def) {
        try {
            return Double.parseDouble(s);
        } catch (Exception e) {
            return def;
        }
    }

    private static String trim(String s) {
        return s == null ? null : s.trim();
    }

    private static String esc(String s) {
        return s == null ? "" : s.replace("'", "''");
    }
}