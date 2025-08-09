<%@ Page Title="Pension" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"  CodeBehind="Moneyback.aspx.cs" Inherits="JSlic.Moneyback"%>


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
                <h2 class="title"><span class="title-head">Moneyback</span></h2>
            </div>
            <div class="row">
                <div class="col-md-6 col-lg-4">
             <div class="product-item text-center">
                 <a href="#">
                     <img class="img-fluid" src="https://deepaksinghr.com/assets/product/20/20.png" alt=""></a>
                 <h4><a href="#">New Money Back 20 Years (720)</a></h4>
                 <ul class="text-start">
                     <li>
Limited Premium Paying Term
                     </li>
                     <li>
Moneyback on 5th, 10th and 15th Policy Year
                     </li> 
                 </ul>
                 <a href="#" class="btn btn-primary">Read More</a>
             </div>
         </div>
                <div class="col-md-6 col-lg-4">
             <div class="product-item text-center">
                 <a href="#">
                     <img class="img-fluid" src="https://deepaksinghr.com/assets/product/21/21.png" alt=""></a>
                 <h4><a href="#">New Money Back 25 Years (721)</a></h4>
                 <ul class="text-start">
                     <li>
Limited Premium Paying Term
                     </li>
                     <li>
Moneyback on 5th, 10th, 15th and 20th Policy Year
                     </li> 
                 </ul>
                 <a href="#" class="btn btn-primary">Read More</a>
             </div>
         </div>
                <div class="col-md-6 col-lg-4">
             <div class="product-item text-center">
                 <a href="#">
                     <img class="img-fluid" src="https://deepaksinghr.com/assets/product/36/36.png" alt=""></a>
                 <h4><a href="#">Bima Shree (748)</a></h4>
                 <ul class="text-start">
                     <li>
Bonus in terms of Guaranteed Additions
                     </li>
                     <li>
Specially Designed for Targeted High Net worth Individuals
                     </li>
                     <li>
Premium Waiver Benefit Rider available
                     </li>
                 </ul>
                 <a href="#" class="btn btn-primary">Read More</a>
             </div>
         </div>
                <div class="col-md-6 col-lg-4">
             <div class="product-item text-center">
                 <a href="#">
                     <img class="img-fluid" src="https://deepaksinghr.com/assets/product/100/100.jpg" alt=""></a>
                 <h4><a href="#">Bima Ratna (764)</a></h4>
                 <ul class="text-start">
                     <li>
Periodic payments to meet your Financial Needs
                     </li>
                     <li>
Limited Premium Payment option is available
                     </li>
                     <li>
Guaranteed Additions will be added every year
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
