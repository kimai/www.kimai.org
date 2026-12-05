{% comment %}
    The texts are in "about" of _data/<lang>/translation.yml, every key falls back to English until it is translated
{% endcomment %}
{% assign t = site.data[page.lang].translation.about %}
{% assign en = site.data.en.translation.about %}

<div class="about-page">
{% include pages/about-hero.html %}
{% include pages/about-austria.html %}
{% include pages/about-team.html %}
{% include pages/about-values.html %}
{% include pages/about-journey.html %}
{% include pages/about-customer.html %}
{% include pages/about-community.html %}
{% include pages/about-reviews.html %}
{% include pages/about-cta.html %}
</div>
