# Writes a small redirect page for every entry in _data/redirects.yml.
class RedirectPages < Jekyll::Generator
  def generate(site)
    (site.data["redirects"] || {}).each do |from, to|
      dir, name = from.end_with?("/") ? [from, "index.html"] : [File.dirname(from), File.basename(from)]
      page = Jekyll::PageWithoutAFile.new(site, site.source, dir, name)
      page.data.merge!("layout" => "redirect", "permalink" => from, "redirect_to" => to, "sitemap" => false)
      site.pages << page
    end
  end
end
