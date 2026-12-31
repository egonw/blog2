# License: MIT
#
# Excludes pagination pages (/page/N/) from the sitemap by setting
# `sitemap: false` on them. The jekyll-sitemap template already filters
# out pages with `sitemap: false`.

module ChemBlaIcs
  class ExcludePaginationFromSitemap < Jekyll::Generator
    safe true
    priority :lowest

    def generate(site)
      site.pages.each do |page|
        if page.url =~ %r{^/page\d+/$}
          page.data["sitemap"] = false
        end
      end
    end
  end
end
