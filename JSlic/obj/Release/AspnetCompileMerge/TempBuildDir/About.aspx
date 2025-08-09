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
    margin:2rem 0;
} 
.profile-img {
    width: 420px;
    height: 420px;
    object-fit: cover;
    border: 5px solid white;
    margin:16px;
} 
.profile-name {
    font-size: 1.5rem;
    font-weight: bold;
    color: #3a3a3a;
} 
.profile-text {
    color: gray;
    margin: 10px;
    text-align:justify;
    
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
                <h3 class="profile-name">J Sa<i style="color: red;">r</i>avanan</h3>
                <p class="profile-text">Lorem ipsum (/ˌlɔː.rəm ˈɪp.səm/ LOR-əm IP-səm) is a dummy or placeholder text commonly used in graphic design, publishing, and web development to fill empty spaces in a layout that does not yet have content.

    Lorem ipsum is typically a corrupted version of De finibus bonorum et malorum, a 1st-century BC text by the Roman statesman and philosopher Cicero, with words altered, added, and removed to make it nonsensical and improper Latin. The first two words themselves are a truncation of dolorem ipsum ("pain itself").

    Versions of the Lorem ipsum text have been used in typesetting at least since the 1960s, when it was popularized by advertisements for Letraset transfer sheets.[1] Lorem ipsum was introduced to the digital world in the mid-1980s, when Aldus employed it in graphic and word-processing templates for its desktop publishing program PageMaker. Other popular word processors, including Pages and Microsoft Word, have since adopted Lorem ipsum,[2] as have many LaTeX packages,[3][4][5] web content managers such as Joomla! and WordPress, and CSS libraries such as Semantic UI.</p>
                <div class="social-icons">
                    <a href="#"><i class="fa-brands fa-facebook"></i></a>
                    <a href="#"><i class="fa-brands fa-instagram"></i></a>
                    <a href="#"><i class="fa-brands fa-youtube"></i></a>
                    <a href="#"><i class="fa-brands fa-linkedin"></i></a>
                    <a href="#"><i class="fa-brands fa-x-twitter"></i></a>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"></script>
    </section>
</asp:Content>
