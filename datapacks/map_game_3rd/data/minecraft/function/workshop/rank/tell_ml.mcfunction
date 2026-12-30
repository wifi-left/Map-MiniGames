##
## 工坊大师：Bingo 榜单行输出——本组版·已连线（含你的小组）
## 执行者为接收玩家；组件由 SNBT 组件对象组成，显示前由服务端预解析 NBT 与分数
##
tellraw @s [{text:" - 第 ",color:"gold"},{score:{name:"@e[tag=workshop.rowself,limit=1]",objective:"workshop.rank"},color:"yellow",bold:true},{text:" 名：",color:"gold"},{score:{name:"workshop.disp.teamno",objective:"board"},color:"aqua"},{text:" 组 ",color:"aqua"},{text:"[悬浮查看成员]",color:"yellow",hover_event:{action:"show_text",value:[{text:"本组成员：",color:"gold"},{nbt:"data.roster",entity:"@e[tag=workshop.rowself,limit=1]",interpret:true,color:"yellow"}]}},{text:"（你的小组）",color:"yellow"},{text:"\n   ",color:"gray"},{text:"✔ 已经连线 ",color:"green"},{nbt:"data.lines",entity:"@e[tag=workshop.rowself,limit=1]",interpret:true,color:"yellow"},{text:" 条",color:"green"},{text:" | ",color:"dark_gray"},{text:"完成：",color:"gold"},{score:{name:"@e[tag=workshop.rowself,limit=1]",objective:"workshop.done"},color:"yellow"},{text:"/25",color:"gray"}]
