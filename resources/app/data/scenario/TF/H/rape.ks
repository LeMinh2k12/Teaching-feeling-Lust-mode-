;;
*touch
[cm][black][eval exp="f.intro.trust=f.intro.trust-2" ]
[if exp="f.intro.rape==0" ][jump/ tg=*touch0 ]
[elsif exp="f.intro.rape==0.1" ][jump/ tg=*touch1 ][endif]

[set_mise][chara_part name=Hf body="TF/Hf/body/body0.png" eyes="TF/Hf/face/s0-d.png" allow_storage=true ][show_mise]

[_]（Nói với Sylvie rằng hãy vén áo lên.[p]
[syl]…[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-a.png" allow_storage=true ]
[_]（Dơ tay ra chạm vào [Hxn n=v].[p]
[jump/ tg=*touch2 ]

*touch0
[bg/ g=H_rape st=s00 ]
[_]（Thử chạm vào [Hxn n=b] của Sylvie[lr]
…Sự căng phồng chỉ nhẹ, cảm giác thịt không nhiều lắm,có vẻ ngực cô ấy còn hơi nhỏ.[p]
[syl]…？[p]
[_]（Cô ấy hơi cựa quậy một chút nhưng không có sự kháng cự nào[p]
[eval exp="f.intro.rape=0.1" ]
[jump/ tg=*after_touch ]

*touch1
[cm][set_mise][eval exp="f.intro.trust=f.intro.trust-3" ]
[chara_part name=Hf body="TF/Hf/body/body0.png" eyes="TF/Hf/face/s0-d.png" allow_storage=true ]
[show_mise]

[eval exp="f.intro.ex_trust=f.intro.ex_trust-1" ]
[eval exp="f.intro.rape=0.5" ]

[_]（Nói với Sylvie hãy vén áo lên, cô ấy đã tuân theo mà không nói gì.[lr]
Có vẻ như không có đồ lót, và vùng kín ngây thơ hiện ra.[p]
[syl]…[p]

[chara_part name=Hf h="TF/Hf/hand/s0-a.png" allow_storage=true ]
[_]（Dơ tay ra chạm vào [Hxn n=v] có vẻ như chưa có lông tơ.[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-a.png" allow_storage=true ]
[syl]N-nani,ơ,chủ nhân,ecchi quá…？[p]
[choice_xy][btn/ l=y tg=*touch2 gr=ch/continue ][btn/ tg=*stop1 gr=ch/stop ][s]

*touch2
[cm][eval exp="f.intro.trust=f.intro.trust-3" ]
[chara_part name=Hf h="TF/Hf/hand/s0-b.png" allow_storage=true ]
[_]（Tiếp tục nhẹ nhàng lướt qua [Hxn n=c] và khe hở.[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-b.png" allow_storage=true ]
[syl]N…[p]
[choice_xy][btn/ l=y tg=*touch3 gr=ch/continue ][btn/ tg=*stop1 gr=ch/stop ][s]

*touch3
[cm][eval exp="f.intro.trust=f.intro.trust-3" ]
[chara_part name=Hf h="TF/Hf/hand/s0-b.png" allow_storage=true ]
[_]（Khi tiếp tục vuốt ve một cách từ từ, [Hxn n=v] dần trở nên ẩm ướt.[lr]
Có lẽ cô ấy chưa có kinh nghiệm.[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-c.png" allow_storage=true ]
[syl]E…？[lr] Không, em chưa bao giờ bị chủ nhân trước đây làm như thế này….[p]
[choice_xy][btn/ l=y tg=*touch4 gr=ch/continue ][btn/ tg=*stop2 gr=ch/stop ][s]

*touch4
[cm][eval exp="f.intro.trust=f.intro.trust-3" ]
[_][chara_part name=Hf eyes="TF/Hf/face/s0-e.png" allow_storage=true ]
[chara_part name=Hf h="TF/Hf/hand/s0-c.png" allow_storage=true ]

[syl]Cảm giác… kỳ lạ một chút[p]
[_]（Có vẻ như cô ấy bắt đầu cảm thấy khoái cảm dần dần.[lr] [Hxn n=w] lướt qua đùi trong.[p]
[chara_part name=Hf h="TF/Hf/hand/s0-d.png" allow_storage=true ]
（…Chắc chắn đã sẵn sàng rồi[p]

[choice_xy][btn/ l=y tg=*rape gr=ch/H_x ][btn/ tg=*stop2 gr=ch/remind ][s]

*stop1
[cm][chara_part name="Hf" h="00.png" allow_storage=true ]
[_]（Rời tay khỏi cơ thể của Sylvie.[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-c.png" allow_storage=true ]
[syl]…Kết thúc rồi à？[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-f.png" allow_storage=true ]
phù,hên quá…[p]
[jump/ tg=*after_touch ]

*stop2
[cm]
[chara_part name=Hf h="TF/Hf/hand/s0-d.png" allow_storage=true ]
[_]（Rời tay khỏi cơ thể của Sylvie.[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-c.png" allow_storage=true ]
[chara_part name=Hf h="TF/Hf/hand/s0-1.png" allow_storage=true ]
[syl]…Kết thúc rồi à？[p]
[chara_part name=Hf eyes="TF/Hf/face/s0-f.png" allow_storage=true ]
phù,may quá đi…[p]
[jump/ tg=*after_touch ]

*after_touch
[cm][eval exp="f.act.time+=1" ][return_bace]

;;回想用
*rape_m
[eval exp="tf.hist_mode=1, f.situ.situ='sex'" ]
;;シーン
*rape
[cm][black][show_message_w][bgm st=MT][eval exp="f.fol_info.fol_h='H/'" ]
;[c_mod n=dress t=1 st=sylvie/H1-a ]
;[choice_xy][btn/ l=y tg=*wear gr=ch/wear ][btn/ tg=*nude gr=ch/unwear ][s]

;*wear
;[cm][_]（Vòng ra phía sau Sylvie, đặt tay lên sàn và nắm lấy cánh tay mảnh khảnh của cô ấy.[p]
;[syl]…[p][set_black]
;[chara_show name="dress" time="100" wait="true" left="0.1" ]
;[bg/ g=H_rape st=r0 ][reset_effect]
;[show_effect][hide_black][jump target="*2" ]

*nude
[cm][_]（cho Sylvie quay lưng lại và đặt tay lên sàn, nắm lấy cánh tay mảnh mai.[p]
[syl]…[p][set_black][bg/ g=H_rape st=r0 ][reset_effect][show_effect][hide_black]
*2
	[_]（khi ma sát [Hxn n=p] vào mông nhỏ, [r]
	cảm nhận cơ thể cứng lại dọc theo cánh tay bị nắm chặt.[p]
[bg/ g=H_rape st=r1 ][h_ef/ se=s1-se-1 tx=s1-tx-1 ef=s1-ef-1 xr=s1-1x ][se/  st=s-wet1 ]
	（khi từ từ nhưng một cách mạnh mẽ đưa [Hxn n=p] vào, một tiếng kêu có phần đau đớn vang lên.[p]
	[syl]…n！[p]
	[_][if exp="f.intro.rape>=1" ][else]（từ [Hxn n=v] có một chút máu chảy ra, chứng minh sự trong trắng của cô ấy.[p][endif]

[bg/ g=H_rape st=r2 ][h_ef/ se=s1-se-2 tx=s1-tx-2 ef=s1-ef-2 xr=s1-2x ][se/ l=t  st=l-wet1 ]
	[_]（bắt đầu di chuyển hông từ từ[p]
	(khi [Hxn n=iv] của cô bé bị [Hxn n=p] lớn hơn nhét vào một cách miễn cưỡng, có thể nghe thấy âm thanh kêu cọt kẹt, nhưng [r]
	cô ấy hầu như không phát ra tiếng kêu nào mà chỉ chịu đựng.[p]
	(theo như đã nói, có lẽ cô ấy đã quen với việc chịu đựng cơn đau[p]
[bg/ g=H_rape st=r3 ][h_ef/ se=s1-se-3 tx=s1-tx-3 ef=s1-ef-3 xr=s1-3x ]
	(khi giảm nhẹ chuyển động của hông một chút, không chỉ đưa ra đưa vào mà còn cọ xát vào [Hxn n=iv] của cô ấy, [lr]
	di chuyển [Hxn n=u] một cách nhẹ nhàng và có nhịp điệu.[p]
	(sau một thời gian, hơi thở của cô ấy trở nên ngày càng sâu và lớn hơn.[p]
[bg/ g=H_rape st=r4 ][h_ef/ se=s1-se-4 tx=s1-tx-4 ef=s1-ef-4 xr=s1-4x ]
	[syl]n, cái gì… thế này…？[p]
	[_]（tai ló ra từ đầu cúi xuống đang đỏ lên.[lr]
	(không chỉ quen với cơn đau, mà còn có vẻ như cô ấy có thể cảm nhận được khoái cảm.[p]
[bg/ g=H_rape st=r5 ][h_ef/ se=s1-se-5 tx=s1-tx-5 ef=s1-ef-5 xr=s1-5x ][se/ l=t  st=l-wet2 ]
	[syl]n, hưm[p]
	[_]（tăng dần nhịp độ một chút[lr]
	mỗi lần hông đập vào mông ướt đẫm mồ hôi của Sylvie, âm thanh thịt chạm nhau vang lên.[p]
	(cuối cùng hơi thở của cả hai dần trở nên nóng hơn.[p]
[bg/ g=H_rape st=r6 ][h_ef/ se=s1-se-6 tx=s1-tx-6 ef=s1-ef-6 xr=s1-6x ][se/ l=t  st=l-wet3 ]
	[syl]không mà.[lr]Có cái gì đó, kỳ lạ！[p]
	[_]（sau một thời gian, Sylvie bắt đầu phát ra tiếng kêu bối rối trước khoái cảm chưa từng trải nghiệm.[p]
	[syl]nnhn！！[lr]
	Au! Aa![p]
	[_]（khi chuyển động hông trở nên không thương tiếc, Sylvie cũng bắt đầu kêu to hơn.[p]
	[syl]có, cái gì… đang tăng lên, [lr]cái gì thế này！？[p]
	[_]（hình như cả hai đang gần đến giới hạn.[p]
	(tăng tốc độ hơn nữa và cuối cùng đập hông thật mạnh.[p]
[bg/ g=H_rape st=r7 ][h_ef/ se=s1-se-7 tx=s1-tx-7 ef=s1-ef-7 xr=s1-7x ][se/  st=fin2 ]
	[syl]nnhh̃！！！[p]
	[_]（với sức nóng từ [Hxn n=z] chảy vào, có vẻ như Sylvie cũng đã đón nhận [Hxn n=ex].[p]
	(các bờ vai run rẩy, [Hxn n=iv] siết chặt [Hxn n=p] đã đâm sâu vào.[p]
[bg/ g=H_rape st=r8 ][h_ef/ se=s1-se-8 tx=s1-tx-8 ef=s1-ef-8 xr=s1-8x ]
	[syl]hâ… hâ…[p]
	[_]（không rời hông trong một thời gian, tận hưởng cảm giác [Hxn n=iv] co thắt, đắm chìm trong dư âm…。[p]
[black][stop_bgm]
[_]（Sylvie có vẻ đã đến giới hạn sức lực.[lr]
	(hôm nay hãy để cô ấy nghỉ ngơi thôi.[p]

[return_memory cond="tf.hist_mode>=1" ]
[eval exp="f.act.time='non', f.x_count.sex+=1, f.count.day+=1, f.intro.rape+=1" ]
[eval exp="f.intro.trust=f.intro.trust-30" ]
[eval exp="f.situ.situ='room'" ][hide_role][show_role][set_win_frame]
[if exp="f.intro.flag==0" ][jump/ st=sys/intro_event tg=*feed ][endif]
[if exp="f.intro.rape>=3" ][jump/ st=sys/intro_event tg=*dead_end ][endif]
[return_bace]

;;CG
*cg
[cm][black][eval exp="f.fol_info.fol_h='H/'" ]
;[c_mod n=dress t=1 st=sylvie/H1-a ]
;[choice_xy][btn/ l=y tg=*wear_cg gr=ch/wear ][btn/ tg=*nude_cg gr=ch/unwear ][s]
;*wear_cg
;[cm][set_black]
;[chara_show name="dress" time="100" wait="true" left="0.1" ]

*nude_cg
[cm][set_black][bg/ g=H_rape st=r0 ]
[h_ef/ se=s1-se-0 tx=s1-tx-0 ef=00 xr=00 ]
[show_effect][hide_black]
[h_back tg="*end_cg"][h_next tg="*b_cg2"][s]
*b_cg1
[bg/ g=H_rape st=r0 ][h_ef/ se=s1-se-0 tx=s1-tx-0 ef=00 xr=00 ]
[h_back tg="*end_cg"][h_next tg="*b_cg2"][s]
*b_cg2
[bg/ g=H_rape st=r2 ][h_ef/ se=s1-se-2 tx=s1-tx-2 ef=s1-ef-2 xr=s1-2x ]
[h_back tg="*b_cg1"][h_next tg="*b_cg3"][s]
*b_cg3
[bg/ g=H_rape st=r3 ][h_ef/ se=s1-se-3 tx=s1-tx-3 ef=s1-ef-3 xr=s1-3x ]
[h_back tg="*b_cg2"][h_next tg="*b_cg4"][s]
*b_cg4
[bg/ g=H_rape st=r4 ][h_ef/ se=s1-se-4 tx=s1-tx-4 ef=s1-ef-4 xr=s1-4x ]
[h_back tg="*b_cg3"][h_next tg="*b_cg5"][s]
*b_cg5
[bg/ g=H_rape st=r5 ][h_ef/ se=s1-se-5 tx=s1-tx-5 ef=s1-ef-5 xr=s1-5x ]
[h_back tg="*b_cg4"][h_next tg="*b_cg6"][s]
*b_cg6
[bg/ g=H_rape st=r6 ][h_ef/ se=s1-se-6 tx=s1-tx-6 ef=s1-ef-6 xr=s1-6x ]
[h_back tg="*b_cg5"][h_next tg="*b_cg7"][s]
*b_cg7
[bg/ g=H_rape st=r7 ][h_ef/ se=s1-se-7 tx=s1-tx-7 ef=s1-ef-7 xr=s1-7x ]
[h_back tg="*b_cg6"][h_next tg="*b_cg8"][s]
*b_cg8
[bg/ g=H_rape st=r8 ][h_ef/ se=s1-se-8 tx=s1-tx-8 ef=s1-ef-8 xr=s1-8x ]
[h_back tg="*b_cg7"][h_next tg="*end_cg"][s]

*end_cg
[freechara][return_memory]



