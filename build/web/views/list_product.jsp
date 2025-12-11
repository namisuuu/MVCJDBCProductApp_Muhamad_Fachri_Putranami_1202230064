<%-- 
    Document   : list_product
    Created on : 11 Dec 2025, 08.57.19
    Author     : Fachri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Product"%>
<%@page import="java.util.*"%>

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    String keyword = (String) request.getAttribute("keyword");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Produk</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background: #eef3ff; }
        .fade-in { animation: fadeIn .6s ease; }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>

</head>
<body class="container py-4">

    <h2 class="fade-in mb-4">📋 Daftar Produk</h2>

    <div class="d-flex mb-3 gap-2 fade-in">
        <a href=" <%= request.getContextPath() %>/product?menu=add " class="btn btn-primary">➕ Tambah Produk</a>
        <a href=" <%= request.getContextPath() %>/home " class="btn btn-secondary">🏠 Kembali ke Home</a>
    </div>

    <!-- Search -->
    <form class="d-flex gap-2 mb-4 fade-in" method="get" action="<%= request.getContextPath() %>/product">
        <input type="hidden" name="menu" value="search"/>
        <input type="text" name="keyword" class="form-control" placeholder="Cari nama/kategori..." value="<%= keyword != null ? keyword : "" %>"/>
        <button class="btn btn-info text-white">Search</button>
    </form>

    <table class="table table-bordered table-striped fade-in bg-white shadow-sm">
        <thead class="table-primary">
            <tr>
                <th>ID</th><th>Nama</th><th>Kategori</th><th>Harga</th><th>Stock</th><th>Deskripsi</th><th>Aksi</th>
            </tr>
        </thead>

        <tbody>
        <% if (products != null && !products.isEmpty()) { %>
            <% for (Product p : products) { %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getName() %></td>
                    <td><span class="badge bg-success"><%= p.getCategory() %></span></td>
                    <td>Rp <%= String.format("%,.0f", p.getPrice()) %></td>
                    <td><%= p.getStock() %></td>
                    <td><%= p.getDescription() %></td>
                    <td>
                        <a href="<%= request.getContextPath() %>/product?menu=edit&id=<%= p.getId() %>" class="btn btn-sm btn-warning">Edit</a>
                        <a href="<%= request.getContextPath() %>/product?menu=delete&id=<%= p.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Yakin hapus?')">Hapus</a>
                    </td>
                </tr>
            <% } %>
        <% } else { %>
            <tr><td colspan="7" class="text-center py-4">Tidak ada data produk</td></tr>
        <% } %>
        </tbody>
    </table>

</body>
</html>
