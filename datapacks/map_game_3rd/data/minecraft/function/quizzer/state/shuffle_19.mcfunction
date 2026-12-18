## 方块问答王：选项排列 #19（显示位置 A/B/C/D 对应原选项 4/1/3/2）
## 由 debug/scripts/gen_quizzer_bank.py 自动生成，请勿手动修改

# 计算正确选项的新位置（1..4）
scoreboard players set quizzer.cur.ans board 0
execute if score quizzer.orig.ans board matches 4 run scoreboard players set quizzer.cur.ans board 1
execute if score quizzer.orig.ans board matches 1 run scoreboard players set quizzer.cur.ans board 2
execute if score quizzer.orig.ans board matches 3 run scoreboard players set quizzer.cur.ans board 3
execute if score quizzer.orig.ans board matches 2 run scoreboard players set quizzer.cur.ans board 4

# 有序选项文本（用于聊天栏播报）
data modify storage quizzer:cur ordered_opts set value []
data modify storage quizzer:cur ordered_opts append from storage quizzer:cur data.opts[3]
data modify storage quizzer:cur ordered_opts append from storage quizzer:cur data.opts[0]
data modify storage quizzer:cur ordered_opts append from storage quizzer:cur data.opts[2]
data modify storage quizzer:cur ordered_opts append from storage quizzer:cur data.opts[1]

# 聊天栏正确答案：新位置字母 + 正确选项文本
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:cur ans_letter set value "A."
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:cur ans_opt set from storage quizzer:cur data.opts[3]
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:cur ans_letter set value "B."
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:cur ans_opt set from storage quizzer:cur data.opts[0]
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:cur ans_letter set value "C."
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:cur ans_opt set from storage quizzer:cur data.opts[2]
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:cur ans_letter set value "D."
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:cur ans_opt set from storage quizzer:cur data.opts[1]

# 题目展示正文（题干 + 新顺序选项）
data modify storage quizzer:cur body_q set value {text:"",extra:[]}
data modify storage quizzer:cur body_q.extra append from storage quizzer:cur data.q_comp
data modify storage quizzer:cur body_q.extra append value {text:"\n"}
data modify storage quizzer:cur body_q.extra append value {text:"A. ",color:"red"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[3]
data modify storage quizzer:temp opt.color set value "red"
data modify storage quizzer:cur body_q.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_q.extra append value {text:"\n"}
data modify storage quizzer:cur body_q.extra append value {text:"B. ",color:"yellow"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[0]
data modify storage quizzer:temp opt.color set value "yellow"
data modify storage quizzer:cur body_q.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_q.extra append value {text:"\n"}
data modify storage quizzer:cur body_q.extra append value {text:"C. ",color:"green"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[2]
data modify storage quizzer:temp opt.color set value "green"
data modify storage quizzer:cur body_q.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_q.extra append value {text:"\n"}
data modify storage quizzer:cur body_q.extra append value {text:"D. ",color:"aqua"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[1]
data modify storage quizzer:temp opt.color set value "aqua"
data modify storage quizzer:cur body_q.extra append from storage quizzer:temp opt

# 结算展示正文：正确答案行 + 解析 + 新顺序选项并高亮正确项
data modify storage quizzer:cur body_reveal set value {text:"",extra:[{text:"正确答案：",color:"green",bold:true}]}
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:cur body_reveal.extra append value {text:"A. ",color:"green",bold:true}
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[3]
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:temp opt.bold set value 1b
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:cur body_reveal.extra append value {text:"B. ",color:"green",bold:true}
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[0]
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:temp opt.bold set value 1b
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:cur body_reveal.extra append value {text:"C. ",color:"green",bold:true}
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[2]
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:temp opt.bold set value 1b
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:cur body_reveal.extra append value {text:"D. ",color:"green",bold:true}
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[1]
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:temp opt.bold set value 1b
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_reveal.extra append value {text:"\n"}
data modify storage quizzer:cur body_reveal.extra append value {text:"解析：",color:"gray"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.brief_comp
data modify storage quizzer:temp opt.color set value "white"
data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_reveal.extra append value {text:"\n完整解析与依据见聊天栏\n",color:"dark_gray"}
data modify storage quizzer:cur body_reveal.extra append value {text:"\n"}
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:cur body_reveal.extra append value {text:"✔ A. ",color:"green",bold:true}
execute unless score quizzer.cur.ans board matches 1 run data modify storage quizzer:cur body_reveal.extra append value {text:"A. ",color:"red"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[3]
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 1 run data modify storage quizzer:temp opt.bold set value 1b
execute unless score quizzer.cur.ans board matches 1 run data modify storage quizzer:temp opt.color set value "red"
data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_reveal.extra append value {text:"\n"}
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:cur body_reveal.extra append value {text:"✔ B. ",color:"green",bold:true}
execute unless score quizzer.cur.ans board matches 2 run data modify storage quizzer:cur body_reveal.extra append value {text:"B. ",color:"yellow"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[0]
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 2 run data modify storage quizzer:temp opt.bold set value 1b
execute unless score quizzer.cur.ans board matches 2 run data modify storage quizzer:temp opt.color set value "yellow"
data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_reveal.extra append value {text:"\n"}
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:cur body_reveal.extra append value {text:"✔ C. ",color:"green",bold:true}
execute unless score quizzer.cur.ans board matches 3 run data modify storage quizzer:cur body_reveal.extra append value {text:"C. ",color:"green"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[2]
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 3 run data modify storage quizzer:temp opt.bold set value 1b
execute unless score quizzer.cur.ans board matches 3 run data modify storage quizzer:temp opt.color set value "green"
data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
data modify storage quizzer:cur body_reveal.extra append value {text:"\n"}
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:cur body_reveal.extra append value {text:"✔ D. ",color:"green",bold:true}
execute unless score quizzer.cur.ans board matches 4 run data modify storage quizzer:cur body_reveal.extra append value {text:"D. ",color:"aqua"}
data modify storage quizzer:temp opt set from storage quizzer:cur data.opt_comps[1]
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:temp opt.color set value "green"
execute if score quizzer.cur.ans board matches 4 run data modify storage quizzer:temp opt.bold set value 1b
execute unless score quizzer.cur.ans board matches 4 run data modify storage quizzer:temp opt.color set value "aqua"
data modify storage quizzer:cur body_reveal.extra append from storage quizzer:temp opt
