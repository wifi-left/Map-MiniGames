##
## 方块问答王：共享配置数据（由 map_main/setup 每次 reload 调用）
## 初始值集中在此维护；只补默认值，避免 /reload 覆盖进行中的对局或手动配置。
##

# 状态计分项确保存在（不重置进行中的状态）
scoreboard players add quizzer.state state 0

# 题数：仅允许 5 / 10 / 15 / 20，默认 10
execute unless score quizzer.count board matches 5.. run scoreboard players set quizzer.count board 10
execute if score quizzer.count board matches 6..9 run scoreboard players set quizzer.count board 10
execute if score quizzer.count board matches 11..14 run scoreboard players set quizzer.count board 10
execute if score quizzer.count board matches 16..19 run scoreboard players set quizzer.count board 10
execute if score quizzer.count board matches 21.. run scoreboard players set quizzer.count board 10

# 阶段时长（tick）：准备 5 秒、每题 15 秒、结算展示 5 秒、最终排名展示 5 秒
# 配置版本迁移 v2：旧默认结算展示 20 tick（1 秒）升级为 100 tick（5 秒）
execute unless score quizzer.cfg.ver board matches 2.. run scoreboard players set quizzer.cfg.settle board 100
execute unless score quizzer.cfg.ver board matches 2.. run scoreboard players set quizzer.cfg.ver board 2
execute unless score quizzer.cfg.prepare board matches 1.. run scoreboard players set quizzer.cfg.prepare board 100
execute unless score quizzer.cfg.limit board matches 1.. run scoreboard players set quizzer.cfg.limit board 300
execute unless score quizzer.cfg.settle board matches 1.. run scoreboard players set quizzer.cfg.settle board 100
execute unless score quizzer.cfg.over board matches 1.. run scoreboard players set quizzer.cfg.over board 100
# AI 题配额除数：每场 AI 题最多 floor(总题数 / ai_div)（默认 4，即约占 1/4）
execute unless score quizzer.cfg.ai_div board matches 1.. run scoreboard players set quizzer.cfg.ai_div board 4

# 派生显示值：每题秒数（向上取整）
scoreboard players set quizzer.cfg.20 board 20
scoreboard players operation quizzer.cfg.limit_sec board = quizzer.cfg.limit board
scoreboard players operation quizzer.cfg.limit_sec board += quizzer.cfg.20 board
scoreboard players remove quizzer.cfg.limit_sec board 1
scoreboard players operation quizzer.cfg.limit_sec board /= quizzer.cfg.20 board

# 运行时计分项确保存在（不覆盖已有值）
scoreboard players add quizzer.qno board 0
scoreboard players add quizzer.total_q board 0
scoreboard players add quizzer.qidx board 0
scoreboard players add quizzer.time board 0
scoreboard players add quizzer.time_sec board 0
scoreboard players add quizzer.top board 0
scoreboard players add quizzer.pcount board 0
scoreboard players add quizzer.resp.active board 0
scoreboard players add quizzer.resp.done board 0
scoreboard players add quizzer.cur.ans board 0
scoreboard players add quizzer.alloc board 0
scoreboard players add quizzer.rand board 0
scoreboard players add quizzer.dup board 0
scoreboard players add quizzer.draw.pos board 0
scoreboard players add quizzer.draw.rem_mc board 0
scoreboard players add quizzer.draw.rem_ai board 0
scoreboard players add quizzer.draw.ai board 0
scoreboard players add quizzer.draw.coin board 0
scoreboard players add quizzer.th.80 board 0
scoreboard players add quizzer.th.60 board 0
scoreboard players add quizzer.th.40 board 0
scoreboard players add quizzer.th.20 board 0
scoreboard players add quizzer.rank.pos board 0
scoreboard players add quizzer.rank.best board 0
scoreboard players add quizzer.rank.a board 0
scoreboard players add quizzer.rank.b board 0
scoreboard players add quizzer.rank.cnt board 0
scoreboard players add quizzer.rank.curtotal board 0
scoreboard players add quizzer.rank.new board 0
scoreboard players add quizzer.disp.shifted board 0
scoreboard players add quizzer.dbg.idx board 0
scoreboard players add quizzer.hud.raw board 0
scoreboard players add quizzer.orig.ans board 0
scoreboard players add quizzer.perm board 0
scoreboard players add quizzer.tmp.half board 0

# 加载题库（docs/data/quizzer.md 由 gen_quizzer_bank.py 生成）
function minecraft:quizzer/bank/load_all
