using System;
using System.Collections.Generic;

namespace JSlic
{
    public partial class blogs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBlogs();
            }
        }

        private void BindBlogs()
        {
            // Create a hard-coded list of blog posts
            List<BlogPost> blogs = new List<BlogPost>
            {
                new BlogPost {
                    Id = 1,
                    Title = "LIC Introduces New Policy for 2025",
                    Content = "LIC has announced a groundbreaking new policy for 2025 that promises enhanced benefits and streamlined procedures for its customers.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 2,
                    Title = "Economic Times: Market Insights Today",
                    Content = "Economic Times provides a detailed report on today’s market trends, highlighting key movements in stocks and global indices.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 3,
                    Title = "LIC to Revamp Its Digital Services",
                    Content = "In an effort to modernize customer interactions, LIC is revamping its digital platforms to offer a seamless online experience.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 4,
                    Title = "Economic Times: Tech Stocks Surge",
                    Content = "Tech stocks are on the rise as reported by Economic Times. This article analyzes the factors behind the surge and what it means for investors.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 5,
                    Title = "LIC Policyholder Benefits Enhanced",
                    Content = "LIC is enhancing its policyholder benefits with new features and improved service, ensuring greater security for its clients.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 6,
                    Title = "Economic Times: Global Economic Outlook 2025",
                    Content = "A comprehensive analysis by Economic Times on the global economic outlook for 2025, focusing on recovery trends and growth forecasts.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 7,
                    Title = "LIC Celebrates 70 Years of Trust",
                    Content = "Marking 70 years of service, LIC celebrates its legacy of trust and reliability with special events and customer-centric initiatives.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 8,
                    Title = "Economic Times: Investment Strategies for the Future",
                    Content = "Economic Times explores innovative investment strategies for the future, providing insights into diversified portfolios and risk management.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 9,
                    Title = "LIC Strengthens Customer Support Network",
                    Content = "To improve service quality, LIC is expanding its customer support network by opening new service centers across the country.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                },
                new BlogPost {
                    Id = 10,
                    Title = "Economic Times: Fiscal Policy Reforms Announced",
                    Content = "Economic Times reports on the latest fiscal policy reforms and their potential impact on both the domestic and international economy.",
                    ImageUrl = "https://licindia.in/documents/d/guest/imgpsh_fullsize_anim-3-3",
                    CreatedAt = DateTime.Parse("2025-03-18 00:21:21"),
                    UpdatedAt = DateTime.Parse("2025-03-18 00:23:13")
                }
            };

            rptBlogs.DataSource = blogs;
            rptBlogs.DataBind();
        }
    }

    // BlogPost class definition for our hard-coded data
    public class BlogPost
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Content { get; set; }
        public string ImageUrl { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }
    }
}
