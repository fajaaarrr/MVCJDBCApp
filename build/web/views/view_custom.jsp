<%-- 
    Document   : view_custom
    Created on : 11 Dec 2025, 09.08.32
    Author     : FAJAR
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<% String base = request.getContextPath(); %> 
<% java.util.List<java.util.List<Object>> rows = 
       (java.util.List<java.util.List<Object>>) request.getAttribute("rows"); %> 
<!DOCTYPE html> 
<html lang="id"> 
<head> 
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Statistik Produk (Custom Query)</title> 
  <link rel="stylesheet" href="<%= base %>/css/style.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head> 
<body> 
  <div class="container" style="padding-top: 2rem; max-width: 600px;">
    <div class="card">
      <div class="toolbar">
        <h2>Statistik Produk</h2> 
        <div>
          <a class="btn btn-secondary" href="<%= base %>/product?menu=list">Kembali ke List</a> 
          <a class="btn btn-outline" href="<%= base %>/home">Home</a> 
        </div>
      </div>
  
      <div style="overflow-x: auto;">
        <table style="width: 100%;"> 
          <thead>
            <tr><th>Jumlah Produk</th><th>Rata-rata Harga</th></tr> 
          </thead>
          <tbody>
            <% if (rows != null && !rows.isEmpty()) { 
                 java.util.List<Object> r = rows.get(0); 
                 Object cnt = r.get(0); 
                 Object avg = r.get(1); 
            %> 
              <tr> 
                <td><%= cnt %></td> 
                <td><%= avg %></td> 
              </tr> 
            <% } else { %> 
              <tr><td colspan="2" class="text-center">Tidak ada data.</td></tr> 
            <% } %> 
          </tbody>
        </table> 
      </div>
    </div>
  </div>
</body> 
</html>
