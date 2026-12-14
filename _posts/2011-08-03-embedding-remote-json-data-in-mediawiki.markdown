---
layout: post
title:  "Embedding remote JSON data in MediaWiki pages"
date:   2011-08-03
blogger-link: https://chem-bla-ics.blogspot.com/2011/08/embedding-remote-json-data-in-mediawiki.html
doi: 10.59350/3q7vc-det28
image: /blog/assets/images/tbHomepage.png
tags: json sparql twitter
---

Machine readable content is good for something. The actual format is not so
important, and we can route [RDF over JSON](http://richard.cyganiak.de/blog/2006/05/rdfjson/),
so I'm fine with [JSON](http://en.wikipedia.org/wiki/JSON). [MediaWiki](http://www.mediawiki.org/wiki/MediaWiki)
has a [External Data](http://www.mediawiki.org/wiki/Extension:External_Data)
(ED) extension that allows getting remote data in various formats, among which
JSON. It works OK, but I have not figured out how to take advantage from hierarchy.
If the some field shows up at various places in the hierarchy, ED still does
not distinguish between them :(

Anyway, the obvious application it to show your [last tweets](https://twitter.com/#!/egonwillighagen/)
on your MediaWiki homepage. Right?

![](/blog/assets/images/tbHomepage.png)

The source for this content looks like:

{% raw %}
```
= Twitter =
{{#get_web_data:url=http://api.twitter.com/1/statuses/user_timeline/{{{Twitter|}}}.json?count=3|format=json|data=text=text,id_str=id_str}}

{| class="table" border=0
! {{#if:{{{Twitter|}}}|Three Latest Tweets}} {{#for_external_table:<nowiki>
{{!}}-
{{!}} {{{text}}} }}
|}
```
{% endraw %}

The {% raw %}`{{{Twitter|}}}`{% endraw %} bit hooks in to the template field that created that People box on the right
hand side of that page, which you can see in the above screenshot with my twitter
account set.

Of course, I have a hidden agenda here. The true reason is not twitter messages.
It is being able to move data around. For example, wouldn't it be great to embed
SPARQL results in wiki pages this way? Well, maybe there are better solutions,
but the point is that this is technologically possible, and that we should think
creatively in making mashups that help our scientific research.
