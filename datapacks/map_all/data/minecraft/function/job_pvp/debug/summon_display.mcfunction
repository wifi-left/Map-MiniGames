$summon minecraft:armor_stand ~ ~ ~ {Invulnerable: 1b, ShowArms: 0b, DisabledSlots: 0, Invisible: 1b, Tags: ["pvp.job.display","pvp.job.display.new"], Small: 0b, Rotation: [$(rotation), 0.0f],  CustomName: $(custom_name), NoBasePlate: 0b, HurtTime: 0s, CustomNameVisible: 1b}
$execute as @e[limit=1,sort=nearest,tag=pvp.job.display.new] run function live/job/$(job)
data merge entity @e[limit=1,sort=nearest,tag=pvp.job.display.new] {DisabledSlots:2039583}
tag @e[limit=1,sort=nearest,tag=pvp.job.display.new] remove pvp.job.display.new