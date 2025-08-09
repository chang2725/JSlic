<%@ Page Title="Pension" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"   CodeBehind="Children.aspx.cs" Inherits="JSlic.Children"  %>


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
                <h2 class="title"><span class="title-head">Children</span></h2>
            </div>
            <div class="row">

             <div class="col-md-6 col-lg-4">
                 <div class="product-item text-center">
                     <a href="#">
                         <img class="img-fluid" src="https://deepaksinghr.com/assets/product/12/12.png" alt=""></a>
                     <h4><a href="#">New Children’s Money Back (732)</a></h4>
                     <ul class="text-start">
                         <li>Ideal Plan for securing children’s education milestone
                         </li>
                         <li>Designed to meet future needs of your children
                         </li>
                         <li>Final Support for child in case of sudden demise of proposer
                         </li>
                     </ul>
                     <a href="#" class="btn btn-primary">Read More</a>
                 </div>
             </div>
             <div class="col-md-6 col-lg-4">
                 <div class="product-item text-center">
                     <a href="#">
                         <img class="img-fluid" src="https://deepaksinghr.com/assets/product/13/13.png" alt=""></a>
                     <h4><a href="#">Jeevan Tarun (734)</a></h4>
                     <ul class="text-start">
                         <li>Designed to meet growing children education needs in presence or absence of breadwinner
                         </li>
                         <li>Guaranteed returns to child between age 20 to age 24
                         </li>
                         <li>Premium Waiver Benefit in case of sudden demise of proposer

                         </li>
                     </ul>
                     <a href="#" class="btn btn-primary">Read More</a>
                 </div>
             </div>
             <div class="col-md-6 col-lg-4">
                 <div class="product-item text-center">
                     <a href="#">
                         <img class="img-fluid" src="https://deepaksinghr.com/assets/product/114/114.png" alt=""></a>
                     <h4><a href="#">Amritbaal (774)</a></h4>
                     <ul class="text-start">
                         <li>Guaranteed Additions of Rs. 80 per Rs. 1000 of Basic Sum Assured
                         </li>
                         <li>Minimum Entry Age just 30 Days after birth
                         </li>
                         <li>Limited Premium Paying Term 5/6/7 Years and Single Premium
                         </li>
                         <li>Premium Waiver Benefit Rider is Available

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
