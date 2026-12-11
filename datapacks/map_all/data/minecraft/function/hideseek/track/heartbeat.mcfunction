##
## 躲猫猫：心跳（猎人 5 格内有动物 → 音效；3 格内更急促）
## 动物也能听到附近猎人的心跳（距离提示，仍为 8 格）
##
execute as @a[team=hide.play.hun,gamemode=adventure] at @s if entity @a[team=hide.play.ani,gamemode=adventure,scores={hide.smoke=0},distance=..5] run playsound minecraft:entity.player.attack.nodamage player @s ~ ~ ~ 1 1.8 1
execute as @a[team=hide.play.hun,gamemode=adventure] at @s if entity @a[team=hide.play.ani,gamemode=adventure,scores={hide.smoke=0},distance=..3] run playsound minecraft:entity.player.attack.nodamage player @s ~ ~ ~ 1 1.9 1
execute as @a[team=hide.play.ani,gamemode=adventure] at @s if entity @a[team=hide.play.hun,gamemode=adventure,distance=..8] run playsound minecraft:entity.player.attack.nodamage player @s ~ ~ ~ 1 1.8 1
