# 宏：仅伤害值使用 $(damage)；freeze 伤害并归属攻击者
$damage @s $(damage) minecraft:freeze by @a[tag=gun.hit.attacker,limit=1]
return 1
