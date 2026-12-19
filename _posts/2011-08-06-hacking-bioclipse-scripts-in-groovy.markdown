---
layout: post
title:  "Hacking Bioclipse scripts in Groovy"
date:   2011-08-06
blogger-link: https://chem-bla-ics.blogspot.com/2011/08/hacking-bioclipse-scripts-in-groovy.html
doi: 10.59350/a5ddr-gxb29
image: /assets/images/BSLGroovy.png
tags: bioclipse groovy javascript
modified_date: 2026-12-19
---

Users are demanding. Peter (of [Specs](http://www.specs.net/)) and I chatted
yesterday afternoon briefly about the [Bioclipse Scripting Langauge](http://en.wikipedia.org/w/index.php?title=Bioclipse#Bioclipse_Scripting_Language),
and in particular how to append content in the JavaScript to an existing file.
I do not know how to do that with either Bioclipse managers, nor with JavaScript.

So, I look up an old patch that updated the JavaScript console to use [Groovy](http://groovy.codehaus.org/)
instead (which I also use in my Groovy Cheminformatics book, which just had
a [third edition out <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/07/31/groovy-cheminformatics-3rd-edition.html)).
And it still worked! On the train back home I cleaned up the code to use a separate
console window, separate threads, etc, so that you can have a Groovy and a JavaScript
console running in parallel (they do not share variables):

![](/assets/images/BSLGroovy.png)

The print command still routes the text to something undefined, instead of the
console.But it mostly works the same as with the JavaScript console, and all
managers are available in the same way.

This means, one can now do fancy stuff like:

```groovy
new File("/tmp/test.smi").eachLine { smiles -&gt;
  if (smiles.length() &gt; 0)
    js.say("" + cdk.fromSMILES(smiles))
}
```

Now, I just realize that the 'print' issue is actually worked around in the
JavaScript console with a dedicated js manager, which I used above. But of course
this routes the output to the JavaScript console, not the Groovy console :)

**Update**: I discovered that a [JSR 223](http://www.jcp.org/en/jsr/detail?id=223)
provides a [ScriptContext](http://download.oracle.com/javase/6/docs/api/javax/script/ScriptContext.html)
which allows one to overwrite the ScriptEngines standard output. That means
practically, that I got the print to work properly now :)
