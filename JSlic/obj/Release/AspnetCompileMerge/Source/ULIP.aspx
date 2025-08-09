<%@ Page Title="Pension" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ULIP.aspx.cs" Inherits="JSlic.ULIP"%>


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
                <h2 class="title"><span class="title-head">ULIP</span></h2>
            </div>
            <div class="row">
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#"><img class="img-fluid" src="https://deepaksinghr.com/assets/product/26/26.png" alt=""></a>
                        <h4><a href="#">New Endowment Plus (735)</a></h4>
                        <ul class="text-start">
                            <li>Lowest Fund Management Charges</li>
                            <li>4% interest guaranteed in Discontinued Plan</li>
                            <li>Different Investment options</li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#"><img class="img-fluid" src="https://deepaksinghr.com/assets/product/89/89.png" alt=""></a>
                        <h4><a href="#">Nivesh Plus (749)</a></h4>
                        <ul class="text-start">
                            <li>Single Payment Unit Linked plan.</li>
                            <li>Combination of Investment and Insurance.</li>
                            <li>Guaranteed Addition in Fund Value every after 5 Years</li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="product-item text-center">
                        <a href="#"><img class="img-fluid" src="https://deepaksinghr.com/assets/product/90/90.png" alt=""></a>
                        <h4><a href="#">SIIP (752)</a></h4>
                        <ul class="text-start">
                            <li>
                                Guaranteed Addition in Fund Value after every 5 Years

                            </li>
                            <li>
                                Different Investment options.

                            </li>
                            <li>
                                Four switches between the funds are free for every policy year
                            </li>
                        </ul>
                        <a href="#" class="btn btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
             <div class="product-item text-center">
                 <a href="#">
                     <img class="img-fluid" src="https://deepaksinghr.com/assets/product/104/104.png" alt=""></a>
                 <h4><a href="#">New Pension Plus (867)</a></h4>
                 <ul class="text-start">
                     <li>Flexible Premium Payment
                     </li>
                     <li>Unit Linked Pension Plan
                     </li>
                     <li>Guaranteed Additions
                     </li>
                 </ul>
                 <a href="#" class="btn btn-primary">Read More</a>
             </div>
         </div>
                <div class="col-md-6 col-lg-4">
             <div class="product-item text-center">
                 <a href="#">
                     <img class="img-fluid" src="https://deepaksinghr.com/assets/product/113/113.png" alt=""></a>
                 <h4><a href="#">Index Plus (873)</a></h4>
                 <ul class="text-start">
                     <li>100% Investment in Equity
                     </li>
                     <li>Attractive Guaranteed Additions
                     </li>
                     <li>Tax free returns upto 2.50 Lacs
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
