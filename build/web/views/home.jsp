<%-- 
    Document   : home
    Created on : 11 Dec 2025, 08.57.01
    Author     : Fachri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String base = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Home - Product App</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f0f4ff;
        }
        .card-hover {
            transition: transform .3s ease, box-shadow .3s ease;
        }
        .card-hover:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        .fade-in {
            animation: fadeIn .8s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>

</head>
<body class="container py-5">

    <h1 class="mb-4 fade-in">📦 Manajemen Produk</h1>

    <div class="row g-4 fade-in">

        <div class="col-md-6">
            <a href="<%= base %>/product?menu=list" class="text-decoration-none">
                <div class="card p-4 card-hover">
                    <h4>📋 Lihat Daftar Produk</h4>
                    <p>Menampilkan semua produk dalam database.</p>
                </div>
            </a>
        </div>

        <div class="col-md-6">
            <a href="<%= base %>/product?menu=add" class="text-decoration-none">
                <div class="card p-4 card-hover">
                    <h4>➕ Tambah Produk Baru</h4>
                    <p>Tambahkan produk baru ke database.</p>
                </div>
            </a>
        </div>

    </div>

    <hr class="my-5">

    <h3 class="fade-in">🔍 Quick Search</h3>
    <form class="d-flex gap-2 fade-in" method="get" action="<%= base %>/product">
        <input type="hidden" name="menu" value="search">
        <input type="text" class="form-control" name="keyword" placeholder="Cari nama/kategori...">
        <button class="btn btn-primary">Cari</button>
    </form>

</body>
</html>
