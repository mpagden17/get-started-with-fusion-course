{{ config(tags=['crane']) }}

with

source as (

    -- {# This references seed (CSV) data - try switching to {{ source('ecom', 'raw_customers') }} #}
    select * from {{ ref('raw_customers') }}

),

renamed as (

    select

        ----------  ids
        id as customer_id,

        ---------- text
        name as customer_name,
        'test' as testing_column,
        'new_column' as new_column

    from source

)

select * from renamed
