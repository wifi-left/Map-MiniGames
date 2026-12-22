execute if data entity @s {item:{components:{"minecraft:custom_data":{disaster.snow:"bomb_arrow"}}}} run function minecraft:disaster/snow/item_effects/bomb_arrow
execute if data entity @s {item:{components:{"minecraft:custom_data":{snow:1}}}} run function minecraft:snow/arrow_inground
execute if entity @s[tag=job_pvp.creeper.arrow] at @s run summon creeper ~ ~ ~ {powered:false,Fuse:0,Tags:["job_pvp.creeper"],DeathLootTable:"minecraft:empty",ignited:true,Invulnerable:true}
# 密室杀手：飞刀 arrow 落地先交给游戏处理（闪电/回收/命中判定）
execute if entity @s[tag=killer.knife.fly] run return run function minecraft:killerever/item/knife_arrow_tick
# 蹴鞠：比赛进行中落地的箭矢归入蹴鞠处理（在通用 kill 前）
execute if score ballgame.type board matches 3 if score ballgame.state state matches 1..99 if entity @s[tag=!cuju.arrow] run function minecraft:ballgame/cuju/arrow/claim_land
execute if entity @s[tag=cuju.arrow] run return run function minecraft:ballgame/cuju/arrow_land
kill @s