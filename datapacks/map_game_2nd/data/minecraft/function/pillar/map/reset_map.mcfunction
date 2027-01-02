# execute in airworld run forceload add -57 574 -135 652
execute in airworld run fill -57 -64 652 -135 -60 574 air
execute in airworld run fill -57 -61 652 -135 -50 574 air
execute in airworld run fill -57 -49 652 -135 -40 574 air
execute in airworld run fill -57 -39 652 -135 -30 574 air
execute in airworld run fill -57 -29 652 -135 -20 574 air
execute in airworld run fill -57 -19 652 -135 -10 574 air
execute in airworld run fill -57 -9 652 -135 0 574 air
execute in airworld run fill -57 1 652 -135 10 574 air
execute in airworld run fill -57 11 652 -135 20 574 air
execute in airworld run fill -57 21 652 -135 30 574 air
execute in airworld run fill -57 31 652 -135 38 574 air
execute in airworld positioned -57 -62 652 run kill @e[type=item,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=falling_block,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=fireball,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=#minecraft:have_spawn_eggs,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[tag=pillar.event.wither,dx=-80,dy=105,dz=-80]
execute in airworld run kill @e[type=minecraft:block_display,tag=pillar.border.display]
execute in airworld positioned -57 -62 652 run kill @e[type=#boat,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=#chest_boat,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=minecart,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=tropical_fish,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=salmon,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=cod,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=trident,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=minecraft:tnt_minecart,dx=-80,dy=105,dz=-80]
# execute in airworld positioned -57 -62 652 run kill @e[type=minecraft:minecart,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=minecraft:chest_minecart,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=minecraft:hopper_minecart,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=minecraft:furnace_minecart,dx=-80,dy=105,dz=-80]
execute in airworld positioned -57 -62 652 run kill @e[type=minecraft:spawner_minecart,dx=-80,dy=105,dz=-80]
# -135 38 574
