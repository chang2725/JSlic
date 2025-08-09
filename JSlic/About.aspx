<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="JSlic.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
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
    </style>
    <section class="container">
        <div class="profile-card row align-items-center flex-column flex-md-row text-center text-md-start">
            <div class="col-12 col-md-4 d-flex justify-content-center">
                <img src="profile_img.jpg" class="profile-img" alt="Profile">
            </div>
            <div class="col-12 col-md-8">
                <h3 class="profile-name">Rathi <i style="color: red;">Saravanan</i></h3>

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

                    <%--<a href="#"><i class="fa-brands fa-linkedin"></i></a>
                    <a href="#"><i class="fa-brands fa-x-twitter"></i></a>--%>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"></script>
    </section>
</asp:Content>
