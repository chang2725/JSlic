<%@ Page Title="Pension" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"  CodeBehind="Endowment.aspx.cs" Inherits="JSlic.Endowment" %>


<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .services-area {
            padding: 50px 0;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: white;
        }

        img {
            width: 100px;
        }

        .product-item img {
            width: 100px;
            height: auto;
        }

        .product-item {
            padding: 20px;
            margin-bottom: 30px;
            border: 1px solid #ddd;
            border-radius: 10px;
            background: #fff;
            color: black;
            background: rgba( 255, 255, 255, 0.25 );
            box-shadow: 0 8px 32px 0 rgba( 31, 38, 135, 0.37 );
            backdrop-filter: blur( 4px );
            -webkit-backdrop-filter: blur( 4px );
            border-radius: 10px;
            border: 1px solid rgba( 255, 255, 255, 0.18 );
            min-height: 400px;
        }

            .product-item h4 a {
                text-decoration: none;
                color: #333;
            }

        .socialShare a {
            margin-right: 10px;
        }

        ul {
            padding: 10px;
            list-style-type: circle;
            list-style-position: inside;
            margin-bottom: 10px;
        }
    </style>
    <section class="services-area bg-white">
        <div class="container">
            <div class="row text-center mb-4">
                <h2 class="title"><span class="title-head">Endowment</span></h2>
            </div>
            <div class="row">
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/9/9.png" alt=""></a>
                        <h4><a href="#">New Endowment Assurance (714)
                        </a></h4>
                        <ul class="text-start">
                            <li>Encourage Long Term Savings
                            </li>
                            <li>Guaranteed Addition at the rate of Rs. 50
                            </li>
                            <li>Choice of Premium Payment Term
                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/10/10.png" alt=""></a>
                        <h4><a href="#">New Jeevan Anand (715)
                        </a></h4>
                        <ul class="text-start">
                            <li>Riskcover continues even after Maturity
                            </li>
                            <li>Financial Protection against Death throughout your Life Time
                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/11/11.png" alt=""></a>
                        <h4><a href="#">New Single Endowment Assurance (717)</a></h4>
                        <ul class="text-start">
                            <li>Works like Long Term Fixed Deposit
                            </li>
                            <li>Single Premium Payment
                            </li>
                            <li>Best Instrument to give as Gift
                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/16/16.png" alt=""></a>
                        <h4><a href="#">Jeevan Lakshya (733)
                        </a></h4>
                        <ul class="text-start">
                            <li>Annual Income Benefit in case of unfortunate demise of life assured
                            </li>
                            <li>Limited Premium Payment Term
                            </li>

                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/17/17.png" alt=""></a>
                        <h4><a href="#">Jeevan Tarun (736)</a></h4>
                        <ul class="text-start">
                            <li>Ideal plan for creating retirement corpus/children education corpus
                            </li>
                            <li>Option to select Policy Term
                            </li>
                            <li>Limited Premium Paying Term
                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/92/92.png" alt=""></a>
                        <h4><a href="#">Bima Jyoti (760)</a></h4>
                        <ul class="text-start">
                            <li>This is an Insurance cum Guaranteed benefit Investment plan.
                            </li>
                            <li>Guaranteed Additions @ Rs. 50 per 1,000 Sum Assured is added every year.
                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#">
                            <img class="img-fluid" src="https://deepaksinghr.com/assets/product/105/105.png" alt=""></a>
                        <h4><a href="#">Jeevan Azad (768)
                        </a></h4>
                        <ul class="text-start">
                            <li>Guaranteed Maturity
                            </li>
                            <li>No Medical is required upto 3 Lakhs Sum Assured
                            </li>
                            <li>Limited Premium Paying Term is available

                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>
