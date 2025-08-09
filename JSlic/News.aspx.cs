using System;
using System.Collections.Generic;
using System.Net;
using System.Web.UI;
using HtmlAgilityPack;

namespace JSlic
{
    public partial class News : System.Web.UI.Page
    { 
        public class NewsItem
        {
            public string Headline { get; set; }
            public string Url { get; set; }
            public string ImageUrl { get; set; }
        }           
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                List<NewsItem> newsItems = new List<NewsItem>();
                // URLs to scrape
                string licUrl = "https://economictimes.indiatimes.com/wealth/insure/lic";
                string insureUrl = "https://economictimes.indiatimes.com/wealth/insure/";

                newsItems.AddRange(GetNewsFromUrl(licUrl));
                newsItems.AddRange(GetNewsFromUrl(insureUrl));

                rptNews.DataSource = newsItems;
                rptNews.DataBind();
            }
        } 
        private List<NewsItem> GetNewsFromUrl(string url)
        {
            List<NewsItem> items = new List<NewsItem>();
            try
            {
                using (WebClient client = new WebClient())
                {
                    string html = client.DownloadString(url);
                    HtmlDocument doc = new HtmlDocument();
                    doc.LoadHtml(html);

                    // Assume each news container is a div with a class like 'eachStory'
                    var newsContainers = doc.DocumentNode.SelectNodes("//div[contains(@class, 'eachStory')]");
                    if (newsContainers != null)
                    {
                        foreach (var container in newsContainers)
                        {
                            // Extract headline and link (assuming headline is within an <h3> tag)
                            var headlineNode = container.SelectSingleNode(".//h3");
                            if (headlineNode != null)
                            {
                                var linkNode = headlineNode.SelectSingleNode(".//a");
                                if (linkNode != null)
                                {
                                    string headline = WebUtility.HtmlDecode(linkNode.InnerText.Trim());
                                    string linkHref = linkNode.GetAttributeValue("href", string.Empty);
                                    if (!string.IsNullOrEmpty(headline) && !string.IsNullOrEmpty(linkHref))
                                    {
                                        // Convert relative link to absolute URL if necessary
                                        if (linkHref.StartsWith("/"))
                                        {
                                            Uri baseUri = new Uri(url);
                                            linkHref = baseUri.Scheme + "://" + baseUri.Host + linkHref;
                                        }

                                        // Attempt to retrieve an image from the same container
                                        var imgNode = container.SelectSingleNode(".//img");
                                        string imageUrl = "";
                                        if (imgNode != null)
                                        {
                                            imageUrl = imgNode.GetAttributeValue("src", "");
                                            if (!string.IsNullOrEmpty(imageUrl) && imageUrl.StartsWith("/"))
                                            {
                                                Uri baseUri = new Uri(url);
                                                imageUrl = baseUri.Scheme + "://" + baseUri.Host + imageUrl;
                                            }
                                        }

                                        items.Add(new NewsItem
                                        {
                                            Headline = headline,
                                            Url = linkHref,
                                            ImageUrl = imageUrl
                                        });
                                    }
                                }
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Consider logging the exception or displaying an error message as needed.
            }
            return items;
        }
    }
}
