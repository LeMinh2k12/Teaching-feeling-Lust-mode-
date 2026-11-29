
*morning_decide
[cm][call storage=TF/H/Hcg_set.ks target="*ktn_set" ]
[if exp="tf.hist_mode==11" ][jump/ tg=*ktn_a_cg ]
[elsif exp="tf.hist_mode==12" ][jump/ tg=*ktn_b_cg ]
[elsif exp="tf.hist_mode==13" ][jump/ tg=*ktn_c_cg ][endif]
[show_message_w]
[if exp="tf.hist_mode==3" ][jump/ tg=*ktn_xxx ]
[elsif exp="tf.hist_mode==2" ][jump/ tg=*ktn_xx ]
[elsif exp="tf.hist_mode==1" ][jump/ tg=*ktn_x ][endif]

*end_cg
[cm][return_memory]


;;導入
*ktn_morning
[cm][black][stop_bgm]
[_]（Buổi sáng, khi tỉnh dậy thì có vẻ như Sylvie đã dậy trước và không còn ở trên giường nữa。[p]
…[p]
（Khi ra khỏi phòng, bóng dáng của Sylvie đứng ở bếp hiện ra trước mắt.[p]
(Cô ấy có vẻ đang chuẩn bị bữa sáng,[r]
[if exp="f.d_dress.type=='onp' && f.d_dress.h=='xxx' || f.d_dress.type=='up' && f.d_dress_a.h=='xxx' && f.d_dress_b.h=='xxx'" ]
Cô ấy gần như không mặc quần áo.
[elsif exp="f.d_dress.type=='up' && f.d_dress_a.h=='xxx'" ]
Phần thân trên của cô ấy gần như không mặc quần áo.
[elsif exp="f.d_dress.type=='up' && f.d_dress_b.h=='xxx'" ]
Phần thân dưới của cô ấy gần như không mặc quần áo.
[endif][p]
（Khi Sylvie vươn tay về phía trong bếp,[r]
cái mông nhỏ nhắn của cô ấy nổi bật giữa tầm nhìn.[p]
[choice_xy][btn/ l=y tg=*ktn_hold gr=ch/hold ][btn/ tg=*ktn_hi gr=ch/call ][s]


*ktn_hi
[cm][eval exp="f.act.time=0" ]
（Kìm nén sự thôi thúc đang dâng trào bằng lý trí, tôi gọi Sylvie.[p]
[set_stand][f/ m=sn][bg/ g=bg/ st=room][show_stand]
[syl][m/re]À, chào buổi sáng, [name]。[lr_]
[f/ e=smile m=s]Bây giờ em đang chuẩn bị bữa sáng, nên xin hãy chờ một chút.[p_]
[black]…[p][bgm_room][return_bace]

;;分岐
*ktn_hold
[cm][bgm st=MT][save_dress]
[call storage=TF/H/Hcg_set.ks target="*ktn_set" ]
[if exp="f.h_memory.morning>=2 && (f.state.lust>=600 || f.state.mood=='lust')" ][jump/ tg=*ktn_xxx ]
[elsif exp="f.h_memory.morning>=1 && (f.state.mood=='calm' && f.state.lust>=600 || f.state.lust>=200 && f.state.mood!='calm' || f.state.mood=='lust' )" ][jump/ tg=*ktn_xx ]
[else][jump/ tg=*ktn_x ][endif]

;;シーン1
*ktn_x
[Hx/ev face=a1 ef=1-1 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
	[syl]Hả!?[p]
[Hx/ev face=a2 ef=00 ]
	À, [name]. Chào buổi sáng…[p]
;	[_]（[Hxn n=p] đã không thể kiềm chế được khi thấy dáng vẻ quyến rũ của Sylvie và đã đặt tay lên mông cô ấy một cách vô tư.[p]
	[_]（[Hxn n=p] đã không thể kiềm chế được khi thấy dáng vẻ của Sylvie và đã đặt tay lên mông cô ấy một cách vô tư.[p]
	[syl]Em đang chuẩn bị bữa sáng, nhưng mà…[p]
	À thì, cái đó.[lr]
	Có phải…[Hxns n=x ex=1 ] làm không… bây giờ ngay tại đây?[p]
[Hx/ev face=a3 ]
	…thì… xin mời.[p]
	[_]（Mặc dù có vẻ ngại ngùng, Sylvie đã e dè đưa mông ra.[p]
	(Không chuẩn bị trước, Sylvie cũng [Hxn n=p] bị cọ vào mông và có vẻ bắt đầu phấn khích.[p]
	([Hxn n=v] dần dần bắt đầu có độ ẩm.[p]
[Hx/ev face=a4 p=v xr=0 tear=1 se=1-4 tx=1-4 ef=1-4 ][se/ st=s-wet1 ]
	[syl]n… à[p]
	[_]（Lướt nhẹ, cho [Hxn n=v] vào trong [Hxn n=p] của Sylvie.[p]
[Hx/ev face=a5 tx=00 se=1-5 ef=1-5 ]
	[syl]Hừ̃.[p]
	[_]（Sylvie cũng đang tiếp nhận [Hxn n=p] một cách vững vàng.[p]
	(Có vẻ như không cần phải tăng tốc độ từ từ.[p]
[Hx/ev face=a6 body=1 p=vm xr=0m exx=1 se=1-6 tx=1-6 ef=1-6 ][se/ l=t st=l-wet1 ]
	（Từ từ tận hưởng sâu bên trong Sylvie.[p]
	[syl]Hmm... Hừm! Không... [Hxns n=p ex=1 y=của]♡[p]
	[_]（Có lẽ vì đang khép chân nên cảm giác [Hxn n=v] bị chèn ép mạnh hơn bình thường.[p]
	（Mỗi lần xoa bụng từ bên trong [Hxn n=iv], Sylvie lại cố gắng nín thở để kìm nén tiếng kêu.[p]
	[syl]... Hừm! Hmm... ♡ Hức! ♡[p]
	（Từ từ tăng tốc độ của piston theo thời gian.[p]
[Hx/ev face=a7 body=2 p=vmm xr=0mm tear=2 exx=2 tx=1-7 ef=1-7 ][se/ l=t st=l-wet2 ]
	[syl]Guuh! ♡… Hiiin!! ♡[p]
	[_]（Từ bụng dưới của Sylvie đã ướt sũng, [Hxn n=w] tràn ra và chảy xuống đất qua chân.[p]
	（Piston đã đạt tốc độ khá nhanh, [r]
	Mông và hông ướt [Hxn n=w] va chạm nhau phát ra âm thanh nghe rất sướng tai.[p]
	（Ban đầu Sylvie cố gắng kiềm chế tiếng rên rỉ, [r]
	nhưng cô đã không thể kìm nén, tiếng rên của cô vang vọng trong bếp.[p]
[Hx/ev face=a8 body=3 se=1-8 tx=1-8 ef=1-8 ][se/ l=t st=l-wet3 ]
	[syl]Ah! [name h=1]!! ♡ Em, đã đủ rồi! ♡[p]
	[_]（Đầu gối của Sylvie bắt đầu run rẩy và có vẻ như không thể chống đỡ trọng lượng của cơ thể nữa.[p]
[Hx/ev face=a9 exx=3 p=v z_b=1 xr=1 se=1-9 tx=1-9 ef=1-9 ][se/ st=fin1 ]
	[syl]Hmm…!! [if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Đến rồi! [endif]！♡！♡♡[p]
	[_]（Cơ thể của Sylvie rung mạnh, đồng thời hông va chạm mạnh, [r]
	mang [Hxn n=z] vào sâu nhất.[p]
[Hx/ev face=a10 se=00 tx=1-10 ef=1-10 ]
	[syl]Haa…♡ Haa♡[p]
[jump/ tg=*ktn_end cond="tf.hist_mode>=1"]
[eval exp="f.h_state.v+=1, f.state.lust+=3, f.act.time='morning'" ]
[eval exp="f.state.love+=5, f.h_count.ext+=1, f.h_count.ext_v+=1" ]
[if exp="f.h_memory.morning>=1" ][else][eval exp="f.h_memory.morning=1" ][endif]
[jump/ tg=*ktn_end ]


;;シーン2
*ktn_xx
[Hx/ev face=b1 ef=2-1 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
	[syl]Hmm…![p]
[Hx/ev face=b2 ef=2-2 ]
	A, [name h=1]…。[p]
	[Hxns n=x ex=1 ]Làm vậy… sao?[p]
	…Xin mời.[p]
	[_]（Sylvie đã tự nhiên đẩy mông ra mà không nói gì.[p]
	（Khi [Hxn n=p] chạm vào mông, ngay lập tức [Hxn n=v] tràn ra từ [Hxn n=w].[p]
[Hx/ev face=b3 p=v xr=0 se=2-3 tx=2-3 ef=2-3 ][se/ st=s-wet1 ]
	[syl]Haã♡ Hmm… [Hxns n=p ex=1 y=của]! ♡[p]
	[_]（[Hxn n=iv] của Sylvie đã dễ dàng chấp nhận [Hxn n=p], [r]
	khi vừa được chèn vào đã phát ra tiếng kêu khoái cảm.[p]
[Hx/ev face=b4 body=1 p=vm xr=0m tear=1 exx=1 se=2-4 tx=2-4 ef=2-4 ][se/ l=t st=l-wet2 ]
	（Có vẻ không cần phải ngần ngại.[p]
	（Từ đầu đã bắt đầu di chuyển hông với một tốc độ nhất định.[p]
	[syl]Ah… Hmm! ♡ Haa! ♡♡[p]
	[_]（Cửa vào [Hxn n=v] bị kẹp giữa hai chân khép chặt hơn bình thường, [Hxn n=p] bị siết chặt.[p]
	（Mỗi lần xoa bụng từ bên trong [Hxn n=iv], Sylvie lại rung giọng phát ra tiếng kêu.[p]
[Hx/ev face=b5 body=2 tear=2 tx=2-5 ef=2-5 ]
	[syl]Aah…! ♡♡ [if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Sắp… rồi! ♡！♡♡[else]Ahh̃! ♡！♡♡[endif][p]
	[_]（Sylvie rung nhẹ một cách nhỏ bé.[lr]
	Có vẻ như cô ấy đã hơi [Hxn n=ex].[p]
	（Bỏ qua điều đó, [Hxn n=iv] được xoa bóp, [Hxn n=u] bị đẩy nhẹ, cả hai cùng nhau tăng cường khoái cảm.[p]
	[syl]Aah…! ♡ Aah…! ♡！♡ Aah̃…! ♡♡♡[p]
	（Từ bụng dưới của Sylvie, [Hxn n=w] tràn ra và nhỏ xuống chân tạo tiếng nhỏ giọt.[p]
[Hx/ev face=b6 body=3 p=vmm xr=0mm exx=2 se=2-6 tx=2-6 ef=2-6 ][se/ l=t st=l-wet3 ]
	[syl]Guuh!! ♡… Ũ!! ♡♡[p]
	[_]（Piston đã đạt tốc độ khá nhanh [r]
	khi hông và mông ướt [Hxn n=w] va chạm nhau phát ra âm thanh ướt áp.[p]
	（Những cơn co thắt của [Hxn n=iv] quấn lấy [Hxn n=p], tiếng rên của Sylvie cũng ngày càng to hơn.[p]
[Hx/ev face=b7 tx=2-7 ef=2-7 ]
	[syl]Aah! [name h=1] bằng [Hxns n=p ex=1 ]! ♡！♡ Em, [Hxns n=v ex=1 ] sẽ đến lớn lắm! ♡！♡♡[p]
	[_]（Đầu gối của Sylvie run rẩy và có vẻ như sắp đổ xuống.[p]
[Hx/ev face=b8 p=v xr=1 z_b=1 tear=3 exx=3 se=2-8 tx=2-8 ef=2-8 ][se/ st=fin1 ]
	[syl]Aahhh!! ♡ [if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Sắp… [Hxns n=v ex=1 ]Sắp đến rồi![endif]！♡！♡♡[p]
	[_]（Cơ thể của Sylvie giật mạnh và ngay lập tức đập vào hông, [r]
	nhét [Hxn n=z] vào chỗ sâu nhất.[p]
[Hx/ev face=b9 se=00 tx=2-9 ef=2-9 ]
	[syl]Hữ…♡ Haã…♡♡♡[p]
[if exp="tf.hist_mode>=1" ][jump/ tg=*ktn_end ][endif]
[eval exp="f.h_state.v+=3, f.state.lust+=7, f.act.time='morning'" ]
[eval exp="f.state.love+=10, f.h_count.ext+=3, f.h_count.ext_v+=3" ]
[if exp="f.h_memory.morning<=1" ][eval exp="f.h_memory.morning=2" ][endif]
[jump/ tg=*ktn_end ]

;;シーン3
*ktn_xxx
[Hx/ev face=c1 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
	[syl]Anh ơi![p]
	[_]（Mặc dù có sự tiếp xúc đột ngột, Sylvie đã phát ra một âm thanh ngọt ngào nào đó.[p]
[Hx/ev face=c2 xr=00 ef=3-2 ]
	[syl]À, [name h=1] của [Hxns n=p ex=1 ] có phải không?[Hxns n=x ex=1 ] sẽ làm điều đó cho em sao?[p]
	[_]（Ngay khi nhận ra điều gì đó khi bị chạm vào mông, [r]
	 cô ấy đã ngay lập tức ưỡn hông và bắt đầu lắc nhẹ mông sang trái và phải.[p]
	（[Hxn n=v] đã ẩm ướt, và [Hxn n=w] đang chảy xuống chân.[p]
[Hx/ev face=c3 body=1 p=v xr=0 se=3-3 tx=3-3 ef=3-3 ][se/ st=s-wet1 ]
	[syl]Ã♡ À…![Hxns n=p ex=1 ]♡♡[p]
	[_]（Ngay lập tức [Hxn n=p] được đưa vào [Hxn n=v] đã ướt sũng.[p]
	[syl]Hmm…！♡ Hữ！♡！♡♡[p][if exp="f.g_config.x_speak==1" ]Chỉ mới một chút… đã đến rồi♡♡[p][endif]
	[_]（Chỉ cần chèn vào thôi là cơ thể cô ấy đã bắt đầu co giật nhẹ với [Hxn n=ex].[p]
[Hx/ev face=c4 body=3 p=vmm xr=0mm tear=1 exx=1 se=3-4 tx=3-4 ef=3-4 ][se/ l=t st=l-wet2 ]
	（Như thể thúc đẩy thêm, không để lại khoảng trống, bắt đầu những cú đẩy không chút kiêng nể.[p]
[Hx/ev face=c5 tear=2 tx=3-5 ef=3-5 ]
	[syl]A♡… Àu♡！♡ Hức…！♡！♡♡[p]
	[_]（Mặc dù đã co giật và run rẩy, [Hxn n=v] dường như đang bám vào [Hxn n=p] và cầu xin cho sự xuất tinh.[p]
	（Mỗi khi [Hxn n=iv] cọ xát bên trong bụng, cơ thể Sylvie lại nhảy lên mạnh mẽ.[p]
	[syl]A♡ [Hxns n=v ex=1 ]… Àh…！♡♡ A♡♡♡[p]
	[_]（Chân không thể nâng đỡ cơ thể, chỉ lủng lẳng dựa vào hông đã được nâng lên.[p]
	（Có lẽ đã trải qua vài lần nhỏ với [Hxn n=ex], [r]
	（Cảm giác [Hxn n=iv] đang co giật và thỉnh thoảng run rẩy.[p]
[Hx/ev face=c6 tear=3 exx=2 se=3-6 tx=3-6 ef=3-6 ][se/ l=t st=l-wet3 ]
	[syl]Ã！♡♡… À̃！♡！♡♡[p][if exp="f.g_config.x_speak==1" ]A♡ lại [Hxns n=v ex=1 ] sắp đến rồi♡♡ [Hxns n=v ex=1 ] đã đến rồi♡♡[p][endif]
	[_]（Từ bụng dưới, [Hxn n=w] đã tràn ra và tạo thành một vũng nước dưới chân.[p]
	（Những cú đẩy đã đạt tốc độ khá nhanh, [r]
	 mỗi lần [Hxn n=w] chạm vào hông và mông ướt sũng phát ra tiếng vang.[p]
	[syl]À̃！♡！♡♡ [Hxns n=p ex=1 y=của] A！♡！♡♡♡[p]
	（Sylvie đã gầm lên như một con thú, chỉ còn lại sự tham lam vào khoái cảm.[p]
[Hx/ev face=c7 ]
	[syl]Ã！♡ Sắp đến♡♡！！[Hxns n=v ex=1 ]… Sắp có điều tuyệt vời đến rồi！♡♡[r]
	A！！♡ Ã！♡！♡♡♡[p]
	[_]（Cơ thể Sylvie bắt đầu run rẩy một cách mạnh mẽ.[p]
	（Cũng trong lúc này, để hướng tới đợt cuối, tốc độ đẩy đã được tăng lên nhanh nhất có thể, [r]
	 một cách thô bạo [Hxn n=p] đập vào [Hxn n=u].[p]
[Hx/ev face=c8 p=v xr=1 z_b=2 exx=3 se=3-8 tx=3-8 ef=3-8 ][se/ st=fin1 ]
	[syl][if exp="f.g_config.x_speak==1" ]Đến…♡ Sắp đến rồi！♡[Hxns n=v ex=1 ]♡[r][endif][Hxns n=v ex=1 ] Sắp đến ư…！！♡！♡！♡♡♡♡[p]
	[_]（Cơ thể Sylvie co giật một cái rồi mạnh mẽ va chạm vào hông, [r]
	 và chảy vào tận sâu nhất [Hxn n=z].[p]
[Hx/ev face=c9 se=3-9 tx=3-9 ef=3-9 ]
	[syl]Ã！♡♡… Ã！♡！♡♡[p]

[if exp="tf.hist_mode>=1" ][jump/ tg=*ktn_end ][endif]
[eval exp="f.h_state.v+=5, f.state.lust+=10, f.act.time='morning'" ]
[eval exp="f.state.love+=15, f.h_count.ext+=5, f.h_count.ext_v+=5" ]
[if exp="f.h_memory.morning>=3" ][else][eval exp="f.h_memory.morning=3" ][endif]
[jump/ tg=*ktn_end ]

;;エンド
*ktn_end
[hide_role][black][stop_bgm]
;[load_dress]
[_]（Khi buông tay ra, Sylvie đã ngồi thụp xuống tại chỗ.[p]
（Có vẻ như cô ấy đã bị yếu đi đến nỗi không thể chuẩn bị bữa sáng.[p]
…[p]
[return_memory cond="tf.hist_mode>=1" ]
[eval exp="f.h_count.cum+=1, f.x_count.sex+=1, f.h_count.kitchen+=1, f.daily.out=0" ]
[return_bace]

;;CG1
*ktn_a_cg
[cm][Hx/ev face=a1 ef=1-1 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
[h_back tg=*end_cg][h_next tg=*ktn_a_cg2][s]
*ktn_a_cg1
[cm][Hx/ev face=a1 ef=1-1 p=p_show body=0 hand_L=leg hand_R=leg ]
[h_back tg=*end_cg][h_next tg=*ktn_a_cg2][s]
*ktn_a_cg2
[cm][Hx/ev face=a2 ef=00 ]
[h_back tg=*ktn_a_cg1][h_next tg=*ktn_a_cg3][s]
*ktn_a_cg3
[cm][Hx/ev face=a3 p=p_show xr=00 tear=00 se=00 tx=00 ef=00 ]
[h_back tg=*ktn_a_cg2][h_next tg=*ktn_a_cg4][s]
*ktn_a_cg4
[cm][Hx/ev face=a4 p=v xr=0 tear=1 se=1-4 tx=1-4 ef=1-4 ]
[h_back tg=*ktn_a_cg3][h_next tg=*ktn_a_cg5][s]
*ktn_a_cg5
[cm][Hx/ev face=a5 p=v body=0 xr=0 se=1-5 tx=00 ef=1-5 ]
[h_back tg=*ktn_a_cg4][h_next tg=*ktn_a_cg6][s]
*ktn_a_cg6
[cm][Hx/ev face=a6 body=1 p=vm xr=0m exx=1 se=1-6 tx=1-6 ef=1-6 ]
[h_back tg=*ktn_a_cg5][h_next tg=*ktn_a_cg7][s]
*ktn_a_cg7
[cm][Hx/ev face=a7 body=2 p=vmm xr=0mm exx=2 se=1-6 tx=1-7 ef=1-7 ]
[h_back tg=*ktn_a_cg6][h_next tg=*ktn_a_cg8][s]
*ktn_a_cg8
[cm][Hx/ev face=a8 body=3 p=vmm xr=0mm se=1-8 tx=1-8 ef=1-8 exx=00 z_b=00 ]
[h_back tg=*ktn_a_cg7][h_next tg=*ktn_a_cg9][s]
*ktn_a_cg9
[cm][Hx/ev face=a9 p=v xr=1 se=1-9 tx=1-9 ef=1-9 exx=3 z_b=1 ]
[h_back tg=*ktn_a_cg6][h_next tg=*ktn_a_cg10][s]
*ktn_a_cg10
[cm][Hx/ev face=a10 se=00 tx=1-10 ef=1-10 ]
[h_back tg=*ktn_a_cg9][h_next tg=*end_cg][s]

;;CG2
*ktn_b_cg
[cm][Hx/ev face=b1 ef=2-1 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
[h_back tg=*end_cg][h_next tg=*ktn_b_cg2][s]
*ktn_b_cg1
[cm][Hx/ev face=b1 ef=2-1 p=p_show body=0 hand_L=leg hand_R=leg ]
[h_back tg=*end_cg][h_next tg=*ktn_b_cg2][s]
*ktn_b_cg2
[cm][Hx/ev face=b2 p=p_show xr=00 se=00 tx=00 ef=2-2 ]
[h_back tg=*ktn_b_cg1][h_next tg=*ktn_b_cg3][s]
*ktn_b_cg3
[cm][Hx/ev face=b3 body=0 p=v xr=0 tear=00 exx=00 se=2-3 tx=2-3 ef=2-3 ]
[h_back tg=*ktn_b_cg2][h_next tg=*ktn_b_cg4][s]
*ktn_b_cg4
[cm][Hx/ev face=b4 body=1 p=vm xr=0m tear=1 exx=1 se=2-4 tx=2-4 ef=2-4 ]
[h_back tg=*ktn_b_cg3][h_next tg=*ktn_b_cg5][s]
*ktn_b_cg5
[cm][Hx/ev face=b5 body=2 p=vm xr=0m tear=2 exx=1 se=2-4 tx=2-5 ef=2-5 ]
[h_back tg=*ktn_b_cg4][h_next tg=*ktn_b_cg6][s]
*ktn_b_cg6
[cm][Hx/ev face=b6 body=3 p=vmm xr=0mm exx=2 se=2-6 tx=2-6 ef=2-6 ]
[h_back tg=*ktn_b_cg5][h_next tg=*ktn_b_cg7][s]
*ktn_b_cg7
[cm][Hx/ev face=b7 p=vmm xr=0mm z_b=00 tear=2 exx=2 se=2-6 tx=2-7 ef=2-7 ]
[h_back tg=*ktn_b_cg6][h_next tg=*ktn_b_cg8][s]
*ktn_b_cg8
[cm][Hx/ev face=b8 p=v xr=1 z_b=1 tear=3 exx=3 se=2-8 tx=2-8 ef=2-8 ]
[h_back tg=*ktn_b_cg7][h_next tg=*ktn_b_cg9][s]
*ktn_b_cg9
[cm][Hx/ev face=b9 se=00 tx=2-9 ef=2-9 ]
[h_back tg=*ktn_b_cg8][h_next tg=*end_cg][s]

;;CG3
*ktn_c_cg
[cm][Hx/ev face=c1 p=p_show body=0 hand_L=leg hand_R=leg ][set_h_cg_role][hide_black]
[h_back tg=*end_cg][h_next tg=*ktn_c_cg2][s]
*ktn_c_cg1
[cm][Hx/ev face=c1 p=p_show body=0 hand_L=leg hand_R=leg ef=00 ]
[h_back tg=*end_cg][h_next tg=*ktn_c_cg2][s]
*ktn_c_cg2
[cm][Hx/ev face=c2 p=p_show body=0 xr=00 se=00 tx=00 ef=3-2 ]
[h_back tg=*ktn_c_cg1][h_next tg=*ktn_c_cg3][s]
*ktn_c_cg3
[cm][Hx/ev face=c3 body=1 p=v xr=0 tear=00 exx=00 se=3-3 tx=3-3 ef=3-3 ]
[h_back tg=*ktn_c_cg2][h_next tg=*ktn_c_cg4][s]
*ktn_c_cg4
[cm][Hx/ev face=c4 body=3 p=vmm xr=0mm tear=1 exx=1 se=3-4 tx=3-4 ef=3-4 ]
[h_back tg=*ktn_c_cg3][h_next tg=*ktn_c_cg5][s]
*ktn_c_cg5
[cm][Hx/ev face=c5 tear=2 exx=1 se=3-4 tx=3-5 ef=3-5 ]
[h_back tg=*ktn_c_cg4][h_next tg=*ktn_c_cg6][s]
*ktn_c_cg6
[cm][Hx/ev face=c6 tear=3 exx=2 se=3-6 tx=3-6 ef=3-6 ]
[h_back tg=*ktn_c_cg5][h_next tg=*ktn_c_cg7][s]
*ktn_c_cg7
[cm][Hx/ev face=c7 p=vmm xr=0mm z_b=00 exx=2 se=3-6 tx=3-6 ef=3-6 ]
[h_back tg=*ktn_c_cg6][h_next tg=*ktn_c_cg8][s]
*ktn_c_cg8
[cm][Hx/ev face=c8 p=v xr=1 z_b=2 exx=3 se=3-8 tx=3-8 ef=3-8 ]
[h_back tg=*ktn_c_cg7][h_next tg=*ktn_c_cg9][s]
*ktn_c_cg9
[cm][Hx/ev face=c9 se=3-9 tx=3-9 ef=3-9 ]
[h_back tg=*ktn_c_cg8][h_next tg=*end_cg][s]
