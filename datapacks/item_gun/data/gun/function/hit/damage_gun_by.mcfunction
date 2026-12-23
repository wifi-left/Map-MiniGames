# 宏：仅伤害值使用 $(damage)；player_gun 伤害并归属攻击者
$damage @s $(damage) minecraft:player_gun by @a[tag=gun.hit.attacker,limit=1]
return 1
