<%-- 
    Document   : form_product
    Created on : 11 Dec 2025, 09.08.03
    Author     : FAJAR
--%>

<%@ page import="models.Product" %> 
<jsp:useBean id="product" class="models.Product" scope="request"/> 
<% String base = request.getContextPath(); %> 
<% 
  boolean editing = (product != null && product.getId() > 0); 
  String error = (String) request.getAttribute("error"); // tampilkan error validasi dari servlet 
%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<!DOCTYPE html> 
<html lang="id"> 
<head> 
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= editing ? "Edit" : "Tambah" %> Produk</title> 
  <link rel="stylesheet" href="<%= base %>/css/style.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head> 
<body> 
  <div class="container" style="padding-top: 2rem; max-width: 600px;">
    <div class="card">
      <h2><%= editing ? "Edit" : "Tambah" %> Produk</h2> 
  
      <% if (error != null) { %> 
        <div class="error"><%= error %></div> 
      <% } %> 
  
      <form method="post" action="<%= base %>/product"> 
        <input type="hidden" name="menu" value="<%= editing ? "edit" : "add" %>"/> 
        <% if (editing) { %> 
          <input type="hidden" name="id" value="<%= product.getId() %>"/> 
        <% } %> 
  
        <div>
            <label>Nama</label> 
            <input type="text" name="name" value="<%= editing && product.getName()!=null ? product.getName() : "" %>" required/> 
        </div>
  
        <div>
            <label>Kategori</label> 
            <input type="text" name="category" value="<%= editing && product.getCategory()!=null ? product.getCategory() : "" %>" required/> 
        </div>
  
        <div class="flex gap-2">
            <div style="flex: 1;">
                <label>Harga</label> 
                <input type="number" step="0.01" name="price" value="<%= editing ? product.getPrice() : "" %>" required/> 
            </div>
            <div style="flex: 1;">
                <label>Stock</label> 
                <input type="number" name="stock" value="<%= editing ? product.getStock() : "" %>" required/> 
            </div>
        </div>
  
        <div>
            <label>Deskripsi</label> 
            <textarea name="description"><%= editing && product.getDescription()!=null ? product.getDescription() : "" %></textarea> 
        </div>
  
        <div class="flex gap-2" style="margin-top: 1rem;">
            <button type="submit" class="btn btn-primary" style="flex: 1;"><%= editing ? "Simpan Perubahan" : "Tambah Produk" %></button> 
            <a href="<%= base %>/product?menu=list" class="btn btn-outline">Batal</a>
        </div>
      </form> 
      
      <div style="margin-top: 1.5rem; text-align: center;">
        <a href="<%= base %>/home" style="font-size: 0.875rem;">Kembali ke Home</a> 
      </div>
    </div>
  </div>
</body> 
</html>
