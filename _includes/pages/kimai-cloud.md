{% comment %}
    Landing page for Kimai Cloud (/en/kimai-cloud/), replaces the homepage of www.kimai.cloud.
    The texts are in "kimai-cloud" of _data/<lang>/translation.yml, every key falls back to English until it is translated.
    Plan data is in _data/plans/, the rows of the plan table in "landingpage" of _data/cloud-features.yml.
    Styles are in src/_kimai-cloud.scss.
{% endcomment %}
{% assign t = site.data[page.lang].translation['kimai-cloud'] %}
{% assign en = site.data.en.translation['kimai-cloud'] %}
{% comment %} general translations, used wherever a matching key already exists {% endcomment %}
{% assign tr = site.data[page.lang].translation %}
{% assign tr_en = site.data.en.translation %}

<div class="kimai-cloud-page">
{% include pages/kimai-cloud-hero.html %}
{% include pages/kimai-cloud-facts.html %}
{% include pages/kimai-cloud-values.html %}
{% include pages/kimai-cloud-plugins.html %}
{% include pages/kimai-cloud-testimonials.html %}
{% include pages/kimai-cloud-compare.html %}
{% include pages/kimai-cloud-cta.html %}
</div>
