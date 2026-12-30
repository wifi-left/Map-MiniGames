##
## 工坊大师：普通模式（非 Bingo）右键展示台打开当前订单详情 dialog（玩家执行）
##
execute if score @s workshop.done >= workshop.order.count board run return run function workshop/view/normal_done

function workshop/order/load_self
data modify storage workshop:tmp dialog_tmp set value {title:{text:"当前订单详情",color:"gold",bold:true},external_title:"当前订单",type:"minecraft:notice",pause:false,body:{type:"minecraft:plain_message",width:380,contents:[]},exit_action:{label:{text:"关闭",color:"green"}}}
function workshop/view/normal_body with storage workshop:tmp cur
function workshop/bingo/open_dialog with storage workshop:tmp
