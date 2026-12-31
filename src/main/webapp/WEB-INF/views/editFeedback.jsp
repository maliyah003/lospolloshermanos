<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - Edit Feedback</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        @font-face {
            font-family: 'JI Burrito';
            src: url('${pageContext.request.contextPath}/fonts/JI Burrito.ttf') format('truetype');
        }
        @font-face {
            font-family: 'Shannon Extra Bold Regular';
            src: url('${pageContext.request.contextPath}/fonts/Shannon Extra Bold Regular.ttf') format('truetype');
        }
        body {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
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
        .form-container {
            background: rgba(255, 255, 255, 0.95);
            border: 4px solid #8B0000;
            border-radius: 20px;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 3;
        }
        .form-container:hover {
            transform: translateY(-5px);
        }
        input[type="text"],
        textarea,
        select {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            position: relative;
            z-index: 4;
            color: #8B0000;
            background-color: #FFFFFF;
            padding: 0.75rem;
            border: 2px solid #8B0000;
            border-radius: 8px;
            width: 100%;
        }
        textarea {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            position: relative;
            z-index: 4;
            color: #8B0000 !important;
            background-color: #FFFFFF;
            padding: 0.75rem;
            border: 2px solid #8B0000;
            border-radius: 8px;
            width: 100%;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }
        textarea::placeholder {
            color: #A52A2A;
            opacity: 0.7;
        }
        textarea:focus {
            outline: none;
            border-color: #3977d6;
            box-shadow: 0 0 8px rgba(57, 119, 214, 0.5);
        }
        .action-btn {
            font-family: 'JI Burrito', sans-serif;
            background: linear-gradient(45deg, #8B0000, #A52A2A);
            border: 2px solid #3977d6;
            padding: 10px 40px;
            font-size: 1.6rem;
            color: #FFC107;
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            position: relative;
            z-index: 4;
        }
        .action-btn:hover {
            background: linear-gradient(45deg, #3977d6, #0047AB);
            color: #FFFFFF;
            transform: scale(1.1);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.4);
        }
        .cancel-btn {
            background: #666;
            color: white;
        }
        .cancel-btn:hover {
            background: #444;
        }
        .star-rating {
            display: flex;
            flex-direction: row-reverse;
            justify-content: flex-end;
        }
        .star-rating input {
            display: none;
        }
        .star-rating label {
            cursor: pointer;
            width: 40px;
            height: 40px;
            background-image: url('data:image/svg+xml;charset=UTF-8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z" fill="%23D3D3D3"/></svg>');
            background-repeat: no-repeat;
            background-position: center;
            background-size: 100%;
        }
        .star-rating input:checked ~ label {
            background-image: url('data:image/svg+xml;charset=UTF-8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z" fill="%23FFD700"/></svg>');
        }
        .star-rating label:hover,
        .star-rating label:hover ~ label {
            background-image: url('data:image/svg+xml;charset=UTF-8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z" fill="%23FFD700"/></svg>');
        }
        .fade-in {
            animation: fadeIn 1s ease-in forwards;
        }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        .swal2-font {
            font-family: 'JI Burrito', sans-serif !important;
            font-size: 1.2rem !important;
        }
        .swal2-html-container {
            font-family: 'Shannon Extra Bold Regular', sans-serif !important;
            font-size: 1.2rem !important;
        }
    </style>
</head>
<body class="text-black">
<jsp:include page="header.jsp"/>
<div class="hero-section fade-in">
    <div class="my-20"></div>
    <div class="container mx-auto p-8 flex-grow">
        <div class="text-center mb-12 fade-in">
            <div class="zigzag mb-6"></div>
            <h1 class="text-5xl font-bold text-yellow">Edit Your Feedback</h1>
            <div class="zigzag mt-6"></div>
        </div>

        <div class="form-container p-10 rounded-3xl max-w-2xl mx-auto fade-in">
            <form id="feedbackForm" action="${pageContext.request.contextPath}/feedback/edit" method="post" class="space-y-6">
                <input type="hidden" name="feedbackId" value="${feedback.feedbackId}">
                <div>
                    <label class="block text-lg font-medium text-maroon mb-2">YOUR RATING</label>
                    <div class="star-rating mb-4">
                        <input type="radio" id="star5" name="rating" value="5" ${feedback.rating == 5 ? 'checked' : ''} required />
                        <label for="star5" title="5 stars"></label>
                        <input type="radio" id="star4" name="rating" value="4" ${feedback.rating == 4 ? 'checked' : ''} />
                        <label for="star4" title="4 stars"></label>
                        <input type="radio" id="star3" name="rating" value="3" ${feedback.rating == 3 ? 'checked' : ''} />
                        <label for="star3" title="3 stars"></label>
                        <input type="radio" id="star2" name="rating" value="2" ${feedback.rating == 2 ? 'checked' : ''} />
                        <label for="star2" title="2 stars"></label>
                        <input type="radio" id="star1" name="rating" value="1" ${feedback.rating == 1 ? 'checked' : ''} />
                        <label for="star1" title="1 star"></label>
                    </div>
                    <p id="ratingError" class="text-red-600 text-sm mt-1 hidden">Please select a rating.</p>
                </div>
                <div>
                    <label for="comment" class="block text-lg font-medium text-maroon">YOUR FEEDBACK</label>
                    <textarea id="comment" name="comment" rows="5" class="mt-2 p-3 w-full border border-maroon rounded-lg" placeholder="Share your thoughts about your experience..." required>${fn:escapeXml(feedback.comment)}</textarea>
                    <p id="commentError" class="text-red-600 text-sm mt-1 hidden">Feedback must be at least 5 characters long.</p>
                </div>
                <div class="flex justify-between pt-4">
                    <a href="${pageContext.request.contextPath}/profile" class="action-btn cancel-btn">Cancel</a>
                    <button type="submit" class="action-btn">Update Feedback</button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"/>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#3977d6', 'maroon': '#8B0000' } } } }

    document.addEventListener('DOMContentLoaded', () => {
        const form = document.getElementById('feedbackForm');
        const commentInput = document.getElementById('comment');
        const ratingInputs = document.querySelectorAll('input[name="rating"]');
        const commentError = document.getElementById('commentError');
        const ratingError = document.getElementById('ratingError');

        // Real-time validation
        commentInput.addEventListener('input', () => {
            if (commentInput.value.trim().length < 5) {
                commentError.classList.remove('hidden');
                commentInput.classList.add('border-red-600');
            } else {
                commentError.classList.add('hidden');
                commentInput.classList.remove('border-red-600');
            }
        });

        ratingInputs.forEach(input => {
            input.addEventListener('change', () => {
                ratingError.classList.add('hidden');
            });
        });

        form.addEventListener('submit', (e) => {
            let isValid = true;

            if (commentInput.value.trim().length < 5) {
                commentError.classList.remove('hidden');
                commentInput.classList.add('border-red-600');
                isValid = false;
            } else {
                commentError.classList.add('hidden');
                commentInput.classList.remove('border-red-600');
            }

            let ratingSelected = false;
            ratingInputs.forEach(input => {
                if (input.checked) ratingSelected = true;
            });

            if (!ratingSelected) {
                ratingError.classList.remove('hidden');
                isValid = false;
            } else {
                ratingError.classList.add('hidden');
            }

            if (!isValid) {
                e.preventDefault();
                return;
            }

            e.preventDefault();
            Swal.fire({
                title: 'Update Feedback',
                text: 'Are you sure you want to update your feedback?',
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#8B0000',
                cancelButtonColor: '#666',
                confirmButtonText: 'Update',
                cancelButtonText: 'Cancel',
                customClass: {
                    popup: 'swal2-font',
                    htmlContainer: 'swal2-html-container'
                }
            }).then((result) => {
                if (result.isConfirmed) {
                    form.submit();
                }
            });
        });

        <c:if test="${not empty error}">
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: '${error}',
            confirmButtonColor: '#8B0000',
            customClass: {
                popup: 'swal2-font',
                htmlContainer: 'swal2-html-container'
            }
        });
        </c:if>
    });
</script>
</body>
</html>