# attributes 清理
function player:reset_attributes
# 标签清理
tag @s remove bw.fhing
tag @s remove bw.scrolling
tag @s remove total.sel.a
tag @s remove total.sel.b
tag @s remove elytra.win
tag @s remove blockrace.win
tag @s remove elytra.win_true
tag @s remove boom.waittoplay
tag @s remove one_arrow.inv
tag @s remove golf.waittoplay
tag @s remove bw.bridge.started
tag @s remove sw.msg
tag @s remove live.nokiller
tag @s remove chess.a
tag @s remove chess.b
tag @s remove chess.c
tag @s remove chess.d

tag @s remove t_says.finished
tag @s remove t_says.failed

tag @s remove chess.white
tag @s remove chest.white
tag @s remove chess.black
tag @s remove chest.black
tag @s remove miner.win
tag @s remove wolf.acting
tag @s remove random_parkour.win
tag @s remove hp.flag
tag @s remove bw.was_killed
tag @s remove bw.killed_player
tag @s remove hot.hit
tag @s remove wolf.protected
tag @s remove wolf.killed
tag @s remove wolf.fired
tag @s remove wolf.poisoned
tag @s remove wolf.rescued
tag @s remove wolf.lastprotected
tag @s remove wolf.acting
tag @s remove wolf.white
tag @s remove wolf.connected
tag @s remove sur.killedbyzom
tag @s remove bw.play
tag @s remove bw.player
tag @s remove bw.scrolling
tag @s remove boat.notinboats
tag @s remove play.total
tag @s remove boat.notinboat
tag @s remove tntwars.a
tag @s remove tntwars.b
tag @s remove touzi.team.a
tag @s remove touzi.team.b
tag @s remove endless.vampire
tag @s remove ball.teama
tag @s remove ball.teamb
tag @s remove killer.killer
tag @s remove killer.runner
tag @s remove killer.saver
tag @s remove no_health
tag @s remove parkouring
tag @s remove stronghold.alive
tag @s remove bw.show.target
tag @s remove merchant.alive
tag @s remove firstoutwins.win

# title 清理
title @s reset
# 末影珍珠清理
execute store result score temp.ender.p.0 temp run data get entity @s UUID[0]
execute store result score temp.ender.p.1 temp run data get entity @s UUID[1]
execute store result score temp.ender.p.2 temp run data get entity @s UUID[2]
execute store result score temp.ender.p.3 temp run data get entity @s UUID[3]

execute as @e[type=ender_pearl] if function player:checkenderpearl run kill @s
# 其他清理
xp set @s 0 levels
xp set @s 0 points

execute in overworld run spawnpoint @s 188 120 26 0 0

advancement grant @s only minigames
advancement grant @s only egg
advancement grant @s only games
advancement grant @s only unbelievable

scoreboard players reset @s bw.bridge.count.wool

recipe take @s *

title @s reset

bossbar set minecraft:golf players @a[team=golf]
bossbar set stronghold players @a[team=stronghold]
bossbar set stronghold.boss players @a[team=stronghold]

scoreboard players reset @s player.board
tag @s remove merchant.player
tag @s remove desk.russia.lock
tag @s remove desk.russia.hitted
tag @s remove desk.russia.nowround
scoreboard players reset @s order
tag @s remove pacman.nokiller
tag @s remove pacman.tobecalc
tag @s remove merchant.win
tag @s remove merchant.no_mini

tag @s remove pacman.win
tag @s remove job_pvp.died
tag @s remove bw.triggeredtrap
tag @s remove merchant.turn.now
scoreboard players reset @s merchant.coin
tag @s remove merchant.pick
tag @s remove build_parkour.builder
tag @s remove build_guess.guesser
tag @s remove build_guess.builder
tag @s remove build_guess.guesser.win


scoreboard players reset @s bw.tmp.ir
scoreboard players reset @s bw.tmp.gd
scoreboard players reset @s bw.tmp.dm
scoreboard players reset @s bw.tmp.em
scoreboard players reset @s bw.axe
scoreboard players reset @s bw.pickaxe
scoreboard players reset @s bw.armor
scoreboard players reset @s pickblue
scoreboard players reset @s pickgreen
scoreboard players reset @s pickred
scoreboard players reset @s pickyellow
scoreboard players reset @s pickorange
scoreboard players reset @s pickpink
scoreboard players reset @s pickwhite
scoreboard players reset @s pickblack
tag @s remove bw.attack
tag @s remove bw.armor
tag @s remove bw.speed
tag @s remove bw.jump
tag @s remove bw.fasti
tag @s remove bw.fastii
tag @s remove bw.shears
tag @s remove killer.cold.near
tag @s remove killer.cold.warm
tag @s remove killer.keykill

execute as @s run function player:empty_enderchest

recipe take @s *

tag @s remove zombie.nehelp
tag @s remove parkouring
tag @s remove mazing
tag @s remove play.total

scoreboard players reset @s killer.by
scoreboard players reset @s bw.tmp.dm
scoreboard players reset @s bw.tmp.em
scoreboard players reset @s bw.tmp.ir
scoreboard players reset @s bw.tmp.gd

# 密室杀手：临时计分状态（冷却 / 本局得分）
scoreboard players reset @s killer.cd
scoreboard players reset @s killer.points
scoreboard players reset @s killer.cold

# 躲猫猫
scoreboard players reset @s hide.cp
scoreboard players reset @s hide.surv
scoreboard players reset @s hide.survtime
scoreboard players reset @s hide.down
scoreboard players reset @s hide.rescue
scoreboard players reset @s hide.sup
scoreboard players reset @s hide.taunt
scoreboard players reset @s hide.tauntwin
scoreboard players reset @s hide.breath
scoreboard players reset @s hide.once
scoreboard players reset @s hide.smoke
scoreboard players reset @s hide.ray
scoreboard players reset @s hide.cd.disguise
scoreboard players reset @s hide.cd.decoy
scoreboard players reset @s hide.cd.fly
scoreboard players reset @s hide.cd.gun

# 密室杀手：中途退出会残留的半持久标签（加完当 tick 就删的临时标签不在这里）
tag @s remove killer.keykill

# 色彩风暴：阵营标签
tag @s remove colorstorm.red
tag @s remove colorstorm.blue
tag @s remove colorstorm.yellow
tag @s remove colorstorm.green

# 宝石大劫案：玩家状态标签与计分项
# 中途离开（回大厅等）且仍携带赃物时，先按掉线归还被偷方，再清理标签与计分项
execute if entity @s[tag=gemheist.carry.stolen] if score gemheist.state state matches 3..99 run function minecraft:gemheist/gem/recover_logout
tag @s remove gemheist.play
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.dead
tag @s remove gemheist.protect
tag @s remove gemheist.clicker
tag @s remove gemheist.pick.ok
tag @s remove gemheist.steal.ok
tag @s remove gemheist.hit.atk
tag @s remove gemheist.hit.vic
tag @s remove gemheist.hit.choose
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code

# 盲盒拍卖会：中途离场先归档并退出当前轮，再清理标签与计分项
execute if score auction.state state matches 2..99 if entity @s[tag=auction.play] run function minecraft:auction/leave
tag @s remove auction.play
tag @s remove auction.in
tag @s remove auction.high
tag @s remove auction.turn
tag @s remove auction.ordered
tag @s remove auction.ranked
tag @s remove auction.rank.new
scoreboard players reset @s auction.gold
scoreboard players reset @s auction.rank
scoreboard players reset @s auction.idx
scoreboard players reset @s auction.rnd
scoreboard players reset @s auction.wins

# 方块扫雷：玩家状态标签、计分项与操作物品
clear @s *[custom_data~{sweeper_tool:1}]
clear @s *[custom_data~{sweeper_tool:2}]
clear @s *[custom_data~{sweeper_guide:1}]
tag @s remove sweeper.play
tag @s remove sweeper.current
tag @s remove sweeper.self
scoreboard players reset @s sweeper.idx
scoreboard players reset @s sweeper.rank
scoreboard players reset @s sweeper.total
scoreboard players reset @s sweeper.time

# 方块问答王：中途离场先归档总分并退出当前对局，再清理回答物品、标签与计分项
execute if score quizzer.state state matches 2..99 if entity @s[tag=quizzer.play] run function minecraft:quizzer/leave
clear @s *[custom_data~{quizzer_ans:1}]
clear @s *[custom_data~{quizzer_ans:2}]
clear @s *[custom_data~{quizzer_ans:3}]
clear @s *[custom_data~{quizzer_ans:4}]
tag @s remove quizzer.play
tag @s remove quizzer.answered
tag @s remove quizzer.dbg.viewer
scoreboard players reset @s quizzer.idx
scoreboard players reset @s quizzer.total
scoreboard players reset @s quizzer.ans
scoreboard players reset @s quizzer.qscore
scoreboard players reset @s quizzer.rank

# 蓝图筑造：中途离场先归档并退出当前波次/队列，再清理标签、计分项与材料
execute if score blueprint.state state matches 1..99 if entity @s[tag=blueprint.session] run function minecraft:blueprint/leave
clear @s *[custom_data~{blueprint_block:1}]
tag @s remove blueprint.session
tag @s remove blueprint.wave
tag @s remove blueprint.queued
tag @s remove blueprint.played
tag @s remove blueprint.pick
tag @s remove blueprint.dc.found
tag @s remove blueprint.selftag
scoreboard players reset @s blueprint.idx
scoreboard players reset @s blueprint.slot
scoreboard players reset @s blueprint.done
scoreboard players reset @s blueprint.time
scoreboard players reset @s blueprint.sample
scoreboard players reset @s blueprint.rank
scoreboard players reset @s blueprint.q

# 工坊大师：中途离场先归档并退出当前波次/队列，再清理标签与计分项
execute if score workshop.state state matches 1..99 if entity @s[tag=workshop.session] run function minecraft:workshop/leave
tag @s remove workshop.session
tag @s remove workshop.wave
tag @s remove workshop.queued
tag @s remove workshop.played
tag @s remove workshop.pick
tag @s remove workshop.clicker
tag @s remove workshop.selftag
tag @s remove workshop.currank
tag @s remove workshop.dbg.viewer
scoreboard players reset @s workshop.idx
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.done
scoreboard players reset @s workshop.score
scoreboard players reset @s workshop.time
scoreboard players reset @s workshop.rank
scoreboard players reset @s workshop.q
scoreboard players reset @s workshop.cd

# 兽圈争霸：中途离场清理玩家标签、计分项、武器与进度
clear @s *[custom_data~{ranch_weapon:1}]
clear @s *[custom_data~{ranch_peace:1}]
clear @s *[custom_data~{ranch_stealth:1}]
tag @s remove ranch.play
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
advancement revoke @s only ranch/player_hurt_by_mob_light
advancement revoke @s only ranch/player_hurt_by_mob_heavy


# 幽匿潜行：中途离场清理玩家标签、计分项与进度
execute if score sculk.state state matches 1..99 if entity @s[tag=sculk.play] run function minecraft:sculk/leave
tag @s remove sculk.play
tag @s remove sculk.escaped
tag @s remove sculk.dead
tag @s remove sculk.gem.owner
tag @s remove sculk.rank.cur
tag @s remove sculk.disp.done
tag @s remove sculk.disp.pick
scoreboard players reset @s sculk.gems
scoreboard players reset @s sculk.order
scoreboard players reset @s sculk.rank
scoreboard players reset @s sculk.respawn
scoreboard players reset @s sculk.death
advancement revoke @s only sculk/warden_melee
advancement revoke @s only sculk/warden_sonic
advancement revoke @s only sculk/mob_hit_heavy
advancement revoke @s only sculk/mob_hit_light
advancement revoke @s only sculk/use_fire_charge
clear @s *[custom_data~{sculk_fire_charge:1b}]
clear @s *[custom_data~{sculk_weapon:1b}]

# 烽火燎原：中途离场清理职业物品、状态与放置物 marker
execute if entity @s[tag=blaze.player] run function minecraft:blaze/place/cleanup
execute if score blaze.special state matches 3 if entity @s[tag=blaze.player] run function minecraft:blaze/dm/cleanup
execute if score @s blaze.dm.job matches 1.. run function minecraft:blaze/dm/reset_player
execute if entity @s[tag=blaze.player] run function minecraft:blaze/leave
tag @s remove blaze.player
tag @s remove blaze.place.ok
scoreboard players reset @s blaze.job
scoreboard players reset @s blaze.pb
scoreboard players reset @s blaze.pt
scoreboard players reset @s number
tag @s remove dm.victim
tag @s remove dm.victim.cur
tag @s remove dm.owner.cur
scoreboard players set @s blaze.dm.job 0
scoreboard players set @s blaze.dm.auto 0
scoreboard players set @s blaze.dm.cd.ring 0
scoreboard players set @s blaze.dm.cd.spear 0
scoreboard players reset @s blaze.dm.uid

# 掉落：中途离场清理玩家标签、计分、头饰与状态
execute if entity @s[tag=platform_drop.play] run item replace entity @s armor.head with air
execute if entity @s[tag=platform_drop.play] run function minecraft:platform_drop/leave
execute if entity @s[team=platform_drop] run item replace entity @s armor.head with air
tag @s remove platform_drop.play
tag @s remove platform_drop.rank.cur
tag @s remove platform_drop.disp.done
tag @s remove platform_drop.disp.pick
scoreboard players reset @s platform_drop.score
scoreboard players reset @s platform_drop.rank
scoreboard players reset @s platform_drop.color
scoreboard players reset @s platform_drop.spawn


# 蹴鞠：玩家状态标签与持弓物品
execute if score ballgame.type board matches 3 if score ballgame.state state matches 1..99 if entity @s[tag=cuju.holder] run function minecraft:ballgame/cuju/leave
tag @s remove cuju.player
tag @s remove cuju.holder
tag @s remove cuju.hit.atk
tag @s remove cuju.hit.vic
tag @s remove cuju.attack.target
tag @s remove cuju.shooter
tag @s remove cuju.tackle.last
tag @s remove cuju.tackle.victim
tag @s remove cuju.pass.target
clear @s *[custom_data~{cuju_bow:1}]
clear @s *[custom_data~{cuju_arrow:1}]

# 室内滚球：清理玩家标签、计分与矛
tag @s remove bowl.player
tag @s remove bowl.inplay
tag @s remove bowl.current
tag @s remove bowl.win
tag @s remove bowl.roundpt
tag @s remove bowl.ranknow
tag @s remove bowl.ranked
tag @s remove bowl.rankpt
scoreboard players reset @s bowl.score
scoreboard players reset @s bowl.pid
scoreboard players reset @s bowl.order
scoreboard players reset @s bowl.dist

# 收集类游戏（finder）：中途离场清理玩家标签、计分、物品与进度
tag @s remove finder.play
tag @s remove finder.dead
tag @s remove finder.clicker
tag @s remove finder.click.ok
tag @s remove finder.hit.atk
tag @s remove finder.hit.vic
tag @s remove finder.hit.choose
tag @s remove finder.rank.cur
tag @s remove finder.disp.done
tag @s remove finder.disp.pick
tag @s remove finder.win
tag @s remove finder.tobecalc
scoreboard players reset @s finder.score
scoreboard players reset @s finder.rank
scoreboard players reset @s finder.respawn
advancement revoke @s only finder/collect/harvest_bottle
advancement revoke @s only finder/collect/harvest_shears
advancement revoke @s only finder/collect/bee_sting
advancement revoke @s only finder/collect/pvp_hit
advancement revoke @s only finder/collect/pvp_hurt

# 阳光守卫战：中途离场先退出当前对局并清理玩家物品、标签、计分、属性、经验
execute if score sunward.state state matches 1..99 if entity @s[tag=sunward.play] run function minecraft:sunward/leave
tag @s remove sunward.play
tag @s remove sunward.red
tag @s remove sunward.blue
tag @s remove sunward.def
tag @s remove sunward.atk
tag @s remove sunward.clicker
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger
attribute @s minecraft:attack_damage modifier remove sunward.noattack
clear @s *[custom_data~{sunward_item:1}]
experience set @s 0 levels
experience set @s 0 points

# 激流回旋：中途离场先退出当前对局并清理玩家物品、靴子、标签与计分/进度
execute if score riptide.state state matches 1..99 if entity @s[team=riptide] run function minecraft:riptide/leave
tag @s remove riptide.in_finish
tag @s remove riptide.in_cp
tag @s remove riptide.checkpoint
tag @s remove riptide.finish
clear @s *[custom_data~{riptide_tool:1}]
clear @s *[custom_data~{riptide_reset:1}]
advancement revoke @s only minecraft:riptide/use_reset

# 赛车：中途离场先退出当前对局并清理玩家物品、标签、计分与进度
execute if score car.state state matches 1..99 if entity @s[team=car.play] run function minecraft:car_race/leave
tag @s remove car.finish
tag @s remove car.ranked
tag @s remove car.rank.pick
tag @s remove car.in.finish
tag @s remove car.riding
tag @s remove car.slow.50
tag @s remove car.slow.40
clear @s *[custom_data~{car_return:1}]
clear @s *[custom_data~{car_item:"boost"}]
clear @s *[custom_data~{car_item:"shield"}]
clear @s *[custom_data~{car_item:"trap"}]
clear @s *[custom_data~{car_item:"homing"}]
clear @s *[custom_data~{car_item:"smoke"}]
scoreboard players reset @s car.cp
scoreboard players reset @s car.finish
scoreboard players reset @s car.rank
scoreboard players reset @s car.boost
scoreboard players reset @s car.shield
scoreboard players reset @s car.slow
scoreboard players reset @s car.uid
advancement revoke @s only minecraft:car_race/use_return
advancement revoke @s only minecraft:car_race/use_boost
advancement revoke @s only minecraft:car_race/use_shield
advancement revoke @s only minecraft:car_race/use_trap
advancement revoke @s only minecraft:car_race/use_homing
advancement revoke @s only minecraft:car_race/use_smoke
