##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 

tellraw @a ["§b§l[Gamom Datapacks] §aReloaded successfully ! §e[Language: 简体中文]"]
function version/version_storage
function minecraft:bedwars/setup
function minecraft:team/setup
function minecraft:t_says/setup
bossbar remove boom
bossbar add boom "拆弹达人"
bossbar set boom name '\u00a7a拆弹达人 \u00a78| \u00a7b欢迎游玩'
bossbar set boom color green
bossbar set boom max 420
bossbar set boom value 420

scoreboard objectives add board dummy "常态计分板"
scoreboard objectives add tick dummy "时间计分板"
scoreboard objectives add state dummy "状态计分板"
scoreboard objectives add number dummy "小游戏计分板"

scoreboard objectives remove bw.bridge.place.wool
scoreboard objectives remove bw.bridge.count.wool
scoreboard objectives add bw.bridge.place.wool minecraft.used:minecraft.white_wool
scoreboard objectives add bw.bridge.count.wool dummy

# 赛车
scoreboard objectives add car.speed dummy "赛车|速度"
scoreboard objectives add car.cp dummy "赛车|检查点进度"
scoreboard objectives add car.finish dummy "赛车|完赛顺序"
scoreboard objectives add car.rank dummy "赛车|名次"
scoreboard objectives add car.boost dummy "赛车|冲刺剩余刻"
scoreboard objectives add car.shield dummy "赛车|护盾剩余刻"
scoreboard objectives add car.slow dummy "赛车|减速剩余刻"
scoreboard objectives add car.pt dummy "赛车|道具/陷阱/追踪弹计时"
scoreboard objectives add car.uid dummy "赛车|实体标识"
function minecraft:car_race/setup
scoreboard objectives remove bw.tmp.ir
scoreboard objectives remove bw.tmp.gd
scoreboard objectives remove blaze.trigger
scoreboard objectives add blaze.trigger trigger
scoreboard objectives add blaze.job dummy
scoreboard objectives add blaze.pb dummy
scoreboard objectives add blaze.pt dummy
scoreboard objectives add blaze.dm.uid dummy
scoreboard objectives add blaze.dm.owner dummy
scoreboard objectives add blaze.dm.life dummy
scoreboard objectives add blaze.dm.fuse dummy
scoreboard objectives add blaze.dm.job dummy
scoreboard objectives add blaze.dm.auto dummy
scoreboard objectives add blaze.dm.cd.ring dummy
scoreboard objectives add blaze.dm.cd.spear dummy
scoreboard objectives add blaze.dm.count dummy
scoreboard objectives remove bw.tmp.dm
scoreboard objectives remove bw.tmp.em
scoreboard objectives add bw.tmp.ir dummy
scoreboard objectives add bw.tmp.gd dummy
scoreboard objectives add bw.tmp.dm dummy
scoreboard objectives add bw.tmp.em dummy
# 爆炸模拟（cmdtnt）：状态存在标记实体自身，同一刻多次爆炸互不干扰
scoreboard objectives remove cmdtnt.x
scoreboard objectives remove cmdtnt.y
scoreboard objectives remove cmdtnt.range
scoreboard objectives remove cmdtnt.go
scoreboard objectives remove cmdtnt.age
scoreboard objectives add cmdtnt.x dummy
scoreboard objectives add cmdtnt.y dummy
scoreboard objectives add cmdtnt.range dummy
scoreboard objectives add cmdtnt.go dummy
scoreboard objectives add cmdtnt.age dummy
# 起床战争道具：回城卷轴 / 救援平台 / 速建防御塔（临时变量 + 道具自身状态）
scoreboard objectives remove bw.tmp.ok
scoreboard objectives remove bw.tmp.p
scoreboard objectives remove bw.tmp.x
scoreboard objectives remove bw.tmp.y
scoreboard objectives remove bw.tmp.z
scoreboard objectives add bw.tmp.ok dummy
scoreboard objectives add bw.tmp.p dummy
scoreboard objectives add bw.tmp.x dummy
scoreboard objectives add bw.tmp.y dummy
scoreboard objectives add bw.tmp.z dummy
scoreboard objectives remove bw.scroll.t
scoreboard objectives remove bw.scroll.x
scoreboard objectives remove bw.scroll.y
scoreboard objectives remove bw.scroll.z
scoreboard objectives add bw.scroll.t dummy
scoreboard objectives add bw.scroll.x dummy
scoreboard objectives add bw.scroll.y dummy
scoreboard objectives add bw.scroll.z dummy
scoreboard objectives remove bw.pf.t
scoreboard objectives add bw.pf.t dummy
# 速建防御塔用「放下生物蛋」的统计来确认是谁放的（正常路径靠它，兜底见 item/tower_place_fallback）
scoreboard objectives remove bw.tower.use
scoreboard objectives add bw.tower.use minecraft.used:minecraft.zombie_spawn_egg
# 铁傀儡守卫：同样用「放下生物蛋」的统计认放置者（兜底见 item/golem_owner）
scoreboard objectives remove bw.golem.use
scoreboard objectives add bw.golem.use minecraft.used:minecraft.iron_golem_spawn_egg
# 旧全局「雪球 -> 火球」机制已移除，清理历史遗留的 fireball 计分项
scoreboard objectives remove fireball
# 蠹虫雪球：投掷雪球时触发（照搭桥蛋的 use.egg）
scoreboard objectives remove use.snowball
scoreboard objectives add use.snowball used:minecraft.snowball
# 职业模式：「职业选择」道具走 consumable + 进度 minecraft:bedwars/class_select 触发
#（右击空气时 minecraft.used:<物品> 统计不触发，所以不能用统计）
# 对话框里的按钮用 /trigger 回传选择（1 战士 / 2 弓箭手 / 3 建筑师 / 4 矿工）
scoreboard objectives remove bw.class.pick
scoreboard objectives add bw.class.pick trigger "起床|职业选择"
# 丢出「职业选择」道具时，靠这个统计找到是谁丢的
scoreboard objectives remove bw.class.drop
scoreboard objectives add bw.class.drop minecraft.dropped:minecraft.paper
scoreboard objectives remove bw.class.tmp
scoreboard objectives add bw.class.tmp dummy
scoreboard objectives remove bw.class
scoreboard objectives add bw.class dummy "起床|职业"
# 追踪指南针：队伍选择 dialog 的按钮用 /trigger 回传（1 红 / 2 蓝 / 3 黄 / 4 绿）
scoreboard objectives remove bw.track.pick
scoreboard objectives add bw.track.pick trigger "起床|追踪指南针"
# 魔法牛奶 / 无敌卷轴 的剩余秒数
scoreboard objectives remove bw.milk.t
scoreboard objectives add bw.milk.t dummy
scoreboard objectives remove bw.invul.t
scoreboard objectives add bw.invul.t dummy
scoreboard objectives remove use.egg
scoreboard objectives remove bw.team
scoreboard objectives remove snow.tick
scoreboard objectives add snow.tick dummy "Snow: TNTRUN block Time"
scoreboard objectives add bw.team dummy "起床|队伍选择"
scoreboard objectives remove music_trigger

scoreboard objectives add ingameid dummy "游戏内ID"
scoreboard objectives add merchant.coin dummy "\u00a7b\u00a7l商贾传奇 \u00a7e金钱"
# 商贾传奇：状态/动画/嵌套隔离计分项（只 add，/reload 保留进行中对局）
scoreboard players add merchant.state state 0
scoreboard players add merchant.minigame state 0
scoreboard players add merchant.cycle state 0
scoreboard players add merchant.cycle.started state 0
scoreboard players add merchant.cycle.played state 0
scoreboard objectives add merchant.npc.age dummy "\u00a7b\u00a7l商贾传奇 \u00a7eNPC动画"
scoreboard objectives add merchant.npc.pt dummy "\u00a7b\u00a7l商贾传奇 \u00a7eNPC粒子"
scoreboard objectives add merchant.fx.age dummy "\u00a7b\u00a7l商贾传奇 \u00a7e飘字"
scoreboard objectives add use.egg used:minecraft.egg
# 动作
scoreboard objectives remove action.jump
scoreboard objectives add action.jump minecraft.custom:minecraft.jump "动作|Jump"
scoreboard objectives remove action.sneak
scoreboard objectives add action.sneak minecraft.custom:minecraft.sneak_time "动作|Sneak"
scoreboard objectives remove action.walk
scoreboard objectives add action.walk minecraft.custom:minecraft.walk_one_cm "动作|Walk"
scoreboard objectives remove action.sprint
scoreboard objectives add action.sprint minecraft.custom:minecraft.sprint_one_cm "动作|Sprint"

scoreboard objectives remove level
scoreboard objectives remove sneaking
scoreboard objectives add sneaking minecraft.custom:minecraft.sneak_time
scoreboard objectives add level level
scoreboard objectives remove zombie.villager.click
scoreboard objectives add zombie.villager.click minecraft.custom:minecraft.talked_to_villager
scoreboard objectives remove hurt.1
scoreboard objectives add hurt.1 minecraft.custom:minecraft.damage_taken
scoreboard objectives remove cooldowntime
scoreboard objectives add cooldowntime dummy ["冷却时间"]
scoreboard objectives remove zombie.hurt
scoreboard objectives add zombie.hurt minecraft.custom:damage_dealt "Zombie Damage"
scoreboard objectives remove spec
scoreboard objectives add spec trigger ["\u00a77全局旁观者操作"]
scoreboard objectives remove quickplay
scoreboard objectives add quickplay trigger "快速加入"
scoreboard objectives add music_trigger trigger "音乐操作"
# 密室杀手：手枪手动冷却
scoreboard objectives remove killer.cd
scoreboard objectives add killer.cd dummy "密室杀手枪冷却"
# 密室杀手：击杀者记录（值 = 击杀者的 park.uuid）
scoreboard objectives remove killer.by
scoreboard objectives add killer.by dummy "密室杀手击杀者"
# 密室杀手：小游戏派对本局得分（杀手 获胜3+存活1；平民 获胜2+存活1+击杀过杀手1，上限 4）
scoreboard objectives remove killer.points
scoreboard objectives add killer.points dummy "密室杀手本局得分"
# 旧版自动兑换计分板清理（现改为按背包武器数量限制）
scoreboard objectives remove killer.exchange
# 密室杀手：巨树度假村机关状态已改用 board，清理旧 objective
scoreboard objectives remove killer.door
# 密室杀手：一次性道具计时
scoreboard objectives remove killer.util
scoreboard objectives add killer.util dummy "密室杀手道具计时"
# 密室杀手：雪山村庄寒冷机制
scoreboard objectives remove killer.cold
scoreboard objectives add killer.cold dummy "密室杀手寒冷值"
scoreboard objectives remove killer.cold.cd
scoreboard objectives add killer.cold.cd dummy "密室杀手冻僵冷却"
# 密室杀手：飞刀上一 tick 坐标（按飞刀箭实体存储，用于线段命中判定）
scoreboard objectives remove killer.knife.x
scoreboard objectives add killer.knife.x dummy "密室杀手飞刀上一tick X"
scoreboard objectives remove killer.knife.y
scoreboard objectives add killer.knife.y dummy "密室杀手飞刀上一tick Y"
scoreboard objectives remove killer.knife.z
scoreboard objectives add killer.knife.z dummy "密室杀手飞刀上一tick Z"
# 密室杀手：空剑可用次数（0/1，击杀平民/侦探可补回，最多 1 次）
scoreboard objectives remove killer.knife.charge
scoreboard objectives add killer.knife.charge dummy "密室杀手空剑可用次数"

scoreboard objectives add globle.game dummy "游戏ID，用于玩家重新加入"

scoreboard objectives add old dummy "老玩家检测"
# game.total globle.game = globle globle.game
scoreboard objectives remove hub
scoreboard objectives remove rejoin
scoreboard objectives add hub trigger "\u00a7b回城操作"
scoreboard objectives add rejoin trigger "\u00a7e重新加入游戏操作"
# 小游戏派对：跳过当前游戏投票（/trigger total.skip）
scoreboard objectives remove total.skip
scoreboard objectives add total.skip trigger "跳过当前游戏"
scoreboard objectives remove xp
scoreboard objectives add xp level "经验等级"
scoreboard objectives remove temp
scoreboard objectives add temp dummy "\u00a7c临时变量"
bossbar remove minecraft:battle
bossbar add minecraft:battle "BATTLE GAME"
bossbar set minecraft:battle color green
bossbar set minecraft:battle max 60

bossbar set minecraft:battle value 0
# 密室杀手：回合倒计时 bossbar
bossbar remove killerever:timer
bossbar add killerever:timer "密室杀手"
bossbar set killerever:timer color red
bossbar set killerever:timer style progress
bossbar set killerever:timer max 16
bossbar set killerever:timer value 0
bossbar set killerever:timer players
bossbar set killerever:timer players @a[team=play.killer]
# function selfcheck/check
say §b§l若您是第一次使用此地图，请管理员（或者控制台）先运行 §6/function selfcheck/check §b§l检查兼容情况。§a(建议在有玩家的情况下测试)
say 建议您安装 https://modrinth.com/mod/speech-manager-by-command-scoreboard 模组（仅需服务端），即可在需要的时候控制玩家说话，提升游戏体验感。
function minecraft:version/version1
function minecraft:version/gamev
# say §b§l若您是第一次使用此地图，请管理员（或者控制台）先运行 §6/function selfcheck/check §b§l查看兼容情况。
# 狗屎ojang，改机制，新版defaultgamemode会同步改所有玩家游戏模式
# defaultgamemode survival
# function inits/reset_random
# function inits/resetuuid
kill @e[tag=lobby.car,type=minecart]

# scoreboard objectives remove leave
scoreboard objectives add leave minecraft.custom:minecraft.leave_game "退出游戏"
# MOD：
## 0 for nothing; 1 ban other team; 2 ban own team; 4 ban /shout
scoreboard players set wait.wolfpeople BAMBOO_MOD_SAYING 0
scoreboard players set wolfpeople BAMBOO_MOD_SAYING 0
scoreboard players set bw.blue BAMBOO_MOD_SAYING 2
scoreboard players set bw.wait BAMBOO_MOD_SAYING 2
scoreboard players set bw.green BAMBOO_MOD_SAYING 2
scoreboard players set bw.yellow BAMBOO_MOD_SAYING 2
scoreboard players set bw.red BAMBOO_MOD_SAYING 2
bossbar set minigames:bedwars players @a[tag=bw.player]

gamerule elytra_movement_check false
gamerule player_movement_check false

scoreboard objectives add touzi.count dummy "还能刷新几次骰子"

execute unless score hunger.state state matches 1.. run execute in airworld run forceload remove all

kill @e[type=firework_rocket]
kill @e[type=fireball]
# kill @e[type=item]
difficulty normal

gamerule max_block_modifications 1145141
gamerule max_command_forks 1145141
gamerule max_command_sequence_length 1145141

scoreboard players reset * bw.board

# 队伍数量开关（bw.teamcount state：2 = 两队，其它值 / 没设过 = 四队）
# bw.mode state 现在直接用到 0..7，旧存档的 4..7 迁移已删除（否则新模式一 reload 就被冲掉）

# 没有游戏在进行时重建游戏 ID 计分板（避免过期 ID 残留）；remove 后必须重新 add，否则 rejoin 的 ID 比对永远不成立
execute unless score bw.state state matches 1..5 unless score zombie.state state matches 1.. unless score gametotal state matches 1.. unless score merchant.state state matches 1..99 run scoreboard objectives remove globle.game
scoreboard objectives add globle.game dummy "游戏ID，用于玩家重新加入"
execute unless score bw.state state matches 1..5 unless score zombie.state state matches 1.. unless score gametotal state matches 1.. unless score merchant.state state matches 1..99 run scoreboard players set globle globle.game 1

scoreboard players set GENERAL.dev_mode board 0
function #minecraft:dev_on
execute unless score GENERAL.dev_mode board matches 1 run function minecraft:dev_off

execute in overworld run forceload remove -1 -1 1 1
execute in overworld run forceload add -1 -1 1 1

# 注册快捷开始游戏的自动ID与加入命令，并一次性构建对话框缓存（供 /trigger quickplay set <id> 使用）
function minecraft:lobby/quickplay/build
# 色彩风暴状态初始化（只建分不覆盖已有值）
scoreboard players add colorstorm.state state 0
# 宝石大劫案：状态、玩家计时/槽位计分项与坐标配置
scoreboard players add gemheist.state state 0
scoreboard objectives remove gemheist.t
scoreboard objectives remove gemheist.code
scoreboard objectives add gemheist.t dummy "宝石大劫案|计时"
scoreboard objectives add gemheist.code dummy "宝石大劫案|槽位"
function minecraft:gemheist/setup
# 盲盒拍卖会：状态、玩家金币/收藏/排名计分项与配置
# 注意：不要 remove/re-add，/reload 时必须保留进行中对局的玩家计分
scoreboard players add auction.state state 0
scoreboard objectives add auction.gold dummy "盲盒拍卖会|金币"
scoreboard objectives add auction.rank dummy "盲盒拍卖会|名次"
scoreboard objectives add auction.idx dummy "盲盒拍卖会|轮转顺序"
scoreboard objectives add auction.rnd dummy "盲盒拍卖会|随机"
scoreboard objectives add auction.wins dummy "盲盒拍卖会|拍得件数"
function minecraft:auction/setup
# 节奏回响：状态、玩家计分项与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的玩家计分
scoreboard players add rhythm.state state 0
scoreboard objectives add rhythm.reached dummy "节奏回响|到达轮次"
scoreboard objectives add rhythm.progress dummy "节奏回响|输入进度"
scoreboard objectives add rhythm.expect dummy "节奏回响|待输入音符"
scoreboard objectives add rhythm.finish dummy "节奏回响|通关用时"
scoreboard objectives add rhythm.rank dummy "节奏回响|名次"
scoreboard objectives add rhythm.idx dummy "节奏回响|档案下标"
function minecraft:rhythm/setup
# 方块扫雷：状态、玩家/雷区档案计分项与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的计分
scoreboard players add sweeper.state state 0
scoreboard objectives add sweeper.idx dummy "方块扫雷|档案编号"
scoreboard objectives add sweeper.rank dummy "方块扫雷|名次"
scoreboard objectives add sweeper.total dummy "方块扫雷|累计得分"
scoreboard objectives add sweeper.time dummy "方块扫雷|用时"
scoreboard objectives add sweeper.left dummy "方块扫雷|剩余回合"
scoreboard objectives add sweeper.order dummy "方块扫雷|轮转顺序"
scoreboard objectives add sweeper.adj dummy "方块扫雷|周围雷数"
function minecraft:sweeper/setup
# 方块问答王：状态、玩家档案计分项与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的玩家计分
scoreboard players add quizzer.state state 0
scoreboard objectives add quizzer.idx dummy "方块问答王|档案编号"
scoreboard objectives add quizzer.total dummy "方块问答王|总分"
scoreboard objectives add quizzer.ans dummy "方块问答王|本题选择"
scoreboard objectives add quizzer.qscore dummy "方块问答王|本题得分"
scoreboard objectives add quizzer.rank dummy "方块问答王|名次"
function minecraft:quizzer/setup
# 蓝图筑造：状态、玩家/档案计分项与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的玩家计分
scoreboard players add blueprint.state state 0
scoreboard objectives add blueprint.idx dummy "蓝图筑造|档案编号"
scoreboard objectives add blueprint.slot dummy "蓝图筑造|建造台编号"
scoreboard objectives add blueprint.done dummy "蓝图筑造|完成数"
scoreboard objectives add blueprint.time dummy "蓝图筑造|完成用时"
scoreboard objectives add blueprint.sample dummy "蓝图筑造|当前样板编号"
scoreboard objectives add blueprint.rank dummy "蓝图筑造|名次"
scoreboard objectives add blueprint.q dummy "蓝图筑造|排队顺序"
scoreboard objectives add blueprint.active dummy "蓝图筑造|档案在场"
function minecraft:blueprint/setup
# 工坊大师：状态、玩家/档案计分项与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的计分
scoreboard players add workshop.state state 0
scoreboard objectives add workshop.idx dummy "工坊大师|档案编号"
scoreboard objectives add workshop.slot dummy "工坊大师|工坊编号"
scoreboard objectives add workshop.done dummy "工坊大师|完成数"
scoreboard objectives add workshop.score dummy "工坊大师|积分"
scoreboard objectives add workshop.time dummy "工坊大师|完成用时"
scoreboard objectives add workshop.rank dummy "工坊大师|名次"
scoreboard objectives add workshop.q dummy "工坊大师|排队顺序"
scoreboard objectives add workshop.active dummy "工坊大师|档案在场"
scoreboard objectives add workshop.cd dummy "工坊大师|交付冷却"
function minecraft:workshop/setup
# 兽圈争霸：状态、玩家计时计分项与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的玩家计分
scoreboard players add ranch.state state 0
scoreboard objectives add ranch.t dummy "兽圈争霸|计时"
function minecraft:ranch/setup
# 幽匿潜行：状态、玩家宝石/逃离顺序/名次/死亡计数与配置
scoreboard players add sculk.state state 0
scoreboard objectives add sculk.gems dummy "幽匿潜行|宝石"
scoreboard objectives add sculk.order dummy "幽匿潜行|逃离顺序"
scoreboard objectives add sculk.rank dummy "幽匿潜行|名次"
scoreboard objectives add sculk.respawn dummy "幽匿潜行|复活倒计时"
scoreboard objectives add sculk.death deathCount "幽匿潜行|死亡次数"
function minecraft:sculk/setup

# 收集类游戏（finder）：模式/时长配置与采蜜计分项
# 注意：只 add 不 remove/re-add，/reload 时保留进行中的状态与告示牌设置
scoreboard objectives add finder.score dummy "收集类游戏|得分"
scoreboard objectives add finder.rank dummy "收集类游戏|名次"
scoreboard objectives add finder.respawn dummy "收集类游戏|复活倒计时"
scoreboard objectives add finder.node dummy "收集类游戏|蜂巢节点"
function minecraft:finder/setup
# 密室杀手设置默认值
function minecraft:killerever/settings/init
function minecraft:killerever/timer/init

# 躲猫猫：贡献值/倒地/救援等按玩家保存的计分项
scoreboard objectives remove hide.cp
scoreboard objectives remove hide.surv
scoreboard objectives remove hide.survtime
scoreboard objectives remove hide.down
scoreboard objectives remove hide.rescue
scoreboard objectives remove hide.sup
scoreboard objectives remove hide.taunt
scoreboard objectives remove hide.tauntwin
scoreboard objectives remove hide.breath
scoreboard objectives remove hide.once
scoreboard objectives remove hide.smoke
scoreboard objectives remove hide.ray
scoreboard objectives remove hide.cd.disguise
scoreboard objectives remove hide.cd.decoy
scoreboard objectives remove hide.cd.fly
scoreboard objectives remove hide.cd.gun
scoreboard objectives remove hide.award
scoreboard objectives add hide.cp dummy "躲猫猫|贡献值"
scoreboard objectives add hide.surv dummy "躲猫猫|存活计分次数"
scoreboard objectives add hide.survtime dummy "躲猫猫|存活计时"
scoreboard objectives add hide.down dummy "躲猫猫|倒地剩余秒数"
scoreboard objectives add hide.rescue dummy "躲猫猫|救援进度"
scoreboard objectives add hide.sup dummy "躲猫猫|补给领取阶段"
scoreboard objectives add hide.taunt dummy "躲猫猫|嘲讽表现"
scoreboard objectives add hide.tauntwin dummy "躲猫猫|嘲讽判定"
scoreboard objectives add hide.breath dummy "躲猫猫|气息"
scoreboard objectives add hide.once dummy "躲猫猫|是否已被计过分"
scoreboard objectives add hide.smoke dummy "躲猫猫|烟雾剩余秒数"
scoreboard objectives add hide.ray dummy "躲猫猫|枪械弹道剩余格数"
scoreboard objectives add hide.cd.disguise dummy "躲猫猫|伪装冷却"
scoreboard objectives add hide.cd.decoy dummy "躲猫猫|诱饵冷却"
scoreboard objectives add hide.cd.fly dummy "躲猫猫|飞行冷却"
scoreboard objectives add hide.cd.gun dummy "躲猫猫|枪械冷却"
scoreboard objectives add hide.award dummy "躲猫猫|本局得分"

# 躲猫猫 bossbar（时间 / 节点 / 存活）
bossbar remove minecraft:hideseek
bossbar add minecraft:hideseek "躲猫猫"
bossbar set minecraft:hideseek color blue
bossbar set minecraft:hideseek max 300
# 躲猫猫设置默认值（地图 / 猎人数量 / 节点数量）
function minecraft:hideseek/settings/init
# 掉落：状态、玩家得分/名次/颜色/出生点与配置
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的玩家计分
scoreboard players add platform_drop.state state 0
scoreboard objectives add platform_drop.score dummy "掉落|得分"
scoreboard objectives add platform_drop.rank dummy "掉落|名次"
scoreboard objectives add platform_drop.color dummy "掉落|颜色"
scoreboard objectives add platform_drop.spawn dummy "掉落|出生点"
function minecraft:platform_drop/setup
# 室内滚球：玩家得分/编号/击球顺序/最近距离与球归属
# 注意：只 add 不 remove/re-add，/reload 时保留进行中对局的玩家计分
scoreboard objectives add bowl.score dummy "室内滚球|得分"
scoreboard objectives add bowl.pid dummy "室内滚球|编号"
scoreboard objectives add bowl.order dummy "室内滚球|顺序"
scoreboard objectives add bowl.dist dummy "室内滚球|距离"
scoreboard objectives add bowl.owner dummy "室内滚球|球归属"

# 枪械引擎（gun）：补弹状态与弹丸参数计分项
scoreboard objectives add gun.reload.left dummy "枪械|补弹剩余刻"
scoreboard objectives add gun.reload.total dummy "枪械|补弹总刻"
scoreboard objectives add gun.reload.slot dummy "枪械|补弹槽位"
scoreboard objectives add gun.reload.ammo dummy "枪械|补弹前余弹"
scoreboard objectives add gun.reload.need dummy "枪械|补弹计划数量"
scoreboard objectives add gun.cooldown dummy "枪械|开火冷却"
scoreboard objectives add gun.id dummy "枪械|弹丸编号"
scoreboard objectives add gun.hitid dummy "枪械|上次命中弹丸"
scoreboard objectives add gun.slot dummy "枪械|队伍标记槽位"
scoreboard objectives add gun.owner0 dummy "枪械|枪手UUID0"
scoreboard objectives add gun.owner1 dummy "枪械|枪手UUID1"
scoreboard objectives add gun.owner2 dummy "枪械|枪手UUID2"
scoreboard objectives add gun.owner3 dummy "枪械|枪手UUID3"
scoreboard players set #slot1 gun.slot 0
scoreboard players set #slot2 gun.slot 0
scoreboard players set #slot3 gun.slot 0
scoreboard players set #slot4 gun.slot 0
scoreboard players set #slot5 gun.slot 0
scoreboard players set #slot6 gun.slot 0
scoreboard players set #slot7 gun.slot 0
scoreboard players set #slot8 gun.slot 0

# ===== 阳光守卫战（sunward）：状态与玩家交互计分项（实体数据存实体 NBT data.sunward；只保留玩家选择与对话触发） =====
scoreboard players add sunward.state state 0
scoreboard objectives add sunward.sel dummy "阳光守卫战|选中装置"
scoreboard objectives add sunward.trigger trigger "阳光守卫战|交互触发"
function minecraft:sunward/setup

# ===== 激流回旋（riptide）：仅使用公共 state / board / number，不新增 riptide.* 计分项 =====
function minecraft:riptide/setup

# ===== 抢尾巴（tail_tag）：仅使用公共 state / board / number，不新增计分项 =====
function minecraft:tail_tag/setup

# ===== 记忆配对（memory）：仅使用公共 state / board / number / temp，不新增计分项 =====
function minecraft:memory/setup

# ===== 打地鼠（whack）：使用公共 state / board / number，另在开局临时创建 whack.cd 计分项（结束删除） =====
function minecraft:whack/setup

# ===== 洞洞墙（hole）：仅使用公共 state / board / number / temp，不新增计分项 =====
function minecraft:hole/setup

# ===== 节日游戏（festival）：仅使用公共 state / board / number / temp，不新增计分项 =====
scoreboard players add festival.state state 0
function minecraft:festival/setup
