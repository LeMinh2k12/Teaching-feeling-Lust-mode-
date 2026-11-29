;;回想分岐
*self_decide
[cm][if exp="tf.hist_mode==1" ][jump/ tg=*H_self_first ]
[elsif exp="tf.hist_mode==2" ][jump/ tg=*H_self ][endif]
[call storage=TF/H/Hcg_set.ks target="*self_set" ]
[if exp="tf.hist_mode==11" ][jump/ tg=*a_cg ]
[elsif exp="tf.hist_mode==12" ][jump/ tg=*b_cg ][endif]
;[bgm st=MT][show_message_w][call storage=TF/H/Hcg_set.ks target="*self_set" ]

*end_cg
[cm][return_memory]

;;初回
*H_self_first
[cm][save_dress][stop_bgm][black][show_message_w][_]…[p]
[bg/ g=bg/ st=door]
（Tôi mở cửa nhà, nhưng dường như Sylvie không có ở quanh lối vào.[p]
（Tôi tạm đặt những thứ vừa mua xuống và bắt đầu tìm kiếm Sylvie.[p]
[bg/ g=bg/ st=room]
…。 [p]
（Không cảm nhận được sự hiện diện ở gần, tôi bước về phía phòng ngủ.[p]
[black]
（... Khi đứng trước cánh cửa phòng ngủ đang khép hờ, tôi nghe thấy tiếng của Sylvie khẽ vọng ra từ bên trong.[p]
[syl]Hmm.phù…[p]
[call storage=TF/H/Hcg_set.ks target="*self_set" ][bgm st=MT]
[hcg/ eyes=a1 body=b2 head=h2 ef2=2 ][h_ef/ se=0-1 tx=0-1 ef=0-1 xr=00 ]
[call storage=TF/H/Hcg_set.ks target="*self_show_set" ]

[show_effect][hide_black]
[_]（Khi nhìn qua khe cửa, Sylvie đang nằm trên giường với thân thể gần như trần truồng.[p]
[se/ l=t  st=l-wet1 ][syl]…hả♡…ừm…[name]♡[p]
[_]（Tôi không nhớ đã cho Sylvie chiếc áo sơ mi của đàn ông quá lớn như vậy, nhưng[r]
kí ức về việc đưa nó vào giỏ giặt thì rất mới mẻ.[p]
（Cô ấy nắm chặt ống tay áo thừa của chiếc áo bên miệng,[r]
còn tay phải trống rỗng thì đang hướng tới phần thân dưới không mặc gì.[p]
[se/ l=t  st=oral2 ]
[syl]Hừm…hả…♡[p]
[_]（Khi lắng nghe, tôi nghe thấy hơi thở sâu của Sylvie và[r]
âm thanh nước nhỏ giọt từ những ngón tay mảnh khảnh đang vuốt ve [Hxn n=v].[p]
[syl][name]…♡[name h=1]…♡♡[p]
[_]（Lời gọi của Sylvie dường như không hướng về phía bên ngoài cửa, mà vô thức bật ra.[p]
（Có vẻ như cô ấy đang đắm chìm trong hành động, không hề nhận ra ánh mắt của tôi.[p]
[hcg/ ef2=move ][se/ l=t  st=oral3 ]
[syl]Á…ừm♡…[name h=1]…♡♡[p]
[_]（Âm thanh từ hơi thở của Sylvie và âm thanh nước phát ra từ [Hxn n=v] ngày càng lớn và mãnh liệt.[p]
（Có lẽ sắp đạt đến giới hạn, sự chuyển động của ngón tay đã sâu và dữ dội hơn.[p]
[syl]Ừm♡…[name h=1]…♡♡…[name h=1]♡[p]
[_]（Những ngón tay mảnh mai chìm vào [Hxn n=iv], và mỗi lần rút ra[r]
âm thanh nước tràn ra từ [Hxn n=w] vang lên rầm rầm.[p]

[hcg/ eyes=a2 ef2=squi ][se/  st=squi ][h_ef/ se=0-2 tx=0-2 ef=0-2 ]
[syl]…á！♡…hừm…♡♡ừm…♡♡♡！[p]
[_]（Sylvie siết chặt vai, cơ thể căng cứng vì cảm giác từ [Hxn n=ex].[p]
[syl]Ừm…ư…♡[p]

[bg/ t=0 g=H/ st=auto2 ]
[hcg/ eyes=a3 ef2=2 ][h_ef/ se=0-3 tx=0-3 ef=0-3 ]
[_]（Từng ngón tay của Sylvie không rời khỏi [Hxn n=v] mà vẫn thư giãn, thỉnh thoảng cơ thể cô ấy run rẩy,[r]
đôi mắt mơ màng đang bơi lội trong dư vị.[p]
[syl]Hả…hả…♡[name h=1]…♡[p]

[hcg/ eyes=a4 ][h_ef/ tx=00 ef=0-4 ]
…………[p]
………Ủa…[name]？[p]
[_]（Đôi mắt đang mơ màng bỗng chốc bắt gặp ánh nhìn của tôi,[r]
Sylvie mở to mắt và lập tức đông cứng lại.[p]
[syl]Á…À…[name]…đây là…[p]
[_]（Mặc dù mặt đỏ bừng, cô ấy tỏ ra hoang mang và sợ hãi,[r]
vẻ mặt phức tạp của Sylvie co rúm lại trên giường.[p]
[hide_role][set_win_frame][black]
（Sau một chút ngần ngại, Sylvie[r]
ngẩng đầu lên trong sự hoảng loạn, ánh mắt bối rối.[p]
[jump/ tg=*end cond="tf.hist_mode>=1"]

[save_dress]
[iscript]
f.situ.situ='room'
f.d_dress.type='up', f.d_dress_b.n='non', f.d_eri.n='non', f.d_eri.sub_p=0
f.d_under_b.n='non', f.d_under_p.n='non', f.d_hat.n='non'
f.d_pin.n='non', f.d_ribbon.n='non'
f.d_dress_a	={ n:'kare', type:'non', sub_p:0, c1:7, c2:2, c3:7, c1b:0, c2b:20, c3b:0}	
f.d_kata.n='non'

[endscript]
[load_d_info_all][set_stand][bg/ g=bg/ st=bed]
[f/ y=c c=p m=n][show_stand]
[m/re][syl]À, không phải vậy đâu, em định giặt đồ mà…。[r]
[m/re]Vì vậy, áo sơ mi của [name]… thật sự thu hút sự chú ý một cách lạ lùng…。[p_]
[m/re]À, ờ… và…[r]
[m/re]Rằng… chính em cũng không hiểu rõ nữa…。[p_]
[f/ y=c e=cl c=p]À… xin lỗi… xin lỗi.[p_]
[choice_xy][btn/ l=y tg=*ok gr=ch/ok ][btn/ tg=*cute gr=ch/was_cute ][s]

*cute
[cm][f/ y=c c=p]Ủa…？[p_]
…。[p_]
[m/re]Nếu không bị ghét, thì tốt quá…。[p_]
[f/ y=c e=cl c=p]Uuu…。[p_]
[_]（Có lẽ không tìm được lời nào[r]
mà mặt đỏ bừng, biểu cảm phức tạp cúi gằm xuống。[p_]
[if exp="tf.hist_mode>=1" ][else][eval exp="f.state.lust+=10" ][endif]
[jump/ tg=*end ]

*ok
[cm][f/ y=c c=p]…Có phải bạn cảm thấy ghê tởm không？[lr_]
[m/re]Bạn không ghét em chứ？…Thật sao？[p_]
[f/ y=c e=cl c=p m=n]…[p]
[f/ y=c c=p]Xin lỗi… đã làm rối loạn mọi thứ.[lr_]
[m/re]Nếu bị ghét thì em sẽ phải làm sao, em đã sợ hãi quá…。[p_]
[if exp="tf.hist_mode>=1" ][jump/ tg=*end ][endif]
[eval exp="f.state.love+=10" ]

*end
[black][load_dress][stop_bgm]
[return_memory cond="tf.hist_mode>=1" ]
[eval exp="f.x_count.self=1, f.h_count.ext+=1, f.h_count.ext_v+=1" ]
[eval exp="f.state.sexless-=1" cond="f.temp_flg.sexless_c>=1"]
[jump/ st=talk/town tg=*after_town ]

;;2回目以降
*H_self
[cm][stop_bgm][black][show_message_w][_]…[p][bgm st=MT][call storage=TF/H/Hcg_set.ks target="*self_set" ]
（Sylvie nằm trên giường, nhẹ nhàng đặt ngón tay lên [Hxn n=v].[p]
（Cô ấy đã nhìn về phía tôi một thời gian, ánh mắt lảng tránh,[r]
nhưng rồi dường như đã quyết định, bắt đầu di chuyển ngón tay từ từ.[p]
[hcg/ eyes=b1 ][call storage=TF/H/Hcg_set.ks target="*self_show_set" ]
[h_ef/ se=1-1,2 tx=1-1,2 ef=1-1,2 xr=00 ]
	[show_effect][hide_black]
	[syl]…ư[p]
	[_]（Cũng như lần đầu tiên khi tôi thấy Sylvie tự an ủi mình,[r]
	cô ấy đang che miệng và mũi bằng ống tay áo thừa bên trái, trong khi tay phải đang di chuyển.[p]
	[syl]Hừm…[p]
	[_]（Cô ấy lặp lại hơi thở sâu, dường như đang hít vào mùi của chiếc áo sơ mi.[p]
	[syl]Ưm…♡[p]
[hcg/ eyes=b2 body=b1 head=h1 ][se/ l=t  st=l-wet1 ]
	[_]（Một thời gian sau, tôi bắt đầu nghe thấy âm thanh khác ngoài hơi thở của cô ấy từ trên giường.[p]
	（Những ngón tay của Sylvie nhẹ nhàng vuốt ve [Hxn n=v], dần dần ướt át,[r]
	và âm thanh nhỏ giọt vang lên trong căn phòng.[p]
	[syl]Hừm…♡ừm…♡[p]
	（Dần dần, chuyển động của ngón tay trở nên mạnh mẽ và sâu hơn,[r]
	và hơi thở của Sylvie cùng âm thanh nước trở nên rõ ràng hơn trong tai tôi.[p]
[hcg/ eyes=b3 ][h_ef/ se=1-3-6 tx=1-3,4 ef=1-3,4 ]
	（Có lẽ nhận ra âm thanh khiêu dâm phát ra từ [Hxn n=v], cô ấy[r]
	bất chợt liếc nhìn về phía tôi.[p]
[hcg/ eyes=b4 body=b2 head=h2 ef2=2 ][se/ l=t  st=oral2 ]
	（Khi ánh mắt chạm nhau, biểu cảm của Sylvie trở nên đỏ bừng vì xấu hổ[r]
	và cô ấy ngay lập tức cúi mắt xuống.[p]
	[syl][if exp="f.x_count.self>=50" ]
		"Khi bị [name] nhìn thấy… em cảm thấy mình có một cảm giác kỳ lạ…"[p]
	[elsif exp="f.x_count.self>=25" ]
		"Em cảm thấy rất xấu hổ… tại sao lại cảm thấy như vậy…"[p]
	[endif]
	[_]（Nguyên nhân khiến má cô ấy đỏ bừng có thể là do xấu hổ, hưng phấn, hoặc cả hai,[r]
	cô ấy vẫn tiếp tục di chuyển ngón tay trong khi hơi thở trở nên dồn dập hơn.[p]
[hcg/ eyes=b5 ef2=move ][h_ef/ tx=1-5,6 ef=1-5,6 ]
	[syl]Hả…♡…Hừm…♡♡[p]
	[_]（Nước từ [Hxn n=w] đang nhỏ giọt, làm ướt ga trải giường, và cơ thể cô ấy bắt đầu thực sự tận hưởng khoái cảm.[p]
	[syl]Á…ưm♡…[name h=1]…♡♡[p]
	[_]（Sylvie bắt đầu gọi tôi, nhưng sau đó không có từ nào có nghĩa tiếp theo.[lr]
	Có lẽ việc nói ra điều đó cũng là một phần trong "hành động" của cô ấy.[p]
	[syl]Ừm♡…[name h=1]♡♡…[name h=1]♡[p]

[hcg/ eyes=b6 ]
	[_]（Sylvie lại nghiêng đầu về phía tôi.[p]
	（Lần này, cô ấy không quay đi sau khi ánh mắt chạm nhau mà nhìn chằm chằm về phía tôi.[p]
	[syl][name h=1]…♡Hả…♡…Ưm♡[p]
	[_]（Đôi mắt của cô ấy, khác với khi chúng tôi gần gũi nhau,[r]
	đầy sự đau khổ và khao khát, như thể đang cầu xin điều gì đó.[p]
	[syl]Á…ưm♡…[name h=1]…♡♡[p]
[se/ l=t  st=oral3 ]
	[_]（Âm thanh hơi thở của Sylvie và âm thanh nước từ [Hxn n=v] trở nên lớn hơn và mãnh liệt hơn.[p]
	[syl]Ưm♡…[name h=1]♡♡…[name h=1]♡[p]
	[if exp="f.x_count.self>=25" ][name h=1]…đang nhìn…♡[p][endif]
	[if exp="f.x_count.self>=50" ][name h=1]…♡♡anh có nghe thấy không?♡[lr]Âm thanh xấu hổ của em…♡ đang phát ra♡♡[p][endif]
	[_]（Dù tôi đang chăm chú quan sát hành động khiêu dâm của Sylvie,[r]
	các ngón tay mảnh mai của cô ấy vẫn tiếp tục xoay quanh [Hxn n=iv], và âm thanh nước chảy vang lên.[p]
	（Có lẽ đã đến giới hạn, chuyển động của các ngón tay trở nên mãnh liệt hơn.[p]

[hcg/ eyes=b7 ef2=squi ][h_ef/ se=1-7 tx=1-7 ef=1-7 ]
[se/  st=squi ][bg/ t=0 g=H/ st=auto2 ]
	[syl]Á！♡…Hừm…♡♡Ưm…♡♡♡！
	[if exp="f.g_config.x_speak==1" ][lr][Hxns n=v ex=1 ]Em sắp…hừm…♡！♡♡[endif][p]
	[_]（Sylvie siết chặt vai, cơ thể cứng lại vì khoái cảm từ [Hxn n=ex].[p]

[hcg/ eyes=b8 ef2=2 ][h_ef/ se=1-8 tx=1-8 ef=1-8 ]
	[syl]Hả…hả……Ưm…♡[p]
	……[name h=1]♡[r]
	Anh có hài lòng… với em không?[p]

[return_memory cond="tf.hist_mode>=1" ]
[if exp="f.x_count.self>=100" ][eval exp="f.state.lust+=5" ]
[elsif exp="f.x_count.self>=75" ][eval exp="f.state.lust+=4" ]
[elsif exp="f.x_count.self>=50" ][eval exp="f.state.lust+=3" ]
[elsif exp="f.x_count.self>=25" ][eval exp="f.state.lust+=2" ]
[elsif exp="f.x_count.self>=10" ][eval exp="f.state.lust+=1" ][endif]

[eval exp="f.state.lust+=5, f.state.love+=10, f.x_count.self+=1" ]
[eval exp="f.h_count.ext+=1, f.h_count.ext_v+=1" ]
[jump/ st=H/Hx_sys tg=*self_after ]


;;CG1
*a_cg
[hcg/ eyes=a1 body=b2 head=h2 ef2=move ][h_ef/ se=0-1 tx=0-1 ef=0-1 xr=00 ]
[call storage=TF/H/Hcg_set.ks target="*self_show_set" ]
[show_effect][hide_black]
[h_back tg="*end_cg"][h_next tg="*a_cg2"][s]

*a_cg1
[cm][hcg/ eyes=a1 ef2=move ][h_ef/ se=0-1 tx=0-1 ef=0-1 xr=00 ]
[h_back tg="*end_cg"][h_next tg="*a_cg2"][s]
*a_cg2
[cm][hcg/ eyes=a2 ef2=squi ][h_ef/ se=0-2 tx=0-2 ef=0-2 ][bg/ t=0 g=H/ st=auto1 ]
[h_back tg="*a_cg1"][h_next tg="*a_cg3"][s]
*a_cg3
[cm][hcg/ eyes=a3 ef2=2 ][h_ef/ se=0-3 tx=0-3 ef=0-3 ][bg/ t=0 g=H/ st=auto2 ]
[h_back tg="*a_cg2"][h_next tg="*a_cg4"][s]
*a_cg4
[cm][hcg/ eyes=a4 ][h_ef/ tx=00 ef=0-4 ]
[h_back tg="*a_cg3"][h_next tg="*end_cg"][s]

;;CG2
*b_cg
[hcg/ eyes=b1 ][h_ef/ se=1-1,2 tx=1-1,2 ef=1-1,2 xr=00 ]
[call storage=TF/H/Hcg_set.ks target="*self_show_set" ]
[show_effect][hide_black]
[h_back tg="*end_cg"][h_next tg="*b_cg2"][s]

*b_cg1
[cm][hcg/ eyes=b1 body=b0 head=h0 ][h_ef/ se=1-1,2 tx=1-1,2 ef=1-1,2 xr=00 ]
[h_back tg="*end_cg"][h_next tg="*b_cg2"][s]

*b_cg2
[cm][hcg/ eyes=b2 body=b1 head=h1 ][h_ef/ se=1-1,2 tx=1-1,2 ef=1-1,2 ]
[h_back tg="*b_cg1"][h_next tg="*b_cg3"][s]
*b_cg3
[cm][hcg/ eyes=b3 body=b1 head=h1 ef2=1 ][h_ef/ se=1-3-6 tx=1-3,4 ef=1-3,4 ]
[h_back tg="*b_cg2"][h_next tg="*b_cg4"][s]
*b_cg4
[cm][hcg/ eyes=b4 body=b2 head=h2 ef2=2 ][h_ef/ tx=1-3,4 ef=1-3,4 ]
[h_back tg="*b_cg3"][h_next tg="*b_cg5"][s]
*b_cg5
[cm][hcg/ eyes=b5 ef2=move ][h_ef/ tx=1-5,6 ef=1-5,6 ]
[h_back tg="*b_cg4"][h_next tg="*b_cg6"][s]
*b_cg6
[cm][hcg/ eyes=b6 ef2=move ][h_ef/ se=1-3-6 tx=1-5,6 ef=1-5,6 ]
[bg/ t=0 g=H/ st=auto1 ]
[h_back tg="*b_cg5"][h_next tg="*b_cg7"][s]
*b_cg7
[cm][hcg/ eyes=b7 ef2=squi ][h_ef/ se=1-7 tx=1-7 ef=1-7 ]
[bg/ t=0 g=H/ st=auto2 ]
[h_back tg="*b_cg6"][h_next tg="*b_cg8"][s]
*b_cg8
[cm][hcg/ eyes=b8 ef2=2 ][h_ef/ se=1-8 tx=1-8 ef=1-8 ]
[h_back tg="*b_cg7"][h_next tg="*end"][s]


