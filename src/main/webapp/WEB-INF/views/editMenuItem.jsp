<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
  <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
  <title>Los Pollos Hermanos - Edit Menu Item</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <style>
    @font-face {
      font-family: 'JI Burrito';
      src: url('${pageContext.request.contextPath}/fonts/JI Burrito.ttf') format('truetype');
    }
    @font-face {
      font-family: 'Shannon Extra Bold';
      src: url('${pageContext.request.contextPath}/fonts/Shannon Extra Bold Regular.ttf') format('truetype');
    }
    body {
      font-family: 'Shannon Extra Bold', sans-serif;
      background: linear-gradient(to bottom, #FFC107, #ffd54f);
      margin: 0;
      padding: 0;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
    .header-bar {
      background: #2979d8;
      padding: 0.5rem 0;
      height: 90px;
    }
    .zigzag {
      width: 120px;
      height: 12px;
      background: linear-gradient(45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%),
      linear-gradient(-45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%);
      background-size: 24px 24px;
      margin: 0 auto;
    }
    .section-title {
      font-family: 'JI Burrito', sans-serif;
      font-size: 2.5rem;
      color: #8B0000;
      text-align: center;
      text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    }
    .edit-form {
      background: #FFFFFF;
      border: 2px solid #8B0000;
      border-radius: 8px;
      padding: 2rem;
      max-width: 400px; /* Adjusted to match the narrower width in the image */
      margin: 0 auto;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
    .edit-form label {
      display: block;
      font-family: 'Shannon Extra Bold', sans-serif;
      font-size: 1rem; /* Slightly smaller to match the image */
      color: #8B0000;
      margin-bottom: 0.5rem;
      margin-top: 1rem; /* Added spacing between fields */
    }
    .edit-form input, .edit-form select, .edit-form textarea {
      width: 100%;
      padding: 0.5rem; /* Reduced padding for a tighter look */
      margin-bottom: 0.5rem;
      border: 2px solid #8B0000;
      border-radius: 8px;
      font-family: 'Shannon Extra Bold', sans-serif;
      font-size: 1rem;
      color: #8B0000;
      background-color: #fff;
    }
    .edit-form input::placeholder,
    .edit-form textarea::placeholder {
      color: #b0b0b0; /* Lighter placeholder color to match the image */
    }
    .edit-form select {
      appearance: none; /* Remove default dropdown arrow */
      background: url('data:image/svg+xml;utf8,<svg fill="%238B0000" height="24" viewBox="0 0 24 24" width="24" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/></svg>') no-repeat right 0.75rem center/12px 12px;
    }
    .edit-form textarea {
      resize: vertical; /* Allow vertical resizing only */
    }
    .edit-form button {
      width: 100%;
      padding: 0.75rem;
      background: #8B0000;
      border: none;
      border-radius: 8px;
      font-family: 'Shannon Extra Bold', sans-serif;
      font-size: 1.1rem;
      color: #FFFFFF;
      cursor: pointer;
      transition: all 0.3s ease;
      margin-top: 1rem; /* Added spacing above the button */
    }
    .edit-form button:hover {
      background: #2979d8;
    }
    .error-message {
      color: #F44336;
      text-align: center;
      margin-bottom: 1rem;
      font-size: 0.9rem;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>
<body class="text-black">
<jsp:include page="header.jsp"/>

<div class="my-20"></div>
<div class="container mx-auto p-8 flex-grow">
  <div class="text-center mb-12 fade-in">
    <div class="zigzag mb-6"></div>
    <h2 class="section-title">Edit Menu Item</h2>
    <div class="zigzag mt-6"></div>
  </div>

  <div class="edit-form fade-in">
    <c:if test="${not empty error}">
      <p class="error-message">${error}</p>
    </c:if>
    <form action="${pageContext.request.contextPath}/menu/edit" method="post">
      <input type="hidden" name="itemId" value="${fn:escapeXml(menuItem.itemId)}">
      <label for="item-name">Item Name</label>
      <input type="text" id="item-name" name="name" value="${fn:escapeXml(menuItem.name)}" placeholder="Enter item name" required>
      <label for="item-price">Price</label>
      <input type="number" id="item-price" name="price" step="0.01" value="${menuItem.price}" placeholder="Enter price" required>
      <label for="item-category">Category</label>
      <select id="item-category" name="category" required>
        <option value="Breakfast Specialties" ${menuItem.category == 'Breakfast Specialties' ? 'selected' : ''}>Breakfast Specialties</option>
        <option value="Pollos Burritos" ${menuItem.category == 'Pollos Burritos' ? 'selected' : ''}>Pollos Burritos</option>
        <option value="Little Pollitios" ${menuItem.category == 'Little Pollitios' ? 'selected' : ''}>Little Pollitios</option>
        <option value="Pollos Platters" ${menuItem.category == 'Pollos Platters' ? 'selected' : ''}>Pollos Platters</option>
        <option value="Chicken Specialties" ${menuItem.category == 'Chicken Specialties' ? 'selected' : ''}>Chicken Specialties</option>
        <option value="New Mexico Specialties" ${menuItem.category == 'New Mexico Specialties' ? 'selected' : ''}>New Mexico Specialties</option>
        <option value="Burgers" ${menuItem.category == 'Burgers' ? 'selected' : ''}>Burgers</option>
        <option value="Grilled Chicken Sandwiches" ${menuItem.category == 'Grilled Chicken Sandwiches' ? 'selected' : ''}>Grilled Chicken Sandwiches</option>
        <option value="Side Orders" ${menuItem.category == 'Side Orders' ? 'selected' : ''}>Side Orders</option>
        <option value="Beverages" ${menuItem.category == 'Beverages' ? 'selected' : ''}>Beverages</option>
        <option value="Desserts" ${menuItem.category == 'Desserts' ? 'selected' : ''}>Desserts</option>
      </select>
      <label for="item-description">Description</label>
      <textarea id="item-description" name="description" placeholder="Enter description" rows="4" required>${fn:escapeXml(menuItem.description)}</textarea>
      <button type="submit">Update Item</button>
    </form>
  </div>
</div>

<jsp:include page="footer.jsp"/>

<script>
  tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#2979d8', 'maroon': '#8B0000' } } } }

  document.addEventListener('DOMContentLoaded', () => {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('error')) {
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: urlParams.get('error').replace(/\+/g, ' '),
        confirmButtonColor: '#8B0000'
      });
    }
  });
</script>
<style>
  .swal2-font {
    font-family: 'JI Burrito', sans-serif !important;
    font-size: 1.2rem !important;
  }
  .swal2-html-container {
    font-family: 'Shannon Extra Bold', sans-serif !important;
    font-size: 1.2rem !important;
  }
</style>
</body>
</html>