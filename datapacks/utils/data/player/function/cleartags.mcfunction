# ==================== 基础状态清理 ====================
# 属性清理
function player:reset_attributes

# 经验清理
xp set @s 0 levels
xp set @s 0 points

# 标题清理
title @s reset

# 重生点清理
execute in overworld run spawnpoint @s 188 120 26 0 0

# 进度初始化
advancement grant @s only egg
advancement grant @s only games
advancement grant @s only minigames
advancement grant @s only unbelievable

# 配方清理
recipe take @s *

# Boss栏重置
bossbar set minecraft:golf players @a[team=golf]
bossbar set stronghold players @a[team=stronghold]
bossbar set stronghold.boss players @a[team=stronghold]

# 末影箱清理
function player:empty_enderchest

# ==================== 末影珍珠清理 ====================
execute store result score temp.ender.p.0 temp run data get entity @s UUID[0]
execute store result score temp.ender.p.1 temp run data get entity @s UUID[1]
execute store result score temp.ender.p.2 temp run data get entity @s UUID[2]
execute store result score temp.ender.p.3 temp run data get entity @s UUID[3]
execute as @e[type=ender_pearl] if function player:checkenderpearl run kill @s

# ==================== 玩家标签清理 ====================
tag @s remove auction.high
tag @s remove auction.in
tag @s remove auction.ordered
tag @s remove auction.play
tag @s remove auction.rank.new
tag @s remove auction.ranked
tag @s remove auction.turn
tag @s remove ball.teama
tag @s remove ball.teamb
tag @s remove blaze.place.ok
tag @s remove blaze.player
tag @s remove blockrace.win
tag @s remove blueprint.dc.found
tag @s remove blueprint.pick
tag @s remove blueprint.played
tag @s remove blueprint.queued
tag @s remove blueprint.selftag
tag @s remove blueprint.session
tag @s remove blueprint.wave
tag @s remove boat.notinboat
tag @s remove boat.notinboats
tag @s remove boom.waittoplay
tag @s remove bowl.current
tag @s remove bowl.inplay
tag @s remove bowl.player
tag @s remove bowl.ranked
tag @s remove bowl.ranknow
tag @s remove bowl.rankpt
tag @s remove bowl.roundpt
tag @s remove bowl.win
tag @s remove build_guess.builder
tag @s remove build_guess.guesser
tag @s remove build_guess.guesser.win
tag @s remove build_parkour.builder
tag @s remove bw.armor
tag @s remove bw.attack
tag @s remove bw.bridge.started
tag @s remove bw.fasti
tag @s remove bw.fastii
tag @s remove bw.fhing
tag @s remove bw.jump
tag @s remove bw.killed_player
tag @s remove bw.play
tag @s remove bw.player
tag @s remove bw.scrolling
tag @s remove bw.shears
tag @s remove bw.show.target
tag @s remove bw.speed
tag @s remove bw.triggeredtrap
tag @s remove bw.was_killed
tag @s remove car.attached
tag @s remove car.band.1
tag @s remove car.band.2
tag @s remove car.band.3
tag @s remove car.band.4
tag @s remove car.band.5
tag @s remove car.finish
tag @s remove car.in.finish
tag @s remove car.picked
tag @s remove car.rank.pick
tag @s remove car.ranked
tag @s remove car.riding
tag @s remove car.slow.40
tag @s remove car.slow.50
tag @s remove chess.a
tag @s remove chess.b
tag @s remove chess.black
tag @s remove chess.c
tag @s remove chess.d
tag @s remove chess.white
tag @s remove chest.black
tag @s remove chest.white
tag @s remove colorstorm.blue
tag @s remove colorstorm.green
tag @s remove colorstorm.red
tag @s remove colorstorm.yellow
tag @s remove cuju.attack.target
tag @s remove cuju.hit.atk
tag @s remove cuju.hit.vic
tag @s remove cuju.holder
tag @s remove cuju.pass.target
tag @s remove cuju.player
tag @s remove cuju.shooter
tag @s remove cuju.tackle.last
tag @s remove cuju.tackle.victim
tag @s remove desk.russia.hitted
tag @s remove desk.russia.lock
tag @s remove desk.russia.nowround
tag @s remove dm.owner.cur
tag @s remove dm.victim
tag @s remove dm.victim.cur
tag @s remove elytra.win
tag @s remove elytra.win_true
tag @s remove endless.vampire
tag @s remove finder.click.ok
tag @s remove finder.clicker
tag @s remove finder.dead
tag @s remove finder.disp.done
tag @s remove finder.disp.pick
tag @s remove finder.hit.atk
tag @s remove finder.hit.choose
tag @s remove finder.hit.vic
tag @s remove finder.play
tag @s remove finder.rank.cur
tag @s remove finder.tobecalc
tag @s remove finder.win
tag @s remove firstoutwins.win
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.clicker
tag @s remove gemheist.dead
tag @s remove gemheist.hit.atk
tag @s remove gemheist.hit.choose
tag @s remove gemheist.hit.vic
tag @s remove gemheist.pick.ok
tag @s remove gemheist.play
tag @s remove gemheist.protect
tag @s remove gemheist.steal.ok
tag @s remove gemheist.stealcd
tag @s remove golf.waittoplay
tag @s remove hole.play
tag @s remove hole.tobecalc
tag @s remove hole.win
tag @s remove hole.life1
tag @s remove hole.life2
tag @s remove hole.life3
tag @s remove hole.out
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
tag @s remove hot.hit
tag @s remove hp.flag
tag @s remove job_pvp.died
tag @s remove killer.cold.near
tag @s remove killer.cold.warm
tag @s remove killer.keykill
tag @s remove killer.killer
tag @s remove killer.runner
tag @s remove killer.saver
tag @s remove live.nokiller
tag @s remove mazing
tag @s remove memory.clicker
tag @s remove memory.current
tag @s remove memory.cycle
tag @s remove memory.hasleft
tag @s remove memory.left.1
tag @s remove memory.left.2
tag @s remove memory.left.3
tag @s remove memory.play
tag @s remove memory.tobecalc
tag @s remove memory.win
tag @s remove merchant.alive
tag @s remove merchant.no_mini
tag @s remove merchant.pick
tag @s remove merchant.player
tag @s remove merchant.turn.now
tag @s remove merchant.win
tag @s remove miner.win
tag @s remove no_health
tag @s remove one_arrow.inv
tag @s remove pacman.nokiller
tag @s remove pacman.tobecalc
tag @s remove pacman.win
tag @s remove parkouring
tag @s remove platform_drop.disp.done
tag @s remove platform_drop.disp.pick
tag @s remove platform_drop.play
tag @s remove platform_drop.rank.cur
tag @s remove play.total
tag @s remove quizzer.answered
tag @s remove quizzer.dbg.viewer
tag @s remove quizzer.play
tag @s remove ranch.dead
tag @s remove ranch.play
tag @s remove ranch.protect
tag @s remove random_parkour.win
tag @s remove riptide.checkpoint
tag @s remove riptide.finish
tag @s remove riptide.in_cp
tag @s remove riptide.in_finish
tag @s remove sculk.dead
tag @s remove sculk.disp.done
tag @s remove sculk.disp.pick
tag @s remove sculk.escaped
tag @s remove sculk.gem.owner
tag @s remove sculk.play
tag @s remove sculk.rank.cur
tag @s remove stronghold.alive
tag @s remove sunward.atk
tag @s remove sunward.blue
tag @s remove sunward.clicker
tag @s remove sunward.def
tag @s remove sunward.play
tag @s remove sunward.red
tag @s remove sur.killedbyzom
tag @s remove sw.msg
tag @s remove sweeper.current
tag @s remove sweeper.play
tag @s remove sweeper.self
tag @s remove t_says.failed
tag @s remove t_says.finished
tag @s remove tail_tag.disp.done
tag @s remove tail_tag.disp.pick
tag @s remove tail_tag.has
tag @s remove tail_tag.hit.atk
tag @s remove tail_tag.hit.choose
tag @s remove tail_tag.hit.vic
tag @s remove tail_tag.play
tag @s remove tail_tag.prot
tag @s remove tail_tag.rank.cur
tag @s remove tail_tag.tmp.atk
tag @s remove tail_tag.tobecalc
tag @s remove tail_tag.win
tag @s remove tntwars.a
tag @s remove tntwars.b
tag @s remove total.sel.a
tag @s remove total.sel.b
tag @s remove touzi.team.a
tag @s remove touzi.team.b
tag @s remove wolf.acting
tag @s remove wolf.connected
tag @s remove wolf.fired
tag @s remove wolf.killed
tag @s remove wolf.lastprotected
tag @s remove wolf.poisoned
tag @s remove wolf.protected
tag @s remove wolf.rescued
tag @s remove wolf.white
tag @s remove whack.clicker
tag @s remove whack.play
tag @s remove whack.tobecalc
tag @s remove whack.win
tag @s remove festival.play
tag @s remove festival.win
tag @s remove festival.tobecalc
tag @s remove workshop.bingo.dbg
tag @s remove workshop.clicker
tag @s remove workshop.currank
tag @s remove workshop.gcur
tag @s remove workshop.gpool
tag @s remove workshop.g0
tag @s remove workshop.g1
tag @s remove workshop.g2
tag @s remove workshop.g3
tag @s remove workshop.g4
tag @s remove workshop.g5
tag @s remove workshop.g6
tag @s remove workshop.g7
tag @s remove workshop.g8
tag @s remove workshop.g9
tag @s remove workshop.g10
tag @s remove workshop.g11
tag @s remove workshop.g12
tag @s remove workshop.g13
tag @s remove workshop.g14
tag @s remove workshop.g15
tag @s remove car.bullet.cand
tag @s remove workshop.dbg.viewer
tag @s remove workshop.pick
tag @s remove workshop.played
tag @s remove workshop.queued
tag @s remove workshop.selftag
tag @s remove workshop.session
tag @s remove workshop.wave
tag @s remove zombie.nehelp

# ==================== 玩家计分板清理 ====================
scoreboard players reset @s auction.gold
scoreboard players reset @s auction.idx
scoreboard players reset @s auction.rank
scoreboard players reset @s auction.rnd
scoreboard players reset @s auction.wins
scoreboard players set @s blaze.dm.auto 0
scoreboard players set @s blaze.dm.cd.ring 0
scoreboard players set @s blaze.dm.cd.spear 0
scoreboard players set @s blaze.dm.job 0
scoreboard players reset @s blaze.dm.uid
scoreboard players reset @s blaze.job
scoreboard players reset @s blaze.pb
scoreboard players reset @s blaze.pt
scoreboard players reset @s blueprint.done
scoreboard players reset @s blueprint.idx
scoreboard players reset @s blueprint.q
scoreboard players reset @s blueprint.rank
scoreboard players reset @s blueprint.sample
scoreboard players reset @s blueprint.slot
scoreboard players reset @s blueprint.time
scoreboard players reset @s board
scoreboard players reset @s bowl.dist
scoreboard players reset @s bowl.order
scoreboard players reset @s bowl.pid
scoreboard players reset @s bowl.score
scoreboard players reset @s bw.armor
scoreboard players reset @s bw.axe
scoreboard players reset @s bw.bridge.count.wool
scoreboard players reset @s bw.pickaxe
scoreboard players reset @s bw.tmp.dm
scoreboard players reset @s bw.tmp.em
scoreboard players reset @s bw.tmp.gd
scoreboard players reset @s bw.tmp.ir
scoreboard players reset @s car.boost
scoreboard players reset @s car.cp
scoreboard players reset @s car.finish
scoreboard players reset @s car.rank
scoreboard players reset @s car.shield
scoreboard players reset @s car.slow
scoreboard players reset @s car.speed
scoreboard players reset @s car.uid
scoreboard players reset @s finder.rank
scoreboard players reset @s finder.respawn
scoreboard players reset @s finder.score
scoreboard players reset @s gemheist.code
scoreboard players reset @s gemheist.t
scoreboard players reset @s hide.breath
scoreboard players reset @s hide.cd.decoy
scoreboard players reset @s hide.cd.disguise
scoreboard players reset @s hide.cd.fly
scoreboard players reset @s hide.cd.gun
scoreboard players reset @s hide.cp
scoreboard players reset @s hide.down
scoreboard players reset @s hide.once
scoreboard players reset @s hide.ray
scoreboard players reset @s hide.rescue
scoreboard players reset @s hide.smoke
scoreboard players reset @s hide.sup
scoreboard players reset @s hide.surv
scoreboard players reset @s hide.survtime
scoreboard players reset @s hide.taunt
scoreboard players reset @s hide.tauntwin
scoreboard players reset @s killer.by
scoreboard players reset @s killer.cd
scoreboard players reset @s killer.cold
scoreboard players reset @s killer.points
scoreboard players reset @s merchant.coin
scoreboard players reset @s number
scoreboard players reset @s order
scoreboard players reset @s pickblack
scoreboard players reset @s pickblue
scoreboard players reset @s pickgreen
scoreboard players reset @s pickorange
scoreboard players reset @s pickpink
scoreboard players reset @s pickred
scoreboard players reset @s pickwhite
scoreboard players reset @s pickyellow
scoreboard players reset @s platform_drop.color
scoreboard players reset @s platform_drop.rank
scoreboard players reset @s platform_drop.score
scoreboard players reset @s platform_drop.spawn
scoreboard players reset @s player.board
scoreboard players reset @s quizzer.ans
scoreboard players reset @s quizzer.idx
scoreboard players reset @s quizzer.qscore
scoreboard players reset @s quizzer.rank
scoreboard players reset @s quizzer.total
scoreboard players reset @s ranch.t
scoreboard players reset @s sculk.death
scoreboard players reset @s sculk.gems
scoreboard players reset @s sculk.order
scoreboard players reset @s sculk.rank
scoreboard players reset @s sculk.respawn
scoreboard players reset @s sculk.respawn_sec
scoreboard players reset @s state
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger
scoreboard players reset @s sweeper.idx
scoreboard players reset @s sweeper.rank
scoreboard players reset @s sweeper.time
scoreboard players reset @s sweeper.total
scoreboard players reset @s workshop.cd
scoreboard players reset @s workshop.done
scoreboard players reset @s workshop.idx
scoreboard players reset @s workshop.q
scoreboard players reset @s workshop.rank
scoreboard players reset @s workshop.score
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.time

# ==================== 玩家进度清理 ====================
advancement revoke @s only finder/collect/bee_sting
advancement revoke @s only finder/collect/harvest_bottle
advancement revoke @s only finder/collect/harvest_shears
advancement revoke @s only finder/collect/pvp_hit
advancement revoke @s only finder/collect/pvp_hurt
advancement revoke @s only minecraft:car_race/use_boost
advancement revoke @s only minecraft:car_race/use_homing
advancement revoke @s only minecraft:car_race/use_return
advancement revoke @s only minecraft:car_race/use_shield
advancement revoke @s only minecraft:car_race/use_smoke
advancement revoke @s only minecraft:car_race/use_trap
advancement revoke @s only minecraft:riptide/use_reset
advancement revoke @s only ranch/player_hurt_by_mob_heavy
advancement revoke @s only ranch/player_hurt_by_mob_light
advancement revoke @s only sculk/mob_hit_heavy
advancement revoke @s only sculk/mob_hit_light
advancement revoke @s only sculk/use_fire_charge
advancement revoke @s only sculk/warden_melee
advancement revoke @s only sculk/warden_sonic
advancement revoke @s only tail_tag/hit_atk
advancement revoke @s only tail_tag/hit_vic
advancement revoke @s only festival/firework_hit
