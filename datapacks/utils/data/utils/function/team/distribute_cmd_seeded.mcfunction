##
## 通用分队 API（自定义命令 + 初始人数）：适用于“开局前已经有人手动入队”的场景
##
## 用法：
##   /function utils:team/distribute_cmd_seeded {players:"@a[tag=xxx]",cmds:["..."],seed:{"0":1,"1":0},total:12}
##
## 参数（宏，四个都要写）：
##   players  原始玩家选择器（只包含还没入队的人）
##   cmds     命令列表，队伍数量 = 列表长度
##   seed     初始人数表：{"0":该队已有多少人,"1":...}，下标与 cmds 对应
##   total    全部参与人数（含 seed 里已经入队的人），用于计算每队人数上限
##
## 与 distribute_cmd 的区别只有 seed/total：不传这两个时用 distribute_cmd 即可。
##

$data modify storage minecraft:utils_tmp team set value {players:"$(players)",list:$(cmds),after:"",mode:1,seed:$(seed),total:$(total)}
function utils:team/lib/start with storage minecraft:utils_tmp team
