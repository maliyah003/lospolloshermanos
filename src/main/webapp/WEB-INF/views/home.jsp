<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="com.restaurant.service.FeedbackService" %>
<%@ page import="com.restaurant.model.Feedback" %>
<%@ page import="java.util.List" %>
<%
  try {
    FeedbackService feedbackService = FeedbackService.getInstance();
    List<Feedback> feedbacks = feedbackService.getAllFeedbacks();
    System.out.println("home.jsp: Loaded " + feedbacks.size() + " feedbacks");
    request.setAttribute("feedbacks", feedbacks);
  } catch (Exception e) {
    System.err.println("home.jsp: Error loading feedbacks: " + e.getMessage());
    e.printStackTrace();
  }
%>
<html>
<head>
  <link rel="icon" type="image/png" href="images/Favicon.png">
  <title>Los Pollos Hermanos - Home</title>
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
      overflow-x: hidden;
    }
    .header-bar {
      background: #2979d8;
      padding: 0.5rem 0;
      height: 90px;
      position: relative;
    }
    .logo {
      width: 120px;
      height: 120px;
      position: relative;
      top: 10px;
      transform: translateY(0);
      z-index: 10;
    }
    .header-title, .nav-link {
      font-family: 'Shannon Extra Bold', sans-serif;
      line-height: 60px;
    }
    .zigzag {
      width: 120px;
      height: 12px;
      background: linear-gradient(45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%),
      linear-gradient(-45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%);
      background-size: 24px 24px;
      margin: 0 auto;
    }
    .hero-section {
      background: url('${pageContext.request.contextPath}/images/Hero.png') no-repeat center center/cover;
      height: 100vh;
      width: 100vw;
      position: relative;
      color: white;
      text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.7);
    }
    .hero-section::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0, 0, 0, 0.0);
      z-index: 1;
    }
    .hero-content {
      position: relative;
      width: 100%;
      height: 100%;
      z-index: 2;
    }
    .hero-text {
      font-family: 'JI Burrito', sans-serif;
      position: absolute;
      text-align: center;
      top: 20%;
      left: 60%;
      transform: translateX(-50%);
      z-index: 3;
    }
    .hero-button {
      position: absolute;
      text-align: center;
      top: 60%;
      left: 22%;
      transform: translateX(-50%);
      z-index: 3;
    }
    .button-pretext {
      font-family: 'JI Burrito', sans-serif;
      font-size: 3rem;
      color: #FFC107;
      text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
      margin-bottom: 2px;
    }
    .hero-title, .cta-btn, .section-title, .footer-text {
      font-family: 'JI Burrito', sans-serif;
    }
    .cta-btn {
      background: linear-gradient(45deg, #d32323, #A52A2A);
      border: 2px solid #2979d8;
      padding: 14px 28px;
      font-size: 1.6rem;
      color: #FFC107;
      text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
      border-radius: 12px;
      transition: all 0.3s ease;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
    }
    .cta-btn:hover {
      background: linear-gradient(45deg, #2979d8, #0047AB);
      color: #FFFFFF;
      transform: scale(1.1);
      box-shadow: 0 6px 15px rgba(0, 0, 0, 0.4);
    }
    .feature-card, .feedback-card {
      background: rgba(255, 255, 255, 0.95);
      border: 2px solid #8B0000;
      transition: all 0.3s ease;
    }
    .feature-card:hover, .feedback-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
    }
    .fade-in {
      animation: fadeIn 1s ease-in forwards;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }
    .swal2-font, .swal2-html-container {
      font-family: 'Shannon Extra Bold', sans-serif !important;
      font-size: 1.2rem !important;
    }
    .about-section {
      position: relative;
    }
    .about-image-container {
      position: relative;
      height: 200px;
      margin-top: 20px;
    }
    .about-image {
      position: absolute;
      width: 300px;
      height: auto;
      top: 20%;
      left: 50%;
      transform: translateX(-50%) rotate(0deg);
      z-index: 5;
    }
    @media (max-width: 768px) {
      .about-image {
        top: -10%;
        left: 50%;
        transform: translateX(-50%) rotate(0deg);
        width: 100px;
      }
    }
    .feedback-container {
      position: relative;
      overflow: hidden;
      width: 100%;
      max-width: 900px;
      margin: 0 auto;
      padding: 0 40px;
    }
    .feedback-slider {
      display: flex;
      transition: transform 0.5s ease-in-out;
      gap: 20px;
    }
    .feedback-card {
      flex: 0 0 50%; /* Show two cards at a time */
      box-sizing: border-box;
      padding: 1.5rem;
      margin: 0.5rem;
      border-radius: 12px;
      background: linear-gradient(145deg, #ffffff, #f0f0f0);
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
      text-align: center;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    .feedback-card:hover {
      transform: translateY(-8px);
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
    }
    .feedback-nav {
      position: absolute;
      top: 50%;
      transform: translateY(-50%);
      color: #8B0000;
      border: none;
      padding: 0.75rem;
      cursor: pointer;
      z-index: 10;
      font-size: 1.25rem;
      transition: color 0.3s ease;
    }
    .feedback-nav:hover {
      color: #A52A2A;
    }
    .prev-btn {
      left: -30px;
    }
    .next-btn {
      right: -30px;
    }
    .feedback-card h3 {
      font-size: 1.5rem;
      color: #8B0000;
      margin-bottom: 0.5rem;
    }
    .feedback-card p {
      font-size: 1rem;
      color: #333;
      margin-bottom: 0.5rem;
    }
    .feedback-card .rating {
      font-size: 0.9rem;
      color: #666;
    }
    @media (max-width: 768px) {
      .feedback-card {
        flex: 0 0 80%;
      }
      .feedback-container {
        padding: 0 20px;
      }
      .prev-btn {
        left: -10px;
      }
      .next-btn {
        right: -10px;
      }
    }
  </style>
</head>
<body class="text-black">
<!-- Header -->
<jsp:include page="header.jsp"/>

<!-- Hero Section -->
<div class="hero-section fade-in">
  <div class="hero-content">
    <div class="hero-text">
      <p class="text-5xl mb-1.5">" Yes, the old ways are still best at</p>
      <p class="text-5xl mb-1.5">LOS POLLOS HERMANOS.</p>
      <p class="text-5xl mb-10">But don't take my word for it. One taste, and you'll know. "</p>
      <p class="text-3xl mb-10">~ Unknown, Breaking Bad Universe ~</p>
    </div>
    <div class="hero-button">
      <p class="button-pretext">Taste the Los Pollos Hermanos</p>
      <p class="button-pretext">DIFFERENCE!</p>
      <a href="${pageContext.request.contextPath}/reserve.jsp" class="cta-btn">Reserve Your Table Now</a>
      <div class="relative w-full">
        <div class="absolute inset-0 -z-10">
          <img src="${pageContext.request.contextPath}/images/Taco1Artboard%204.png" alt="Image 1"
               class="absolute top-[0%] left-[170%] w-[200px] rotate-[30deg] opacity-50">
        </div>
      </div>
    </div>
  </div>
</div>

<div class="relative w-full">
  <div class="absolute inset-0 -z-10">
    <img src="${pageContext.request.contextPath}/images/DrinkArtboard%204.png" alt="Image 1"
         class="absolute top-[5%] left-[10%] w-[200px] rotate-[10deg] opacity-50">
  </div>
</div>
<div class="relative w-full">
  <div class="absolute inset-0 -z-10">
    <img src="${pageContext.request.contextPath}/images/Blue%20bucketArtboard%204.png" alt="Image 1"
         class="absolute top-[30%] left-[75%] w-[300px] rotate-[-15deg] opacity-50">
  </div>
</div>

<!-- Main Content -->
<div class="container mx-auto p-8 flex-grow">
  <div class="my-20"></div>

  <!-- About Section -->
  <div class="text-center my-12 fade-in">
    <div class="zigzag mb-6"></div>
    <h2 class="text-4xl font-bold text-maroon drop-shadow-lg section-title">Our Story</h2>
    <div class="zigzag mt-6"></div>
  </div>
  <div class="about-image-container relative">
    <img src="${pageContext.request.contextPath}/images/Building.png" alt="Chicken Image" class="about-image">
  </div>
  <div class="about-section max-w-3xl mx-auto text-center text-xl text-maroon fade-in">
    <p>
      Los Pollos Hermanos, translating to “The Chicken Brothers,” was founded in 1986 by brothers Maximino and Casimiro.
      From a single modest location, our commitment to quality ingredients and exceptional customer service has propelled us into a beloved chain renowned for our delectable fried chicken and inviting atmosphere.
    </p>
    <div class="my-8"></div>
    <p>
      We are thrilled to bring the Los Pollos Hermanos experience to Sri Lanka, offering the same dedication to culinary excellence and warm hospitality that has defined us since our inception.
    </p>
    <div class="my-8"></div>
    <p>
      Our Sri Lankan locations feature a menu tailored to local tastes while retaining the signature flavors that have made us a household name. We invite you to join us and become part of our growing family, where every meal is crafted with care and served with a smile.
    </p>
  </div>
  <div class="relative w-full">
    <div class="absolute inset-0 -z-10">
      <img src="${pageContext.request.contextPath}/images/ChickenArtboard%204.png" alt="Image 1"
           class="absolute top-[60%] left-[10%] w-[400px] rotate-[0deg] opacity-50">
    </div>
  </div>
  <div class="my-40"></div>

  <!-- Features Section -->
  <div class="text-center my-12 fade-in">
    <div class="zigzag mb-6"></div>
    <h2 class="text-4xl font-bold text-maroon drop-shadow-lg section-title">Why Choose Us?</h2>
    <div class="zigzag mt-6"></div>
  </div>
  <div class="grid grid-cols-1 md:grid-cols-3 gap-8 fade-in">
    <div class="feature-card p-6 rounded-lg text-center">
      <img src="${pageContext.request.contextPath}/images/FreshIngre.png" alt="Fresh Ingredients" class="w-24 h-24 mx-auto mb-4">
      <h3 class="text-2xl font-bold text-maroon mb-2">Fresh Ingredients</h3>
      <p class="text-maroon">We use only the freshest, locally-sourced ingredients to ensure every dish is bursting with flavor.</p>
    </div>
    <div class="feature-card p-6 rounded-lg text-center">
      <img src="${pageContext.request.contextPath}/images/FamilyFriendly.png" alt="Family Friendly" class="w-24 h-24 mx-auto mb-4">
      <h3 class="text-2xl font-bold text-maroon mb-2">Family Friendly</h3>
      <p class="text-maroon">A welcoming environment for families, with a menu that kids and adults alike will love.</p>
    </div>
    <div class="feature-card p-6 rounded-lg text-center">
      <img src="${pageContext.request.contextPath}/images/FastService.png" alt="Fast Service" class="w-24 h-24 mx-auto mb-4">
      <h3 class="text-2xl font-bold text-maroon mb-2">Fast Service</h3>
      <p class="text-maroon">Enjoy quick and efficient service without compromising on quality or taste.</p>
    </div>
    <div class="relative w-full">
      <div class="absolute inset-0 -z-10">
        <img src="${pageContext.request.contextPath}/images/BucketWhandleArtboard%201.png" alt="Image 1"
             class="absolute top-[10%] left-[220%] w-[400px] rotate-[-25deg] opacity-50"></div>
    </div>
  </div>
</div>
<div class="my-40"></div>

<!-- Testimonial Section -->
<div class="text-center my-12 fade-in">
  <div class="zigzag mb-6"></div>
  <h2 class="text-4xl font-bold text-maroon drop-shadow-lg section-title">What Our Customers Say</h2>
  <div class="zigzag mt-6"></div>
</div>

<!-- Feedback Section -->
<div class="feedback-container fade-in">
  <button class="feedback-nav prev-btn">❮</button>
  <div class="feedback-slider">
    <c:if test="${not empty feedbacks}">
      <c:forEach var="feedback" items="${feedbacks}">
        <div class="feedback-card">
          <h3>${feedback.username}</h3>
          <p>"${feedback.comment}"</p>
          <p class="rating">Rating: ${feedback.rating}/5</p>
        </div>
      </c:forEach>
    </c:if>
    <c:if test="${empty feedbacks}">
      <div class="feedback-card">
        <h3>No Feedback Available</h3>
        <p>Be the first to share your experience!</p>
      </div>
    </c:if>
  </div>
  <button class="feedback-nav next-btn">❯</button>
</div>
<div class="text-center mt-6">
  <a href="${pageContext.request.contextPath}/feedback/add" class="cta-btn">Add Your Feedback</a>
</div>
<div class="my-40"></div>

<!-- Footer -->
<footer class="bg-blue text-white py-6 mt-12">
  <div class="container mx-auto text-center">
    <div class="zigzag mb-4"></div>
    <p class="text-lg footer-text">© 2025 LOS POLLOS HERMANOS. ALL RIGHTS RESERVED.</p>
    <p class="text-sm mt-2 footer-text">SERVING THE FINEST CHICKEN IN SRI LANKA SINCE 1998</p>
    <div class="zigzag mt-4"></div>
  </div>
</footer>

<script>
  tailwind.config = {
    theme: {
      extend: {
        colors: {
          'yellow': '#FFC107',
          'blue': '#2979d8',
          'maroon': '#8B0000'
        }
      }
    }
  }

  document.addEventListener('DOMContentLoaded', () => {
    Swal.fire({
      icon: 'info',
      title: 'Welcome to Los Pollos Hermanos Sri Lanka!',
      text: 'Reserve your table today and enjoy the best chicken in Sri Lanka!',
      confirmButtonColor: '#8B0000',
      confirmButtonText: 'Let’s Eat!'
    });

    // Feedback slider functionality
    const slider = document.querySelector('.feedback-slider');
    const cards = document.querySelectorAll('.feedback-card');
    const totalCards = cards.length;
    let currentIndex = 0;

    function updateSliderPosition() {
      const cardWidth = cards[0].offsetWidth + 20; // Including gap
      slider.style.transform = `translateX(-${currentIndex * cardWidth}px)`;
    }

    document.querySelector('.next-btn').addEventListener('click', () => {
      if (currentIndex < totalCards - 2) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }
      updateSliderPosition();
    });

    document.querySelector('.prev-btn').addEventListener('click', () => {
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        currentIndex = totalCards - 2;
      }
      updateSliderPosition();
    });

    window.addEventListener('resize', updateSliderPosition);

    // Auto-slide every 5 seconds
    setInterval(() => {
      if (currentIndex < totalCards - 2) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }
      updateSliderPosition();
    }, 5000);
  });
</script>
</body>
</html>