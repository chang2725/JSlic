<%@ Page Title="Testimonial" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Testimonial.aspx.cs" Inherits="JSlic.Testimonial"  %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
   <style>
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
     .carousel-control-prev-icon{
background-color: black;
    }
     .carousel-control-next-icon{
background-color: black;
    }
     .bg-gradient-custom {
    background: linear-gradient(90deg, #0a53be 0%, #0d76c1 100%);
    color: #fff;
}
     .underline {
  width: 80px;
  height: 4px;
  background-color: #fff;
  margin-top: 10px;
}
   </style>
    <div class="bg-gradient-custom">
    <h2 class="title text-center" style="padding-top:100px">Testimonials</h2>
    <div class="underline mx-auto"></div>
    <div class="container">
        <!-- Carousel Wrapper -->
        <div id="testimonialCarousel" class="carousel slide" data-bs-ride="carousel">

            <!-- Carousel Inner -->
            <div class="carousel-inner">

                <!-- Slide 1 -->
                <div class="carousel-item active">
                    <div class="testimonial-card text-center">
                        <img
                            src="https://storage.googleapis.com/hng-offline-marketing.appspot.com/Profile/71001/EMP7100120240823120658327.jpg"
                            alt="Denis Ritchie"
                            class="testimonial-image" />
                        <h5 class="mb-1">Denis Ritchie</h5>
                        <p class="text-muted mb-2">Senior Developer</p>
                        <p>
                            "Lorem ipsum dolor sit amet, consectetur adipisicing elit.
            Dolorum, repudiandae!"
                        </p>
                    </div>
                </div>

                <!-- Slide 2 -->
                <div class="carousel-item">
                    <div class="testimonial-card text-center">
                        <img
                            src="https://storage.googleapis.com/hng-offline-marketing.appspot.com/Profile/71001/EMP7100120240823120658327.jpg"
                            alt="Lisa Sthalekar"
                            class="testimonial-image" />
                        <h5 class="mb-1">Lisa Sthalekar</h5>
                        <p class="text-muted mb-2">Product Manager</p>
                        <p>
                            "Accusamus expedita dicta doloremque! Sapiente quaerat optio
            aliquam officia."
                        </p>
                    </div>
                </div>

                <!-- Slide 3 -->
                <div class="carousel-item">
                    <div class="testimonial-card text-center">
                        <img
                            src="https://storage.googleapis.com/hng-offline-marketing.appspot.com/Profile/71001/EMP7100120240823120658327.jpg"
                            alt="Elizabeth Ritchie"
                            class="testimonial-image" />
                        <h5 class="mb-1">Elizabeth Ritchie</h5>
                        <p class="text-muted mb-2">UI/UX Designer</p>
                        <p>
                            "Saepe quo natus aut accusantium alias blanditiis veritatis
            magnam repudiandae."
                        </p>
                    </div>
                </div>

            </div>
            <!-- End Carousel Inner -->

            <!-- Carousel Controls -->
            <button
                class="carousel-control-prev"
                type="button"
                data-bs-target="#testimonialCarousel"
                data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button
                class="carousel-control-next"
                type="button"
                data-bs-target="#testimonialCarousel"
                data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
            <!-- End Carousel Controls -->
        </div>
        <!-- End Carousel Wrapper -->
    </div>
</div>
</asp:Content>
