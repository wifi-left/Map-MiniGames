##
## 一次性构建「快捷开始游戏」：注册自动ID与加入命令，并生成对话框缓存
## 由 minecraft:setup（/reload 时）调用；修改 quickplay_lists 后 /reload 即可重建
## 缓存位置：storage minigames:runtime_cache quickplay_dialog
##

# 模式0：注册加入命令，供 /trigger quickplay set <id> 使用
scoreboard players set quickplay.showmode temp 0
function minecraft:lobby/quickplay/quickplay_lists

# 对话框基座（标题 / 说明 / 关闭按钮）
data modify storage minecraft:temp dialog_tmp set value {actions:[],title:{text:"快捷开始游戏"},type:"multi_action",body:{type:"minecraft:plain_message",width:400,contents:[{text:"您也可以通过命令 ",bold:false,color:green},{text:"/trigger quickplay set -1",color:"gold"},{text:" 打开此页面\n",color:green},{text:"或者使用 ",color:green},{text:"/trigger quickplay set 1",color:gold},{text:" 在聊天栏内显示"}]},columns:1,pause:false,"exit_action": {"label": "关闭"}}

# 清空构建中间数据（注册表在 storage minecraft:quickplay，不受影响）
data modify storage minecraft:temp quickplay set value {}
# 第一遍：main 分类直接进主界面，其余分类按 category 收集
scoreboard players set quickplay.showmode temp 2
function minecraft:lobby/quickplay/quickplay_lists
# 第二遍：为每个非 main 分类生成内嵌子对话框按钮
scoreboard players set quickplay.showmode temp 3
function minecraft:lobby/quickplay/quickplay_lists

# 写入缓存
data modify storage minigames:runtime_cache quickplay_dialog set from storage minecraft:temp dialog_tmp

# 清理构建中间数据
data remove storage minecraft:temp dialog_tmp
data remove storage minecraft:temp quickplay
