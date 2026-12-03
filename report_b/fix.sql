
select a.account_id, a.name,
       round(sum(p.play_duration_seconds) / 60.0, 1) as minutes
from accounts a
join plays p on p.user_id = a.account_id
where p.played_at >= '2025-12-01' and p.played_at <'2026-01-01'
group by a.account_id, a.name
order by minutes desc nulls last, a.account_id asc
limit 20;