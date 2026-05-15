{%- set apples = ["Gala", "Fuji", "Honeycrisp"] -%}
{% for apple in apples %}
  {{ apple }}
{%- endfor -%}