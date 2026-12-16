## 宏（当前 storage=原槽位配置，执行者=任意）：优先回原槽位，否则回同队任意空槽
## 先记录原槽位是否已有宝石，避免补回原槽位后又被第二条判断误判为“已占用”而重复加宝石
scoreboard players set gemheist.tmp board 0
$execute if entity @e[type=interaction,tag=gemheist.slot.$(code)] run scoreboard players set gemheist.tmp board 1
execute if score gemheist.tmp board matches 0 run function minecraft:gemheist/vault/summon_with_current with storage gemheist:temp current
$execute if score gemheist.tmp board matches 1 run function minecraft:gemheist/vault/add_$(team)
