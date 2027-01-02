##
## 兽圈争霸：怪物有效命中玩家 → 进度检测 → 固定扣 2 点（1 颗心）
## 生命见底前（Health ≤ 2.0）先转入击倒，避免真正死亡
##
advancement revoke @s only ranch/player_hurt_by_mob_light
execute unless score ranch.state state matches 3 run return 0
execute unless entity @s[team=ranch.red,tag=!ranch.dead,tag=!ranch.protect,gamemode=adventure] unless entity @s[team=ranch.blue,tag=!ranch.dead,tag=!ranch.protect,gamemode=adventure] run return 0
execute store result score ranch.hp temp run data get entity @s Health 100
scoreboard players set ranch.cfg.hit_hp board 200
execute if score ranch.hp temp <= ranch.cfg.hit_hp board run return run function minecraft:ranch/combat/knockdown
function minecraft:ranch/combat/apply_hit
execute at @s run playsound minecraft:entity.player.hurt player @s ~ ~ ~ 1 1 1
