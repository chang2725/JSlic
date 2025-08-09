<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="JSlic._Default" MaintainScrollPositionOnPostback="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
    <style>
        .animate-on-scroll {
            opacity: 0;
            transform: scale(0.9);
            transition: opacity 1.5s ease-out, transform 1.5s ease-out;
        }

            .animate-on-scroll.active {
                opacity: 1;
                transform: scale(1);
            }

        .img {
            height: 80vh;
            width: 100%;
            object-fit: cover;
            border-radius: 10px;
        }

        input {
            width: 100% !important;
            border-radius: 20px !important;
            max-width: none !important;
        }

        select {
            width: 100% !important;
            border-radius: 20px !important;
            max-width: none !important;
        }

        textarea {
            width: 100% !important;
            border-radius: 20px !important;
            max-width: none !important;
        }

        body {
            margin: 0;
            font-family: sans-serif;
            background: #f0f0f0;
        }

        header {
            margin-top: 1px;
            height: 80vh;
            background: #90e0ef;
            color: white;
            overflow: hidden;
            clip-path: ellipse(150% 0% at 50% 0%);
            animation: archOpen 2s forwards ease-out;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        @keyframes archOpen {
            from {
                clip-path: ellipse(150% 0% at 50% 0%);
            }

            to {
                clip-path: ellipse(150% 100% at 50% 0%);
            }
        }

        .header-content {
            display: flex;
            flex-direction: row;
            align-items: center;
            justify-content: space-between;
            width: 100%;
            max-width: 1200px;
        }

        .header-text {
            flex: 1;
            font-size: 1.5rem;
        }

        .header-image {
            flex: 1;
            text-align: right;
        }

            .header-image img {
                max-width: 100%;
                height: auto;
            }

        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
            }

            .header-image {
                margin-top: 20px;
            }

            .img {
                height: 100%;
                width: 100%;
                object-fit: cover;
                border-radius: 10px;
            }
        }

        .profile-card {
            margin: auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            padding: 20px;
            margin: 2rem 0;
        }

        .profile-img {
            width: 420px;
            height: 420px;
            object-fit: cover;
            border: 5px solid white;
            margin: 16px;
        }

        .profile-name {
            font-size: 1.5rem;
            font-weight: bold;
            color: #3a3a3a;
        }

        .profile-text {
            color: gray;
            margin: 10px;
            text-align: justify;
        }

        .social-icons a {
            margin: 0 5px;
            display: inline-block;
            color: white;
            width: 40px;
            height: 40px;
            line-height: 40px;
            border-radius: 50%;
            text-align: center;
            background-color: #007bff;
        }

            .social-icons a:nth-child(2) {
                background-color: #dc3545;
            }

            .social-icons a:nth-child(3) {
                background-color: #f4a62a;
            }

        .bg-gradient-custom {
            background: linear-gradient(90deg, #0a53be 0%, #0d76c1 100%);
            color: #fff;
        }

        .testimonial-card {
            max-width: 500px;
            margin: 20px auto;
            background-color: #fff;
            color: #333;
            border-radius: 8px;
            padding: 2rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
        }

        .testimonial-image {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 50%;
            margin-bottom: 1rem;
        }

        .carousel-control-prev-icon, .carousel-control-next-icon {
            background-color: black;
        }

        #product-area {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
        }

        .product-card {
            background: rgba(255, 255, 255, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 15px;
            padding: 20px;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            text-align: center;
            overflow: hidden;
        }

            .product-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            }

            .product-card img {
                height: auto;
                border-radius: 10px;
                margin-bottom: 15px;
            }

        .product-title {
            font-size: 1.2rem;
            font-weight: bold;
            color: #fff;
        }

        .product-card .btn {
            background: rgba(0, 123, 255, 0.7);
            border: none;
            transition: background 0.3s ease;
        }

            .product-card .btn:hover {
                background: rgba(0, 123, 255, 1);
            }

        section {
            padding: 0;
        }

        #our-strength {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
        }

        .title {
            font-size: 2rem;
            font-weight: bold;
        }

        .underline {
            width: 80px;
            height: 4px;
            background-color: #fff;
            margin-top: 10px;
        }

        .strength-card {
            background: rgba(255, 255, 255, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 15px;
            padding: 20px;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            text-align: center;
        }

            .strength-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            }

            .strength-card i {
                font-size: 40px;
                margin-bottom: 15px;
                color: #ffe100;
            }

            .strength-card h4 {
                font-size: 1.1rem;
                font-weight: normal;
                line-height: 1.5;
            }

        #achievements {
            background-color: #fff;
            padding: 60px 0;
        }

            #achievements h2 {
                font-size: 2.5rem;
                margin-bottom: 30px;
                color: #333;
            }

        .achievement-card {
            background: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 30px 20px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            margin-bottom: 30px;
        }

            .achievement-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            }

        .achievement-icon {
            font-size: 40px;
            color: #2575fc;
            margin-bottom: 15px;
        }

        .counter {
            font-size: 2.5rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .achievement-card p {
            font-size: 1rem;
            color: #666;
            margin: 0;
        }

        .calculator-section {
            background-color: #fff;
            margin: 40px auto;
            padding: 30px 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            max-width: 1000px;
        }

            .calculator-section h3 {
                color: #333;
            }

            .calculator-section p.lead {
                color: #555;
            }

        .input-group {
            margin-bottom: 15px;
            text-align: left;
        }

            .input-group label {
                font-weight: 600;
                color: #333;
            }

            .input-group input,
            .input-group select {
                border: 1px solid #ccc;
                border-radius: 5px;
                padding: 10px;
                width: 100%;
                font-size: 1rem;
            }

        .btn-calc {
            background-color: #14C38E;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            color: #fff;
            font-size: 1rem;
            transition: background 0.3s ease;
        }

            .btn-calc:hover {
                background-color: #0ea378;
            }

        #message {
            font-size: 1.25rem;
            margin-bottom: 20px;
            color: #333;
        }

        canvas {
            max-width: 100%;
        }

        .contact-section {
            padding: 2rem;
            background: #f9f9f9;
            border-radius: 8px;
            margin: 2rem auto;
            max-width: 800px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

            .contact-section h2 {
                margin-bottom: 1rem;
            }

        .contact-form .form-group {
            margin-bottom: 1rem;
        }

        .contact-form label {
            font-weight: bold;
        }

        .contact-form .form-control {
            border-radius: 4px;
        }

        .btn {
            transition: background 0.3s ease;
        }

            .btn:hover {
                background: #0069d9;
            }

        .result-message {
            margin-top: 1rem;
        }

        #whatsapp-widget {
            position: fixed;
            bottom: 20px;
            right: 20px;
            z-index: 9999;
        }

        .whatsapp-icon {
            display: inline-block;
            background: #25D366;
            color: white;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            font-size: 30px;
            text-align: center;
            line-height: 60px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            cursor: pointer;
        }

        .chat-bubble {
            display: none; /* Initially hidden */
            position: absolute;
            bottom: 70px; /* Positioned above the WhatsApp icon */
            right: 0;
            background: #fff;
            color: #333;
            padding: 10px 15px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            animation: fadeIn 0.5s;
        }

        .avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(45deg, #ff6b6b, #f06595);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            color: white;
            animation: popIn 0.5s ease;
        }

        @keyframes popIn {
            from {
                transform: scale(0);
            }

            to {
                transform: scale(1);
            }
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        #whatsapp-widget:hover .chat-bubble {
            display: block !important;
        }

        .video-cover {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .carousel-item {
            height: 500px;
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <div id="carouselExampleIndicators"
        class="carousel slide"
        data-bs-ride="carousel"
        data-bs-pause="false"
        style="padding-top: 80px">
        <ol class="carousel-indicators">
            <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"></li>
            <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"></li>
            <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"></li>
        </ol>

        <div class="carousel-inner text-center">
            <div class="carousel-item active">
                <video class="video-cover"
                    autoplay
                    muted
                    loop
                    playsinline>
                    <source src="img1.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            </div>
            <div class="carousel-item">
                <video class="video-cover"
                    autoplay
                    muted
                    loop
                    playsinline>
                    <source src="img2.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            </div>
            <div class="carousel-item">
                <img class="img" src="slider3.png" alt="Third slide">
            </div>
        </div>

        <a class="carousel-control-prev"
            href="#carouselExampleIndicators"
            role="button"
            data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </a>
        <a class="carousel-control-next"
            href="#carouselExampleIndicators"
            role="button"
            data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </a>
    </div>

    <%-- About Section --%>
    <br />
    <h2 class="text-center">About</h2>
    <section class="container animate-on-scroll">
        <div class="profile-card row align-items-center flex-column flex-md-row text-center text-md-start">
            <div class="col-12 col-md-4 d-flex justify-content-center">
                <img src="profile_img.jpg" class="profile-img" alt="Profile">
            </div>
            <div class="col-12 col-md-8">
                <h3 class="profile-name">Rathi <i style="color: red;">Saravanan</i></h3>
                <p class="profile-text"> 
                </p>
                  <p>
    Hi, I'm <strong>Rathi Saravanan</strong>, your trusted <strong>LIC advisor</strong> dedicated to helping you build a 
    <strong>financially secure and fulfilling life</strong>.
    Whether you're planning for your <strong>child's education</strong>, dreaming of a <strong>wealthy retirement</strong>, or simply want 
    <strong>lifelong peace of mind</strong> for you and your family — I’m here to make it happen.
  </p>
                  <p>
                    With a strong focus on <strong>Wealth Creation</strong>, <strong>Child Education Planning</strong>, 
                    <strong>Retire Rich strategies</strong>, and <strong>Whole Life & Family Security</strong>, I offer 
                    <strong>personalized solutions</strong> that grow with your life goals. 
                    It's not just about insurance — it’s about building a future backed with 
                    <strong>Financial Security</strong> you can look forward to.
                  </p>
                  <p>
                    <strong>Let’s plan today</strong>, <a href="tel:9901997606" style="color: #007BFF; text-decoration: none;">call us now: 9901 997606</a>
                  </p>
                <div class="social-icons">
                    <a href="https://www.facebook.com/srathi.financialadvisor" target="_blank" rel="noopener noreferrer">
                        <i class="fa-brands fa-facebook"></i>
                    </a>

                    <a href="https://www.instagram.com/rathi.saravanan.rshv_we4" target="_blank" rel="noopener noreferrer">
                        <i class="fa-brands fa-instagram"></i>
                    </a>

                    <a href="https://www.youtube.com/@GetFinancialindependence" target="_blank" rel="noopener noreferrer">
                        <i class="fa-brands fa-youtube"></i>
                    </a>

                </div>
            </div>
        </div>
    </section>

    <%-- Product Area Section --%>
    <section id="product-area" class="product-area py-5 animate-on-scroll">
        <div class="container">
            <div class="row text-center mb-4">
                <div class="col">
                    <h2 class="title">
                        <span class="title-head" data-title="Product">Life Insurance</span>
                    </h2>
                    <div class="underline mx-auto"></div>
                </div>
            </div>
            <div class="row">
                <!-- Product Card 1 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Endowment_Plans.png" class="img-fluid" alt="Endowment">
                        <h4 class="product-title">Endowment</h4>
                        <p>
                            <a href="/Endowment" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
                <!-- Product Card 2 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Children_Plans.png" class="img-fluid" alt="Children">
                        <h4 class="product-title">Children</h4>
                        <p>
                            <a href="/Children" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
                <!-- Product Card 3 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Money_Back.png" class="img-fluid" alt="Moneyback">
                        <h4 class="product-title">Moneyback</h4>
                        <p>
                            <a href="/Moneyback" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
                <!-- Product Card 4 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Ulip.png" class="img-fluid" alt="ULIP">
                        <h4 class="product-title">ULIP</h4>
                        <p>
                            <a href="/ULIP" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
                <!-- Product Card 5 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Wholelife_Plans.png" class="img-fluid" alt="Whole Life">
                        <h4 class="product-title">Whole Life</h4>
                        <p>
                            <a href="/WholeLife" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
                <!-- Product Card 6 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Term_Assurance.png" class="img-fluid" alt="Term Assurance">
                        <h4 class="product-title">Term Assurance</h4>
                        <p>
                            <a href="/TermAssurance" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
                <!-- Product Card 7 -->
                <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                    <div class="product-card">
                        <img src="/assets/Pension.png" class="img-fluid" alt="Pension">
                        <h4 class="product-title">Pension</h4>
                        <p>
                            <a href="/Pension" class="btn btn-primary">Read More</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <%-- Achievements Section --%>
    <section id="achievements">
        <div class="container text-center animate-on-scroll">
            <h2>Our Achievements</h2>
            <div class="row justify-content-center">
                <!-- Achievement Card 1 -->
                <div class="col-12 col-md-3">
                    <div class="achievement-card">
                        <i class="fas fa-users achievement-icon"></i>
                        <h3 class="counter" data-target="30">0</h3>
                        <p>Happy Customers</p>
                    </div>
                </div>
                <!-- Achievement Card 2 -->
                <div class="col-12 col-md-3">
                    <div class="achievement-card">
                        <i class="fas fa-file-alt achievement-icon"></i>
                        <h3 class="counter" data-target="60">0</h3>
                        <p>LIC Policies Secured</p>
                    </div>
                </div>
                <!-- Achievement Card 3 -->
                <div class="col-12 col-md-3">
                    <div class="achievement-card">
                        <i class="fas fa-map-marker-alt achievement-icon"></i>
                        <h3 class="counter" data-target="4">0</h3>
                        <p>Regions in Bangalore</p>
                    </div>
                </div>
                <!-- Achievement Card 4 -->
                <div class="col-12 col-md-3">
                    <div class="achievement-card">
                        <i class="fas fa-award achievement-icon"></i>
                        <h3 class="counter" data-target="10">0</h3>
                        <p>Years as Trusted LIC Agent</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <%--    Testimonials Section 
    <div class="bg-gradient-custom animate-on-scroll">
        <h2 class="title text-center">Testimonials</h2>
        <div class="underline mx-auto"></div>
        <div class="container">
            <!-- Carousel Wrapper -->
            <div id="testimonialCarousel" class="carousel slide" data-bs-ride="carousel">
                <!-- Carousel Inner -->
                <div class="carousel-inner">
                    <!-- Slide 1 -->
                    <div class="carousel-item active">
                        <div class="testimonial-card text-center">
                            <img src="https://storage.googleapis.com/hng-offline-marketing.appspot.com/Profile/71001/EMP7100120240823120658327.jpg" alt="Denis Ritchie" class="testimonial-image" />
                            <h5 class="mb-1">Denis Ritchie</h5>
                            <p class="text-muted mb-2">Senior Developer</p>
                            <p>"Lorem ipsum dolor sit amet, consectetur adipisicing elit. Dolorum, repudiandae!"</p>
                        </div>
                    </div>
                    <!-- Slide 2 -->
                    <div class="carousel-item">
                        <div class="testimonial-card text-center">
                            <img src="https://storage.googleapis.com/hng-offline-marketing.appspot.com/Profile/71001/EMP7100120240823120658327.jpg" alt="Lisa Sthalekar" class="testimonial-image" />
                            <h5 class="mb-1">Lisa Sthalekar</h5>
                            <p class="text-muted mb-2">Product Manager</p>
                            <p>"Accusamus expedita dicta doloremque! Sapiente quaerat optio aliquam officia."</p>
                        </div>
                    </div>
                    <!-- Slide 3 -->
                    <div class="carousel-item">
                        <div class="testimonial-card text-center">
                            <img src="https://storage.googleapis.com/hng-offline-marketing.appspot.com/Profile/71001/EMP7100120240823120658327.jpg" alt="Elizabeth Ritchie" class="testimonial-image" />
                            <h5 class="mb-1">Elizabeth Ritchie</h5>
                            <p class="text-muted mb-2">UI/UX Designer</p>
                            <p>"Saepe quo natus aut accusantium alias blanditiis veritatis magnam repudiandae."</p>
                        </div>
                    </div>
                </div>
                <!-- Carousel Controls -->
                <button class="carousel-control-prev" type="button" data-bs-target="#testimonialCarousel" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#testimonialCarousel" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        </div>
    </div>

   
    <div style="margin:50px"  class="animate-on-scroll">
            <asp:Panel ID="pnlCompoundCalculator" runat="server">
    <h3 class="text-center">LIC Policy Compound Calculator</h3>
    <p class="lead text-center">
        Calculate your potential future value similar to how LIC policies build value over time.
    </p>
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ValidationGroup="CalculatorGroup" />
    <div class="row">
        <!-- Input Form Column -->
        <div class="col-md-6">
            <asp:Panel ID="pnlInputs" runat="server">
                <div class="input-group">
                    <label for="txtInitialAmount">Initial Amount</label>
                    <asp:TextBox ID="txtInitialAmount" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvInitialAmount" runat="server" 
                        ControlToValidate="txtInitialAmount" 
                        ErrorMessage="Initial Amount is required" 
                        ForeColor="Red" 
                        ValidationGroup="CalculatorGroup" />
                </div>
                <div class="input-group">
                    <label for="txtYears">Investment Years</label>
                    <asp:TextBox ID="txtYears" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvYears" runat="server" 
                        ControlToValidate="txtYears" 
                        ErrorMessage="Investment Years is required" 
                        ForeColor="Red" 
                        ValidationGroup="CalculatorGroup" />
                </div>
                <div class="input-group">
                    <label for="txtRate">Estimated Rate (%)</label>
                    <asp:TextBox ID="txtRate" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvRate" runat="server" 
                        ControlToValidate="txtRate" 
                        ErrorMessage="Rate is required" 
                        ForeColor="Red" 
                        ValidationGroup="CalculatorGroup" />
                </div>
                <div class="input-group">
                    <label for="ddlCompound">Compound Interval</label>
                    <asp:DropDownList ID="ddlCompound" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1" Text="Annual" />
                        <asp:ListItem Value="4" Text="Quarterly" />
                        <asp:ListItem Value="2" Text="Semiannually" />
                        <asp:ListItem Value="12" Text="Monthly" />
                    </asp:DropDownList>
                </div>
                <div class="input-group text-center">
                    <asp:Button ID="btnCalculate" runat="server" Text="Calculate" 
                        OnClick="btnCalculate_Click" 
                        CssClass="btn-calc" 
                        ValidationGroup="CalculatorGroup" />
                </div>
            </asp:Panel>
        </div>
        <!-- Result Column -->
        <div class="col-md-6">
            <asp:Panel ID="pnlResult" runat="server">
                <div class="results text-center">
                    <asp:Label ID="lblMessage" runat="server" Text="" CssClass="result-message"></asp:Label>
                    <canvas id="data-set"></canvas>
                    <!-- Literal for dynamic Chart.js script -->
                    <asp:Literal ID="litChartScript" runat="server" />
                </div>
            </asp:Panel>
        </div>
    </div>
    <hr />
    <asp:Panel ID="pnlExplanation" runat="server">
        <h4>How LIC Policy Works as a Compound Calculator</h4>
        <p>
            Many LIC policies accumulate value over time through a combination of premium payments and bonus accrual, 
            much like compound interest. As the policy matures, the surrender value or maturity benefit increases 
            when interest (or bonuses) are reinvested. This calculator provides an estimate of how an initial premium 
            can grow over time using compound interest, mirroring the value-building mechanism found in many LIC policies.
        </p>
    </asp:Panel>
</asp:Panel>

    </div>--%>

    <%-- Our Strength Section --%>
    <section id="our-strength" class="py-5 animate-on-scroll">
        <div class="container text-center">
            <h2 class="title">Our Strength</h2>
            <div class="underline mx-auto"></div>
            <div class="row mt-4">
                <!-- Strength Card 1 -->
                <div class="col-12 col-lg-4 mb-4">
                    <div class="strength-card">
                        <i class="fas fa-lightbulb"></i>
                        <h4>"Knowledge is power, but enthusiasm pulls the switch."</h4>
                    </div>
                </div>
                <!-- Strength Card 2 -->
                <div class="col-12 col-lg-4 mb-4">
                    <div class="strength-card">
                        <i class="fas fa-clock"></i>
                        <h4>"Time isn’t the main thing. It’s the only thing."</h4>
                    </div>
                </div>
                <!-- Strength Card 3 -->
                <div class="col-12 col-lg-4 mb-4">
                    <div class="strength-card">
                        <i class="fas fa-check-circle"></i>
                        <h4>"Excellence is not an act but a habit every need."</h4>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <%--contact--%>
    <div class="contact-section container animate-on-scroll">
        <asp:UpdatePanel ID="upContactForm" runat="server">
            <ContentTemplate>
                <h2 class="text-center">Contact Us</h2>
                <p class="lead text-center">We'd love to hear from you! Fill out the form below and we'll get back to you.</p>
                <div class="contact-form">

                    <!-- Name -->
                    <div class="form-group">
                        <label for="txtName">Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Your Name" />
                        <asp:RequiredFieldValidator ID="rfvName" runat="server"
                            ControlToValidate="txtName"
                            ErrorMessage="Name is required"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <!-- Email -->
                    <div class="form-group">
                        <label for="txtEmail">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Your Email" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Invalid Email"
                            ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <!-- Phone -->
                    <div class="form-group">
                        <label for="txtPhone">Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Your Phone Number" />
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ErrorMessage="Phone is required"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                        <asp:RegularExpressionValidator ID="revPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ErrorMessage="Invalid phone"
                            ValidationExpression="^\d{10}$"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <!-- Subject (Dropdown for LIC Agent topics) -->
                    <div class="form-group">
                        <label for="ddlSubject">Subject</label>
                        <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control">
                            <asp:ListItem Text="-- Select Topic --" Value="" />
                            <asp:ListItem Text="New Policy Inquiry" Value="New Policy Inquiry" />
                            <asp:ListItem Text="Premium Payment" Value="Premium Payment" />
                            <asp:ListItem Text="Claim Status" Value="Claim Status" />
                            <asp:ListItem Text="Agent Support" Value="Agent Support" />
                            <asp:ListItem Text="Other" Value="Other" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                            ControlToValidate="ddlSubject"
                            InitialValue=""
                            ErrorMessage="Please select a subject"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <!-- Preferred Time Slot -->
                    <div class="form-group">
                        <label for="ddlTimeSlot">Preferred Call Time</label>
                        <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-control">
                            <asp:ListItem Text="-- Select Time --" Value="" />
                            <asp:ListItem Text="09:00 AM - 11:00 AM" Value="09:00 AM - 11:00 AM" />
                            <asp:ListItem Text="11:00 AM - 01:00 PM" Value="11:00 AM - 01:00 PM" />
                            <asp:ListItem Text="02:00 PM - 04:00 PM" Value="02:00 PM - 04:00 PM" />
                            <asp:ListItem Text="04:00 PM - 06:00 PM" Value="04:00 PM - 06:00 PM" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvTimeSlot" runat="server"
                            ControlToValidate="ddlTimeSlot"
                            InitialValue=""
                            ErrorMessage="Please pick a time slot"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <!-- Message -->
                    <div class="form-group">
                        <label for="txtMessage">Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"
                            CssClass="form-control" placeholder="Your Message" />
                        <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                            ControlToValidate="txtMessage"
                            ErrorMessage="Message is required"
                            ForeColor="Red"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <!-- Submit -->
                    <div class="form-group text-center">
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message"
                            OnClick="btnSubmit_Click"
                            CssClass="btn btn-primary"
                            ValidationGroup="ContactGroup" />
                    </div>

                    <asp:Panel ID="Panel1" runat="server" Visible="false">
                        <div class="alert alert-success text-center result-message" role="alert">
                            <asp:Label ID="lblResult" runat="server" Text="" />
                        </div>
                    </asp:Panel>

                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>


    <!-- WhatsApp Chatbot Widget -->
    <div id="whatsapp-widget">
        <div class="chat-bubble" id="chat-bubble">
            <img id="default-gif" src="heyHi.gif" alt="Chat Animation" />
            <div class="avatar">
                <span>Hey hi</span>
            </div>
        </div>
        <a href="https://wa.me/919901997606" target="_blank" class="whatsapp-icon">
            <i class="fab fa-whatsapp"></i>
        </a>
    </div>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true"></asp:GridView>



    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script>
        function animateResult() {
            $('#resultMessage').hide().fadeIn('slow');
        }
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(animateResult);
    </script>
    <!-- JavaScript: Wrapped in DOMContentLoaded to ensure elements are loaded -->
    <script>
        document.addEventListener("DOMContentLoaded", initPage);

        function initPage() {
            initAnimatedCounters();
        }

        function initAnimatedCounters() {
            const counters = document.querySelectorAll('.counter');
            if (!counters || counters.length === 0) return;
            const speed = 100; // Adjust this for overall speed

            // Intersection Observer callback
            const observer = new IntersectionObserver(entries => {
                entries.forEach(entry => {
                    const counter = entry.target;
                    if (entry.isIntersecting) {
                        // Only trigger if the counter is at its initial state
                        if (counter.innerText === "0") {
                            updateCount(counter);
                        }
                    } else {
                        // Reset the counter when it's out of view
                        counter.innerText = "0";
                    }
                });
            }, {
                threshold: 0.5  // Trigger when 50% of the element is visible
            });

            counters.forEach(counter => {
                observer.observe(counter);
            });

            function updateCount(counter) {
                const target = +counter.getAttribute('data-target');
                let count = +counter.innerText;
                const increment = Math.ceil(target / speed);
                if (count < target) {
                    counter.innerText = count + increment;
                    setTimeout(() => updateCount(counter), 50);
                } else {
                    counter.innerText = target + "+";
                }
            }
        }
    </script>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Show the chat bubble every 15 seconds
            setInterval(function () {
                var chatBubble = document.getElementById("chat-bubble");
                chatBubble.style.display = "block";
                // Hide the chat bubble after 5 seconds
                setTimeout(function () {
                    chatBubble.style.display = "none";
                }, 5000);
            }, 15000); // 15-second interval between displays
        });
    </script>
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    // When the element enters the "middle" of the viewport (as defined by rootMargin)
                    if (entry.isIntersecting) {
                        entry.target.classList.add('active');
                    } else {
                        entry.target.classList.remove('active');
                    }
                });
            }, {
                // Shrink the viewport vertically by 50% at the top and bottom,
                // so the element is only considered visible when it’s roughly centered.
                rootMargin: "-20% 0px -20% 0px",
                threshold: 0
            });

            document.querySelectorAll('.animate-on-scroll').forEach(element => {
                observer.observe(element);
            });
        });
    </script>
</asp:Content>
