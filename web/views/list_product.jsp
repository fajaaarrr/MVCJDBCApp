<%-- 
    Document   : list_product
    Created on : 11 Dec 2025, 09.07.43
    Author     : FAJAR
--%>

<%@ page import="java.util.List" %> 
<%@ page import="models.Product" %> 
<% String base = request.getContextPath(); %> 
<% 
    List<Product> products = (List<Product>) request.getAttribute("products"); 
    String message = (String) request.getAttribute("message"); 
    String keyword = (String) request.getAttribute("keyword"); 
%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<!DOCTYPE html> 
<html lang="id"> 
<head> 
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Daftar Produk</title> 
  <link rel="stylesheet" href="<%= base %>/css/style.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head> 
<body> 
  <div class="container" style="padding-top: 2rem;">
    <div class="card">
      <div class="toolbar">
        <h2>Daftar Produk</h2>
        <div>
           <a class="btn btn-secondary" href="<%= base %>/home">Home</a>
           <a class="btn btn-primary" href="<%= base %>/product?menu=add">Tambah Produk</a> 
        </div>
      </div>
  
      <% if (message != null) { %> 
        <div class="message"><%= message %></div> 
      <% } %> 
  
      <div class="toolbar" style="background: #F9FAFB; padding: 1rem; border-radius: var(--radius-md);"> 
        <form method="get" action="<%= base %>/product" style="flex-direction: row; width: 100%; gap: 0.5rem;"> 
          <input type="hidden" name="menu" value="search"/> 
          <input type="text" name="keyword" value="<%= keyword != null ? keyword : "" %>" placeholder="Cari nama atau kategori..." style="flex-grow: 1;"/> 
          <button type="submit" class="btn btn-primary">Search</button> 
        </form> 
      </div> 
  
      <div style="overflow-x: auto;">
        <table> 
          <thead>
            <tr> 
              <th>ID</th>
              <th>Nama</th>
              <th>Kategori</th>
              <th>Harga</th>
              <th>Stock</th>
              <th>Deskripsi</th>
              <th>Aksi</th> 
            </tr> 
          </thead>
          <tbody>
          <% if (products != null && !products.isEmpty()) { 
               for (Product pr : products) { %> 
            <tr> 
              <td><%= pr.getId() %></td> 
              <td><%= pr.getName() %></td> 
              <td><%= pr.getCategory() %></td> 
              <td><%= String.format("%,.0f", pr.getPrice()) %></td> 
              <td><%= pr.getStock() %></td> 
              <td><%= pr.getDescription() %></td> 
              <td class="flex gap-2"> 
                <a class="btn btn-outline" style="padding: 0.25rem 0.5rem; font-size: 0.75rem;" href="<%= base %>/product?menu=edit&id=<%= pr.getId() %>">Edit</a> 
                <form method="post" action="<%= base %>/product" style="display:inline; margin:0;" onsubmit="return confirm('Hapus produk ini?')"> 
                  <input type="hidden" name="menu" value="delete"/> 
                  <input type="hidden" name="id" value="<%= pr.getId() %>"/> 
                  <button class="btn btn-danger" style="padding: 0.25rem 0.5rem; font-size: 0.75rem;" type="submit">Hapus</button> 
                </form> 
              </td> 
            </tr> 
          <% } } else { %>
            <tr>
                <td colspan="7" class="text-center" style="padding: 2rem; color: var(--text-muted);">
                    Tidak ada data produk.
                </td>
            </tr>
          <% } %> 
          </tbody>
        </table> 
      </div>
    </div>
  </div>
</body> 
</html> 
