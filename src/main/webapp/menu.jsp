<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page import="com.restaurant.service.MenuService" %>
<%@ page import="com.restaurant.model.MenuItem" %>
<%@ page import="java.util.List" %>
<%
    // Fallback: Load menu items directly if not set by the servlet
    if (request.getAttribute("menuItems") == null) {
        try {
            MenuService menuService = MenuService.getInstance(application);
            List<MenuItem> menuItems = menuService.getAllMenuItems();
            System.out.println("menu.jsp: Loaded " + menuItems.size() + " menu items directly");
            request.setAttribute("menuItems", menuItems);
        } catch (Exception e) {
            System.err.println("menu.jsp: Error loading menu items: " + e.getMessage());
            e.printStackTrace();
        }
    } else {
        System.out.println("menu.jsp: Using menu items set by servlet, size: " + ((List<?>)request.getAttribute("menuItems")).size());
    }
%>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - Menu</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        @font-face {
            font-family: 'Shannon Extra Bold';
            src: url('${pageContext.request.contextPath}/fonts/Shannon Extra Bold Regular.ttf') format('truetype');
        }
        body {
            font-family: 'Shannon Extra Bold', sans-serif;
            background: linear-gradient(to bottom, #FFC107, #FFD54F);
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .header-bar {
            background: #3977d6;
            padding: 1rem 0;
        }
        .zigzag {
            width: 120px;
            height: 12px;
            background: linear-gradient(45deg, transparent 45%, #FFD54F 45%, #f8c625 55%, transparent 55%),
            linear-gradient(-45deg, transparent 45%, #FFD54F 45%, #f8c625 55%, transparent 55%);
            background-size: 24px 24px;
            margin: 0 auto;
        }
        .hero-section {
            background: url('${pageContext.request.contextPath}/images/indexback2.png') no-repeat center center/cover;
            min-height: 100vh;
            width: 100%;
            position: relative;
            color: white;
            z-index: 0;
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
        .container {
            position: relative;
            z-index: 2;
        }
        .menu-container {
            background: rgba(255, 255, 255, 0.95);
            border: 4px solid #8B0000;
            border-radius: 20px;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 3;
            padding: 2rem;
        }
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 2rem;
        }
        .menu-item-card {
            background: white;
            border: 2px solid #8B0000;
            border-radius: 12px;
            padding: 1.5rem;
            transition: transform 0.3s ease;
            height: 100%;
            display: flex;
            flex-direction: column;
            font-family: 'Shannon Extra Bold', sans-serif;
        }
        .menu-item-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        .menu-item-title {
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.5rem;
            color: #8B0000;
            margin-bottom: 0.5rem;
        }
        .menu-item-price {
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.25rem;
            color: #3977d6;
            margin-bottom: 0.5rem;
        }
        .menu-item-description {
            color: #333;
            flex-grow: 1;
            margin-bottom: 1rem;
            font-family: 'Shannon Extra Bold', sans-serif;
        }
        .category-tabs, .sort-tabs {
            display: flex;
            flex-wrap: wrap;
            gap: 0.5rem;
            margin-bottom: 1rem;
            justify-content: center;
        }
        .category-tab, .sort-tab {
            font-family: 'Shannon Extra Bold', sans-serif;
            padding: 0.75rem 1.5rem;
            border-radius: 9999px;
            font-size: 1.1rem;
            background-color: #f8f9fa;
            color: #8B0000;
            border: 2px solid #8B0000;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .category-tab:hover, .category-tab.active, .sort-tab:hover, .sort-tab.active {
            background-color: #8B0000;
            color: #FFC107;
        }
        .fade-in {
            animation: fadeIn 1s ease-in forwards;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body class="text-black">
<jsp:include page="WEB-INF/views/header.jsp"/>
<div class="hero-section fade-in">
    <div class="my-20"></div>
    <div class="container mx-auto p-8 flex-grow">
        <div class="text-center mb-12 fade-in">
            <div class="zigzag mb-6"></div>
            <h1 class="text-5xl font-bold text-yellow">Our Menu</h1>
            <div class="zigzag mt-6"></div>
        </div>

        <div class="menu-container rounded-3xl max-w-6xl mx-auto fade-in">
            <div class="category-tabs">
                <button class="category-tab active" data-category="all">All Items</button>
                <button class="category-tab" data-category="Breakfast Specialties">Breakfast Specialties</button>
                <button class="category-tab" data-category="Pollos Burritos">Pollos Burritos</button>
                <button class="category-tab" data-category="Little Pollitios">Little Pollitios</button>
                <button class="category-tab" data-category="Pollos Platters">Pollos Platters</button>
                <button class="category-tab" data-category="Chicken Specialties">Chicken Specialties</button>
                <button class="category-tab" data-category="New Mexico Specialties">New Mexico Specialties</button>
                <button class="category-tab" data-category="Burgers">Burgers</button>
                <button class="category-tab" data-category="Grilled Chicken Sandwiches">Grilled Chicken Sandwiches</button>
                <button class="category-tab" data-category="Side Orders">Side Orders</button>
                <button class="category-tab" data-category="Beverages">Beverages</button>
                <button class="category-tab" data-category="Desserts">Desserts</button>
            </div>

            <div class="sort-tabs">
                <button class="sort-tab active" data-sort="none">Sort: Default</button>
                <button class="sort-tab" data-sort="price-asc">Price: Low to High</button>
                <button class="sort-tab" data-sort="price-desc">Price: High to Low</button>
                <button class="sort-tab" data-sort="name-asc">Name: A to Z</button>
                <button class="sort-tab" data-sort="name-desc">Name: Z to A</button>
            </div>

            <div class="menu-grid" id="menuGrid">
                <c:if test="${not empty menuItems}">
                    <c:forEach var="menuItem" items="${menuItems}">
                        <div class="menu-item-card" data-category="${menuItem.category}" data-price="${menuItem.price}" data-name="${fn:escapeXml(menuItem.name)}">
                            <h3 class="menu-item-title">${fn:escapeXml(menuItem.name)}</h3>
                            <p class="menu-item-price">Rs ${menuItem.price}</p>
                            <p class="menu-item-description">${fn:escapeXml(menuItem.description)}</p>
                            <p class="text-sm text-gray-500">Category: ${menuItem.category}</p>
                        </div>
                    </c:forEach>
                </c:if>
                <c:if test="${empty menuItems}">
                    <p class="text-center text-maroon text-xl">No menu items available.</p>
                </c:if>
            </div>
        </div>
    </div>
</div>

<jsp:include page="WEB-INF/views/footer.jsp"/>

<script>
    tailwind.config = {
        theme: {
            extend: {
                colors: {
                    'yellow': '#FFC107',
                    'blue': '#3977d6',
                    'maroon': '#8B0000'
                }
            }
        }
    }

    document.addEventListener('DOMContentLoaded', () => {
        const categoryTabs = document.querySelectorAll('.category-tab');
        const sortTabs = document.querySelectorAll('.sort-tab');
        const menuItems = Array.from(document.querySelectorAll('.menu-item-card'));
        const menuGrid = document.getElementById('menuGrid');
        let currentCategory = 'all';

        // Category filter functionality
        categoryTabs.forEach(tab => {
            tab.addEventListener('click', () => {
                categoryTabs.forEach(t => t.classList.remove('active'));
                tab.classList.add('active');
                currentCategory = tab.getAttribute('data-category');
                applyFiltersAndSort();
            });
        });

        // Sorting functionality
        sortTabs.forEach(tab => {
            tab.addEventListener('click', () => {
                sortTabs.forEach(t => t.classList.remove('active'));
                tab.classList.add('active');
                applyFiltersAndSort();
            });
        });

        function applyFiltersAndSort() {
            // Step 1: Filter by category
            let filteredItems = menuItems.filter(item => {
                const category = item.getAttribute('data-category');
                return currentCategory === 'all' || category === currentCategory;
            });

            // Step 2: Sort the filtered items
            const activeSortTab = document.querySelector('.sort-tab.active');
            const sortType = activeSortTab ? activeSortTab.getAttribute('data-sort') : 'none';

            if (sortType !== 'none') {
                filteredItems.sort((a, b) => {
                    if (sortType === 'price-asc') {
                        const priceA = parseFloat(a.getAttribute('data-price'));
                        const priceB = parseFloat(b.getAttribute('data-price'));
                        return priceA - priceB;
                    } else if (sortType === 'price-desc') {
                        const priceA = parseFloat(a.getAttribute('data-price'));
                        const priceB = parseFloat(b.getAttribute('data-price'));
                        return priceB - priceA;
                    } else if (sortType === 'name-asc') {
                        const nameA = a.getAttribute('data-name').toLowerCase();
                        const nameB = b.getAttribute('data-name').toLowerCase();
                        return nameA.localeCompare(nameB);
                    } else if (sortType === 'name-desc') {
                        const nameA = a.getAttribute('data-name').toLowerCase();
                        const nameB = b.getAttribute('data-name').toLowerCase();
                        return nameB.localeCompare(nameA);
                    }
                    return 0;
                });
            }

            // Step 3: Update the grid
            menuGrid.innerHTML = '';
            if (filteredItems.length === 0) {
                menuGrid.innerHTML = '<p class="text-center text-maroon text-xl">No menu items available in this category.</p>';
            } else {
                filteredItems.forEach(item => menuGrid.appendChild(item));
            }
        }

        // Initial render
        applyFiltersAndSort();
    });
</script>
</body>
</html>