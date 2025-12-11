<%-- 
    Document   : home
    Created on : 11 Dec 2025, 09.07.24
    Author     : FAJAR
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<% String base = request.getContextPath(); %> 
<!DOCTYPE html> 
<html lang="id"> 
<head> 
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - MVC Product App</title>
    <link rel="stylesheet" href="<%= base %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head> 
<body> 
    <div class="container">
        <div class="card text-center" style="margin-top: 4rem;">
            <h1>MVC Product App</h1>
            <p style="color: var(--text-muted);">Selamat datang di aplikasi manajemen produk sederhana.</p>
            
            <div class="home-menu">
                <a href="<%= base %>/product?menu=list" class="menu-card">
                    <div class="menu-icon">📋</div>
                    <div class="menu-title">Lihat Daftar Produk</div>
                </a>
                <a href="<%= base %>/product?menu=add" class="menu-card">
                    <div class="menu-icon">➕</div>
                    <div class="menu-title">Tambah Produk</div>
                </a>
                <a href="<%= base %>/product?menu=custom" class="menu-card">
                    <div class="menu-icon">📊</div>
                    <div class="menu-title">Laporan Statistik</div>
                </a>
            </div>

            <div style="margin-top: 3rem; max-width: 600px; margin-left: auto; margin-right: auto;">
                <h3>Pencarian Cepat</h3>
                <form method="get" action="<%= base %>/product" class="flex gap-2">     
                    <input type="hidden" name="menu" value="search"/> 
                    <input type="text" name="keyword" placeholder="Cari nama atau kategori..." /> 
                    <button type="submit" class="btn btn-primary">Cari</button> 
                </form> 
            </div>
        </div>
        <div class="text-center" style="margin-top: 2rem; color: var(--text-muted); font-size: 0.875rem;">
            &copy; 2025 Fajar - PBO MVC Project
        </div>
    </div>
</body> 
</html>
