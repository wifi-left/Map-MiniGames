##
## 躲猫猫：全图高亮（consumable 已消耗 1 个）
## 按使用者阵营判定：躲藏者使用 → 高亮全部猎人；猎人使用 → 高亮全部躲藏者。
##
advancement revoke @s only hideseek/supply/reveal
execute if entity @s[team=hide.play.ani] run effect give @a[team=hide.play.hun,gamemode=adventure] minecraft:glowing 2 0 true
execute if entity @s[team=hide.play.hun] run effect give @a[team=hide.play.ani,gamemode=adventure] minecraft:glowing 2 0 true
execute if entity @s[team=hide.play.ani] run title @a[team=hide.play.hun,gamemode=adventure] actionbar [{"text":"你被全图高亮了 2 秒！","color":"red"}]
execute if entity @s[team=hide.play.hun] run title @a[team=hide.play.ani,gamemode=adventure] actionbar [{"text":"你被全图高亮了 2 秒！","color":"red"}]
title @s actionbar [{"text":"全图高亮：敌方全队发光 2 秒","color":"light_purple"}]
playsound minecraft:entity.evoker.cast_spell player @s ~ ~ ~ 1 1.4 1
