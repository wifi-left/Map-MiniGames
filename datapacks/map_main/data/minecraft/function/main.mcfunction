##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 

function minecraft:lobby/tick
execute if block 123 121 59 oak_button[powered=true] run function lobby/car
# function foodparty:tick
execute if entity @a[team=bw.bridge] run function bridge_practice/tick
execute as @a[scores={bw.bridge.place.wool=1..}] run scoreboard players reset @s bw.bridge.place.wool
execute as @a[team=lobby] at @s in overworld run function lobby/quickplay
execute as @a[team=!lobby,tag=GLOBAL.SPEC] at @s in overworld run function lobby/quickplay
execute as @a[team=!lobby,scores={quickplay=1..}] at @s run function lobby/quickplay_refused
execute as @a[team=!lobby,scores={quickplay=-1}] at @s run function lobby/quickplay_refused_list
execute as @a[scores={quickplay=-2}] at @s run function lobby/quickplay_back_and_retry

execute as @a[gamemode=spectator] at @s as @s[y=-70,dy=-100] run tp @s ~ -64 ~
execute as @a[gamemode=adventure] at @s as @s[y=-70,dy=-100] run function minecraft:out_of_world

function minecraft:lobby/lobby_enter

execute if score tnt.state state matches 1.. run function minecraft:tntwars/tick

execute if entity @a[team=dropper] in dropperworld run function dropper/tick

scoreboard players enable @a music_trigger
execute as @a[scores={music_trigger=1}] run function minecraft:music_settings/play
execute as @a[scores={music_trigger=2}] run function minecraft:music_settings/stop

execute as @a[scores={job_kill=1..},team=job_pvp] run function job_pvp/getakill
execute if score blaze.state state matches 1.. as @a[scores={job_kill=1..},tag=blaze.player] in killerworld run function blaze/getakill
scoreboard players reset @a[scores={job_kill=1..}] job_kill

execute as @a[scores={spec=1}] run function lobby/specintroduce
execute as @a[scores={spec=2}] run tag @s add SPEC.JOIN
execute as @a[scores={spec=3}] run tag @s add SPEC.REMOVE
execute as @a[scores={spec=4}] run function lobby/spec
scoreboard players enable @a spec
scoreboard players enable @a quickplay

scoreboard players reset @a[scores={spec=1..}] spec

# 组队（/trigger team）触发器分派
# 操作走 team 计分板（1..11）；“点了某一行”各自走独立的 team.pick.* 计分板，
# 值是“对方的 park.uuid / 名册索引”本身、不做偏移，所以不会出现数字区间重叠的问题
scoreboard players enable @a team
scoreboard players enable @a team.pick.invite
scoreboard players enable @a team.pick.kick
scoreboard players enable @a team.pick.transfer
# 管理员禁用组队功能时：先提示并清掉触发器值，下面的分派就不会再匹配到人
execute if score team.disabled board matches 1 as @a[scores={team=1..}] run tellraw @s ["§c组队功能已被管理员禁用。\n"]
execute if score team.disabled board matches 1 run scoreboard players reset @a[scores={team=1..}] team
execute if score team.disabled board matches 1 run scoreboard players reset @a[scores={team.pick.invite=1..}] team.pick.invite
execute if score team.disabled board matches 1 run scoreboard players reset @a[scores={team.pick.kick=1..}] team.pick.kick
execute if score team.disabled board matches 1 run scoreboard players reset @a[scores={team.pick.transfer=1..}] team.pick.transfer
execute as @a[scores={team=1}] run function minecraft:team/trigger/menu
execute as @a[scores={team=2}] run function minecraft:team/trigger/accept
execute as @a[scores={team=3}] run function minecraft:team/trigger/decline
execute as @a[scores={team=4}] run function minecraft:team/trigger/invite
execute as @a[scores={team=5}] run function minecraft:team/trigger/info
execute as @a[scores={team=6}] run function minecraft:team/trigger/leave
execute as @a[scores={team=7}] run function minecraft:team/trigger/transfer
execute as @a[scores={team=8}] run function minecraft:team/trigger/disband
execute as @a[scores={team=9}] run function minecraft:team/trigger/disband_do
execute as @a[scores={team=10}] run function minecraft:team/trigger/ignore
execute as @a[scores={team=11}] run function minecraft:team/trigger/summon
execute as @a[scores={team.pick.invite=1..}] run function minecraft:team/trigger/invite_pick
execute as @a[scores={team.pick.kick=1..}] run function minecraft:team/trigger/kick_pick
execute as @a[scores={team.pick.transfer=1..}] run function minecraft:team/trigger/transfer_pick
scoreboard players reset @a[scores={team=1..}] team
scoreboard players reset @a[scores={team.pick.invite=1..}] team.pick.invite
scoreboard players reset @a[scores={team.pick.kick=1..}] team.pick.kick
scoreboard players reset @a[scores={team.pick.transfer=1..}] team.pick.transfer
tag @a[tag=SPEC.JOIN] add GLOBAL.SPEC
tellraw @a[tag=SPEC.JOIN] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
tag @a[tag=SPEC.JOIN] remove SPEC.JOIN
tellraw @a[tag=SPEC.REMOVE] ["\n§c  你已关闭§b全局旁观者模式§7。\n"]
tag @a[tag=SPEC.REMOVE] remove GLOBAL.SPEC
tag @a[tag=SPEC.REMOVE] remove SPEC.REMOVE

effect give @a[team=hide.wait] resistance 1 25 true
effect give @a[team=deskgame] resistance 1 25 true
effect give @a[team=hide.wait] resistance 1 25 true
execute if score hide.state state matches 1.. run function hideseek/tick
execute if score golf.state state matches 1.. in golfworld run function golf/tick
execute if score hunger.state state matches 1.. in airworld run function hunger/tick
execute if score battle.state state matches 1.. in overworld run function battle/tick
execute if score btw.state state matches 1.. in overworld run function boatwars/tick

execute as @a[team=lobby,tag=!parkouring] at @s if block ~ ~ ~ light_weighted_pressure_plate run function npark/join
execute as @a[team=lobby,tag=!mazing] at @s if block ~ ~ ~ warped_pressure_plate run function maze/join

spawnpoint @a[team=lobby] 188 156 26 0 0

execute positioned 188 156 26 as @a[distance=..2,gamemode=adventure] run function minecraft:sth_wrong

effect give @a[team=chestgame] resistance 1 25 true

execute if score chess.state state matches 1.. run function small_games/chess/tick


effect give @a[team=wait.sw] resistance 2 25 true

execute in airworld as @a[gamemode=!creative,gamemode=!spectator,team=play.sur,x=-46,y=-26,z=3,distance=0..4] run function surgame:died
execute in airworld as @a[gamemode=!creative,gamemode=!spectator,team=play.sur.zom,x=-46,y=-26,z=3,distance=0..4] run function surgame:died
execute in airworld as @a[gamemode=!creative,gamemode=!spectator,team=wait.sur,x=-46,y=-26,z=3,distance=0..4] run function surgame:join

# execute as @a[scores={use.skill=1..,cooldowntime=1..},team=play.zombie] at @s run title @s actionbar ["\u00a7c\u00a7l冷却中: ",{"score":{"objective": "cooldowntime","name": "@s"},"color":"yellow"},"\u00a7et"]
execute as @a[scores={cooldowntime=1..},team=play.zombie] at @s run scoreboard players remove @s cooldowntime 1



execute if score sur.state state matches 1.. in airworld run function surgame:tick


tag @a[tag=action.sneaking] remove action.sneaking
execute as @a[scores={sneaking=1..}] run tag @s add action.sneaking
execute as @a[scores={sneaking=1..}] run scoreboard players reset @s sneaking
execute if score desk.state state matches 1.. run function minecraft:desk/tick
# 商贾传奇：每 tick 动画/回合推进（棋盘在 lobby，仅活跃时执行）
execute in lobby if score merchant.state state matches 1..99 run function minecraft:merchant/tick
execute if score repel state matches 1..1 run function minecraft:repel/main
execute in killerworld if score twolf.state state matches 1.. run function minecraft:twolf/tick
scoreboard players add tick tick 1
execute if score tick tick matches 4 run function minecraft:seconds/1
execute if score tick tick matches 8 run function minecraft:seconds/2
execute if score tick tick matches 12 run function minecraft:seconds/3
execute if score tick tick matches 16 run function minecraft:seconds/4
execute if score tick tick matches 20.. run function minecraft:second
effect give @a[team=play.repel] minecraft:resistance 1 25 true
effect give @a[team=pw.wait] minecraft:resistance 1 25 true
effect give @a[team=car.wait] minecraft:resistance 1 25 true
effect give @a[team=wait.repel] minecraft:resistance 1 25 true
execute as @e[type=arrow,nbt={inGround:1b}] at @s run function minecraft:arrow_inground
execute as @e[type=trident,nbt={inGround:1b}] at @s run function minecraft:trident_inground
execute as @e[type=spectral_arrow,nbt={inGround:1b}] at @s run function minecraft:arrow_inground
# execute as @e[type=area_effect_cloud,tag=title] at @s run data modify
execute if score gametotal state matches 1.. run function minecraft:small_games/total/tick
# execute if score @a[team=wait.total] run function minecraft:small_games/total/tick
execute as @a[scores={use.egg=1..}] at @s run function playeruseegg
execute as @a[scores={use.snowball=1..}] at @s run function playerusesnowball

tag @a[tag=sneaking] remove sneaking
tag @a[scores={zombie.sneak=1..}] add sneaking
scoreboard players reset @a[tag=sneaking] zombie.sneak

execute as @a[tag=join.snow] in overworld at @s run function snow/join
tag @a[tag=join.snow] remove join.snow

effect give @a[team=wait.total] resistance 2 25 true
execute if score pw.state state matches 1.. run function minecraft:poolwar/tick
execute if score car.state state matches 1.. in parkourworld run function minecraft:car_race/tick
execute if score t_says.state state matches 1.. run function minecraft:t_says/tick
# execute if score pw.state state matches 1.. run function minecraft:poolwar/tick
execute as @a[tag=parkouring,team=!lobby] run function npark/cancel
execute as @a[tag=mazing,team=!lobby] run function maze/cancelnottp
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{park:1}}}}]

scoreboard players reset @a[scores={die=1..},tag=!bw.play] die

execute as @e[tag=getnbt,type=marker] at @s run function test/shownbt

execute if score hide2.state state matches 1.. run function minecraft:hide2/tick

execute in overworld as @a[x=137,y=89,z=-158,dx=2,dy=2,dz=2,gamemode=adventure] at @s run function hide2/died


scoreboard players reset @a[tag=!bw.play] bw.kill

execute in airworld positioned 413 -60 -383 as @a[distance=..2,gamemode=!creative] at @s run function hunger/died

execute as @e[type=minecart,tag=lobby.car] at @s if block ~ ~-1 ~ piston_head run data modify entity @s Motion[2] set value -1

execute if score sw.state state matches 1.. run function minecraft:cloud/tick
execute if score endwolf.state state matches 1.. run function endless_wolf/tick
execute as @a[team=play.sw,gamemode=adventure] at @s as @s[y=-70,dy=14] run kill @s
execute as @a[team=play.sw,gamemode=survival] at @s as @s[y=-70,dy=14] run kill @s

execute in airworld as @a[x=594,y=-44,z=345,dx=3,dy=5,dz=3,gamemode=!creative] at @s run function cloud/died

function dev/tick
function actions/main

execute in overworld positioned -376 54 624 as @a[gamemode=adventure,distance=..3] at @s run function endless_wolf/died

execute if score boom.state state matches 1.. run function minecraft:bomb/tick

execute if entity @a[tag=bw.player] run function minecraft:bedwars/tick
# 避免以前的状态不结束游戏
execute unless entity @a[tag=bw.player] unless score bw.state state matches 0 run function minecraft:bedwars/tick

execute if entity @a[tag=parkouring,team=lobby] run function minecraft:npark/tick
execute if entity @a[team=parkour] run function minecraft:lpark/tick
execute if entity @a[tag=mazing,team=lobby] run function minecraft:maze/tick
execute if score beli.state state matches 1.. run function minecraft:believer/tick
execute if score color.state state matches 1.. run function minecraft:color/tick
execute if score beli.state state matches 1.. run function minecraft:believer/second
execute if entity @a[team=job_pvp] run function minecraft:job_pvp/tick
execute if score killer.state state matches 1.. run function minecraft:killerever/tick
execute if score zombie.state state matches 1.. run function minecraft:zombieever/tick
scoreboard players reset @a[scores={zombie.hurt=1..}] zombie.hurt
execute if score duel.state state matches 1.. run function minecraft:duel/tick

scoreboard players reset @a[scores={JOBPVP.die=1..}] JOBPVP.die

execute if score hotpot.state state matches 1.. run function minecraft:hotpotever/tick
execute if score pillar.state state matches 1.. in airworld run function minecraft:pillar/tick
execute if score sheepwars.state state matches 1.. in airworld run function minecraft:sheepwars/tick


scoreboard players reset @a[scores={eat.goldapple=0..}] eat.goldapple
scoreboard players reset @a[scores={eat.glow=0..}] eat.glow

scoreboard players reset @a[scores={zombie.died=1..}] zombie.died

scoreboard players reset @a[scores={parkour=1..}] parkour

execute if score stronghold.state state matches 1.. in lobby run function stronghold/tick
execute if score blaze.state state matches 1.. in killerworld run function minecraft:blaze/tick

execute if score sneak.state state matches 1.. run function sneak/tick
execute if score pacman.state state matches 1.. run function pacman/tick
execute if score miner.state state matches 1.. in airworld run function miner/tick
execute if score mining.state state matches 1.. in airworld run function mining/tick
execute if score chair.state state matches 1.. in overworld run function chair/tick
execute if score random_parkour.state state matches 1.. in parkourworld run function random_parkour/tick
execute if score park.state state matches 1.. in parkourworld run function minecraft:parkourrace/tick
execute if score live.state state matches 1.. in overworld run function minecraft:live/tick
execute if score snow.state state matches 1.. in overworld run function minecraft:snow/tick
execute if score ballgame.state state matches 1.. in overworld run function minecraft:ballgame/tick
execute if score fishing.state state matches 1.. in overworld run function minecraft:fishing/tick
execute if score build_parkour.state state matches 1.. in parkourworld run function minecraft:build_parkour/tick
execute if score build_guess.state state matches 1.. in parkourworld run function minecraft:build_guess/tick
execute if score finder.state state matches 1.. in overworld run function minecraft:finder/tick
execute if score one_arrow.state state matches 1.. in overworld run function minecraft:one_arrow/tick
execute if score elytra.state state matches 1.. in parkourworld run function minecraft:elytra/tick
execute if score mutouren.state state matches 1.. in parkourworld run function minecraft:mutouren/tick
execute if score riptide.state state matches 1.. in parkourworld run function minecraft:riptide/tick
execute if score disaster.snow.state state matches 1.. in airworld run function minecraft:disaster/snow/tick
execute if score blockrace.state state matches 1.. in airworld run function minecraft:blockrace/tick
execute if score firstoutwins.state state matches 1.. in airworld run function minecraft:firstoutwins/tick
execute if score jumpice.state state matches 1.. in overworld run function minecraft:jumpice/tick
execute if score pigfight.state state matches 1.. in overworld run function minecraft:pigfight/tick
execute if score colorstorm.state state matches 1.. in overworld run function minecraft:colorstorm/tick
execute if score gemheist.state state matches 1.. in overworld run function minecraft:gemheist/tick
execute if score auction.state state matches 1.. in overworld run function minecraft:auction/tick
execute if score rhythm.state state matches 1.. in overworld run function minecraft:rhythm/tick
execute if score sweeper.state state matches 1.. in overworld run function minecraft:sweeper/tick
execute if score quizzer.state state matches 1.. in overworld run function minecraft:quizzer/tick
execute if score blueprint.state state matches 1.. in overworld run function minecraft:blueprint/tick
execute if score workshop.state state matches 1.. in overworld run function minecraft:workshop/tick
execute if score ranch.state state matches 1.. in overworld run function minecraft:ranch/tick
execute if score sculk.state state matches 1.. in overworld run function minecraft:sculk/tick
execute if score platform_drop.state state matches 1.. in overworld run function minecraft:platform_drop/tick
execute if score sunward.state state matches 1.. in overworld run function minecraft:sunward/tick
execute if score tail_tag.state state matches 1.. in overworld run function minecraft:tail_tag/tick
execute if score memory.state state matches 1.. in overworld run function minecraft:memory/tick
execute if score whack.state state matches 1.. in overworld run function minecraft:whack/tick
execute if score hole.state state matches 1.. in overworld run function minecraft:hole/tick
execute if score festival.state state matches 1.. in overworld run function minecraft:festival/tick

execute as @e[type=ender_dragon,tag=!dragon.flagged] run function minecraft:lock_dragon

function gun:main
