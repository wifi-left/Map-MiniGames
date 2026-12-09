##
## 躲猫猫：命中判定（以被命中的动物为 @s 执行，dmg 为本武器单次伤害）
##
execute if score @s hide.down matches 1.. run return 0
execute unless entity @s[team=hide.play.ani,gamemode=adventure] run return 0
scoreboard players set hide.rayhit board 1
execute at @s run particle minecraft:crit ~ ~1 ~ 0 0 0 0.2 20 normal
execute at @s run playsound minecraft:entity.arrow.hit_player player @a ~ ~ ~ 1 1.4 1
$function hideseek/down/hit {dmg:$(dmg)}
