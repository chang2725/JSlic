    <%@ Page Title="LifeInsurance" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LifeInsurance.aspx.cs" Inherits="JSlic.LifeInsurance" %>

    <asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
        <style>
                     #product-area{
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
      transition: transform 0.3s ease, box-shadow 0.3s ease;
      position: relative;
      overflow: hidden;
    }

    /* Hover effect for interactivity */
    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
    }

    /* Image styling */
    .product-card img {
      height: auto;
      border-radius: 10px;
      margin-bottom: 15px;
    }

    /* Title styling */
    .product-title {
      font-size: 1.2rem;
      font-weight: bold;
      color: #fff;
    }

    /* Optional: customize the button to match the glass theme */
    .product-card .btn {
      background: rgba(0, 123, 255, 0.7);
      border: none;
      transition: background 0.3s ease;
    }

    .product-card .btn:hover {
      background: rgba(0, 123, 255, 1);
    }
        </style>
           <section id="product-area" class="product-area py-5">
            <div class="container mt-5">
                <div class="row text-center mb-4">
                    <div class="col">
                        <h2 class="title">
                            <span class="title-head" data-title="Product">Life Insurance</span>
                        </h2>
                    </div>
                </div>
                <div class="row">
                    <!-- Product Card 1 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/17/17.png" class="img-fluid" alt="Endowment">
                            <h4 class="product-title">Endowment</h4>
                            <p>
                                <a href="/Endowment" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                    <!-- Product Card 2 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/16/16.png" class="img-fluid" alt="Children">
                            <h4 class="product-title">Children</h4>
                            <p>
                                <a href="/Children" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                    <!-- Product Card 3 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/18/18.png" class="img-fluid" alt="Moneyback">
                            <h4 class="product-title">Moneyback</h4>
                            <p>
                                <a href="/Moneyback" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                    <!-- Product Card 4 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/33/33.png" class="img-fluid" alt="ULIP">
                            <h4 class="product-title">ULIP</h4>
                            <p>
                                <a href="/ULIP" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                    <!-- Product Card 5 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/23/23.png" class="img-fluid" alt="Whole Life">
                            <h4 class="product-title">Whole Life</h4>
                            <p>
                                <a href="/WholeLife" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                    <!-- Product Card 6 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/20/20.png" class="img-fluid" alt="Term Assurance">
                            <h4 class="product-title">Term Assurance</h4>
                            <p>
                                <a href="/TermAssurance" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                    <!-- Product Card 7 -->
                    <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                        <div class="product-card">
                            <img src="https://deepaksinghr.com/assets/category/19/19.png" class="img-fluid" alt="Pension">
                            <h4 class="product-title">Pension</h4>
                            <p>
                                <a href="/Pension" class="btn btn-primary">Read More</a>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
    </section>
    </asp:Content>
