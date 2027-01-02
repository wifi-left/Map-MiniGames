tag @a[team=gemheist.red] remove gemheist.hit.choose
tag @a[team=gemheist.blue] remove gemheist.hit.choose
tag @a[team=gemheist.yellow] remove gemheist.hit.choose
tag @a[team=gemheist.green] remove gemheist.hit.choose
execute as @a[tag=gemheist.hit.atk,team=gemheist.red,gamemode=adventure] at @s run function minecraft:gemheist/combat/attack_red
execute as @a[tag=gemheist.hit.atk,team=gemheist.blue,gamemode=adventure] at @s run function minecraft:gemheist/combat/attack_blue
execute as @a[tag=gemheist.hit.atk,team=gemheist.yellow,gamemode=adventure] at @s run function minecraft:gemheist/combat/attack_yellow
execute as @a[tag=gemheist.hit.atk,team=gemheist.green,gamemode=adventure] at @s run function minecraft:gemheist/combat/attack_green
tag @a[team=gemheist.red] remove gemheist.hit.atk
tag @a[team=gemheist.blue] remove gemheist.hit.atk
tag @a[team=gemheist.yellow] remove gemheist.hit.atk
tag @a[team=gemheist.green] remove gemheist.hit.atk
tag @a[team=gemheist.red] remove gemheist.hit.vic
tag @a[team=gemheist.blue] remove gemheist.hit.vic
tag @a[team=gemheist.yellow] remove gemheist.hit.vic
tag @a[team=gemheist.green] remove gemheist.hit.vic
tag @a[team=gemheist.red] remove gemheist.hit.choose
tag @a[team=gemheist.blue] remove gemheist.hit.choose
tag @a[team=gemheist.yellow] remove gemheist.hit.choose
tag @a[team=gemheist.green] remove gemheist.hit.choose
