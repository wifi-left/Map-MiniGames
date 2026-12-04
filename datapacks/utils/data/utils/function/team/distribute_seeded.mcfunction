##
## 通用分队 API（队伍名 + 初始人数）：适用于“开局前已经有人手动入队”的场景
##
## 用法：
##   /function utils:team/distribute_seeded {players:"@a[tag=xxx]",teams:["teama","teamb"],after:"",seed:{"0":1,"1":0},total:12}
##
## 参数（宏，五个都要写）：
##   players  原始玩家选择器（只包含还没入队的人）
##   teams    队伍名列表，队伍数量 = 列表长度
##   after    分配后以玩家为执行者执行的命令；不需要写 ""
##   seed     初始人数表：{"0":该队已有多少人,"1":...}
##   total    全部参与人数（含 seed 里已经入队的人）
##

$data modify storage minecraft:utils_tmp team set value {players:"$(players)",list:$(teams),after:"$(after)",mode:0,seed:$(seed),total:$(total)}
function utils:team/lib/start with storage minecraft:utils_tmp team
