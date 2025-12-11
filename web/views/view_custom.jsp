<%-- 
    Document   : view_custom
    Created on : 11 Dec 2025, 08.57.54
    Author     : Fachri
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<%
    String base = request.getContextPath();
    java.util.List<java.util.List<Object>> rows =
            (java.util.List<java.util.List<Object>>) request.getAttribute("rows");
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Statistik Produk (Custom Query)</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 24px;
        }
        table {
            border-collapse: collapse;
            width: 380px;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: left;
        }
        th {
            background: #f5f5f5;
        }
        .toolbar {
            margin-bottom: 12px;
            display: flex;
            gap: 12px;
            align-items: center;
        }
        a.button {
            display: inline-block;
            padding: 6px 10px;
            background: #1976d2;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>

<body>

<h2>Statistik Produk</h2>

<div class="toolbar">
    <a class="button" href="<%= base %>/product?menu=list">Kembali ke List</a>
    <a class="button" href="<%= base %>/home">Home</a>
</div>

<table>
    <tr>
        <th>Jumlah Produk</th>
        <th>Rata-rata Harga</th>
    </tr>

    <%
        if (rows != null && !rows.isEmpty()) {
            java.util.List<Object> r = rows.get(0);
            Object cnt = r.get(0);
            Object avg = r.get(1);
    %>

    <tr>
        <td><%= cnt %></td>
        <td><%= avg %></td>
    </tr>

    <% } else { %>

    <tr>
        <td colspan="2">Tidak ada data.</td>
    </tr>

    <% } %>
</table>

</body>
</html>
