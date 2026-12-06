---
layout: post
title:  "BioSchemas CreativeWork annotation in Bioconductor Vignettes"
date:   2019-04-03
blogger-link: https://chem-bla-ics.blogspot.com/2019/04/bioschemas-creativework-annotation-in.html
doi: 10.59350/bt7f7-bxq95
image: /assets/images/Screenshot_20190403_094533.png
tags: bioschemas bridgedb elixir metabolomics rstats
---

Since the EU [BioHackathon](https://bh2018paris.info/) in Paris last year, I've
picked up [Bioschemas](http://bioschemas.org/) stuff more extensively, to help
the [ELIXIR Metabolomics](https://elixir-europe.org/communities/metabolomics)
and Toxicology ([in development](https://github.com/egonw/ELIXIR-Tox)) communities
getting their stuff more FAIR. We could annotate training material already (see
[this ELIXIR NL post](https://www.dtls.nl/2018/07/19/toxicology-data-management-tutorials-automatically-collected-by-european-training-portal-tess/)),
but big boon was annotation of vignettes on [Bioconductor](http://bioconductor.org/).
Over the past 2-3 months I have been exploring this, and on Monday at the [#metaRbolomics](https://twitter.com/hashtag/metaRbolomics)
meeting in Wittenberg, with a room full or R users, I got the right pointers
to a promising lead.

So, because the vignettes are generated differently than Markdown on GitHub,
I had to find the right hooks. In the end, I found these in one vignette adding
a Google Analytics tracker in the header of the file. Bingo!

<table align="center" cellpadding="0" cellspacing="0" class="tr-caption-container" style="margin-left: auto; margin-right: auto; text-align: center;"><tbody>
<tr><td style="text-align: center;"><img border="0" data-original-height="671" data-original-width="1600" height="268" src="/assets/images/Screenshot_20190403_094533.png" width="640"></td></tr>
<tr><td class="tr-caption" style="text-align: center;">Screenshot of Google's <a href="https://search.google.com/structured-data/testing-tool">Structured Data Testing Tool</a>.</td></tr>
</tbody></table>

So, here's how to do it. The R package set up allows adding custom HTML to the
generated HTML, either in the header and at the start or end of the body. I
went for the header. But I had to wait two days for the BioConductor website
to make a new [BridgeDbR](https://bioconductor.org/packages/devel/bioc/html/BridgeDbR.html)
package binary (1st day), and for it to update the website (2nd day).

The HTML snippet (saved as <span style="font-family: &quot;courier new&quot; , &quot;courier&quot; , monospace;">bioschemas.html</span>)
to add is basically a <span style="font-family: &quot;courier new&quot; , &quot;courier&quot; , monospace;">&lt;script&gt;</span>
element with a fragment of JSON-LD:

```html
<script type="application/ld+json">
{
  "@context":"http://schema.org/",
  "@type":"CreativeWork",
  "about":"This tutorial describes how to use the BridgeDbR package for identifier mapping.",
  "audience":[
    "http://edamontology.org/topic_3070",
    "http://edamontology.org/topic_3314"
  ],
  "genre":[
    "http://edamontology.org/topic_0605",
    "http://edamontology.org/operation_3282",
    "http://edamontology.org/data_1025",
    "http://edamontology.org/data_0982"
  ],
  "name":"BridgeDbR Tutorial",
  "author":[{
    "@type":"Person",
    "name":"Egon Willighagen",
    "identifier":"0000-0001-7542-0286"
  }],
  "difficultyLevel": "beginner",
  "keywords":"ELIXIR RIR, BridgeDb",
  "license":"AGPL-3",
  "url":[
    "https://bioconductor.org/packages/devel/bioc/vignettes/BridgeDbR/inst/doc/tutorial.html"
  ],
  "version":"1.17.4"
}
</script>
```

The other half of the story is to instruct the HTML generation pipeline to add
it, which is done with this bit of YAML in your Markdown file (part of it you
should already have):

```yaml
output:
  BiocStyle::html_document:
    toc_float: true
    includes:
      in_header: bioschemas.html
```

Check the full folder [here](https://github.com/bridgedb/BridgeDbR/tree/master/vignettes).
