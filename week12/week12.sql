select producer_country_id as cid, producer_country_name
from denormalized
union 
select star_country_id as cid,star_country_name
from denormalized
order by cid;
insert into countries(country_id,country_name)
select producer_country_id as cid, producer_country_name
from denormalized
union 
select star_country_id as cid,star_country_name
from denormalized
order by cid;

select*from proteins;
explain select * from proteins where pid like "5HT%";
create index idx1 on proteins(pid);
alter table proteins drop index idx1;

create unique index idx2 on proteins(accession);
drop index idx2 on proteins;

create unique index idx3 on proteins(accession,pid);

alter table proteins add constraint acc_pk primary key(accession);

show index from proteins;
