## 执行者 = 攻击者；以被选中的受害者为执行者应用命中
execute as @a[tag=gemheist.hit.choose,limit=1] at @s run function minecraft:gemheist/combat/apply
tag @a[tag=gemheist.hit.choose,limit=1] remove gemheist.hit.vic
