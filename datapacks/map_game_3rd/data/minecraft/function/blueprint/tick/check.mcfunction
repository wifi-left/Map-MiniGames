##
## 蓝图筑造：每 tick 对 16 个建造台做 7×7×7 逐格完全一致比较（含空气与方块状态）
## 源区域=建造区，目标区域=参考区最小角
##
execute as @a[tag=blueprint.wave,scores={blueprint.slot=0}] at @s if blocks -574 -52 307 -568 -46 313 -585 -52 307 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=1}] at @s if blocks -608 -52 307 -602 -46 313 -619 -52 307 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=2}] at @s if blocks -642 -52 307 -636 -46 313 -653 -52 307 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=3}] at @s if blocks -676 -52 307 -670 -46 313 -687 -52 307 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=4}] at @s if blocks -574 -52 330 -568 -46 336 -585 -52 330 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=5}] at @s if blocks -608 -52 330 -602 -46 336 -619 -52 330 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=6}] at @s if blocks -642 -52 330 -636 -46 336 -653 -52 330 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=7}] at @s if blocks -676 -52 330 -670 -46 336 -687 -52 330 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=8}] at @s if blocks -574 -52 353 -568 -46 359 -585 -52 353 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=9}] at @s if blocks -608 -52 353 -602 -46 359 -619 -52 353 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=10}] at @s if blocks -642 -52 353 -636 -46 359 -653 -52 353 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=11}] at @s if blocks -676 -52 353 -670 -46 359 -687 -52 353 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=12}] at @s if blocks -574 -52 376 -568 -46 382 -585 -52 376 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=13}] at @s if blocks -608 -52 376 -602 -46 382 -619 -52 376 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=14}] at @s if blocks -642 -52 376 -636 -46 382 -653 -52 376 all run function blueprint/complete
execute as @a[tag=blueprint.wave,scores={blueprint.slot=15}] at @s if blocks -676 -52 376 -670 -46 382 -687 -52 376 all run function blueprint/complete
