scoreboard players enable @a[team=blaze.team.a] blaze.trigger
scoreboard players enable @a[team=blaze.team.b] blaze.trigger
execute if score blaze.special state matches 3 as @a[team=blaze.team.a] run dialog show @s blaze/dm_job
execute if score blaze.special state matches 3 as @a[team=blaze.team.b] run dialog show @s blaze/dm_job
execute unless score blaze.special state matches 3 as @a[team=blaze.team.a] run dialog show @s blaze/job
execute unless score blaze.special state matches 3 as @a[team=blaze.team.b] run dialog show @s blaze/job
