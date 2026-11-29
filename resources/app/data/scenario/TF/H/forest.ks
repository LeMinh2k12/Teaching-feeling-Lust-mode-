;;導入
*wd_f_select_c
[cm][black][bgm st=MT]
;[choice_xy][btn/ l=y tg=*wd_f_jump gr=ch/wear ]
;[btn/ tg=*wd_f_jump gr=ch/unwear exp="tf.r='strip'" ][s]

*wd_f_jump
[cm][call storage=TF/H/Hcg_set.ks target="*wd_f_set" ][call storage=TF/H/Hcg_set.ks target="*wd_f_show_set" ]
[if exp="tf.hist_mode==1" ][jump/ tg=*wd_f_x ]
[elsif exp="tf.hist_mode==2" ][jump/ tg=*wd_f_xx ]
[elsif exp="tf.hist_mode==3" ][jump/ tg=*wd_f_xxx ][endif]

[if exp="f.state.mood=='calm' && f.state.lust>=600 && f.h_memory.forest>=1" ][jump/ tg=*wd_f_xx ]
[elsif exp="f.state.mood=='calm'" ][jump/ tg=*wd_f_x ]
[elsif exp="f.h_memory.forest>=2 && (f.state.lust>=600 || f.state.mood=='lust')" ][jump/ tg=*wd_f_xxx ]
[elsif exp="f.h_memory.forest>=1 && (f.state.lust>=200 || f.state.mood=='lust')" ][jump/ tg=*wd_f_xx ]
[else][jump/ tg=*wd_f_x ][endif]

*wd_b_select_c
[cm][black][bgm st=MT]
;[eval exp="f.d_dress.temp=f.d_dress.tt" ]
Lần này tôi để Sylvie đứng lên và quay lưng về phía bóng cây...
;[choice_xy][btn/ l=y tg=*wd_b_jump gr=ch/wear ]
;[btn/ tg=*wd_b_jump gr=ch/unwear exp="tf.r='strip'" ][s]

*wd_b_jump
[cm][call storage=TF/H/Hcg_set.ks target="*wd_b_set" ]
[if exp="tf.hist_mode==1" ][jump/ tg=*wd_b_x ]
[elsif exp="tf.hist_mode==2" ][jump/ tg=*wd_b_xx ]
[elsif exp="tf.hist_mode==3" ][jump/ tg=*wd_b_xxx ][endif]

[if exp="f.state.mood=='calm' && f.state.lust>=600 && f.h_memory.forest>=1" ][jump/ tg=*wd_b_xx ]
[elsif exp="f.state.mood=='calm' && f.state.lust>=200" ][jump/ tg=*wd_b_x ][endif]
[if exp="f.state.lust>=600 && f.h_memory.forest>=2 || f.state.mood=='lust' && f.h_memory.forest>=2" ][jump/ tg=*wd_b_xxx ]
[elsif exp="f.state.lust>=200 && f.h_memory.forest>=1 || f.state.mood=='lust' && f.h_memory.forest>=1" ][jump/ tg=*wd_b_xx ]
[else][jump/ tg=*wd_b_x ][endif]

*wd_f_decide
[cm]
[if exp="tf.hist_mode>=11" ][call storage=TF/H/Hcg_set.ks target="*wd_f_set" ][call storage=TF/H/Hcg_set.ks target="*wd_f_show_set" ][endif]
[if exp="tf.hist_mode==11" ][jump/ tg=*wd_f_a_cg ]
[elsif exp="tf.hist_mode==12" ][jump/ tg=*wd_f_b_cg ]
[elsif exp="tf.hist_mode==13" ][jump/ tg=*wd_f_c_cg ][endif]
[bgm st=MT][show_message_w][jump/ tg=*wd_f_jump ]

*wd_b_decide
[cm][if exp="tf.hist_mode>=11" ][call storage=TF/H/Hcg_set.ks target="*wd_b_set" ][endif]
[if exp="tf.hist_mode==11" ][jump/ tg=*wd_b_a_cg ]
[elsif exp="tf.hist_mode==12" ][jump/ tg=*wd_b_b_cg ]
[elsif exp="tf.hist_mode==13" ][jump/ tg=*wd_b_c_cg ][endif]
[bgm st=MT][show_message_w][jump/ tg=*wd_b_jump ]

*end_cg
[cm][return_memory]

;;frontシーン1
*wd_f_x
[Hx/ev face=a1 p=a0 ][set_h_cg_role][hide_black]
	[_] (Tôi nhẹ nhàng mở chân Sylvie. [p]
	(Dù miệng cô ấy nói là được, nhưng khuôn mặt của Sylvie đỏ ửng lên vì xấu hổ. [p]
	[syl] Đ...được rồi. [p]
[Hx/ev face=a2 p=b0 ]
	[_] (Sau khi vuốt ve sơ sơ, tôi đặt [Hxn n=p] vào khe của cô ấy. [p]
[Hx/ev face=a3 p=b1 ][se/ st=s-wet1 ][Hx/ev se=1-3 tx=1-3 ef=1-3 xr=1 ]
	[syl] Ư... hừm... [p]
	[_] (Khi tôi hơi mở khe đã đóng chặt ra, bên trong bắt đầu ẩm ướt. [p]
	(Rõ ràng, ít nhất cô ấy không phải không ướt do căng thẳng. [p]
[Hx/ev body=b1 head=h1 face=a4 p=b2 ][se/ l=t st=l-wet1 ][Hx/ev se=1-4 tx=1-4 ef=1-4 xr=2 ef2=1 ]
	[_] (Tôi bắt đầu di chuyển hông từ từ để không đè lên Sylvie. [p]
	[syl] Ứ... hừm... [p]
	[_] (Có lẽ vì ở ngoài trời nên từng âm thanh của gió và côn trùng đều thu hút sự chú ý, [r]
	Cô ấy trông không yên tâm. [p]
	(Nhưng khi [Hxn n=b] lên xuống sâu và dần dần [Hxn n=w] bắt đầu ướt [Hxn n=v], [r]
	Điều đó rõ ràng thể hiện khoái cảm và sự hưng phấn. [p]
[Hx/ev body=b2 head=h2 face=a5 ][Hx/ev ef2=2 ]
	[syl] Hừ...♡ Khụ... hừm...♡ [p]
	[_] (Sylvie đang cố gắng cắn môi để kiềm chế tiếng rên rỉ ngọt ngào sắp bật ra, nhưng [r]
	khi tôi liên tục thực hiện những cú thúc sâu, cô ấy không thể chịu nổi và bắt đầu thốt lên những tiếng nhỏ. [p]
[Hx/ev body=b3 head=h3 face=a6 p=b3 ][se/ l=t st=l-wet2 ][Hx/ev se=1-6 tx=1-6 ef=1-6 xr=3 ef2=3 ]
	[syl] A...!♡... Faa...!♡ [p]
	[_] (Sau một lúc [Hxn n=x] tiếp tục, tiếng rên rỉ của Sylvie trở nên lớn hơn, và [r]
	tôi cảm nhận được cả hai chúng tôi đang dần đạt đến giới hạn. [p]
[Hx/ev face=a7 ]
	[syl] Ah... [name h=1]... Em, sắp rồi...♡ [p]
	Aaah!♡♡ [p]
[Hx/ev face=a8 p=b1 ][se/ st=fin1 ][Hx/ev se=1-8 tx=1-8 ef=1-8 xr=4 ]
	[syl][if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Em ra rồi... [endif]
	Hừ... Khụ̃!♡!♡♡ [p]
	[_] (Cuối cùng, tôi nhấn mạnh hông xuống [r]
	và nhấn chìm toàn bộ [Hxn n=p] vào [Hxn n=iv] của Sylvie, rồi giải phóng [Hxn n=z]. [p]
[Hx/ev face=a9 p=b4 ][Hx/ev se=00 tx=1-9 ef=1-9 xr=5 ]
	[syl] Hừ...!♡ Hừ...♡♡ [p]
	Em... ngoài trời... cùng [name h=1]... [Hxns n=x ex=1] đã làm chuyện đó...♡ [p]

[jump/ tg=*wd_f_end cond="tf.hist_mode>=1"]
[if exp="f.h_memory.forest>=1" ][else][eval exp="f.h_memory.forest=1" ][endif]

[eval exp="f.h_count.ext+=1, f.h_count.ext_v+=1" ]
[eval exp="f.h_state.v+=1, f.state.lust+=4, f.state.love+=6" ]
[jump/ tg=*wd_f_end ]

;;frontシーン2
*wd_f_xx
[Hx/ev body=b1 head=h1 face=b1 p=a1 ][Hx/ev ef=2-1 ef2=1 ]
	[set_h_cg_role][hide_black]
	[_] (Sylvie tự mở rộng chân ra và để lộ [Hxn n=v]. [p]
[Hx/ev face=b2 p=b0 ]
	(Ngón tay của tôi xuất hiện giữa hai chân mở ra như để phô diễn, [r]
	Cô ấy nhìn nó với đôi mắt đầy mong đợi. [p]
	[syl] Cảm giác hồi hộp khi làm [Hxns n=x ex=1 ] ngoài trời,lúc đầu thật đáng sợ nhưng…dường như nó đang trở thành một thói quen… [p]
	[_] (Khuôn mặt cô ửng đỏ vì xấu hổ và lo lắng xung quanh [r]
	Nhưng dường như cô ấy đã bắt đầu tận hưởng điều đó ở một mức độ nào đó. [p]
[Hx/ev face=b3 p=b1 ][se/ st=s-wet1 ][Hx/ev se=2-3 tx=2-3 ef=2-3 xr=1 ]
	(Đã ướt sũng vì [Hxn n=w], tôi từ từ đưa [Hxn n=p] vào giữa môi cô ấy. [p]
	[syl] A… [Hxns n=p ex=1 y=của]… ♡ Hã ♡ [p]
	[_] (Âm đạo ấm áp của cô ấy dễ dàng chấp nhận [Hxn n=p], cùng lúc đó khuôn mặt của Sylvie lộ rõ vẻ sung sướng. [p]
[Hx/ev body=b2 head=h2 face=b4 p=b2 ][se/ l=t st=l-wet1 ][Hx/ev se=2-4 tx=2-4 ef=2-4 xr=2 ef2=2 ]
	(Nhẹ nhàng và chậm rãi tôi bắt đầu chuyển động hông, tận hưởng hơi ấm cơ thể của Sylvie. [p]
	[syl] Ưm… ♡ Haa… ♡ [p]
	[_] (Dù cảm giác không quen khi làm tình ở nơi trống trải, [r]
	Sylvie dường như đã bắt đầu buông thả bản thân vào khoái cảm. [p]
[Hx/ev face=b5 ][Hx/ev tx=2-5 ef=2-5 ]
	[syl] A… ♡ [Hxns n=v ex=1 ]… Faa…! ♡ Aah! ♡♡ [p]
	[_] (Khi tôi từ từ di chuyển qua từng nếp da thịt, Sylvie bắt đầu phát ra những tiếng rên rỉ nhẹ nhàng và rụt rè hơn. [p]
[Hx/ev body=b3 head=h3 face=b6 p=b3 ][se/ l=t st=l-wet2 ][Hx/ev se=2-6 tx=2-6 ef=2-6 xr=3 ef2=3 ]
	(Theo nhịp giật của [Hxn n=iv] đầy khiêu khích, chuyển động hông dần trở nên mãnh liệt hơn. [p]
	[syl] A'! ♡… Haa'! ♡♡ [name h=1] !♡! ♡♡ [p]
	[_] (Giọng nói của Sylvie, không quan tâm gì đến việc ở ngoài trời, vang lên mạnh mẽ, [r]
	Cảm giác rằng [Hxn n=ex] của cô ấy đang gần đến. [p]
	(Tôi cũng đã gần tới giới hạn. [p]
	[syl] A'! ♡ A'! [if exp="f.g_config.x_speak==1" ] Sắp… [Hxns n=v ex=1 ] tới… [endif] ♡♡ [p]
[Hx/ev face=b7 p=b1 ][se/ st=fin1 ][Hx/ev se=2-7 tx=2-7 ef=2-7 xr=4 ]
	[_] (Cuối cùng tôi thúc mạnh hông vào [r]
	Và nhấn chìm toàn bộ [Hxn n=p] vào [Hxn n=iv] của Sylvie, phóng ra [Hxn n=z]. [p]
	[syl] Ồ'…!! ♡! ♡♡ [r]
	A'…! ♡ [if exp="f.g_config.x_speak==1" ] [Hxns n=v ex=1 ] Tới… gư… [endif] Ũ'…!! ♡! ♡♡♡ [p]
[Hx/ev face=b8 p=b4 ][Hx/ev se=00 tx=2-8 ef=2-8 xr=5 ]
	Haa…♡ Haa…♡♡ [r]
	[name h=1]…♡♡ [p]

[jump/ tg=*wd_f_end cond="tf.hist_mode>=1"]
[if exp="f.h_memory.forest>=2" ][else][eval exp="f.h_memory.forest=2" ][endif]
[eval exp="f.h_count.ext+=2, f.h_count.ext_v+=2" ]
[eval exp="f.h_state.v+=2, f.state.lust+=7, f.state.love+=10" ]
[jump/ tg=*wd_f_end ]

;;frontシーン3
*wd_f_xxx
[Hx/ev body=b1 head=h1 face=c1 p=a2 ][Hx/ev ef=3-1 ef2=1 ]
[set_h_cg_role][hide_black]
	Sylvie không chút do dự mở rộng chân và đẩy hông về phía trước như đang đòi hỏi. [p]
	[syl] Hã…♡ Hã…♡♡ [p]
[Hx/ev face=c2 p=b0 ]
	[_] (Khi anh để lộ [Hxn n=p] cứng ngắc, Sylvie nhìn nó với đôi mắt đầy mong đợi. [p]
	[syl] Hã… [Hxns n=p ex=1 ]♡ [name h=1] của [Hxns n=p ex=1 ]…♡♡ [p]
	[_] (Mặc dù vẫn cảm thấy xấu hổ, [r]
	Cô ấy dường như đang bị kích thích nhiều hơn, đầu óc tràn ngập cảm xúc. [p]
	(Tôi đưa [Hxn n=p] vào giữa môi cô ấy, nơi đã bắt đầu ướt đẫm. [p]
[Hx/ev body=b2 head=h2 face=c3 p=b1 ][se/ st=s-wet1 ][Hx/ev se=3-3 tx=3-3 ef=3-3 xr=1 ef2=2 ]
	[syl] Ưm'̃…! ♡! ♡♡ [p]
	[_] (Khi từ từ đưa vào, âm đạo nóng bỏng của cô ấy quấn lấy [Hxn n=p], [r]
	Sylvie rên lên trong sự sung sướng. [p]
[Hx/ev face=c4 p=b2 ][se/ l=t st=l-wet2 ][Hx/ev se=3-4 tx=3-4 ef=3-4 xr=2 ]
	(Lúc này, nếu chăm sóc Sylvie có lẽ chỉ khiến cô ấy càng khao khát hơn. [p]
	(Tôi bắt đầu ngay bằng cách thúc mạnh, tạo ra âm thanh khi hông va chạm. [p]
	[syl] A'! ♡… Haa'! ♡♡ [name h=1] !♡! ♡♡ [p]
	[_] (Cô ấy bắt đầu rên rỉ lớn mà không quan tâm rằng đang ở ngoài trời. [p]
	(Đôi mắt lờ đờ dường như đang say đắm trong cảm giác tự do. [p]
[Hx/ev body=b3 head=h3 face=c5 p=b3 ][se/ l=t st=l-wet3 ][Hx/ev se=3-5 tx=3-5 ef=3-5 xr=3 ef2=3 ]
	[syl] A'! ♡ Higi…! ♡♡ A'ee'! ♡! ♡♡♡ [p]
	[_] (Khi tăng tốc độ hơn nữa, cô ấy phát ra một tiếng rên lớn, giọng cô rung mạnh. [p]
	(Quan hệ với Sylvie dưới bầu trời, với tiếng rên như một con thú, [r]
	Đúng như một cuộc giao phối động vật. [p]
	[syl] Hi'! ♡♡… [Hxns n=v ex=1 ] Ga'! ♡♡♡ [p]
	[_] (Theo bản năng, tôi càn quét âm đạo [Hxn n=iv] của Sylvie, cả hai cùng tận hưởng khoái lạc. [p]
	(Dù đang thở hổn hển, tôi tiếp tục tấn công mạnh mẽ vào Sylvie bằng toàn bộ sức lực, [r]
	Chuyển động chỉ càng mạnh hơn cho đến khi tôi phóng [Hxn n=z] vào cô ấy. [p]
[Hx/ev face=c6 ]
	[syl] Ơ' [Hxns n=v ex=1 ]!! ♡! ♡♡ [r]
	A'! ♡ A'u'…!! ♡! ♡♡♡ [p]
	[_] (Sau một thời gian dài đắm chìm trong cuộc yêu, thời điểm cực khoái của Sylvie đã gần đến, [r]
	Và khoái cảm đã trở nên quá lớn để có thể kìm nén. [p]
[Hx/ev face=c7 p=b1 ][se/ st=fin1 ][Hx/ev se=3-7 tx=3-7 ef=3-7 xr=4 ]
	[syl] A'Aa'a'! A'! ♡! A'♡♡! ♡♡ [if exp="f.g_config.x_speak==1" ] [Hxns n=v ex=1 ] Tới… Tới rồi… [endif] ♡! ♡♡ [p]
	[_] (Tôi đâm mạnh vào âm đạo của Sylvie, đặt toàn bộ trọng lượng lên cô ấy [r]
	Và bắn [Hxn n=z] đang nóng rực vào sâu trong [Hxn n=u] của cô. [p]
	[syl] A'Aa'…! ♡! ♡♡ [Hxns n=p ex=1 ] Ga'! Bên trong…! ♡! ♡♡! A'! ♡♡♡ [p]
	[_] (Dù cơ thể của Sylvie đang co giật vì cực khoái [r]
	Cô ấy bị ép xuống đất và gần như không thể cử động, chỉ run rẩy. [p]
[Hx/ev face=c8 p=b4 ][Hx/ev se=3-8 tx=3-8 ef=3-8 xr=5 ]
	[syl] A'̃! ♡♡ A'̃! ♡♡ [p]

[jump/ tg=*wd_f_end cond="tf.hist_mode>=1"]
[if exp="f.h_memory.forest>=3" ][else][eval exp="f.h_memory.forest=3" ][endif]
[eval exp="f.h_count.ext+=3, f.h_count.ext_v+=3" ]
[eval exp="f.h_state.v+=6, f.state.lust+=12, f.state.love+=16" ]
[jump/ tg=*wd_f_end ]

;;frontエンド
*wd_f_end
[hide_role][black]
[_]（Một lúc lâu, cả hai đều không thể cử động và nằm với nhau trong vài phút, [r]
Sau khi lấy lại hơi thở, Sylvie vẫn không thể đứng dậy được. [p]
[stop_bgm]…[p]
[return_memory cond="tf.hist_mode>=1" ]
[eval exp="f.x_count.sex+=1, f.x_count.forest+=1, f.h_count.cum+=1" ]
[if exp="f.act.time<=3" ][hide_role][black][stop_bgm]…[p]
[eval exp="f.act.last='sex',f.act.time='morning_forest'" ][return_bace][endif]
[eval exp="f.act.time='forest'" ][day_end]

;;front_CG1
*wd_f_a_cg
[Hx/ev face=a1 p=a0 ]
;[if exp="f.d_dress.tt=='non'" ][Hx/ev dress=00 sleeve_b=00 sleeve=g_non ][endif]
[set_h_cg_role][hide_black]
[h_back tg=*end_cg][h_next tg=*wd_f_a_cg2][s]

*wd_f_a_cg1
[cm][Hx/ev face=a1 p=a0 ]
[h_back tg=*end_cg][h_next tg=*wd_f_a_cg2][s]
*wd_f_a_cg2
[cm][Hx/ev face=a2 p=b0 ][Hx/ev se=00 tx=00 ef=00 xr=00 ]
[h_back tg=*wd_f_a_cg1][h_next tg=*wd_f_a_cg3][s]
*wd_f_a_cg3
[cm][Hx/ev body=b0 head=h0 face=a3 p=b1 ][Hx/ev se=1-3 tx=1-3 ef=1-3 xr=1 ef2=00 ]
[h_back tg=*wd_f_a_cg2][h_next tg=*wd_f_a_cg4][s]
*wd_f_a_cg4
[cm][Hx/ev body=b1 head=h1 face=a4 p=b2 ][Hx/ev se=1-4 tx=1-4 ef=1-4 xr=2 ef2=1 ]
[h_back tg=*wd_f_a_cg3][h_next tg=*wd_f_a_cg5][s]
*wd_f_a_cg5
[cm][Hx/ev body=b2 head=h2 face=a5 p=b2 ][Hx/ev se=1-4 tx=1-4 ef=1-4 xr=2 ef2=2 ]
[h_back tg=*wd_f_a_cg4][h_next tg=*wd_f_a_cg6][s]
*wd_f_a_cg6
[cm][Hx/ev body=b3 head=h3 face=a6 p=b3 ][Hx/ev se=1-6 tx=1-6 ef=1-6 xr=3 ef2=3 ]
[h_back tg=*wd_f_a_cg5][h_next tg=*wd_f_a_cg7][s]
*wd_f_a_cg7
[cm][Hx/ev face=a7 p=b3 ][Hx/ev se=1-6 tx=1-6 ef=1-6 xr=3 ]
[h_back tg=*wd_f_a_cg6][h_next tg=*wd_f_a_cg8][s]
*wd_f_a_cg8
[cm][Hx/ev face=a8 p=b1 ][Hx/ev se=1-8 tx=1-8 ef=1-8 xr=4 ]
[h_back tg=*wd_f_a_cg7][h_next tg=*wd_f_a_cg9][s]
*wd_f_a_cg9
[cm][Hx/ev face=a9 p=b4 ][Hx/ev se=00 tx=1-9 ef=1-9 xr=5 ]
[h_back tg=*wd_f_a_cg8][h_next tg=*end_cg][s]

;;front_CG2
*wd_f_b_cg
[Hx/ev body=b1 head=h1 face=b1 p=a1 ][Hx/ev ef=2-1 ef2=1 ]
;[if exp="f.d_dress.tt=='non'" ][Hx/ev dress=00 sleeve_b=00 sleeve=g_non ][endif]
[set_h_cg_role][hide_black]

*wd_f_xx_cg
[h_back tg=*end_cg][h_next tg=*wd_f_b_cg2][s]
*wd_f_b_cg1
[cm][Hx/ev face=b1 ef=2-1 ]
[h_back tg=*end_cg][h_next tg=*wd_f_b_cg2][s]

*wd_f_b_cg2
[cm][Hx/ev face=b2 p=b0 ][Hx/ev se=00 tx=00 ef=00 xr=00 ]
[h_back tg=*wd_f_b_cg1][h_next tg=*wd_f_b_cg3][s]
*wd_f_b_cg3
[cm][Hx/ev body=b1 head=h1 face=b3 p=b1 ][Hx/ev se=2-3 tx=2-3 ef=2-3 xr=1 ef2=1 ]
[h_back tg=*wd_f_b_cg2][h_next tg=*wd_f_b_cg4][s]
*wd_f_b_cg4
[cm][Hx/ev body=b2 head=h2 face=b4 p=b2 ][Hx/ev se=2-4 tx=2-4 ef=2-4 xr=2 ef2=2 ]
[h_back tg=*wd_f_b_cg3][h_next tg=*wd_f_b_cg5][s]
*wd_f_b_cg5
[cm][Hx/ev body=b2 head=h2 face=b5 p=b2 ][Hx/ev se=2-4 tx=2-5 ef=2-5 xr=2 ef2=2 ]
[h_back tg=*wd_f_b_cg4][h_next tg=*wd_f_b_cg6][s]
*wd_f_b_cg6
[cm][Hx/ev body=b3 head=h3 face=b6 p=b3 ][Hx/ev se=2-6 tx=2-6 ef=2-6 xr=3 ef2=3 ]
[h_back tg=*wd_f_b_cg5][h_next tg=*wd_f_b_cg7][s]
*wd_f_b_cg7
[cm][Hx/ev face=b7 p=b1 ][Hx/ev se=2-7 tx=2-7 ef=2-7 xr=4 ]
[h_back tg=*wd_f_b_cg6][h_next tg=*wd_f_b_cg8][s]
*wd_f_b_cg8
[cm][Hx/ev face=b8 p=b4 ][Hx/ev se=00 tx=2-8 ef=2-8 xr=5 ]
[h_back tg=*wd_f_b_cg7][h_next tg=*end_cg][s]

;;front_CG3
*wd_f_c_cg
[Hx/ev body=b1 head=h1 face=c1 p=a2 ][Hx/ev ef=3-1 ef2=1 ]
;[if exp="f.d_dress.tt=='non'" ][Hx/ev sleeve_b=00 sleeve=g_non ][endif]
[set_h_cg_role][hide_black]

*wd_f_xxx_cg
[h_back tg=*end_cg][h_next tg=*wd_f_c_cg2][s]
*wd_f_c_cg1
[cm][Hx/ev face=c1 ][Hx/ev ef=3-1 ]
[h_back tg=*end_cg][h_next tg=*wd_f_c_cg2][s]
*wd_f_c_cg2
[cm][Hx/ev body=b1 head=h1 face=c2 p=b0 ][Hx/ev se=00 tx=00 ef=00 xr=00 ef2=1 ]
[h_back tg=*wd_f_c_cg1][h_next tg=*wd_f_c_cg3][s]
*wd_f_c_cg3
[cm][Hx/ev body=b2 head=h2 face=c3 p=b1 ][Hx/ev se=3-3 tx=3-3 ef=3-3 xr=1 ef2=2 ]
[h_back tg=*wd_f_c_cg2][h_next tg=*wd_f_c_cg4][s]
*wd_f_c_cg4
[cm][Hx/ev body=b2 head=h2 face=c4 p=b2 ][Hx/ev se=3-4 tx=3-4 ef=3-4 xr=2 ef2=2 ]
[h_back tg=*wd_f_c_cg3][h_next tg=*wd_f_c_cg5][s]
*wd_f_c_cg5
[cm][Hx/ev body=b3 head=h3 face=c5 p=b3 ][Hx/ev se=3-5 tx=3-5 ef=3-5 xr=3 ef2=3 ]
[h_back tg=*wd_f_c_cg4][h_next tg=*wd_f_c_cg6][s]
*wd_f_c_cg6
[cm][Hx/ev face=c6 p=b3 ][Hx/ev se=3-5 tx=3-5 ef=3-5 xr=3 ]
[h_back tg=*wd_f_c_cg5][h_next tg=*wd_f_c_cg7][s]
*wd_f_c_cg7
[cm][Hx/ev face=c7 p=b1 ][Hx/ev se=3-7 tx=3-7 ef=3-7 xr=4 ]
[h_back tg=*wd_f_c_cg6][h_next tg=*wd_f_c_cg8][s]
*wd_f_c_cg8
[cm][Hx/ev face=c8 p=b4 ][Hx/ev se=3-8 tx=3-8 ef=3-8 xr=5 ]
[h_back tg=*wd_f_c_cg7][h_next tg=*end_cg][s]


;;backシーン1
*wd_b_x
[Hx/ev face=a2 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
	[_]（Đứng cho Sylvie và để tay cô ấy lên cây bên cạnh. [p]
	（Mặc dù nói bằng miệng là không sao, nhưng mặt Sylvie đỏ bừng vì xấu hổ. [p]
	[syl]Đã... không sao đâu. [p]
;[Hx/ev face=a2 ef=00 ]
;[Hx/ev face=a2 ]
	[_]（Sau một lúc âu yếm, đặt [Hxn n=v] lên [Hxn n=p] của cô ấy. [p]
[Hx/ev face=a5 body=1 p=v xr=0 se=1-4 tx=1-4 ef=1-4 ][se/ st=s-wet1 ]
	[syl]Hừm... hừ... [p]
	[_]（Cái khe khép chặt cũng hơi nới ra, bên trong bắt đầu ẩm ướt. [p]
	(Mặc dù ít nhất không có dấu hiệu ẩm ướt do căng thẳng. [p]
[Hx/ev face=a4 p=vm xr=0m tear=1 se=1-6 tx=2-3 ef=2-3 ][se/ l=t st=l-wet1 ]
	[_]（Bắt đầu nhẹ nhàng di chuyển hông để không gây áp lực lên Sylvie. [p]
	[syl]Hừm... hừm... [p]
	[_]（Có lẽ do ở ngoài trời nên bị phân tâm bởi âm thanh của gió và côn trùng, [r]
	Trở nên không yên lòng. [p]
	(Tuy nhiên, sự chuyển động lên xuống sâu và [Hxn n=v] bắt đầu ẩm ướt [r]
	Đang rõ ràng thể hiện cảm giác khoái cảm và hưng phấn. [p]
[Hx/ev face=a5 body=2 ]
	[syl]Hừm... ♡ ưm...! ♡ [p]
	[_]（Sylvie cố gắng giữ âm thanh ngọt ngào không tràn ra, nhưng [r]
	Khi lặp lại những cú đẩy sâu như vỗ về, cô không thể kiềm chế và bắt đầu phát ra âm thanh nhỏ. [p]
[Hx/ev face=a6 tx=1-7 ef=1-7 ][se/ l=t st=l-wet2 ]
	[syl]Ah...! ♡ ...Hả! ♡ [p]
	[_]（Sau một thời gian [Hxn n=x] và tiếng kêu của Sylvie to dần lên, [r]
	Cảm thấy dần dần cả hai đang tiến gần đến giới hạn của mình. [p]
[Hx/ev face=b7 tear=2 ]
	[syl]Ah... [name h=1]... Tôi, sắp... ♡ [p]
	Ahh! ♡♡ [p]
[Hx/ev face=a10 body=3 p=v xr=1 z_b=1 se=1-9 tx=1-9 ef=1-9 ][se/ st=fin1 ]
	[syl][if exp="f.g_config.x_speak==1" ]Sẽ... [endif]
	Hừm... ưm̃！♡！♡♡ [p]
	[_]（Cuối cùng ấn mạnh hông vào [r]
	Nhấn toàn bộ [Hxn n=p] vào [Hxn n=iv] của Sylvie và phun ra [Hxn n=z]. [p]
[Hx/ev face=c3 se=00 tx=1-10 ef=1-10 ]
	[syl]Hả...! ♡ Hả...! ♡♡ [p]
	Em...đã...[name h=1] bên ngoài...[Hxns n=x] làm vậy... ♡ [p]

[jump/ tg=*wd_b_end cond="tf.hist_mode>=1"]
[if exp="f.h_memory.forest>=1" ][else][eval exp="f.h_memory.forest=1" ][endif]
[if exp="f.x_count.forest>=1" ][else][eval exp="f.x_count.forest=0" ][endif]
[eval exp="f.h_count.ext+=1, f.h_count.ext_v+=1" ]
[eval exp="f.h_state.v+=1, f.state.lust+=4, f.state.love+=6" ]
[jump/ tg=*wd_b_end ]

;;backシーン2
*wd_b_xx
[Hx/ev face=b7 ef=2-2 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
[_]（Khi làm cho Sylvie đứng và đặt tay lên cây bên cạnh, Sylvie đã tự mình ưỡn hông ra.[p]
;[Hx/ev face=b2 ef=2-2 ]
	（Khi mông được ưỡn ra như đang mời gọi, tôi đặt [Hxn n=p] lên đó,[r]
	cô ấy quay lại nhìn tôi như thể đang chờ đợi.[p]
	[syl]Khi làm [Hxns n=x] bên ngoài thật hồi hộp,lúc đầu thì sợ nhưng… không biết tại sao lại có vẻ như nghiện mất rồi…。[p]
	[_]（Mặc dù có vẻ xấu hổ khi gò má ửng hồng và quan tâm đến xung quanh,[r]
	nhưng có vẻ cô ấy cũng bắt đầu tận hưởng điều đó.[p]
[Hx/ev face=b3 body=1 p=v xr=0 se=2-3 tx=1-4 ef=2-3 ][se/ st=s-wet1 ]
	（Tôi đưa [Hxn n=p] vào khe hở ẩm ướt của cô ấy,[p]
	[syl]Ah…[Hxns n=v ex=1 ]♡Hả̃♡[p]
	[_]（Nhiệt độ ấm áp của [Hxn n=v] dễ dàng tiếp nhận [Hxn n=p], đồng thời biểu cảm của Sylvie chuyển sang trạng thái say mê.[p]
[Hx/ev face=b5 body=2 p=vm xr=0m tear=1 se=2-4 tx=2-3 ef=2-4 ][se/ l=t st=l-wet1 ]
	（Tôi bắt đầu di chuyển hông sâu và chậm rãi như thể đang tận hưởng thân nhiệt của Sylvie.[p]
	[syl]Hửm…♡Hứ…♡[p]
	[_]（Mặc dù cảm thấy không thoải mái khi quan hệ ở nơi công cộng,[r]
	Sylvie dường như đã bắt đầu giao phó cho khoái cảm.[p]
[Hx/ev face=c3 tear=2 tx=2-5 ef=2-5 ]
	[syl]Ah…♡[Hxns n=p ex=1 ]…Hả…！♡Ah！♡♡[p]
	[_]（Khi tôi từ từ khuấy động các nếp gấp thịt và tiếp tục đào sâu vào [Hxn n=iv],[r]
	Sylvie bắt đầu thở ra một tiếng rên rỉ nhẹ nhàng như thể do dự.[p]
[Hx/ev face=b8 body=3 p=vmm xr=0mm se=2-6 tx=2-6 ef=2-6 ][se/ l=t st=l-wet2 ]
	（Bị hấp dẫn bởi sự co thắt quyến rũ của [Hxn n=iv], động tác hông dần trở nên mạnh mẽ hơn.[p]
	[syl]Ah'！♡…Hả'！♡♡[name h=1]！♡！♡♡[p]
	[_]（Với tiếng rên rỉ không quan tâm đến việc ở ngoài trời,[r]
	Tôi cảm thấy [Hxn n=ex] của Sylvie đã gần đến.[p]
	（Tôi cũng cảm thấy mình đã gần đến giới hạn.[p]
	[syl]Ah'！♡Ah'！[if exp="f.g_config.x_speak==1" ]Tôi…[endif]♡♡[p]
[Hx/ev face=b9 p=v xr=1 z_b=1 tear=3 se=2-8 tx=2-8 ef=2-8 ][se/ st=fin1 ]
	[_]（Cuối cùng, tôi ấn hông một cách mạnh mẽ,[r]
	Tôi nhấn [Hxn n=p] hoàn toàn vào [Hxn n=iv] của Sylvie và phun [Hxn n=z].[p]
	[syl]Ôi…！！♡！♡♡[r]
	Ah'…！♡[if exp="f.g_config.x_speak==1" ]Tôi…[endif]u'…！！♡！♡♡♡[p]
[Hx/ev face=c3 se=3-9 tx=2-9 ef=2-9 ]
	Ah…♡Hứ…♡♡[r]
	[name h=1]…♡♡[p]

[jump/ tg=*wd_b_end cond="tf.hist_mode>=1"]
[if exp="f.h_memory.forest>=2" ][else][eval exp="f.h_memory.forest=2" ][endif]
[eval exp="f.h_count.ext+=2, f.h_count.ext_v+=2" ]
[eval exp="f.h_state.v+=2, f.state.lust+=7, f.state.love+=10" ]
[jump/ tg=*wd_b_end ]


;;backシーン3
*wd_b_xxx
[Hx/ev face=c1 ef=2-2 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
	Sylvie không do dự ưỡn hông ra, lắc mông như thể đang cầu xin.[p]
	[syl]Hả̃!…♡Hả̃!…♡♡[p]
[Hx/ev face=c2 body=2 ef=3-2 ]
	[_]（Khi tôi lộ rõ [Hxn n=p] đã cứng lại, Sylvie quay lại nhìn tôi với ánh mắt tràn đầy kỳ vọng.[p]
	[syl]Hả̃!…♡[name h=1] của [Hxns n=p]…♡♡[p]
	[_]（Mặc dù có vẻ cô ấy vẫn cảm thấy xấu hổ, nhưng[r]
	điều đó dường như đã bị niềm hưng phấn lấn át trong đầu cô ấy.[p]
	（Tôi đặt [Hxn n=p] lên khe hở của cô ấy, nơi đã bắt đầu nhỏ giọt.[p]
[Hx/ev face=c3 p=v xr=0 tear=1 se=3-3 tx=3-3 ef=3-3 ][se/ st=s-wet1 ]
	[syl]Nghĩ̃!…！♡！♡♡[p]
	[_]（Khi tôi từ từ đưa vào, [Hxn n=iv] nóng bỏng quấn lấy [Hxn n=p], [r]
	Sylvie đã thốt ra tiếng kêu mê mẩn.[p]
[Hx/ev face=c4 body=3 tear=2 p=vmm xr=0mm se=3-4 tx=3-4 ef=3-4 ][se/ l=t st=l-wet2 ]
	（Bây giờ nếu tôi chăm sóc Sylvie, chỉ khiến cô ấy thêm hồi hộp.[p]
	(Tiếng va chạm của hông vang lên từ đầu, tôi đập [Hxn n=u] mạnh mẽ.[p]
	[syl]Ah'！♡…Hả'！♡♡[name h=1]！♡！♡♡[p]
	[_]（Cô ấy bắt đầu thét lên mà không quan tâm rằng đang ở nơi công cộng.[p]
	(Tiếng rên ngọt ngào như đang say sưa với cảm giác thoải mái.[p]
[Hx/ev face=c5 se=3-6 tx=3-5 ef=3-5 ][se/ l=t st=l-wet3 ]
	[syl]Ah'！♡Hí…！♡♡Ah'e'！♡！♡♡♡[p]
	[_]（Khi tôi tăng tốc độ, cô ấy đã phát ra tiếng kêu lớn hơn từ cổ họng.[p]
	(Tình dục với Sylvie, người đang phát ra tiếng như thú dữ dưới bầu trời[r]
	đúng là hành vi giao phối của động vật.[p]
	[syl]Hí…！♡♡Ah'！♡♡♡[p]
	[_]（Theo bản năng, tôi tàn phá [Hxn n=iv] của Sylvie và cùng nhau thỏa mãn khoái cảm[p]
	(Khi tôi công phá Sylvie bằng những cú hông mạnh mẽ, tôi đã thở hổn hển,[r]
	nhưng sẽ không dừng lại cho đến khi tôi phun [Hxn n=z] vào cô ấy.[p]
[Hx/ev face=b8 tear=3]
	[syl]Ôi！！♡！♡♡[r]
	Ah'！♡Ah'…！！♡！♡♡♡[p]
	[_]（Cuộc giao hợp đầy nhiệt huyết kéo dài khiến thời điểm [Hxn n=ex] đã gần kề,[r]
	và khoái cảm đã đạt đến một mức độ không thể chịu nổi.[p]
[Hx/ev face=c6 p=v xr=1 z_b=3 se=3-8 tx=3-8 ef=3-8 ][se/ st=fin1 ]
	[syl]Ah'ah'！Ah'！♡！Ah'♡♡！♡！♡[if exp="f.g_config.x_speak==1" ]Tôi…Tôi…[endif]♡！♡♡[p]
	[_]（Tôi ấn mạnh hông của mình vào [Hxn n=u] của Sylvie như thể dồn hết trọng lượng[r]
	bắn [Hxn n=z] nóng bỏng vào sâu bên trong cô ấy.[p]
	[syl]Ah'…!♡！♡♡Gah…♡！♡♡！Ah'！♡♡♡[p]
	[_]（Mông của Sylvie rung lên vì những cơn co thắt của [Hxn n=ex], chân cô ấy cũng quỵ xuống vì không kiểm soát nổi,[r]
	nên dưới cơ thể tôi, cô ấy không được phép thay đổi tư thế.[p]
[Hx/ev face=c9 se=3-9 tx=3-9 ef=3-9 ]
	[syl]Ah̃!！♡♡Ah̃!！♡♡[p]

[jump/ tg=*wd_b_end cond="tf.hist_mode>=1"]
[if exp="f.h_memory.forest>=3" ][else][eval exp="f.h_memory.forest=3" ][endif]
[eval exp="f.h_count.ext+=3, f.h_count.ext_v+=3" ]
[eval exp="f.h_state.v+=6, f.state.lust+=12, f.state.love+=16" ]
[jump/ tg=*wd_b_end ]


;;backエンド
*wd_b_end
[hide_role][black]
[_]（[Hxn n=ex] của cứng ngắc tan ra, Sylvie đã sụp đổ tại chỗ, [r]
Sau khi điều chỉnh lại hơi thở, cô ấy vẫn không thể đứng thẳng lên được. [p]
[stop_bgm]…[p]
[return_memory cond="tf.hist_mode>=1" ]
[eval exp="f.x_count.sex+=1, f.x_count.forest+=1, f.h_count.cum+=1" ]

[if exp="f.act.time<=3" ][hide_role][black][stop_bgm]…[p]
[eval exp="f.act.last='sex',f.act.time='morning_forest'" ][return_bace][endif]
[eval exp="f.act.time='forest'" ][day_end]


;;back_CG1
*wd_b_a_cg
[Hx/ev face=a2 p=p_show xr=00 se=00 tx=00 ef=00 body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
;[call storage=TF/H/Hcg_set.ks target="*wd_b_show_set" ]
[set_h_cg_role][hide_black]
[h_back tg=*end_cg][h_next tg=*wd_b_a_cg2][s]

*wd_b_a_cg1
[cm][Hx/ev face=a2 p=p_show xr=00 se=00 tx=00 ef=00 body=0 hand_L=leg hand_R=leg ]
[h_back tg=*end_cg][h_next tg=*wd_b_a_cg2][s]
*wd_b_a_cg2
[cm][Hx/ev face=a5 body=1 p=v xr=0 tear=00 se=1-4 tx=1-4 ef=1-4 ]
[h_back tg=*wd_b_a_cg1][h_next tg=*wd_b_a_cg3][s]
*wd_b_a_cg3
[cm][Hx/ev face=a4 body=1 p=vm xr=0m tear=1 se=1-6 tx=2-3 ef=2-3 ]
[h_back tg=*wd_b_a_cg2][h_next tg=*wd_b_a_cg4][s]
*wd_b_a_cg4
[cm][Hx/ev face=a5 body=2 tx=2-3 ef=2-3 ]
[h_back tg=*wd_b_a_cg3][h_next tg=*wd_b_a_cg5][s]
*wd_b_a_cg5
[cm][Hx/ev face=a6 tear=1 tx=1-7 ef=1-7 ]
;[Hx/ev face=a5 ][Hx/ev se=1-6 tx=2-3 ef=2-3 xr=2 ef2=2 ]
[h_back tg=*wd_b_a_cg4][h_next tg=*wd_b_a_cg6][s]
*wd_b_a_cg6
[cm][Hx/ev face=b7 body=2 tear=2 p=vm xr=0m z_b=00 se=1-6 tx=1-7 ef=1-7 ]
;[Hx/ev body=b2 arm=ab1 face=a6 ][Hx/ev tx=1-7 ef=1-7 xr=3 ef2=3 ]
[h_back tg=*wd_b_a_cg5][h_next tg=*wd_b_a_cg7][s]
*wd_b_a_cg7
[cm][Hx/ev face=a10 body=3 p=v xr=1 z_b=1 se=1-9 tx=1-9 ef=1-9 ]
;[Hx/ev body=b3 arm=ab2 face=a7 ][Hx/ev se=1-8 tx=1-8 ef=1-8 xr=3 ]
[h_back tg=*wd_b_a_cg6][h_next tg=*wd_b_a_cg8][s]
*wd_b_a_cg8
[cm][Hx/ev face=c3 se=00 tx=1-10 ef=1-10 ]
;[Hx/ev face=a8 ][Hx/ev se=00 tx=1-9 ef=1-9 xr=4 ]
[h_back tg=*wd_b_a_cg7][h_next tg=*end_cg][s]

;[h_back tg=*wd_b_a_cg7][h_next tg=*wd_b_a_cg9][s]
;*wd_b_a_cg9
;[cm][Hx/ev face=a9 ][Hx/ev se=00 tx=1-10 ef=1-10 xr=5 ]
;[h_back tg=*wd_b_a_cg8][h_next tg=*end_cg][s]

;;back_CG2
*wd_b_b_cg
[Hx/ev face=b7 ef=2-2 p=p_show xr=00 se=00 tx=00 ef=00 body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
;[Hx/ev body=b0 arm=ab0 face=b1 ][Hx/ev ef2=1 ]
;[call storage=TF/H/Hcg_set.ks target="*wd_b_show_set" ]
;[set_h_cg_role][hide_black]

;*wd_b_xx_cg
;[h_back tg=*end_cg][h_next tg=*wd_b_b_cg2][s]
*wd_b_b_cg1
[cm][Hx/ev face=b7 ef=2-2 p=p_show xr=00 se=00 tx=00 ef=00 body=0 hand_L=leg hand_R=leg ]
;[Hx/ev face=b1 ][Hx/ev ef=00 ]
[h_back tg=*end_cg][h_next tg=*wd_b_b_cg2][s]

*wd_b_b_cg2
[cm][Hx/ev face=b3 body=1 p=v xr=0 tear=00 se=2-3 tx=1-4 ef=2-3 ]
;[Hx/ev face=b2 body=b0 ][Hx/ev se=00 tx=00 ef=2-2 xr=00 ]
[h_back tg=*wd_b_b_cg1][h_next tg=*wd_b_b_cg3][s]
*wd_b_b_cg3
[cm][Hx/ev face=b5 body=2 p=vm xr=0m tear=1 se=2-4 tx=2-3 ef=2-4 ]
;[Hx/ev body=b1 arm=ab0 face=b3 ][Hx/ev se=2-3 tx=1-4 ef=2-3 xr=1 ef2=1 ]
[h_back tg=*wd_b_b_cg2][h_next tg=*wd_b_b_cg4][s]
*wd_b_b_cg4
[cm][Hx/ev face=c3 body=2 p=vm xr=0m tear=2 se=2-4 tx=2-5 ef=2-5 ]
;[Hx/ev body=b2 arm=ab1 face=b4 ][Hx/ev se=2-4 tx=2-3 ef=2-4 xr=2 ef2=2 ]
[h_back tg=*wd_b_b_cg3][h_next tg=*wd_b_b_cg5][s]
*wd_b_b_cg5
[cm][Hx/ev face=b8 body=3 p=vmm xr=0mm z_b=00 tear=2 se=2-6 tx=2-6 ef=2-6 ]
;[Hx/ev body=b2 arm=ab1 face=b5 ][Hx/ev se=2-4 tx=2-5 ef=2-5 xr=2 ef2=2 ]
[h_back tg=*wd_b_b_cg4][h_next tg=*wd_b_b_cg6][s]
*wd_b_b_cg6
[cm][Hx/ev face=b9 p=v xr=1 z_b=1 tear=3 se=2-8 tx=2-8 ef=2-8 ]
;[Hx/ev body=b3 arm=ab2 face=b6 ][Hx/ev se=2-6 tx=2-6 ef=2-6 xr=3 ef2=3 ]
[h_back tg=*wd_b_b_cg5][h_next tg=*wd_b_b_cg7][s]
*wd_b_b_cg7
[cm][Hx/ev face=c3 se=3-9 tx=2-9 ef=2-9 ]
;[Hx/ev face=b7 ][Hx/ev se=2-8 tx=2-8 ef=2-8 xr=4 ]
[h_back tg=*wd_b_b_cg6][h_next tg=*end_cg][s]
;[h_back tg=*wd_b_b_cg6][h_next tg=*wd_b_b_cg8][s]
;*wd_b_b_cg8
;[cm]
;[Hx/ev face=b8 ][Hx/ev se=00 tx=2-9 ef=2-9 xr=5 ]
;[h_back tg=*wd_b_b_cg7][h_next tg=*end_cg][s]

;;back_CG3
*wd_b_c_cg
[Hx/ev face=c1 ef=2-2 p=p_show body=1 ef=00 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
;[Hx/ev body=b0 face=c1 ][Hx/ev ef2=1 ef=2-2 ]
;[call storage=TF/H/Hcg_set.ks target="*wd_b_show_set" ]
;[set_h_cg_role][hide_black]

;*wd_b_xxx_cg
;[h_back tg=*end_cg][h_next tg=*wd_b_c_cg2][s]
*wd_b_c_cg1
[cm][Hx/ev face=c1 ef=2-2 p=p_show body=1 ef=00 hand_L=leg hand_R=leg ]
;[Hx/ev face=c1 ][Hx/ev ef=2-2 ]
[h_back tg=*end_cg][h_next tg=*wd_b_c_cg2][s]
*wd_b_c_cg2
[cm][Hx/ev face=c2 body=2 p=p_show xr=00 tear=00 se=00 tx=00 ef=3-2 ]
;[Hx/ev body=b0 face=c2 ][Hx/ev se=00 tx=00 ef=3-2 xr=00 ef2=1 ]
[h_back tg=*wd_b_c_cg1][h_next tg=*wd_b_c_cg3][s]

*wd_b_c_cg3
[cm][Hx/ev face=c3 body=2 p=v xr=0 tear=1 se=3-3 tx=3-3 ef=3-3 ]
;[Hx/ev body=b1 arm=ab0 face=c3 ][Hx/ev se=3-3 tx=3-4 ef=3-3 xr=1 ef2=2 ]
[h_back tg=*wd_b_c_cg2][h_next tg=*wd_b_c_cg4][s]
*wd_b_c_cg4
[cm][Hx/ev face=c4 body=3 tear=2 p=vmm xr=0mm se=3-4 tx=3-4 ef=3-4 ]
;[Hx/ev body=b2 arm=ab1 face=c4 ][Hx/ev se=3-4 tx=3-3 ef=3-4 xr=3 ef2=2 ]
[h_back tg=*wd_b_c_cg3][h_next tg=*wd_b_c_cg5][s]
*wd_b_c_cg5
[cm][Hx/ev face=c5 tear=2 se=3-6 tx=3-5 ef=3-5 ]
;[Hx/ev body=b3 arm=ab2 face=c5 ][Hx/ev se=3-6 tx=3-5 ef=3-5 xr=3 ef2=3 ]
[h_back tg=*wd_b_c_cg4][h_next tg=*wd_b_c_cg6][s]
*wd_b_c_cg6
[cm][Hx/ev face=b8 tear=3 p=vmm xr=0mm z_b=00 se=3-6 tx=3-5 ef=3-5 ]
;[Hx/ev face=c6 ][Hx/ev se=3-6 tx=3-6 ef=3-6 ]
[h_back tg=*wd_b_c_cg5][h_next tg=*wd_b_c_cg7][s]
*wd_b_c_cg7
[cm][Hx/ev face=c6 p=v xr=1 z_b=3 se=3-8 tx=3-8 ef=3-8 ]
;[Hx/ev face=c7 ][Hx/ev se=3-8 tx=3-8 ef=3-8 xr=4 ]
[h_back tg=*wd_b_c_cg6][h_next tg=*wd_b_c_cg8][s]
*wd_b_c_cg8
[cm][Hx/ev face=c9 se=3-9 tx=3-9 ef=3-9 ]
;[Hx/ev face=c8 ][Hx/ev se=3-9 tx=3-9 ef=3-9 xr=5 ]
[h_back tg=*wd_b_c_cg7][h_next tg=*end_cg][s]
