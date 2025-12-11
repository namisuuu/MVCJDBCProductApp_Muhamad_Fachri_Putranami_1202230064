<%-- 
    Document   : form_product
    Created on : 11 Dec 2025, 08.57.41
    Author     : Fachri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Product"%>

<%
    Product p = (Product) request.getAttribute("product");
    boolean isEdit = (p != null);
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Form Produk</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background: #f1f6ff; }
        .fade-in { animation: fadeIn .8s ease; }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>

</head>
<body class="container py-5">

<h2 class="fade-in mb-4"><%= isEdit ? "✏️ Edit Produk" : "➕ Tambah Produk" %></h2>

<form method="post" action="<%= request.getContextPath() %>/product" class="fade-in">

    <input type="hidden" name="menu" value="<%= isEdit ? "edit" : "add" %>">
    <% if (isEdit) { %>
        <input type="hidden" name="id" value="<%= p.getId() %>">
    <% } %>

    <label>Nama</label>
    <input type="text" class="form-control mb-2" name="name" value="<%= isEdit ? p.getName() : "" %>">

    <label>Kategori</label>
    <input type="text" class="form-control mb-2" name="category" value="<%= isEdit ? p.getCategory() : "" %>">

    <label>Harga</label>
    <input type="number" class="form-control mb-2" name="price" value="<%= isEdit ? p.getPrice() : "" %>">

    <label>Stock</label>
    <input type="number" class="form-control mb-2" name="stock" value="<%= isEdit ? p.getStock() : "" %>">

    <label>Deskripsi</label>
    <textarea class="form-control mb-3" name="description"><%= isEdit ? p.getDescription() : "" %></textarea>

    <button class="btn btn-primary px-4">Simpan</button>
</form>

<hr>

<a href="<%= request.getContextPath() %>/product?menu=list" class="btn btn-secondary">⬅ Kembali ke List</a>

</body>
</html>
