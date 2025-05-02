<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<div class="header-bar">
  <div class="container mx-auto flex justify-between items-center relative">
    <!-- Left Section: Logo -->
    <div class="flex items-center">
      <a href="${pageContext.request.contextPath}/home">
        <img src="${pageContext.request.contextPath}/images/los-pollos-hermanos-header.png" alt="Los Pollos Hermanos Logo" class="logo">
      </a>
      <!-- Title (Hidden on Mobile) -->
      <a href="${pageContext.request.contextPath}/home" class="hidden md:block">
        <h1 class="header-title ml-4 text-3xl font-bold text-yellow drop-shadow-lg">LOS POLLOS HERMANOS</h1>
      </a>
    </div>

    <!-- Right Section: Hamburger Menu and Navigation Links -->
    <div class="flex items-center">
      <!-- Hamburger Icon (Visible on Mobile Only) -->
      <button id="menu-toggle" class="md:hidden text-yellow focus:outline-none">
        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
        </svg>
      </button>

      <!-- Navigation Links (Hidden on Mobile by Default) -->
      <div id="nav-links" class="nav-links hidden md:flex md:space-x-6">
        <a href="${pageContext.request.contextPath}/home" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">HOME</a>
        <a href="${pageContext.request.contextPath}/reserve.jsp" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">RESERVE</a>
        <a href="${pageContext.request.contextPath}/contact.jsp" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">CONTACT</a>
        <c:choose>
          <c:when test="${sessionScope.userType == 'admin'}">
            <a href="${pageContext.request.contextPath}/admin" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">ADMIN</a>
            <a href="${pageContext.request.contextPath}/logout" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">LOGOUT</a>
          </c:when>
          <c:when test="${sessionScope.userType == 'customer'}">
            <a href="${pageContext.request.contextPath}/profile" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">PROFILE</a>
            <a href="${pageContext.request.contextPath}/logout" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">LOGOUT</a>
          </c:when>
          <c:otherwise>
            <a href="${pageContext.request.contextPath}/login" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">LOGIN</a>
            <a href="${pageContext.request.contextPath}/register" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">SIGN UP</a>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>

  <!-- Mobile Menu (Hidden by Default) -->
  <div id="mobile-menu" class="mobile-menu hidden md:hidden bg-blue w-full absolute top-[90px] left-0 z-50">
    <div class="flex flex-col items-center space-y-4 py-4">
      <a href="${pageContext.request.contextPath}/home" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">HOME</a>
      <a href="${pageContext.request.contextPath}/reserve" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">RESERVE</a>
      <a href="${pageContext.request.contextPath}/contact.jsp" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">CONTACT</a>
      <c:choose>
        <c:when test="${sessionScope.userType == 'admin'}">
          <a href="${pageContext.request.contextPath}/admin" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">ADMIN</a>
          <a href="${pageContext.request.contextPath}/logout" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">LOGOUT</a>
        </c:when>
        <c:when test="${sessionScope.userType == 'customer'}">
          <a href="${pageContext.request.contextPath}/profile" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">PROFILE</a>
          <a href="${pageContext.request.contextPath}/logout" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">LOGOUT</a>
        </c:when>
        <c:otherwise>
          <a href="${pageContext.request.contextPath}/login" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">LOGIN</a>
          <a href="${pageContext.request.contextPath}/register" class="nav-link text-yellow hover:text-maroon transition duration-300 text-xl">SIGN UP</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</div>

<style>
  @font-face {
    font-family: 'Shannon Extra Bold Regular';
    src: url('${pageContext.request.contextPath}/fonts/Shannon Extra Bold Regular.ttf') format('truetype');
  }
  @font-face {
    font-family: 'JI Burrito';
    src: url('${pageContext.request.contextPath}/fonts/JI Burrito.ttf') format('truetype');
  }
  .header-bar {
    background: #2979d8; /* Blue background */
    padding: 0.5rem 0; /* Reduced padding to make the header thinner */
    height: 90px; /* Fixed height to make it thinner */
    position: fixed; /* Fixed positioning to stay at the top */
    top: 0; /* Ensure it stays at the top of the page */
    left: 0; /* Ensure it spans the full width of the page */
    width: 100%; /* Full width */
    z-index: 1000; /* Ensure it stays on top of other content */
  }

  .logo {
    width: 120px; /* Scaled down from 1999px to fit the header */
    height: 120px; /* Maintain aspect ratio (1999:2000 is nearly 1:1) */
    position: fixed;
    top: 10px; /* Adjusted to move the logo up (less extension below the header) */
    transform: translateY(0); /* Ensure no unintended shifts */
    z-index: 10; /* Ensure the logo is above other elements */
  }

  .header-title {
    font-family: 'JI Burrito', sans-serif;
    line-height: 90px;
    text-align: left; /* Aligns the text to the left */
    margin-left: 150px; /* Space from logo */
  }

  .nav-link {
    font-family: 'Shannon Extra Bold Regular', sans-serif;
    line-height: 80px; /* Vertically center the links within the 60px header */
  }
</style>

<script>
  document.addEventListener('DOMContentLoaded', () => {
    const menuToggle = document.getElementById('menu-toggle');
    const mobileMenu = document.getElementById('mobile-menu');
    const navLinks = document.getElementById('nav-links');

    menuToggle.addEventListener('click', () => {
      mobileMenu.classList.toggle('hidden');
    });

    // Close mobile menu when a link is clicked
    mobileMenu.querySelectorAll('.nav-link').forEach(link => {
      link.addEventListener('click', () => {
        mobileMenu.classList.add('hidden');
      });
    });
  });
</script>