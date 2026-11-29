;;missional_decide
*missional_decide
[cm][call storage=TF/H/Hcg_set.ks target="*missional_set" ][call storage=TF/H/Hcg_set.ks target="*missional_show_set" ]
[if exp="tf.hist_mode==11" ][jump/ tg=*a_cg ]
[elsif exp="tf.hist_mode==12" ][jump/ tg=*b_cg ]
[elsif exp="tf.hist_mode==13" ][jump/ tg=*c_cg ][endif]
[bgm st=MT][show_message_w][jump/ tg=*jump ]

;;Giới thiệu
*select_c
[cm][jump/ st=talk/room tg=*before_menu cond="f.g_config.H_setting==0"]
[save_dress][stop_bgm][black][syl]Kyaa♡[p]
[_]Tôi đã nhấc bổng cơ thể nhỏ bé của Sylvie và đẩy cô ấy nằm xuống giường trong phòng ngủ.[p][bgm st=MT]

;[choice_xy]
;[if exp="f.d_dress.tt=='g' || f.d_dress.tt=='j' || f.d_dress.tt=='k' || f.d_dress.tt=='jx' || f.d_dress.tt=='kx' || f.d_dress.cc=='ssx' || f.d_dress.cc=='slx'" ]
;[btn/ l=y tg=*jump gr=ch/wear ][endif][btn/ tg=*unwear gr=ch/unwear exp="tf.r=='strip'" ][s]

;*unwear
;[eval exp="f.d_dress.tt='non',f.d_dress.cc='non',f.d_dress.tc='nonnon',f.d_dress.sub='single'" ]

*jump
[cm][call storage=TF/H/Hcg_set.ks target="*missional_set" ]
[call storage=TF/H/Hcg_set.ks target="*missional_show_set" ]
[if exp="tf.hist_mode==1" ][jump/ tg=*x ]
[elsif exp="tf.hist_mode==2" ][jump/ tg=*drunk1 ]
[elsif exp="tf.hist_mode==3" ][jump/ tg=*drunk2 ][endif]

[if exp="f.act.last=='drunk1'" ][jump/ tg=*drunk1 ]
[elsif exp="f.act.last=='drunk2'" ][jump/ tg=*drunk2 ]
[else][jump/ tg=*x ][endif]

;;通常押し倒し
*x
[hcg/ eyes=a1 head=h1 ][h_ef/ tx=1-1 ef=1-1 ]
[show_effect][hide_black]
	[syl][name h=1]…♡[p]
	[_]（Nâng chân cô ấy lên, đè chặt và phủ xuống.[p]
	（Sylvie trước mắt đang nhìn mình với ánh mắt long lanh đầy vui vẻ và mời gọi.[p]
	[syl]Chuyện đó…[Hxns n=p ex=1 ]♡…[Hxns n=x ex=1 ]làm ơn…[name h=1]♡[p]
	[hcg/ h=2 ][h_ef/ se=1-1.5 tx=1-1.5 ef=1-1.5 ]
	[_]（Chầm chậm đẩy rộng [Hxn n=v] và xâm nhập vào bên trong Sylvie[p]
[hcg/ eyes=a2 h=4 body=b1b ][se/ st=s-wet1 ]
[h_ef/ se=1-2 tx=1-2 ef=1-2 xr=1 ]
	[syl]A♡ Aa…♡♡[name h=1]chuyện đó…[Hxns n=p ex=1 ]♡♡♡[p]
	[_]（Cảm nhận được sự ấm áp của [Hxn n=iv] nóng hơn bình thường và tạm dừng việc xâm nhập.[p]
[hcg/ eyes=a3 ][h_ef/ se=1-3 tx=1-3 ef=1-3 ]
	[syl]Ư…♡…[Hxns n=p ex=1 ]nữa, [Hxns n=v ex=1 ]vào sâu hơn…♡♡♡[p]
[hcg/ eyes=a4 h=5 body=b1c ][se/ st=s-wet1 ]
[h_ef/ se=1-4 tx=1-4 ef=1-4 xr=2 ]
	Ư…♡ A…!♡♡[p]
	[_]（Khi chìm sâu đến tận gốc theo sự mời gọi, [r]
	Chỉ vậy thôi mà Sylvie bắt đầu run nhẹ.[p]
	[syl]A…♡ ư… [Hxns n=p ex=1 ]Tuyệt quá♡♡[p]
[hcg/ eyes=a5 ][h_ef/ se=1-5 tx=1-5 ef=1-5 ]
	Haa…♡[name h=1]…!♡♡[p]
	Cứ di chuyển theo ý anh… hãy dùng em…[Hxns n=v ex=1 ] xin hãy dùng em…♡♡[p]
	[_]（Vừa thì thầm như thế, Sylvie nhẹ nhàng nắm tay lại.[p]
[hcg/ eyes=a6 h=6 ][se/ l=t st=l-wet2 ][h_ef/ se=1-6 tx=1-6 ef=1-6 xr=3 ]
	[syl]A"…[Hxns n=p ex=1 ]Gah♡!♡♡ Hư…!!♡♡[p]
	[_]（Hình ảnh Sylvie lộn xộn hiện lên đầy quyến rũ, không thể kìm nén mà thúc mạnh vào [Hxn n=v] đã tan chảy.[p]
[hcg/ eyes=a7 body=b2c arm=a2 ][se/ l=t st=l-wet3 ][h_ef/ se=1-7 tx=1-7 ef=1-7 ]
	[syl]A"♡! Aa…!♡!♡♡[p]
	[_]（Sylvie bắt đầu rên rỉ ngọt ngào, phản ứng từng đợt nhỏ với cú thúc mãnh liệt.[p]
	[syl][name h=1]…!♡♡ A"…♡…[Hxns n=v ex=1 b=của em]!!♡♡[p]
	[_]（Cảm nhận nhiệt độ cơ thể nóng rực của Sylvie trong khi tận hưởng chuyển động của [Hxn n=iv] đang co giật.[p]
[hcg/ eyes=a8 ][h_ef/ se=1-8 tx=1-8 ef=1-8 ]
	[syl]Ư…!♡ Ư"…♡ Fu…♡!♡♡[p]
	[_]（…Một lúc sau thì giới hạn của mình cũng dần đến.[p]
[hcg/ eyes=a9 h=7 body=b3d arm=a3 ][h_ef/ se=1-9 tx=1-9 ef=1-9 xr=4 ]
[se/ st=fin1 ]
	[syl]A"…!♡ Đã… [Hxns n=v ex=1 b=của em] A"…!♡!♡♡[p]
	[_]（Với cú thúc cuối cùng đầy mạnh mẽ, anh đã giải tỏa hết khao khát vào [Hxn n=u] của Sylvie.[p]
[hcg/ eyes=a10 ][h_ef/ se=1-10 tx=1-10 ef=1-10 ]
	[syl]Ư"…♡ A"…!♡…[Hxns n=v ex=1 ]!
	[if exp="f.g_config.x_speak==1" ]Đến!…[Hxns n=v ex=1 ]Đến!![endif]̃!♡♡!♡[p]
	[_]（Giữa chừng, Sylvie đã run rẩy từng đợt theo [Hxn n=ex][r]
	Và khi nhận được [Hxn n=z], cơ thể cô ấy đã run mạnh hơn hẳn.[p]
	[syl]A"……♡[name h=1]…♡♡[p]
	[_]（Những cơn co giật nhỏ không dừng lại ngay, và dường như cô ấy chỉ có thể thốt ra vài từ khó nhọc, [r]
	nhưng ngón tay và eo của Sylvie vẫn quấn chặt lấy anh.[p]
[hcg/ eyes=a11 h=8 ][h_ef/ se=1-11 tx=1-11 ef=1-11 xr=5 ]
	[syl]Haa……[Hxns n=v ex=1 ]♡♡ Hư…♡♡[p]
	[_]（Khuôn mặt của Sylvie trở nên mơ màng, [r]
	sau một lúc, cô ấy dần thả lỏng cơ thể và bắt đầu điều hòa nhịp thở chậm lại.[p]
	（Tận hưởng thời gian đắm chìm trong dư vị của hành động khi còn vương vấn cùng cô ấy…。[p]

[if exp="tf.hist_mode>=1" ][jump/ tg=*end ][endif]
[if exp="f.h_memory.missional>=1" ][else][eval exp="f.h_memory.missional=1" ][endif]

[eval exp="f.state.lust+=4, f.state.love+=10" ]
[eval exp="f.h_state.v+=3, f.h_count.ext+=3, f.h_count.ext_v+=3, f.h_count.cum+=1, f.x_count.sex+=1" ]

[if exp="f.act.time<=3" ][hide_role][black][stop_bgm]…[p]
;[load_dress]
[eval exp="f.act.last='sex',f.act.time='morning_missional'" ][return_bace][endif]
[eval exp="f.act.time='sex'" ][jump/ tg=*end ]

;;酔い1
*drunk1
[hcg/ eyes=b1 head=h2 h=2 ][h_ef/ se=2-1 tx=2-1 ef=2-1 ]
[show_effect][hide_black]
	[syl][name h=1]…♡[p]
	[_]（Cô ấy nâng chân lên và đè xuống, chùm lấy tôi.[lr]
	(Trước mắt là Sylvie, với đôi mắt ướt át đang nhìn lên như thể dụ dỗ tôi.[p]
	[syl][name h=1]♡♡[Hxns n=x ex=1 ]…[Hxns n=p ex=1 ]Nhanh lên…♡♡♡[p]
	[_]（Bị sự quyến rũ của Sylvie với cách đòi hỏi như mè nheo, tôi từ từ hạ thấp hông xuống.[p]
[hcg/ h=4 body=b1b eyes=b2 ][h_ef/ se=2-1.5 tx=2-1.5 ef=2-1.5 xr=1 ][se/ st=s-wet2 ][p]
[hcg/ h=5 body=b1c ][h_ef/ se=2-2 tx=2-2 ef=2-2 xr=2 ][se/ st=s-wet1 ]
	[syl]Ưm…♡a…[Hxns n=p ex=1 ]đến rồi♡♡[p]
	[_]（Khi tôi chìm xuống tận gốc [Hxn n=p], Sylvie bắt đầu run rẩy nhẹ.[p]
	[syl]Ah…♡n…♡[Hxns n=v ex=1 ]…thật thoải mái♡♡[p]
	[_]（Cơ thể của cô ấy [Hxn n=iv] ấm áp và mềm mại hơn một chút, quấn lấy [Hxn n=p].[p]
[hcg/ eyes=b3 ][h_ef/ se=2-3 tx=2-3 ef=2-3 ]
	[syl]Hả…♡♡[name h=1]…!♡♡[lr]
	[Hxns n=v ex=1 ]Thích đến mức nào cũng được…♡Có thể làm mạnh hơn [Hxns n=x ex=1 ]nữa không?♡…♡♡♡[p]
	[_]（Vừa thì thầm, Sylvie nhẹ nhàng nắm tay tôi lại.[p]
[hcg/ eyes=b4 h=6 ][se/ l=t st=l-wet3 ]
[h_ef/ se=2-4 tx=2-4 ef=2-4 xr=3 ]
	[syl]Ah"!…!♡!♡♡Hiu…!!♡♡[p]
	[_]（Khi hơi thở của cô ấy hòa quyện chút cồn, tôi càng thâm nhập sâu hơn, [r]
	đánh vào [Hxn n=v] với sức mạnh.[p]
[hcg/ eyes=b5 body=b2c arm=a2 ][h_ef/ se=2-5 tx=2-5 ef=2-5 ]
	[syl]Ah"!♡…♡!♡
	[if exp="f.g_config.x_speak==1" ]Ah'!♡…[Hxns n=v ex=1 ]Sắp đến♡♡[Hxns n=v ex=1 ]Lại sắp đến♡♡[r][endif]
	À…!♡♡!♡Ah"!!♡♡♡[p]
	[_]（Sylvie phản ứng mạnh mẽ với những cú đâm sâu [Hxn n=ex], [r]
	với vẻ mặt ngây ngất, cô ấy phát ra những tiếng rên ngọt ngào.[p]
	[syl][name h=1]…!♡♡Ah"!♡♡Ah"!…♡…!!♡♡[p]
	[_]（Cảm nhận nhiệt độ ấm áp của Sylvie, tôi tiếp tục tận hưởng sự run rẩy của [Hxn n=iv].[p]
[hcg/ eyes=b6 ][h_ef/ se=2-6 tx=2-6 ef=2-6 ]
	[syl]Ừm…!♡♡Nn"!…♡♡Ah…♡!♡!♡♡[p]
	[_]（…Một thời gian sau, giới hạn của tôi cũng bắt đầu đến gần.[p]
[hcg/ eyes=b7 h=7 body=b3d arm=a3 ][se/ st=fin1 ]
[h_ef/ se=2-7 tx=2-7 ef=2-7 xr=4 ]
	[syl]Ah"!…!♡♡Ah"!…[Hxns n=v ex=1 ]Sắp♡!♡♡[p]
	[if exp="f.g_config.x_speak==1" ]Sắp đến…[Hxns n=v ex=1 ]Sắp đến![endif]！♡！♡♡[p]
	[_]（Với một cú đâm cuối cùng mạnh mẽ, tôi va vào [Hxn n=u] của Sylvie, bộc lộ khát vọng.[p]
[hcg/ eyes=b8 ][h_ef/ se=2-8 tx=2-8 ef=2-8 ]
	[syl]Nn"!…♡♡[Hxns n=v ex=1 ]Sắp đến…!♡…!̃!♡!!!♡♡!♡♡[p]
	[_]（Dù Sylvie đã run rẩy [Hxn n=ex] trong suốt quá trình, nhưng [r]
	khi bị tác động bởi [Hxn n=z], cô ấy đã run rẩy mạnh mẽ hơn.[p]
[hcg/ eyes=b9 h=8 ][h_ef/ se=2-9 tx=2-9 ef=2-9 xr=5 ]
	[syl]À"……♡♡[name h=1]…♡♡♡[p]
	[_]（Những cơn co giật nhỏ không ngừng lại trong một thời gian, có vẻ như cô ấy chỉ có thể thốt ra một câu,[r]
	các ngón tay và hông của Sylvie vẫn quấn chặt lấy tôi.[p]
[hcg/ eyes=b10 ]
	[syl]Hả…[Hxns n=p ex=1 ]…♡♡[Hxns n=x ex=1 ]Thích…♡♡Hiu…♡♡♡[p]
	[_]（Sylvie mang vẻ mặt ngây ngất, nhưng [r]
	cơ thể [Hxn n=iv] của cô ấy vẫn đang siết chặt [Hxn n=p] trong những cơn co thắt.[p]
	(Tôi tận hưởng thời gian đắm chìm trong dư âm của [Hxn n=x] khi chúng tôi vẫn quấn chặt lấy nhau.[p]

[if exp="tf.hist_mode>=1" ][jump/ tg=*end ][endif]
[eval exp="f.state.lust+=10, f.state.love+=15" ]
[eval exp="f.h_state.v+=8, f.h_count.ext+=6, f.h_count.ext_v+=5, f.h_count.ext_m+=1" ]
[eval exp="f.x_count.sex+=3, f.h_count.cum+=3, f.act.time='drunk1'" ]
[if exp="f.h_memory.drunk>=1" ][else][eval exp="f.h_memory.drunk=1" ][endif]
[jump/ tg=*end ]

;;酔い2
*drunk2
[hcg/ eyes=c1 head=h3 h=2 ][h_ef/ se=3-1 tx=3-1 ef=3-1 ]
[show_effect][hide_black]
[syl][name h=1]…♡[p]
[_]（Cô ấy nâng chân lên và chùm lấy tôi.[lr]
(Sylvie trước mắt với khuôn mặt tan chảy đang nhìn tôi với vẻ mặt hạnh phúc như thể dụ dỗ.[p]
[syl][name h=1]…♡[Hxns n=p ex=1 ]♡[Hxns n=p ex=1 ]♡Nhanh lên…♡♡♡[p]
[_]（Bị sự quyến rũ của Sylvie với giọng điệu ngọt ngào hơn bình thường, tôi không ngần ngại hạ thấp hông xuống.[p]

[hcg/ h=4 body=b1b ][h_ef/ se=3-1.5 tx=3-1.5 ef=3-1.5 xr=1 ]
[se/ st=s-wet2 ][p]

[hcg/ eyes=c2 h=5 body=b1c ][se/ st=s-wet1 ]
[h_ef/ se=3-2 tx=3-2 ef=3-2 xr=2 ]
[syl]Nn…♡Hía…♡Nn[Hxns n=p ex=1 ]đến rồi…!♡♡♡[p]
[_]（Khi tôi chìm sâu tận gốc, Sylvie bắt đầu run rẩy [Hxn n=ex].[p]
[syl]Ah…♡À…♡[name h=1]của [Hxns n=p ex=1 ]♡[Hxns n=v ex=1 b=của em]…rất nhiều♡♡[p]
[_]（Cơ thể của cô ấy [Hxn n=iv] nóng hơn nhiều so với bình thường, [r]
quấn lấy [Hxn n=p] một cách ướt át và mềm mại.[p]

[hcg/ eyes=c3 ][h_ef/ se=3-3 tx=3-3 ef=3-3 ]
[syl]Hả̃♡♡♡[name h=1]…♡♡♡[p]
…[Hxns n=v ex=1 ]Nn♡♡Của [Hxns n=v ex=1 ]…♡♡[r]
[name h=1] của [Hxns n=p ex=1 ]…rất hỗn độn…♡♡Mềm nhũn…♡Nhão…♡được không?♡♡♡[p]
[_]（Vừa cám dỗ ngọt ngào, Sylvie quấn chân quanh tôi và lắc hông.[p]

[hcg/ eyes=c4 h=6 ][se/ l=t st=l-wet3 ]
[h_ef/ se=3-4 tx=3-4 ef=3-4 xr=3 ]
[syl]Ah"!…!!!♡[Hxns n=p ex=1 ]Sắp…!♡♡♡Hia…!♡♡[p]
[_]（Bị hơi thở hòa quyện với chút cồn của cô ấy, [r]
tôi va vào [Hxn n=v] một cách mạnh mẽ và sâu sắc.[p]

[hcg/ eyes=c5 body=b2c arm=a2 ]
[h_ef/ se=3-5 tx=3-5 ef=3-5 ]
[syl]A"!♡♡
[if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Sẽ đến!♡…[Hxns n=v ex=1 ]Sẽ đến!♡♡[r][endif]
Đến…!♡♡!♡À"đến…!♡♡!♡…[Hxns n=v ex=1 ]Ô♡!♡♡[p]
[_]（Sylvie, mặc dù bị nghiền nát bởi những cú đẩy thô bạo, vẫn [Hxn n=ex] lặp lại, [r]
với biểu cảm hạnh phúc và những tiếng rên rỉ quyến rũ.[p]
[syl][name h=1]…đến♡♡♡À"đến♡!♡♡À"đến…♡…đến!♡!♡♡♡[p]
[_]（Cảm nhận thân nhiệt ấm áp của Sylvie, [Hxn n=iv] vẫn run rẩy không ngừng.[p]

[hcg/ eyes=c6 ][h_ef/ se=3-6 tx=3-6 ef=3-6 ]
[syl]Ư…đến!♡♡N"đến…♡♡Híc…♡!♡đến!♡♡!♡♡[p]
[_]（…Một lúc sau, giới hạn của chúng ta cũng gần đến.[p]

[hcg/ eyes=c7 h=7 body=b3d arm=a3 ][se/ st=fin1 ]
[h_ef/ se=3-7 tx=3-7 ef=3-7 xr=4 ]
[syl]À"đến…!♡♡!♡À"đến…đến!♡!♡♡[r]
[if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Sẽ đến!♡♡[Hxns n=v ex=1 ]Sẽ đến một cách mãnh liệt…！！♡！♡！♡[p][endif]
[_]（Cuối cùng, với một cú đẩy mạnh, Sylvie bị đè nén [r]
tạo ra sự bùng nổ của ham muốn ở [Hxn n=u].[p]

[hcg/ eyes=c8 ][h_ef/ se=3-8 tx=3-8 ef=3-8 ]
[syl]N"đến…♡♡Àgì"đến…!♡…đếñ!♡♡!!!♡[r]
…♡♡…đến!!!!♡♡!♡♡[p]
[_]（Trong khi đang ân ái, Sylvie vẫn tiếp tục [Hxn n=ex] co giật, nhưng [r]
khi thấy sự xuất tinh của chúng ta, cô ấy đã run rẩy mạnh mẽ.[p]

[hcg/ eyes=c9 h=8 ][h_ef/ se=3-9 tx=3-9 ef=3-9 xr=5 ]
[syl]À"……♡♡♡[name h=1]…đến♡♡♡♡[p]
[_]（Những cơn co giật của Sylvie không ngừng lại, [r]
câu nói được thốt ra chỉ khó khăn mới được phát ra, không rõ có chứa đựng ý chí của cô hay không.[p]
（Tuy nhiên, tay chân của Sylvie vẫn bám chặt lấy, [r]
không có dấu hiệu muốn rời bỏ chút nào.[p]

[hcg/ eyes=c10 h=9 ][se/ l=t st=l-wet3 ]
[h_ef/ se=3-10 tx=3-10 ef=3-10 xr=6 ]
[syl]À"……?!♡♡♡[Hxns n=p ex=1 y=của]Vẫn…?!♡![r]♡
♡À"à…♡…đến!♡!♡À"……♡♡[p]
[_]（Bị kích thích bởi những gờ [Hxn n=iv], [Hxn n=p] nhanh chóng lấy lại độ cứng và [r]
một lần nữa [Hxn n=v] cọ xát lên.[p]

[hcg/ eyes=c11 ]
[h_ef/ se=3-11 tx=3-11 ef=3-11 ]
[syl]À"̃……[Hxns n=v ex=1 ]đến♡♡♡!À"à̃!♡!♡……!!♡♡♡[p]
[if exp="f.g_config.x_speak==1" ][Hxns n=v ex=1 ]Sẽ đến♡♡[r]Vẫn [Hxns n=v ex=1 ]Sẽ đến một cách mãnh liệt♡♡♡♡[p][endif]
[_]（Theo dòng cảm xúc, hông của tôi di chuyển và suy nghĩ tan chảy, [r]
suốt cả đêm say sưa trong [Hxn n=x] với cô ấy…。[p]

[stop_se]
[if exp="tf.hist_mode>=1" ][jump/ tg=*end ][endif]
[eval exp="f.state.lust+=20, f.state.love+=30" ]
[eval exp="f.h_count.ext+=15, f.h_count.ext_v+=10, f.h_count.ext_m+=5" ]
[eval exp="f.x_count.sex+=5, f.h_count.cum+=5, f.h_state.v+=15, f.act.time='drunk2'" ]
[if exp="f.h_memory.drunk>=2" ][else][eval exp="f.h_memory.drunk=2" ][endif]
[jump/ tg=*end ]

;;エンド
*end
[hide_role][black][stop_bgm]…[p]
[return_memory cond="tf.hist_mode>=1" ]
;[load_dress]
[day_end]

;;通常押し倒しCG
*a_cg
[hcg/ eyes=a1 head=h1 ][h_ef/ tx=1-1 ef=1-1 ][show_effect][hide_black]
[h_back tg=*end_cg][h_next tg=*a_cg1.5][s]

*a_cg1
[cm][h_ef/ se=00 tx=1-1 ef=1-1 ]
[h_back tg=*end_cg][h_next tg=*a_cg1.5][s]
*a_cg1.5
[cm][hcg/ eyes=a1 h=2 ][h_ef/ se=1-1.5 tx=1-1.5 ef=1-1.5 xr=00 ]
[h_back tg=*a_cg1][h_next tg=*a_cg2][s]
*a_cg2
[cm][hcg/ eyes=a2 h=4 body=b1b ][h_ef/ se=1-2 tx=1-2 ef=1-2 xr=1 ]
[h_back tg=*a_cg1.5][h_next tg=*a_cg3][s]
*a_cg3
[cm][hcg/ eyes=a3 h=4 ][h_ef/ se=1-3 tx=1-3 ef=1-3 xr=1 ]
[h_back tg=*a_cg2][h_next tg=*a_cg4][s]
*a_cg4
[cm][hcg/ eyes=a4 h=5 body=b1c ][h_ef/ se=1-4 tx=1-4 ef=1-4 xr=2 ]
[h_back tg=*a_cg3][h_next tg=*a_cg5][s]
*a_cg5
[cm][hcg/ eyes=a5 h=5 ][h_ef/ se=1-5 tx=1-5 ef=1-5 xr=2 ]
[h_back tg=*a_cg4][h_next tg=*a_cg6][s]
*a_cg6
[cm][hcg/ eyes=a6 h=6 ][h_ef/ se=1-6 tx=1-6 ef=1-6 xr=3 ]
[h_back tg=*a_cg5][h_next tg=*a_cg7][s]
*a_cg7
[cm][hcg/ eyes=a7 body=b2c arm=a2 ][h_ef/ se=1-7 tx=1-7 ef=1-7 ]
[h_back tg=*a_cg6][h_next tg=*a_cg8][s]
*a_cg8
[cm][hcg/ eyes=a8 h=6 ]
[h_ef/ se=1-8 tx=1-8 ef=1-8 xr=3 ][h_back tg=*a_cg7][h_next tg=*a_cg9][s]
*a_cg9
[cm][hcg/ eyes=a9 h=7 body=b3d arm=a3 ][h_ef/ se=1-9 tx=1-9 ef=1-9 xr=4 ]
[h_back tg=*a_cg8][h_next tg=*a_cg10][s]
*a_cg10
[cm][hcg/ eyes=a10 h=7 ][h_ef/ se=1-10 tx=1-10 ef=1-10 xr=4 ]
[h_back tg=*a_cg9][h_next tg=*a_cg11][s]
*a_cg11
[cm][hcg/ eyes=a11 h=8 ][h_ef/ se=1-11 tx=1-11 ef=1-11 xr=5 ]
[h_back tg=*a_cg10][h_next tg=*end_cg][s]

;;酔い1
*b_cg
[hcg/ eyes=b1 head=h2 h=2 ][h_ef/ se=2-1 tx=2-1 ef=2-1 ]
[show_effect][hide_black]
[h_back tg=*end_cg][h_next tg=*b_cg1.5][s]

*b_cg1
[cm][hcg/ eyes=b1 body=b1a h=2 ][h_ef/ se=2-1 tx=2-1 ef=2-1 xr=00 ]
[h_back tg=*end_cg][h_next tg=*b_cg1.5][s]
*b_cg1.5
[cm][hcg/ eyes=b2 h=4 body=b1b ][h_ef/ se=2-1.5 tx=2-1.5 ef=2-1.5 xr=1 ]
[h_back tg=*b_cg1][h_next tg=*b_cg2][s]
*b_cg2
[cm][hcg/ eyes=b2 h=5 body=b1c ][h_ef/ se=2-2 tx=2-2 ef=2-2 xr=2 ]
[h_back tg=*b_cg1.5][h_next tg=*b_cg3][s]
*b_cg3
[cm][hcg/ eyes=b3 h=5 ][h_ef/ se=2-3 tx=2-3 ef=2-3 xr=2 ]
[h_back tg=*b_cg2][h_next tg=*b_cg4][s]
*b_cg4
[cm][hcg/ eyes=b4 h=6 body=b1c ][h_ef/ se=2-4 tx=2-4 ef=2-4 xr=3 ]
[h_back tg=*b_cg3][h_next tg=*b_cg5][s]
*b_cg5
[cm][hcg/ eyes=b5 body=b2c arm=a2 ][h_ef/ se=2-5 tx=2-5 ef=2-5 ]
[h_back tg=*b_cg4][h_next tg=*b_cg6][s]
*b_cg6
[cm][hcg/ eyes=b6 h=6 ][h_ef/ se=2-6 tx=2-6 ef=2-6 xr=3 ]
[h_back tg=*b_cg5][h_next tg=*b_cg7][s]
*b_cg7
[cm][hcg/ eyes=b7 h=7 body=b3d arm=a3 ][h_ef/ se=2-7 tx=2-7 ef=2-7 xr=4 ]
[h_back tg=*b_cg6][h_next tg=*b_cg8][s]
*b_cg8
[cm][hcg/ eyes=b8 h=7 ][h_ef/ se=2-8 tx=2-8 ef=2-8 xr=4 ]
[h_back tg=*b_cg7][h_next tg=*b_cg9][s]
*b_cg9
[cm][hcg/ eyes=b9 h=8 ][h_ef/ se=2-9 tx=2-9 ef=2-9 xr=5 ]
[h_back tg=*b_cg8][h_next tg=*b_cg10][s]
*b_cg10
[cm][hcg/ eyes=b10 ]
[h_back tg=*b_cg9][h_next tg=*end_cg][s]

;;酔い2
*c_cg
[hcg/ eyes=c1 head=h3 h=2 ][h_ef/ se=3-1 tx=3-1 ef=3-1 ]
[show_effect][hide_black]
[h_back tg=*end_cg][h_next tg=*c_cg1.5][s]

*c_cg1
[cm][hcg/ eyes=c1 h=3 body=b1a ][h_ef/ se=3-1 tx=3-1 ef=3-1 xr=00 ]
[h_back tg=*end_cg][h_next tg=*c_cg1.5][s]
*c_cg1.5
[cm][hcg/ eyes=c1 h=4 body=b1b ][h_ef/ se=3-1.5 tx=3-1.5 ef=3-1.5 xr=1 ]
[h_back tg=*c_cg1][h_next tg=*c_cg2][s]
*c_cg2
[cm][hcg/ eyes=c2 h=5 body=b1c ][h_ef/ se=3-2 tx=3-2 ef=3-2 xr=2 ]
[h_back tg=*c_cg1.5][h_next tg=*c_cg3][s]
*c_cg3
[cm][hcg/ eyes=c3 h=5 ][h_ef/ se=3-3 tx=3-3 ef=3-3 xr=2 ]
[h_back tg=*c_cg2][h_next tg=*c_cg4][s]
*c_cg4
[cm][hcg/ eyes=c4 h=6 body=b1c ][h_ef/ se=3-4 tx=3-4 ef=3-4 xr=3 ]
[h_back tg=*c_cg3][h_next tg=*c_cg5][s]
*c_cg5
[cm][hcg/ eyes=c5 body=b2c arm=a2 ][h_ef/ se=3-5 tx=3-5 ef=3-5 ]
[h_back tg=*c_cg4][h_next tg=*c_cg6][s]
*c_cg6
[cm][hcg/ eyes=c6 ][hcg/ h=6 ][h_ef/ se=3-6 tx=3-6 ef=3-6 xr=3 ]
[h_back tg=*c_cg5][h_next tg=*c_cg7][s]
*c_cg7
[cm][hcg/ eyes=c7 h=7 body=b3d arm=a3 ][h_ef/ se=3-7 tx=3-7 ef=3-7 xr=4 ]
[h_back tg=*c_cg6][h_next tg=*c_cg8][s]
*c_cg8
[cm][hcg/ eyes=c8 h=7 ][h_ef/ se=3-8 tx=3-8 ef=3-8 xr=4 ]
[h_back tg=*c_cg7][h_next tg=*c_cg9][s]
*c_cg9
[cm][hcg/ eyes=c9 h=8 ][h_ef/ se=3-9 tx=3-9 ef=3-9 xr=5 ]
[h_back tg=*c_cg8][h_next tg=*c_cg10][s]
*c_cg10
[cm][hcg/ eyes=c10 h=9 ][h_ef/ se=3-10 tx=3-10 ef=3-10 xr=6 ]
[h_back tg=*c_cg9][h_next tg=*c_cg11][s]
*c_cg11
[cm][hcg/ eyes=c11 ][h_ef/ se=3-11 tx=3-11 ef=3-11 ]
[h_back tg=*c_cg10][h_next tg=*end_cg][s]

*end_cg
[cm][return_memory]

