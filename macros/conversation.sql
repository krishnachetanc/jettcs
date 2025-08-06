{% macro inr_eur(colm, deci) -%}
    round( 0.93 * {{ colm }}, {{ deci }})
{%- endmacro %}
{% macro inr_yen(colm, deci) -%}
    round( 1.72 * {{ colm }}, {{ deci }})
{%- endmacro %}