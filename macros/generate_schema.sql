{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- if target.schema -%}
    {%- if custom_schema_name is none -%}

        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
    {%- endif -%}

{% endmacro %}