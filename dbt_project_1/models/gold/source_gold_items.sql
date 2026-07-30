with dedup as( select *, row_number() over(partition by id order by updateDate desc) as d_id from {{ source('source', 'items') }})

select id,name,category,updateDate from dedup 
where d_id=1