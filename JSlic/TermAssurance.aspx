<%@ Page Title="Pension" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"  CodeBehind="TermAssurance.aspx.cs" Inherits="JSlic.TermAssurance"%>


<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
     <style>
        .services-area {
            padding: 50px 0;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: white;
        }
        img{
            width:100px;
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
            min-height:400px;

        }
        .product-item h4 a {
            text-decoration: none;
            color: #333;
        }
        .socialShare a {
            margin-right: 10px;
        }
        ul{
            padding:10px;

  list-style-type: circle;
  list-style-position: inside;            margin-bottom:10px;
        }
    </style>
     <section class="services-area bg-white">
        <div class="container">
            <div class="row text-center mb-4">
                <h2 class="title"><span class="title-head">Term Assurance</span></h2>
            </div>
            <div class="row">
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#"><img class="img-fluid" src="https://deepaksinghr.com/assets/product/47/47.png" alt=""></a>
                        <h4><a href="#">New Jeevan Amar (955)</a></h4>
                        <ul class="text-start">
                            <li>Protection plan at very nominal cost</li>
                            <li>Option to Pay Premium as Regular, Single or Limited</li>
                            <li>Special Premium Rates for Women</li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#"><img class="img-fluid" src="https://deepaksinghr.com/assets/product/96/96.png" alt=""></a>
                        <h4><a href="#">Saral Jeevan Bima (859)</a></h4>
                        <ul class="text-start">
                            <li>Pure Risk Life Insurance plan.</li>
                            <li>Limited Premium Paying Term is available.</li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#"><img class="img-fluid" src="https://deepaksinghr.com/assets/product/115/115.png" alt=""></a>
                        <h4><a href="#">Yuva Term (875)</a></h4>
                        <ul class="text-start">
                            <li>Specially Designed for Youngsters.</li>
                            <li>Benefit of Attractive High Sum Assured Rebate.</li>
                            <li>Special Lower Premium Rates for Women.</li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>
