<%@ Page Title="News" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="News.aspx.cs" Inherits="JSlic.News" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
               .animate-on-scroll {
    opacity: 0;
    transform: scale(0.9);
transition: opacity 1.5s ease-out, transform 1.5s ease-out;
  }
  .animate-on-scroll.active {
    opacity: 1;
    transform: scale(1);
  }
    </style>
    <div class="container mt-4" style="padding-top:80px">
        <h2 class="mb-4">Latest News</h2>
        <div class="row">
            <asp:Repeater ID="rptNews" runat="server">
                <ItemTemplate>
                    <div class="col-md-4 animate-on-scroll">
                        <div class="card mb-4 shadow-sm">
                            <!-- If an image exists, display it -->
                            <%# Eval("ImageUrl") != null && Eval("ImageUrl").ToString() != "" ? 
                                ("<img src='" + Eval("ImageUrl") + "' class='card-img-top' alt='News Image'>") : "" %>
                            <div class="card-body">
                                <h5 class="card-title">
                                    <a href='<%# Eval("Url") %>' target="_blank" class="text-decoration-none text-dark">
                                        <%# Eval("Headline") %>
                                    </a>
                                </h5>
                                <p class="card-text">
                                    <small class="text-muted">Image courtesy: Economic Times</small>
                                </p>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <!-- Fair Use and Credit Disclaimer -->
        <div class="alert alert-info mt-4" role="alert">
            <small>
                All news headlines and images are sourced from Economic Times and are used under fair use guidelines.
                &copy; Economic Times. For more details, please refer to their website.
            </small>
        </div>
    </div>
    <script>
            document.addEventListener('DOMContentLoaded', () => {
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    // When the element enters the "middle" of the viewport (as defined by rootMargin)
                    if (entry.isIntersecting) {
                        entry.target.classList.add('active');
                    } else {
                        entry.target.classList.remove('active');
                    }
                });
            }, {
                // Shrink the viewport vertically by 50% at the top and bottom,
                // so the element is only considered visible when it’s roughly centered.
                rootMargin: "-20% 0px -20% 0px",
                threshold: 0
            });

            document.querySelectorAll('.animate-on-scroll').forEach(element => {
                observer.observe(element);
            });
        });
    </script>
</asp:Content>
