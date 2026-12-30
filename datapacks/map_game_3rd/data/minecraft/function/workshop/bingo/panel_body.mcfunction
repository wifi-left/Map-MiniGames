##
## 工坊大师：填充 Bingo 面板顶部说明文本（宏参数 done, lines）
##
$data modify storage workshop:tmp dialog_tmp.body.contents set value [{text:"已点亮 ",color:"gray"},{text:"$(done)",color:"green",bold:true},{text:" / 25 格 ｜ 连线 ",color:"gray"},{text:"$(lines)",color:"gold",bold:true},{text:" 条\n",color:"gray"},{text:"颜色区分难度（绿简单/黄中等/红困难），前置 ✔ 加灰字划线表示已点亮；悬停看目标、完成状态与加工提示。",color:"yellow"}]
