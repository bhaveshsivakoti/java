<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NexusShop - Modern E-Commerce</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0a2540;
            --accent: #00d4ff;
            --light: #f6f9fc;
            --dark: #1a1a1a;
            --gray: #7a7a7a;
            --success: #28a745;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            color: var(--dark);
            background-color: white;
            line-height: 1.6;
        }

        h1, h2, h3, h4 {
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }

        .container {
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header Styles */
        header {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }

        .logo {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
            font-family: 'Poppins', sans-serif;
        }

        .logo span {
            color: var(--accent);
        }

        nav ul {
            display: flex;
            list-style: none;
        }

        nav ul li {
            margin: 0 15px;
            position: relative;
        }

        nav ul li a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
            display: flex;
            align-items: center;
        }

        nav ul li a:hover {
            color: var(--accent);
        }

        nav ul li a i {
            margin-right: 5px;
        }

        .dropdown {
            position: relative;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: white;
            min-width: 200px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            z-index: 1;
            border-radius: 8px;
            padding: 10px 0;
            top: 100%;
            left: 0;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        .dropdown-content a {
            padding: 10px 20px;
            display: block;
            color: var(--dark);
        }

        .dropdown-content a:hover {
            background-color: var(--light);
        }

        .search-bar {
            display: flex;
            align-items: center;
            background-color: var(--light);
            border-radius: 30px;
            padding: 8px 15px;
            width: 250px;
        }

        .search-bar input {
            border: none;
            background: transparent;
            width: 100%;
            padding: 5px;
            outline: none;
        }

        .search-bar button {
            background: transparent;
            border: none;
            color: var(--gray);
            cursor: pointer;
        }

        .header-icons {
            display: flex;
            align-items: center;
        }

        .header-icons a {
            margin-left: 20px;
            color: var(--dark);
            position: relative;
            text-decoration: none;
        }

        .header-icons a:hover {
            color: var(--accent);
        }

        .cart-count {
            position: absolute;
            top: -8px;
            right: -8px;
            background-color: var(--accent);
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            font-weight: bold;
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
        }

        /* Hero Section */
        .hero {
            height: 500px;
            background: linear-gradient(rgba(10, 37, 64, 0.7), rgba(10, 37, 64, 0.7)), 
                        url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1600&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            color: white;
            text-align: center;
        }

        .hero-content {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            padding: 12px 30px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            margin: 0 10px;
        }

        .btn-primary {
            background-color: var(--accent);
            color: white;
        }

        .btn-primary:hover {
            background-color: #00b8e0;
            transform: translateY(-2px);
        }

        .btn-secondary {
            background-color: transparent;
            color: white;
            border: 2px solid white;
        }

        .btn-secondary:hover {
            background-color: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        /* Categories Section */
        .section-title {
            text-align: center;
            margin: 60px 0 30px;
        }

        .section-title h2 {
            font-size: 36px;
            color: var(--primary);
            margin-bottom: 15px;
        }

        .section-title p {
            color: var(--gray);
            max-width: 700px;
            margin: 0 auto;
        }

        .categories {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 20px;
            margin-bottom: 60px;
        }

        .category-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: all 0.3s;
            text-align: center;
            padding: 20px 10px;
        }

        .category-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        .category-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: var(--accent);
        }

        .category-card h3 {
            margin-bottom: 10px;
            font-size: 18px;
        }

        .category-card p {
            color: var(--gray);
            font-size: 14px;
        }

        /* Products Section */
        .products {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin-bottom: 60px;
        }

        .product-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: all 0.3s;
            position: relative;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .product-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            background-color: var(--success);
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }

        .product-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .product-info {
            padding: 15px;
        }

        .product-info h3 {
            font-size: 16px;
            margin-bottom: 5px;
        }

        .product-info .price {
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .product-info .old-price {
            text-decoration: line-through;
            color: var(--gray);
            font-size: 14px;
            margin-left: 5px;
        }

        .product-info .rating {
            color: #ffc107;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .add-to-cart {
            width: 100%;
            padding: 8px 0;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-weight: 600;
        }

        .add-to-cart:hover {
            background-color: var(--accent);
        }

        /* Deals Section */
        .deals {
            background-color: var(--light);
            padding: 60px 0;
            margin-bottom: 60px;
        }

        .deal-container {
            display: flex;
            align-items: center;
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .deal-img {
            width: 50%;
            height: 400px;
            object-fit: cover;
        }

        .deal-content {
            width: 50%;
            padding: 40px;
        }

        .deal-timer {
            display: flex;
            margin: 20px 0 30px;
        }

        .timer-box {
            text-align: center;
            margin-right: 15px;
            background-color: var(--primary);
            color: white;
            padding: 10px;
            border-radius: 5px;
            min-width: 60px;
        }

        .timer-box span:first-child {
            font-size: 24px;
            font-weight: 700;
            display: block;
        }

        .timer-box span:last-child {
            font-size: 12px;
            opacity: 0.8;
        }

        .deal-price {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 20px;
        }

        .deal-old-price {
            text-decoration: line-through;
            color: var(--gray);
            font-size: 18px;
            margin-left: 10px;
        }

        .deal-discount {
            background-color: #ff4757;
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 600;
            margin-left: 10px;
        }

        /* Testimonials Section */
        .testimonials {
            margin-bottom: 60px;
        }

        .testimonial-slider {
            display: flex;
            overflow-x: auto;
            scroll-snap-type: x mandatory;
            gap: 30px;
            padding: 20px 0;
            scrollbar-width: none; /* Firefox */
        }

        .testimonial-slider::-webkit-scrollbar {
            display: none; /* Chrome, Safari, Opera */
        }

        .testimonial-card {
            min-width: 350px;
            background-color: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            scroll-snap-align: start;
        }

        .testimonial-card .rating {
            color: #ffc107;
            margin-bottom: 15px;
        }

        .testimonial-card p {
            font-style: italic;
            margin-bottom: 20px;
        }

        .user-info {
            display: flex;
            align-items: center;
        }

        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 15px;
        }

        .user-name {
            font-weight: 600;
        }

        .user-title {
            color: var(--gray);
            font-size: 14px;
        }

        /* Newsletter Section */
        .newsletter {
            background-color: var(--primary);
            color: white;
            padding: 60px 0;
            text-align: center;
            margin-bottom: 60px;
        }

        .newsletter h2 {
            margin-bottom: 20px;
        }

        .newsletter p {
            max-width: 600px;
            margin: 0 auto 30px;
            opacity: 0.8;
        }

        .newsletter-form {
            display: flex;
            max-width: 500px;
            margin: 0 auto;
        }

        .newsletter-form input {
            flex: 1;
            padding: 15px;
            border: none;
            border-radius: 30px 0 0 30px;
            outline: none;
        }

        .newsletter-form button {
            padding: 0 30px;
            background-color: var(--accent);
            color: white;
            border: none;
            border-radius: 0 30px 30px 0;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .newsletter-form button:hover {
            background-color: #00b8e0;
        }

        /* Footer */
        footer {
            background-color: var(--dark);
            color: white;
            padding: 60px 0 20px;
        }

        .footer-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-col h3 {
            font-size: 18px;
            margin-bottom: 20px;
            position: relative;
            padding-bottom: 10px;
        }

        .footer-col h3::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 50px;
            height: 2px;
            background-color: var(--accent);
        }

        .footer-col ul {
            list-style: none;
        }

        .footer-col ul li {
            margin-bottom: 10px;
        }

        .footer-col ul li a {
            color: #b3b3b3;
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-col ul li a:hover {
            color: var(--accent);
        }

        .social-links {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }

        .social-links a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            color: white;
            transition: all 0.3s;
        }

        .social-links a:hover {
            background-color: var(--accent);
            transform: translateY(-3px);
        }

        .payment-methods {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .payment-methods img {
            height: 25px;
            filter: brightness(0) invert(1);
            opacity: 0.7;
        }

        .footer-bottom {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #b3b3b3;
            font-size: 14px;
        }

        /* Responsive Styles */
        @media (max-width: 1200px) {
            .categories {
                grid-template-columns: repeat(3, 1fr);
            }
            
            .products {
                grid-template-columns: repeat(3, 1fr);
            }
            
            .deal-container {
                flex-direction: column;
            }
            
            .deal-img, .deal-content {
                width: 100%;
            }
            
            .deal-img {
                height: 300px;
            }
        }

        @media (max-width: 992px) {
            .footer-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .header-container {
                flex-wrap: wrap;
            }
            
            .search-bar {
                order: 3;
                width: 100%;
                margin-top: 15px;
            }
            
            .categories {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .products {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .hero h1 {
                font-size: 36px;
            }
            
            .mobile-menu-btn {
                display: block;
            }
            
            nav {
                display: none;
                width: 100%;
                order: 4;
                margin-top: 15px;
            }
            
            nav.active {
                display: block;
            }
            
            nav ul {
                flex-direction: column;
            }
            
            nav ul li {
                margin: 10px 0;
            }
            
            .dropdown-content {
                position: static;
                box-shadow: none;
                display: none;
                padding-left: 20px;
            }
            
            .dropdown:hover .dropdown-content {
                display: none;
            }
            
            .dropdown.active .dropdown-content {
                display: block;
            }
        }

        @media (max-width: 576px) {
            .categories, .products {
                grid-template-columns: 1fr;
            }
            
            .newsletter-form {
                flex-direction: column;
            }
            
            .newsletter-form input, .newsletter-form button {
                border-radius: 30px;
            }
            
            .newsletter-form button {
                margin-top: 10px;
                padding: 15px;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
            }
        }
    
        /* UI refresh: refined visual hierarchy, spacing, and accessible interactions */
        :root {
            --primary: #102a43;
            --accent: #0ea5e9;
            --light: #f3f7fb;
            --dark: #172b4d;
            --gray: #64748b;
            --success: #16a34a;
        }

        html { scroll-behavior: smooth; }
        body { color: #24364b; background: #f8fafc; }
        a, button, input { -webkit-tap-highlight-color: transparent; }
        a:focus-visible, button:focus-visible, input:focus-visible {
            outline: 3px solid rgba(14, 165, 233, .45);
            outline-offset: 3px;
        }

        header {
            background: rgba(255,255,255,.94);
            backdrop-filter: blur(14px);
            box-shadow: 0 1px 0 rgba(15, 23, 42, .07);
        }
        .header-container { min-height: 76px; }
        .logo { letter-spacing: -1.2px; }
        .logo span { color: var(--accent); }
        nav ul li a { font-size: 14px; font-weight: 600; }
        nav ul li a:hover, .header-icons a:hover { color: var(--accent); }
        .search-bar {
            border: 1px solid #e2e8f0;
            background: #f8fafc;
            transition: border-color .2s, box-shadow .2s;
        }
        .search-bar:focus-within {
            border-color: var(--accent);
            box-shadow: 0 0 0 4px rgba(14,165,233,.1);
        }
        .header-icons a { transition: color .2s, transform .2s; }
        .header-icons a:hover { transform: translateY(-2px); }
        .cart-count { background: #ef4444; }

        .hero {
            min-height: 540px;
            height: min(68vh, 680px);
            position: relative;
            isolation: isolate;
            background-image:
                linear-gradient(110deg, rgba(8,25,45,.88), rgba(8,25,45,.38)),
                url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1800&q=85');
        }
        .hero-content { max-width: 850px; }
        .hero h1 {
            font-size: clamp(2.4rem, 5vw, 4.2rem);
            line-height: 1.12;
            letter-spacing: -1.8px;
            text-wrap: balance;
        }
        .hero p {
            max-width: 650px;
            margin: 0 auto 32px;
            color: rgba(255,255,255,.88);
            line-height: 1.8;
        }
        .btn {
            padding: 14px 30px;
            border-radius: 999px;
            font-size: 14px;
            box-shadow: 0 8px 22px rgba(2, 8, 23, .12);
        }
        .btn-primary {
            background: var(--accent);
            box-shadow: 0 10px 24px rgba(14,165,233,.25);
        }
        .btn-primary:hover { background: #0284c7; }
        .btn-secondary { border-width: 1px; }

        .section-title { margin: 76px 0 34px; padding: 0 16px; }
        .section-title h2 {
            color: var(--primary);
            font-size: clamp(1.8rem, 3vw, 2.5rem);
            letter-spacing: -.8px;
        }
        .section-title p { color: #64748b; line-height: 1.8; }

        .category-card, .product-card {
            border: 1px solid #e8eef5;
            border-radius: 16px;
            box-shadow: 0 8px 24px rgba(15,23,42,.045);
            transition: transform .25s ease, box-shadow .25s ease, border-color .25s ease;
        }
        .category-card:hover, .product-card:hover {
            transform: translateY(-6px);
            border-color: #cceafa;
            box-shadow: 0 18px 38px rgba(15,23,42,.1);
        }
        .category-icon { color: var(--accent); }
        .product-card img { transition: transform .45s ease; }
        .product-card:hover img { transform: scale(1.035); }
        .product-badge { border-radius: 999px; padding: 6px 12px; }
        .add-to-cart {
            border-radius: 999px;
            transition: transform .2s, background-color .2s, box-shadow .2s;
        }
        .add-to-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(16,42,67,.18);
        }

        .deal-container {
            overflow: hidden;
            border-radius: 22px;
            box-shadow: 0 18px 45px rgba(15,23,42,.09);
        }
        .newsletter, .newsletter-section {
            border-radius: 22px;
        }
        .newsletter-form input, .newsletter-form button { min-height: 48px; }

        footer { background: #102a43; }
        .footer-col ul li a { transition: color .2s, padding-left .2s; }
        .footer-col ul li a:hover { padding-left: 4px; }
        .footer-bottom { margin-top: 28px; }

        @media (max-width: 768px) {
            .header-container { gap: 12px; }
            .hero { min-height: 470px; height: auto; padding: 76px 0; }
            .hero h1 { letter-spacing: -1px; }
            .btn { margin: 6px; }
            .section-title { margin-top: 58px; }
            .categories, .products { gap: 16px; }
        }
        @media (max-width: 576px) {
            .hero { min-height: 430px; }
            .hero p { font-size: 16px; }
            .btn { width: min(100%, 260px); margin: 6px auto; }
            .categories, .products { grid-template-columns: repeat(2, minmax(0, 1fr)); }
            .category-card { padding: 18px 10px; }
        }
        @media (max-width: 380px) {
            .categories, .products { grid-template-columns: 1fr; }
        }
        @media (prefers-reduced-motion: reduce) {
            html { scroll-behavior: auto; }
            *, *::before, *::after {
                animation-duration: .01ms !important;
                animation-iteration-count: 1 !important;
                transition-duration: .01ms !important;
            }
        }


        /* NexusShop bold visual redesign */
        :root {
            --primary: #17133b !important;
            --accent: #ff6b4a !important;
            --light: #f2efff !important;
            --dark: #17133b !important;
            --gray: #74718c !important;
            --success: #13a88a !important;
        }
        body {
            background: #f5f3ff !important;
            color: #242044 !important;
            font-family: 'Inter', sans-serif !important;
        }
        header {
            background: #17133b !important;
            box-shadow: 0 8px 30px rgba(23,19,59,.18) !important;
        }
        .header-container { min-height: 82px !important; }
        .logo { color: #fff !important; font-size: 30px !important; }
        .logo span { color: #ff8a70 !important; }
        nav ul li a, .header-icons a, .mobile-menu-btn {
            color: #f7f5ff !important;
        }
        nav ul li a:hover, .header-icons a:hover { color: #ff9b83 !important; }
        .search-bar {
            background: rgba(255,255,255,.12) !important;
            border: 1px solid rgba(255,255,255,.2) !important;
        }
        .search-bar input, .search-bar button { color: #fff !important; }
        .search-bar input::placeholder { color: #d6d1ed !important; }
        .dropdown-content {
            background: #211c4c !important;
            border: 1px solid rgba(255,255,255,.12) !important;
        }
        .dropdown-content a { color: #f7f5ff !important; }
        .dropdown-content a:hover { background: #342d68 !important; }
        .cart-count { background: #ff6b4a !important; color: #fff !important; }
        .hero {
            min-height: 610px !important;
            height: min(76vh, 720px) !important;
            background-image:
                linear-gradient(105deg, rgba(20,15,57,.96) 0%, rgba(42,28,99,.82) 48%, rgba(255,107,74,.28) 100%),
                url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1900&q=90') !important;
            background-position: center !important;
        }
        .hero-content { max-width: 900px !important; }
        .hero h1 {
            color: #fff !important;
            font-size: clamp(2.8rem, 6vw, 5rem) !important;
            line-height: 1.04 !important;
            letter-spacing: -2.2px !important;
            text-shadow: 0 8px 30px rgba(0,0,0,.22) !important;
        }
        .hero p {
            color: #e9e5ff !important;
            font-size: 19px !important;
            max-width: 660px !important;
        }
        .btn { border-radius: 12px !important; padding: 15px 32px !important; }
        .btn-primary {
            background: #ff6b4a !important;
            color: #fff !important;
            box-shadow: 0 12px 28px rgba(255,107,74,.34) !important;
        }
        .btn-primary:hover { background: #f34e32 !important; }
        .btn-secondary {
            background: rgba(255,255,255,.1) !important;
            border: 1px solid rgba(255,255,255,.65) !important;
            color: #fff !important;
            backdrop-filter: blur(8px);
        }
        .section-title { margin: 88px 0 38px !important; }
        .section-title h2 {
            color: #211b50 !important;
            font-size: clamp(2rem, 3.6vw, 2.8rem) !important;
            letter-spacing: -1.1px !important;
        }
        .section-title p { color: #77728f !important; font-size: 16px !important; }
        .categories { gap: 18px !important; }
        .category-card {
            background: linear-gradient(145deg,#fff 0%,#f1edff 100%) !important;
            border: 1px solid #e3dcff !important;
            border-radius: 20px !important;
            padding: 28px 14px !important;
            box-shadow: 0 12px 30px rgba(41,31,94,.07) !important;
        }
        .category-card:nth-child(2n) {
            background: linear-gradient(145deg,#fff 0%,#fff0eb 100%) !important;
            border-color: #ffe0d7 !important;
        }
        .category-icon {
            color: #fff !important;
            background: linear-gradient(135deg,#6d5ce7,#a18bff) !important;
            width: 76px !important; height: 76px !important;
            border-radius: 22px !important;
            display: flex !important; align-items: center !important; justify-content: center !important;
            margin: 0 auto 18px !important;
            font-size: 31px !important;
            box-shadow: 0 10px 22px rgba(109,92,231,.24) !important;
        }
        .category-card:nth-child(2n) .category-icon {
            background: linear-gradient(135deg,#ff6b4a,#ff9c70) !important;
            box-shadow: 0 10px 22px rgba(255,107,74,.22) !important;
        }
        .category-card h3 { color: #211b50 !important; }
        .category-card p { color: #77728f !important; }
        .products { gap: 24px !important; }
        .product-card {
            background: #fff !important;
            border: 1px solid #e9e5f7 !important;
            border-radius: 20px !important;
            overflow: hidden !important;
            box-shadow: 0 12px 32px rgba(34,25,79,.08) !important;
        }
        .product-img {
            height: 235px !important;
            background: #f0edfa !important;
            padding: 14px !important;
            object-fit: contain !important;
        }
        .product-info { padding: 22px !important; }
        .product-info h3 { color: #211b50 !important; font-size: 17px !important; }
        .product-info .price { color: #ff6244 !important; font-size: 20px !important; }
        .product-info .old-price { color: #9994ad !important; }
        .product-info .rating { color: #f5a623 !important; }
        .product-badge {
            top: 16px !important; left: 16px !important;
            background: #13a88a !important;
            border-radius: 8px !important;
            padding: 7px 12px !important;
        }
        .add-to-cart {
            background: #211b50 !important;
            border-radius: 10px !important;
            padding: 12px !important;
        }
        .add-to-cart:hover { background: #ff6b4a !important; }
        .deals {
            background: linear-gradient(135deg,#ece8ff 0%,#fff0eb 100%) !important;
            padding: 34px 0 82px !important;
        }
        .deal-container {
            background: #211b50 !important;
            border-radius: 26px !important;
            box-shadow: 0 24px 60px rgba(34,25,79,.2) !important;
        }
        .deal-img { min-height: 430px !important; }
        .deal-content { color: #f7f5ff !important; padding: 52px !important; }
        .deal-content h3 { color: #fff !important; font-size: 32px !important; }
        .deal-content p { color: #d8d3f1 !important; }
        .deal-price { color: #ff9279 !important; }
        .timer-box { background: #39316f !important; border: 1px solid rgba(255,255,255,.12) !important; }
        .testimonials { padding-bottom: 30px !important; }
        .testimonial-card {
            background: #fff !important;
            border: 1px solid #e9e5f7 !important;
            border-radius: 20px !important;
            box-shadow: 0 12px 30px rgba(34,25,79,.07) !important;
        }
        .testimonial-card p { color: #56516f !important; line-height: 1.8 !important; }
        .newsletter {
            background: linear-gradient(120deg,#211b50 0%,#493b9c 60%,#ff6b4a 130%) !important;
            border-radius: 0 !important;
            padding: 76px 0 !important;
        }
        .newsletter h2 { color: #fff !important; font-size: 34px !important; }
        .newsletter p { color: #e5e0ff !important; }
        .newsletter-form input {
            border-radius: 12px 0 0 12px !important;
            background: #fff !important;
        }
        .newsletter-form button {
            border-radius: 0 12px 12px 0 !important;
            background: #ff6b4a !important;
        }
        footer { background: #120f30 !important; }
        .footer-col h3 { color: #fff !important; }
        .footer-col p, .footer-col ul li a { color: #c3bddf !important; }
        .footer-col h3::after { background: #ff6b4a !important; }
        .social-links a { background: #2c2656 !important; }
        .social-links a:hover { background: #ff6b4a !important; }
        .footer-bottom { border-color: rgba(255,255,255,.13) !important; color: #aaa3ce !important; }
        @media (max-width: 768px) {
            header { position: sticky !important; }
            .header-container { gap: 10px !important; }
            nav { background: #211b50 !important; padding: 12px 18px !important; border-radius: 14px !important; }
            .hero { min-height: 500px !important; padding: 72px 0 !important; }
            .hero h1 { font-size: clamp(2.4rem, 10vw, 3.5rem) !important; }
            .deal-content { padding: 30px !important; }
            .deal-img { min-height: 280px !important; height: 280px !important; }
        }
        @media (max-width: 576px) {
            .categories, .products { grid-template-columns: repeat(2,minmax(0,1fr)) !important; }
            .product-img { height: 165px !important; padding: 8px !important; }
            .product-info { padding: 14px !important; }
            .product-info h3 { font-size: 14px !important; }
            .product-info .price { font-size: 17px !important; }
            .category-icon { width: 62px !important; height: 62px !important; font-size: 25px !important; }
            .newsletter-form { gap: 8px !important; }
            .newsletter-form input, .newsletter-form button { border-radius: 10px !important; }
        }
        @media (max-width: 380px) {
            .categories, .products { grid-template-columns: 1fr !important; }
        }


        /* Accessible light/dark theme switch */
        .theme-toggle {
            width: 42px; height: 42px; margin-left: 16px;
            display: inline-flex; align-items: center; justify-content: center;
            border: 1px solid #c7d2fe; border-radius: 12px;
            background: #eef2ff; color: #3730a3;
            font-size: 17px; cursor: pointer;
            transition: background .2s ease, transform .2s ease, border-color .2s ease;
        }
        .theme-toggle:hover { background: #e0e7ff; transform: translateY(-2px); }
        .theme-toggle:focus-visible { outline: 3px solid #ffad98; outline-offset: 3px; }

        body.dark-theme {
            color-scheme: dark;
            --primary: #c4b5fd !important;
            --accent: #ff896f !important;
            --light: #262342 !important;
            --dark: #f4f1ff !important;
            --gray: #aaa5c5 !important;
            background: #111020 !important;
            color: #eeeafd !important;
        }
        body.dark-theme header { background: #17152b !important; border-bottom: 1px solid #302b4d !important; }
        body.dark-theme .search-bar { background: #24213d !important; border-color: #3b365d !important; }
        body.dark-theme .search-bar input, body.dark-theme .search-bar button { color: #f4f1ff !important; }
        body.dark-theme .search-bar input::placeholder { color: #aaa5c5 !important; }
        body.dark-theme .dropdown-content { background: #211e39 !important; border-color: #393456 !important; }
        body.dark-theme .dropdown-content a { color: #eeeafd !important; }
        body.dark-theme .dropdown-content a:hover { background: #343052 !important; }
        body.dark-theme .hero {
            background-image:
                linear-gradient(105deg, rgba(9,8,24,.97) 0%, rgba(27,22,59,.88) 52%, rgba(88,43,71,.48) 100%),
                url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1900&q=90') !important;
        }
        body.dark-theme .section-title h2 { color: #f0ecff !important; }
        body.dark-theme .section-title p { color: #aaa5c5 !important; }
        body.dark-theme .category-card {
            background: linear-gradient(145deg,#24213d,#1d1a33) !important;
            border-color: #393456 !important;
            box-shadow: 0 12px 30px rgba(0,0,0,.2) !important;
        }
        body.dark-theme .category-card:nth-child(2n) {
            background: linear-gradient(145deg,#302137,#241c32) !important;
            border-color: #513348 !important;
        }
        body.dark-theme .category-card h3 { color: #f0ecff !important; }
        body.dark-theme .category-card p { color: #aaa5c5 !important; }
        body.dark-theme .product-card {
            background: #211e39 !important;
            border-color: #393456 !important;
            box-shadow: 0 12px 32px rgba(0,0,0,.24) !important;
        }
        body.dark-theme .product-img { background: #292543 !important; }
        body.dark-theme .product-info h3 { color: #f0ecff !important; }
        body.dark-theme .product-info .price { color: #ff987f !important; }
        body.dark-theme .product-info .old-price { color: #aaa5c5 !important; }
        body.dark-theme .product-info .rating { color: #f6bd55 !important; }
        body.dark-theme .add-to-cart { background: #51458f !important; color: #fff !important; }
        body.dark-theme .add-to-cart:hover { background: #ff6b4a !important; }
        body.dark-theme .deals { background: linear-gradient(135deg,#17152b,#211a35) !important; }
        body.dark-theme .deal-container { background: #211e39 !important; border: 1px solid #393456 !important; }
        body.dark-theme .deal-content h3 { color: #fff !important; }
        body.dark-theme .deal-content p { color: #c2bddb !important; }
        body.dark-theme .timer-box { background: #302b50 !important; border-color: #494268 !important; }
        body.dark-theme .testimonial-card {
            background: #211e39 !important;
            border-color: #393456 !important;
            box-shadow: 0 12px 30px rgba(0,0,0,.22) !important;
        }
        body.dark-theme .testimonial-card p { color: #c2bddb !important; }
        body.dark-theme .user-name { color: #f0ecff !important; }
        body.dark-theme .user-title { color: #aaa5c5 !important; }
        body.dark-theme .newsletter { background: linear-gradient(120deg,#17152b,#39306e 65%,#733b4b 130%) !important; }
        body.dark-theme .newsletter-form input { background: #292543 !important; color: #fff !important; border: 1px solid #494268 !important; }
        body.dark-theme .newsletter-form input::placeholder { color: #aaa5c5 !important; }
        body.dark-theme footer { background: #0c0b18 !important; }
        body.dark-theme .footer-col p, body.dark-theme .footer-col ul li a { color: #b8b2d0 !important; }
        body.dark-theme .footer-bottom { color: #938cac !important; border-color: #302b4d !important; }
        body.dark-theme .social-links a { background: #262342 !important; }
        body.dark-theme .theme-toggle { background: #ffdf9e; color: #34264c; border-color: #ffdf9e; }
        @media (max-width: 768px) {
            .theme-toggle { margin-left: 8px; width: 38px; height: 38px; }
            body.dark-theme nav { background: #211e39 !important; }
        }


        /* First-order offer: prominent home-page campaign banner */
        .first-order-banner {
            position: relative;
            isolation: isolate;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 28px;
            max-width: 1400px;
            margin: 22px auto 0;
            padding: 28px clamp(22px, 5vw, 64px);
            border: 1px solid rgba(255,255,255,.18);
            border-radius: 22px;
            color: #fff;
            background: radial-gradient(circle at 78% 15%, rgba(255,255,255,.22), transparent 28%),
                        linear-gradient(112deg, #241044 0%, #572080 48%, #a52d64 100%);
            box-shadow: 0 18px 42px rgba(74, 24, 105, .25);
            animation: offer-arrive .75s cubic-bezier(.2,.8,.2,1) both;
        }
        .first-order-banner::after {
            content: "50%";
            position: absolute;
            z-index: -1;
            right: 23%;
            top: -48px;
            color: rgba(255,255,255,.07);
            font: 800 clamp(130px, 20vw, 260px)/1 'Poppins', sans-serif;
            transform: rotate(-12deg);
            pointer-events: none;
        }
        .first-order-copy { max-width: 760px; }
        .first-order-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 9px;
            padding: 6px 12px;
            border: 1px solid rgba(255,255,255,.35);
            border-radius: 999px;
            background: rgba(255,255,255,.12);
            color: #ffe7a8;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: .12em;
            text-transform: uppercase;
        }
        .first-order-banner h2 {
            margin: 0 0 5px;
            color: #fff;
            font-size: clamp(30px, 4.5vw, 54px);
            line-height: 1.12;
            letter-spacing: -.04em;
        }
        .first-order-banner h2 strong { color: #ffe27a; }
        .first-order-banner p { margin: 8px 0 0; color: rgba(255,255,255,.88); font-size: 15px; }
        .first-order-cta {
            flex: 0 0 auto;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 15px 23px;
            border: 0;
            border-radius: 999px;
            background: #ffe27a;
            color: #32134c;
            font-weight: 800;
            text-decoration: none;
            box-shadow: 0 8px 22px rgba(22,8,39,.2);
            transition: transform .2s ease, box-shadow .2s ease;
        }
        .first-order-cta:hover { transform: translateY(-3px); box-shadow: 0 12px 26px rgba(22,8,39,.3); }
        .first-order-cta:focus-visible { outline: 3px solid #fff; outline-offset: 4px; }
        @keyframes offer-arrive {
            from { opacity: 0; transform: translateY(14px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @media (max-width: 700px) {
            .first-order-banner { margin: 14px 14px 0; padding: 24px 22px; flex-direction: column; align-items: flex-start; gap: 18px; }
            .first-order-cta { width: 100%; }
        }
        @media (prefers-reduced-motion: reduce) {
            .first-order-banner { animation: none; }
            .first-order-cta { transition: none; }
        }
</style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="container header-container">
            <a href="#" class="logo">Nexus<span>Shop</span></a>
            
            <nav id="mainNav">
                <ul>
                    <li><a href="#"><em class="fas fa-home"></em> Home</a></li>
                    <li class="dropdown">
                        <a href="#"><i class="fas fa-th-large"></i> Categories <i class="fas fa-chevron-down"></i></a>
                        <div class="dropdown-content">
                            <a href="#"><i class="fas fa-mobile-alt"></i> Smartphones</a>
                            <a href="#"><i class="fas fa-laptop"></i> Laptops</a>
                            <a href="#"><i class="fas fa-tshirt"></i> Clothing</a>
                            <a href="#"><i class="fas fa-headphones"></i> Gadgets</a>
                            <a href="#"><i class="fas fa-shoe-prints"></i> Footwear</a>
                            <a href="#"><i class="fas fa-watch"></i> Accessories</a>
                        </div>
                    </li>
                    <li><a href="#"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#"><i class="fas fa-percent"></i> Deals</a></li>
                    <li><a href="#"><i class="fas fa-info-circle"></i> About</a></li>
                    <li><a href="#"><i class="fas fa-envelope"></i> Contact</a></li>
                </ul>
            </nav>
            
            <div class="search-bar">
                <input type="text" placeholder="Search products...">
                <button type="submit"><i class="fas fa-search"></i></button>
            </div>
            
            <div class="header-icons">
                <a href="#"><i class="far fa-user"></i></a>
                <a href="#"><i class="far fa-heart"></i></a>
                <a href="#"><i class="fas fa-shopping-cart"></i><span class="cart-count">3</span></a>
                <button class="theme-toggle" id="themeToggle" type="button" aria-label="Switch to dark theme" aria-pressed="false" title="Switch theme"><i class="fas fa-moon" aria-hidden="true"></i></button>
                <button class="mobile-menu-btn" id="mobileMenuBtn"><i class="fas fa-bars"></i></button>
            </div>
        </div>
    </header>

    <!-- First-order offer banner -->
    <section class="first-order-banner" aria-labelledby="first-order-title">
        <div class="first-order-copy">
            <span class="first-order-eyebrow"><i class="fas fa-sparkles" aria-hidden="true"></i> Welcome offer · New customers</span>
            <h2 id="first-order-title">Your first order. <strong>Half the price.</strong></h2>
            <p>Enjoy an exclusive 50% OFF on your first order at NexusShop. Make your first find unforgettable.</p>
        </div>
        <a class="first-order-cta" href="#products">Explore the collection <i class="fas fa-arrow-right" aria-hidden="true"></i></a>
    </section>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Summer Collection 2023</h1>
            <p>Discover the latest trends in fashion, technology and accessories with up to 40% off selected items</p>
            <div class="hero-buttons">
                <a href="#" class="btn btn-primary">Shop Now</a>
                <a href="#" class="btn btn-secondary">Explore Deals</a>
            </div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="container">
        <div class="section-title">
            <h2>Shop by Category</h2>
            <p>Browse through our wide range of products in different categories</p>
        </div>
        
        <div class="categories">
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-mobile-alt"></i></div>
                <h3>Smartphones</h3>
                <p>Latest models from top brands</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-laptop"></i></div>
                <h3>Laptops</h3>
                <p>Powerful machines for work & play</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-tshirt"></i></div>
                <h3>Clothing</h3>
                <p>Trendy outfits for every occasion</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-headphones"></i></div>
                <h3>Gadgets</h3>
                <p>Smart devices for modern life</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-shoe-prints"></i></div>
                <h3>Footwear</h3>
                <p>Comfortable & stylish shoes</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-watch"></i></div>
                <h3>Accessories</h3>
                <p>Complete your look</p>
            </div>
        </div>
    </section>

    <!-- Trending Products -->
    <section class="container">
        <div class="section-title">
            <h2>Trending Products</h2>
            <p>Discover what's popular right now</p>
        </div>
        
        <div class="products" id="products">
            <div class="product-card">
                <span class="product-badge">New</span>
                <img src="https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Smartphone" class="product-img">
                <div class="product-info">
                    <h3>iPhone 14 Pro Max</h3>
                    <div class="price">$1,099 <span class="old-price">$1,199</span></div>
                    <div class="rating">★★★★★ <span>(128)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1593642632823-8f785ba67e45?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Laptop" class="product-img">
                <div class="product-info">
                    <h3>MacBook Pro 14"</h3>
                    <div class="price">$1,999</div>
                    <div class="rating">★★★★☆ <span>(86)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <span class="product-badge">-25%</span>
                <img src="https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Smartwatch" class="product-img">
                <div class="product-info">
                    <h3>Apple Watch Series 8</h3>
                    <div class="price">$349 <span class="old-price">$399</span></div>
                    <div class="rating">★★★★★ <span>(214)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1542272604-787c3835535d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Sneakers" class="product-img">
                <div class="product-info">
                    <h3>Nike Air Max 270</h3>
                    <div class="price">$150</div>
                    <div class="rating">★★★★☆ <span>(53)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Camera" class="product-img">
                <div class="product-info">
                    <h3>Sony A7 IV Camera</h3>
                    <div class="price">$2,499</div>
                    <div class="rating">★★★★★ <span>(42)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <span class="product-badge">Bestseller</span>
                <img src="https://images.unsplash.com/photo-1585386959984-a4155224a1ad?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Perfume" class="product-img">
                <div class="product-info">
                    <h3>Chanel No. 5</h3>
                    <div class="price">$120</div>
                    <div class="rating">★★★★★ <span>(189)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1551232864-3f0890e580d9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Backpack" class="product-img">
                <div class="product-info">
                    <h3>Travel Backpack</h3>
                    <div class="price">$79 <span class="old-price">$99</span></div>
                    <div class="rating">★★★★☆ <span>(67)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Headphones" class="product-img">
                <div class="product-info">
                    <h3>Sony WH-1000XM5</h3>
                    <div class="price">$399</div>
                    <div class="rating">★★★★★ <span>(156)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Deals Section -->
    <section class="deals">
        <div class="container">
            <div class="section-title">
                <h2>Flash Sale</h2>
                <p>Limited time offers - don't miss out!</p>
            </div>
            
            <div class="deal-container">
                <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1200&q=80" alt="MacBook Deal" class="deal-img">
                <div class="deal-content">
                    <h3>MacBook Air M2</h3>
                    <p>The incredibly thin and light MacBook Air with the powerful M2 chip.</p>
                    
                    <div class="deal-timer">
                        <div class="timer-box">
                            <span id="hours">24</span>
                            <span>Hours</span>
                        </div>
                        <div class="timer-box">
                            <span id="minutes">59</span>
                            <span>Minutes</span>
                        </div>
                        <div class="timer-box">
                            <span id="seconds">59</span>
                            <span>Seconds</span>
                        </div>
                    </div>
                    
                    <div class="deal-price">$999 <span class="deal-old-price">$1,199</span> <span class="deal-discount">-17%</span></div>
                    
                    <p>Only <strong>12</strong> items left at this price!</p>
                    
                    <button class="btn btn-primary" style="padding: 12px 30px; margin-top: 20px;">Buy Now</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="container testimonials">
        <div class="section-title">
            <h2>What Our Customers Say</h2>
            <p>Trusted by thousands of happy customers worldwide</p>
        </div>
        
        <div class="testimonial-slider">
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"I've never had such a smooth shopping experience. The products are top quality and exactly as described. Delivery was super fast too!"</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/women/43.jpg" alt="Sarah J." class="user-avatar">
                    <div>
                        <div class="user-name">Sarah J.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★☆</div>
                <p>"Great selection of products at competitive prices. Customer service was helpful when I had a question about my order."</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Michael T." class="user-avatar">
                    <div>
                        <div class="user-name">Michael T.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"The flash deals are amazing! I got a brand new laptop for 25% off. Will definitely be shopping here again."</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/women/65.jpg" alt="Emma L." class="user-avatar">
                    <div>
                        <div class="user-name">Emma L.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"Fast shipping and excellent packaging. The product exceeded my expectations. Highly recommend this store!"</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="David K." class="user-avatar">
                    <div>
                        <div class="user-name">David K.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Newsletter Section -->
    <section class="newsletter">
        <div class="container">
            <h2>Thanks for shopping with us</h2>
            <p>Subscribe to our newsletter and get 5% off your first order plus exclusive access to sales and new arrivals.</p>
            <form class="newsletter-form">
                <input type="email" placeholder="Enter your email address" required>
                <button type="submit">Subscribe</button>
            </form>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-container">
                <div class="footer-col">
                    <h3>NexusShop</h3>
                    <p>Your one-stop destination for all the latest products in technology, fashion, and lifestyle.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="footer-col">
                    <h3>Shop</h3>
                    <ul>
                        <li><a href="#">All Products</a></li>
                        <li><a href="#">Featured Items</a></li>
                        <li><a href="#">New Arrivals</a></li>
                        <li><a href="#">On Sale</a></li>
                        <li><a href="#">Gift Cards</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>Customer Service</h3>
                    <ul>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">FAQs</a></li>
                        <li><a href="#">Shipping Policy</a></li>
                        <li><a href="#">Returns & Exchanges</a></li>
                        <li><a href="#">Track Order</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>About</h3>
                    <ul>
                        <li><a href="#">Our Story</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Blog</a></li>
                    </ul>
                    <div class="payment-methods">
                        <img src="https://cdn-icons-png.flaticon.com/512/196/196578.png" alt="Visa">
                        <img src="https://cdn-icons-png.flaticon.com/512/196/196561.png" alt="Mastercard">
                        <img src="https://cdn-icons-png.flaticon.com/512/196/196566.png" alt="American Express">
                        <img src="https://cdn-icons-png.flaticon.com/512/825/825454.png" alt="PayPal">
                    </div>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2023 NexusShop. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Theme preference and accessible theme toggle
        const themeToggle = document.getElementById('themeToggle');
        const themeIcon = themeToggle.querySelector('i');
        const savedTheme = localStorage.getItem('nexusshop-theme');
        // Dark mode is the default on first visit; a saved light preference is respected.
        if (savedTheme !== 'light') document.body.classList.add('dark-theme');

        function syncThemeToggle() {
            const isDark = document.body.classList.contains('dark-theme');
            themeToggle.setAttribute('aria-pressed', String(isDark));
            themeToggle.setAttribute('aria-label', isDark ? 'Switch to light theme' : 'Switch to dark theme');
            themeToggle.title = isDark ? 'Switch to light theme' : 'Switch to dark theme';
            themeIcon.className = isDark ? 'fas fa-sun' : 'fas fa-moon';
        }
        syncThemeToggle();
        themeToggle.addEventListener('click', () => {
            const isDark = document.body.classList.toggle('dark-theme');
            localStorage.setItem('nexusshop-theme', isDark ? 'dark' : 'light');
            syncThemeToggle();
        });

        // Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const mainNav = document.getElementById('mainNav');
        
        mobileMenuBtn.addEventListener('click', () => {
            mainNav.classList.toggle('active');
        });
        
        // Dropdown Toggle for Mobile
        const dropdowns = document.querySelectorAll('.dropdown');
        
        dropdowns.forEach(dropdown => {
            dropdown.addEventListener('click', () => {
                if (window.innerWidth <= 768) {
                    dropdown.classList.toggle('active');
                }
            });
        });
        
        // Countdown Timer
        function updateCountdown() {
            const now = new Date();
            const endOfDay = new Date();
            endOfDay.setHours(23, 59, 59, 999);
            
            const diff = endOfDay - now;
            
            const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
            const seconds = Math.floor((diff % (1000 * 60)) / 1000);
            
            document.getElementById('hours').textContent = String(Math.floor(hours)).padStart(2, '0');
            document.getElementById('minutes').textContent = String(minutes).padStart(2, '0');
            document.getElementById('seconds').textContent = String(seconds).padStart(2, '0');
        }
        
        setInterval(updateCountdown, 1000);
        updateCountdown();
        
        // Add to Cart Animation
        const addToCartButtons = document.querySelectorAll('.add-to-cart');
        const cartCount = document.querySelector('.cart-count');
        
        addToCartButtons.forEach(button => {
            button.addEventListener('click', () => {
                // Animation effect
                button.textContent = 'Added!';
                button.style.backgroundColor = 'var(--success)';
                
                // Update cart count
                const currentCount = parseInt(cartCount.textContent);
                cartCount.textContent = currentCount + 1;
                
                // Reset button after animation
                setTimeout(() => {
                    button.textContent = 'Add to Cart';
                    button.style.backgroundColor = 'var(--primary)';
                }, 1000);
            });
        });
        
        // Testimonial Slider
        const testimonialSlider = document.querySelector('.testimonial-slider');
        let isDown = false;
        let startX;
        let scrollLeft;
        
        testimonialSlider.addEventListener('mousedown', (e) => {
            isDown = true;
            startX = e.pageX - testimonialSlider.offsetLeft;
            scrollLeft = testimonialSlider.scrollLeft;
        });
        
        testimonialSlider.addEventListener('mouseleave', () => {
            isDown = false;
        });
        
        testimonialSlider.addEventListener('mouseup', () => {
            isDown = false;
        });
        
        testimonialSlider.addEventListener('mousemove', (e) => {
            if(!isDown) return;
            e.preventDefault();
            const x = e.pageX - testimonialSlider.offsetLeft;
            const walk = (x - startX) * 2;
            testimonialSlider.scrollLeft = scrollLeft - walk;
        });
    </script>
</body>
</html>
