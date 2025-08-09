<%@ Page Title="Blogs" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="blogs.aspx.cs" Inherits="JSlic.blogs" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5" style="padding-top:80px">
        <div class="row">
            <!-- Repeater to display blog posts -->
            <asp:Repeater ID="rptBlogs" runat="server">
                <ItemTemplate>
                    <div class="col-md-4 mb-4" data-aos="fade-up">
                        <div class="card h-100 shadow-sm">
                            <img class="card-img-top" src='<%# Eval("ImageUrl") %>' alt="Blog Image">
                            <div class="card-body">
                                <h5 class="card-title"><%# Eval("title") %></h5>
                                <p class="card-text"><%# Eval("Content") %></p>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <!-- AOS CSS for animation -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.1/aos.css" rel="stylesheet" />

    <!-- jQuery, Popper.js, and Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <!-- AOS JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.1/aos.js"></script>
    <script>
        // Initialize AOS with custom options
        AOS.init({
            duration: 1000,
            once: true
        });
    </script>
</asp:Content>
