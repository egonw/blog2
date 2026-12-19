---
layout: post
title:  "ChemPedia-RDF #3: Uploading data to Kasabi"
date:   2011-07-06
modified_date: 2026-12-19
blogger-link: https://chem-bla-ics.blogspot.com/2011/07/chempedia-rdf-3-uploading-data-to.html
doi: 10.59350/9z9jd-m8b22
image: /assets/images/kasabiChemPedia.png
tags: chempedia kasabi rdf sparql
---

OK, now that you have seen [the
outcome <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/07/06/chempedia-rdf-2-kasabi.html),
I'll give a short walk through on how [the data](http://beta.kasabi.com/dataset/chempedia-rdf)
ended up there.

![](/assets/images/kasabiChemPedia.png)

First, I [registered](http://beta.kasabi.com/user/register). Easy. No [OpenID](http://en.wikipedia.org/wiki/OpenID)
yet, and I do hope they will add that. But you already got one, because you
were so keen to test the SPARQL end point for the ChemPedia data, right?

Next, I [added a data set](http://beta.kasabi.com/node/add/dataset). Or better,
I added an entry for the data set, as the data is only added later. I added
a name, description, the selected [the Science category](http://beta.kasabi.com/browse/datasets/results/og_category%3A3701),
the license, and left the rest empty.

The next step is to subscribe to all five APIs yourself, which you can do with
the button on the right:

![](/assets/images/kasabiActions.png)

I skipped the Upload Data button. I used [curl](http://en.wikipedia.org/wiki/CURL)
instead. The actual command I used (except I used my real API key), looks like:

```shell
curl -S -v -H Content-Type:application/rdf+xml \
  -d @substances.xml \
  http://api.kasabi.com/dataset/chempedia-rdf/store?apikey=XXX
```

This command uses HTTP POST to send the content of the substances.xml file to
the given address, using the -H option to set the [mime type](http://en.wikipedia.org/wiki/MIME)
of the content.

I created the substances.xml with the same script I [as before <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/12/29/converting-json-to-rdfxml-with-groovy.html),
with the important differences that:

1. the resource URIs must have the domain *data.kasabi.com* and complemented
   with dataset/chempedia-rdf. Then Kasabi will pick this up and without further
   work make it available as [Linked Open Data](http://lab.linkeddata.deri.ie/2010/lod-badges/)
1. the RDF should not use anonymous resources (aka [blank nodes](http://en.wikipedia.org/wiki/Blank_node))

I updated my Groovy script accordingly, and uploaded the RDF/XML with the above
[curl](http://en.wikipedia.org/wiki/CURL) call.

In fact, the first RDF/XML I uploaded did not have those two changes, but [Leigh
Dodds](http://www.ldodds.com/blog/) explained me what I had to do to make the
Linked Data feature going. So, I had to delete the original data, which requires
you to *reset* your data set, which you can also do from the command line, with:

```shell
curl -S -v -H Content-Type:application/rdf+xml \
  -d @reset.json \
  http://api.kasabi.com/dataset/chempedia-rdf/jobs?apikey=XXX
```

Where the content of the reset.json file looked like:

```json
{
  "jobType": "reset",
  "startTime": "2011-07-06T12:08:00Z"
}
```

After I reuploaded the new RDF/XML, the resources could be [dereferenced](http://en.wikipedia.org/wiki/Dereferenceable_Uniform_Resource_Identifier)
was working nicely. It's not perfect yet, and I think I will tune things a bit
more, and start using [CHEMINF](http://bioportal.bioontology.org/ontologies/1444)
too. But, if not mistaken, I have now qualified for this badge :)

![five star open Web data](/assets/images/data-badge-5.png)
