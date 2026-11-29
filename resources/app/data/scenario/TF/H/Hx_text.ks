;;キス形容テキスト
*tx_kiss
[jump/ tg=*m_calc cond="tf.hx_act.act==tf.hx_act.last" ]
[if exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='c'" ]
（Tiếp tục tấn công vào [Hxn n=v] của Sylvie bằng tay và [Hxn n=p], đồng thời chặn môi của Sylvie.
[elsif exp="tf.hx_mpt.ppp==1 && (tf.hx_mpt.right=='b' || tf.hx_mpt.left=='b')" ]
（Trong khi không ngừng kích thích các vùng nhạy cảm, chiếm lấy đôi môi của Sylvie.
[elsif exp="tf.hx_mpt.ppp==1" ]
（Vẫn giữ kết nối với Sylvie, chặn đôi môi của cô ấy.
[elsif exp="tf.hx_mpt.right=='f' && tf.hx_mpt.left=='b'" ]
（Khi tay vẫn kích thích vùng nhạy cảm của Sylvie, thì hôn cô ấy.
[elsif exp="tf.hx_mpt.right=='f' && tf.hx_mpt.left=='c'" ]
（Dùng ngón tay ma sát giữa [Hxn n=iv] và [Hxn n=c] trong khi hôn Sylvie.
[elsif exp="tf.hx_mpt.right=='f'" ]
（Dùng ngón tay ma sát [Hxn n=iv] trong khi hôn Sylvie.
[elsif exp="tf.hx_mpt.right=='b' && tf.hx_mpt.left=='b'" ]
（Hôn trong khi kích thích cả hai bầu ngực.
[elsif exp="tf.hx_mpt.right=='b' && tf.hx_mpt.left=='c'" ]
（Hôn trong khi không ngừng tấn công vào [Hxn n=b] và [Hxn n=c].
[elsif exp="tf.hx_mpt.right=='b' || tf.hx_mpt.left=='b'" ]
（Hôn trong khi kích thích [Hxn n=b].
[elsif exp="tf.hx_mpt.left=='c'" ]
（Không rời tay khỏi [Hxn n=c], chặn môi của Sylvie.
[else]
（Hôn Sylvie.
[endif][p][jump/ tg=*m_calc ]

*tx_kiss_s
[jump/ tg=*m_calc cond="tf.hx_act.act==tf.hx_act.last" ]
[if exp="tf.hx_mpt.ppp==1 && (tf.hx_mpt.right=='b' || tf.hx_mpt.left=='b')" ]
（Tiếp tục di chuyển tay và hông, thưởng thức lưỡi của Sylvie.
[elsif exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='c'" ]
（Khi bị tấn công vào [Hxn n=v], thưởng thức lưỡi đang run rẩy của Sylvie.
[elsif exp="tf.hx_mpt.ppp==1" ][eval exp="tf.r='tx_vm_'" ]
（Trong khi va chạm vào [Hxn n=v] của Sylvie, hai lưỡi quấn lấy nhau.
[elsif exp="tf.hx_mpt.right=='f' && tf.hx_mpt.left=='b'" ]
（Tiếp tục kích thích [Hxn n=b] và [Hxn n=iv], hai lưỡi quấn lấy nhau.
[elsif exp="tf.hx_mpt.right=='f'" ]
（Tiếp tục hôn trong khi ngón tay di chuyển sâu vào [Hxn n=v].
[elsif exp="tf.hx_mpt.right=='b' && tf.hx_mpt.left=='b'" ]
（Tiếp tục di chuyển tay kích thích cả hai bầu ngực, hai lưỡi quấn lấy nhau.
[elsif exp="tf.hx_mpt.right=='b' && tf.hx_mpt.left=='c'" ]
（Vừa đùa giỡn với núm vú và [Hxn n=c], thưởng thức bên trong [Hxn n=m] của Sylvie.
[elsif exp="tf.hx_mpt.right=='b' || tf.hx_mpt.left=='b'" ]
（Tiếp tục kích thích [Hxn n=b], hai lưỡi quấn lấy nhau.
[elsif exp="tf.hx_mpt.left=='c'" ]
（Trong khi vuốt ve [Hxn n=c], quấn lưỡi với Sylvie.
[else]
（Không rời môi Sylvie, tiếp tục quấn lưỡi.
[endif][p][jump/ tg=*m_calc ]


;;キスセリフ
*m_calc
[Hx_text_5sep r=2]
[syl][xf/ m=kiss][random n=5]
[if exp="tf.r2==1" ]
	[if exp="tf.r==1" ]Ưm…。[p]
	[elsif exp="tf.r==2" ]Nchuu。[p]
	[elsif exp="tf.r==3" ]Ừm…。[p]
	[elsif exp="tf.r==4" ]Chuu…。[p]
	[elsif exp="tf.r==5" ]Hừm…。[p][endif]
	[random n=4]
	[if exp="tf.r==1" ][_]（Khi tiếp tục hôn nhẹ nhàng, căng thẳng trong cơ thể dần dần tan biến.[p]
	[elsif exp="tf.r==2" ][_]（Sylvie cũng ngập ngừng quấn lưỡi lại với nhau.[p][endif]
[elsif exp="tf.r2==2" ]
	[if exp="tf.r==1" ]Ừm…♡[p]
	[elsif exp="tf.r==2" ]Hả…。[p]
	[elsif exp="tf.r==3" ]Ừm, chuu…。[p]
	[elsif exp="tf.r==4" ]Am…。Hả…。[p]
	[elsif exp="tf.r==5" ]Hừ…, ạ…。[p][endif]
	[random n=4]
	[if exp="tf.r==1" ][_]（Khi lưỡi được đưa vào, lưỡi của Sylvie từ từ đáp lại.[p]
	[elsif exp="tf.r==2" ][_]（Giữa đôi môi kết nối, nước bọt của nhau hòa quyện vào nhau.[p][endif]
[elsif exp="tf.r2==3" ]
	[if exp="tf.r==1" ]Ừm…♡[p]
	[elsif exp="tf.r==2" ]Hả…♡[Hxns n=v ex=1 a=…thú vị♡][p]
	[elsif exp="tf.r==3" ]Ừm, chuu…♡[p]
	[elsif exp="tf.r==4" ]Am…。Hả…♡[p]
	[elsif exp="tf.r==5" ]Hừ…, ạ…♡[p][endif]
	[random n=4]
	[if exp="tf.r==1" ][_]（Khi lưỡi được đưa vào, lưỡi của Sylvie từ từ đáp lại.[p]
	[elsif exp="tf.r==2" ][_]（Giữa đôi môi mở, nước bọt của nhau hòa quyện vào nhau.[p][endif]
[elsif exp="tf.r2==4" ]
	[if exp="tf.r==1" ]Nhn!♡[p]
	[elsif exp="tf.r==2" ]Rero… juruu♡[p]
	[elsif exp="tf.r==3" ]Am…♡Ừm…♡[p]
	[elsif exp="tf.r==4" ]Chuu… ưm…♡[p]
	[elsif exp="tf.r==5" ]Hừ…♡Ừm…♡[p][endif]
	[random n=4]
	[if exp="tf.r==1" ][_]（Sylvie từ phía mình đưa lưỡi ra, liếm quanh trong miệng như một cách khao khát.[p]
	[elsif exp="tf.r==2" ][_]（Tham lam môi nhau, trao đổi nước bọt.[p][endif]
[else]
	[if exp="tf.r==1" ]Nhn…！！♡♡[p]
	[elsif exp="tf.r==2" ]Hừ…！♡♡[p]
	[elsif exp="tf.r==3" ]Nhn…！♡[p]
	[elsif exp="tf.r==4" ]Hả…♡Ừm…♡♡[p]
	[elsif exp="tf.r==5" ]Hả̃♡♡Rero…♡[p][endif]
	[random n=4]
	[if exp="tf.r==1" ][_]（Cơ thể run rẩy, lưỡi của Sylvie căng lên theo nhịp.[p]
	[elsif exp="tf.r==2" ][_]（Lưỡi của Sylvie di chuyển như nhảy múa, bám chặt vào miệng.[p][endif]
[endif][call target=*nedari cond="tf.hx_y.feel==0" ][jump/ tg=*desc_calc ]

;;行動テキスト
;胸
*tx_touch_rb
*tx_touch_lb
[jump/ tg=*tx_calc cond="tf.hx_act.act==tf.hx_act.last" ]
[if exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='b' && tf.hx_mpt.right=='b'" ]
（Khi cảm nhận [Hxn n=iv] của Sylvie bằng [Hxn n=p], dùng cả hai tay xoa bóp ngực của [Hxn n=b] của Sylvie.
[elsif exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='c' && tf.hx_mpt.right=='b'" ]
（Trong khi đẩy vào sâu bên trong [Hxn n=iv], âu yếm [Hxn n=b] và [Hxn n=c].
[elsif exp="tf.hx_mpt.ppp==1 && (tf.hx_mpt.left=='b' || tf.hx_mpt.right=='b')" ]
（Đưa tay còn lại lên ngực và tiếp tục kích thích [Hxn n=b].
[elsif exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='c'" ]
（Khi trách mắng [Hxn n=iv] và [Hxn n=c], tay còn lại hướng về [Hxn n=b].
[elsif exp="tf.hx_mpt.ppp==1" ][eval exp="tf.r='tx_b_vb'" ]
（Trong khi kết nối với Sylvie, đặt tay lên phần nhô nhẹ của [Hxn n=b].
[elsif exp="tf.hx_mpt.right=='f' && tf.hx_mpt.left=='b'" ]
（Khi vuốt ve [Hxn n=iv], dùng tay nắm lấy [Hxn n=b].
[elsif exp="tf.hx_mpt.right=='f'" ][left_b]
（Đưa tay còn lại đến [Hxn n=b] và thêm phần âu yếm.
[elsif exp="tf.hx_mpt.left=='b' && tf.hx_mpt.right=='b'" ]
（Dùng cả hai tay âu yếm những đường cong non nớt của [Hxn n=b] của Sylvie.
[elsif exp="tf.hx_mpt.left=='c' && tf.hx_mpt.right=='b'" ]
（Tiếp tục âu yếm [Hxn n=c] và [Hxn n=b].
[elsif exp="tf.hx_mpt.right=='b' || tf.hx_mpt.left=='b'" ]
（Đưa tay còn lại đến [Hxn n=b] và tiếp tục kích thích.
;[elsif exp="tf.hx_mpt.left=='c'" ][left_b][eval exp="tf.r='tx_b_b'" ]
;[elsif exp="tf.hx_mpt.left=='c'" ][right_b][eval exp="tf.r='tx_b_bc'" ]
;（Đưa tay còn lại lên ngực và tiếp tục kích thích ngực.
[else]
;（Đặt tay lên phần nhô nhẹ của ngực Sylvie.
（Nhẹ nhàng nắm lấy [Hxn n=b] nhỏ bé của Sylvie.
[endif][p][jump/ tg=*tx_calc ]


;;舐め
*tx_lick_rb
*tx_lick_lb
[random n=4][jump/ tg=*tx_calc cond="tf.r==1 && (f.g_config.repeat_mode==1 || tf.hx_act.act==tf.hx_act.last)" ]
[random n=4][_][if exp="tf.r==1" ]
（Dùng lưỡi liếm đầu của [Hxn n=b] nhỏ bé của Sylvie.
[elsif exp="tf.r==2" ]
（Trong khi hút, kích thích phần nhô lên của [Hxn n=b].
[elsif exp="tf.r==3" ]
（Nhẹ nhàng bóp [Hxn n=b] bằng lưỡi và răng như đang trêu chọc.
[elsif exp="tf.r==4" ]
（Phần nhô lên căng cứng phản ứng lại và được lăn qua lăn lại bằng lưỡi.
[endif][p][jump/ tg=*tx_calc ]

;クリ
*tx_touch_c
[jump/ tg=*tx_calc cond="tf.hx_act.act==tf.hx_act.last" ]
[if exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='c' && tf.hx_mpt.right=='b'" ]
（Tiếp tục kích thích vùng nhạy cảm của Sylvie đồng thời.
[elsif exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left=='b' && tf.hx_mpt.right=='b'" ]
（Để mang lại cảm giác thỏa mãn hơn cho Sylvie, dùng ngón tay nắn bóp phần nhô lên nhạy cảm.
[elsif exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.right=='b'" ][eval exp="tf.r='tx_c_vbc'" ]

[elsif exp="tf.hx_mpt.ppp==1 && tf.hx_mpt.left!='c'" ][eval exp="tf.r='tx_c_vc'" ]
（[Hxn n=iv] bị đâm vào[Hxn n=p] và[Hxn n=c] bằng ngón tay đang giữ[Hxn n=v] và xoa xoa.
[elsif exp="tf.hx_mpt.ppp==1" ][eval exp="tf.r='tx_c_vc_'" ]
（[Hxn n=v] bị tấn công kỹ lưỡng bằng ngón tay và[Hxn n=p].
[elsif exp="tf.hx_mpt.right=='f' && tf.hx_mpt.left!='c'" ]
（Xoa nhẹ bên trong[Hxn n=iv] bằng ngón tay trong khi cũng thêm sự vuốt ve vào[Hxn n=c] nhạy cảm.
[elsif exp="tf.hx_mpt.right=='f'" ]
（Tiếp tục tấn công vùng nhạy cảm của[Hxn n=v] bằng cả hai tay.
;[elsif exp="tf.hx_mpt.left=='b' && tf.hx_mpt.right=='f'" ][eval exp="tf.r='tx_c_cf'" ]
[elsif exp="tf.hx_mpt.right=='b' && tf.hx_mpt.left!='c'" ]
（Tiếp tục vuốt ve[Hxn n=b] trong khi cũng thêm sự vuốt ve vào[Hxn n=c].
[elsif exp="tf.hx_mpt.right=='b'" ]
（Tiếp tục vuốt ve đồng thời các núm nhạy cảm ở phần trên và phần dưới cơ thể.
;[elsif exp="tf.hx_mpt.left=='b' && tf.hx_mpt.right=='b'" ][eval exp="tf.r='tx_c_bc'" ]
[elsif exp="tf.hx_mpt.left=='c'" ]
（Tiếp tục vò nắn các núm nhạy cảm bằng ngón tay.
[else]（Đặt ngón tay lên[Hxn n=c] và từ từ bắt đầu vuốt ve.
[endif][p]
[jump/ tg=*tx_calc ]

*tx_lick_c
[random n=4][jump/ tg=*tx_calc cond="tf.r==1 && (f.g_config.repeat_mode==1 || tf.hx_act.act==tf.hx_act.last)" ]
[random n=4][_][if exp="tf.r==1" ]
（Liếm[Hxn n=c] nhỏ của Sylvie bằng lưỡi.
[elsif exp="tf.r==2" ]
（Gây kích thích cho[Hxn n=c] trong khi mút.
[elsif exp="tf.r==3" ]
（Nhẹ nhàng đè[Hxn n=c] bằng lưỡi và răng như để làm nát.
[elsif exp="tf.r==4" ]
（Lăn[Hxn n=c] co giật bằng lưỡi.
[endif][p][jump/ tg=*tx_calc ]


;;挿入テキスト
*tx_vf_in
[xf/ m=ein e=half]
[if exp="tf.hx_state.wet<=100" ]（Với[Hxn n=v] của Sylvie vẫn chưa quá ướt, từ từ đưa ngón tay vào.
[elsif exp="tf.hx_state.wet<=200" ]（Chìm ngón tay vào[Hxn n=v] của Sylvie, nơi bắt đầu rỉ nước.
[elsif exp="tf.hx_state.wet<=500" ]（Đưa ngón tay vào[Hxn n=v] của Sylvie, đã chuẩn bị đủ.
[elsif exp="tf.hx_state.wet<=800" ]（Đưa ngón tay vào[Hxn n=iv] của Sylvie ướt sũng.
[else]（Đưa ngón tay vào[Hxn n=v] của Sylvie, đã tan chảy hoàn toàn.[endif]
[p][jump/ tg=*tx_calc ]

*tx_vp_in
[if exp="tf.hx_state.wet<=100" ][xf/ m=ein e=half]
	（Từ từ đưa[Hxn n=p] vào[Hxn n=v] của Sylvie vẫn chưa quá ướt.[p]
	[syl][xf/ m=ein e=half]kuuu…[p]
[elsif exp="tf.hx_state.wet<=200" ][xf/ m=ein e=half]
	（Chìm[Hxn n=p] vào[Hxn n=v] của Sylvie, nơi bắt đầu rỉ nước.[p]
	[syl][xf/ m=ein e=half]n…。[Hxns n=p ex=1 y=của]…đã vào…。[p]
[elsif exp="tf.hx_state.wet<=500" ][xf/ m=en e=half]
	（Đưa[Hxn n=p] vào[Hxn n=v] của Sylvie đã chuẩn bị tốt.[p]
	[syl][xf/ m=en e=half]hừm…[Hxns n=p ex=1 y=của]♡[p]
[elsif exp="tf.hx_state.wet<=800" ][xf/ m=oea]
	（Đưa[Hxn n=p] vào[Hxn n=iv] của Sylvie đang tràn đầy.[p]
	[syl][xf/ m=oea]ah̃ hừm̃♡♡[p]
[else][xf/ m=oea]
	（Đưa[Hxn n=p] vào[Hxn n=v] của Sylvie đã tan chảy hoàn toàn.[p]
	[syl][xf/ m=oea]aah♡[Hxns n=p ex=1 y=của]♡ah̃♡♡♡[p]
[endif]
[jump/ st=H/Hx_sys tg=*tx_end ]

;*tx_f
*tx_vf_move
[jump/ tg=*tx_calc cond="tf.hx_act.act==tf.hx_act.last" ]
[if exp="f.hx_select.v_spd=='fast'" ]
	[if exp="tf.hx_mpt.left=='b'" ]
	（Vừa xoa nắn[Hxn n=b] nhỏ, vừa xoa bên trong[Hxn n=v].
	[elsif exp="tf.hx_mpt.left=='c'" ]
	Đánh mạnh[Hxn n=iv] từ trong ra ngoài.
	[else][eval exp="tf.r='tx_ff_f'" ]
	（Chà sát một cách mạnh mẽ vào[Hxn n=iv] đang rung lên vì khoái cảm.[endif]
[else]
	[if exp="tf.hx_mpt.left=='b'" ]
	（Vừa xoa nắn[Hxn n=b] nhỏ, vừa xoa bên trong[Hxn n=iv].
	[elsif exp="tf.hx_mpt.left=='c'" ]
	（Vuốt ve nhẹ nhàng[Hxn n=v] từ trong ra ngoài.
	[else]
	（Tìm hiểu những điểm yếu của Sylvie trong khi thưởng thức sự rung động của[Hxn n=iv].
	[endif]
[endif][p][jump/ tg=*tx_calc ]

;;Văn bản piston
;*tx_v
*tx_vp_move
[jump/ tg=*v_calc cond="tf.hx_act.act==tf.hx_act.last" ]
;[H_text_non_repeat_v]
[if exp="f.hx_select.v_spd=='fast'" ]
	[if exp="tf.hx_mpt.left=='c' && tf.hx_mpt.right=='b'" ]
	（Di chuyển hông một cách lớn với những cú đâm vào vùng nhạy cảm của Sylvie.
	[elsif exp="tf.hx_mpt.left=='c'" ]
	（Di chuyển hông lớn và chà sát[Hxn n=p] và[Hxn n=c] bằng ngón tay.
	[elsif exp="tf.hx_mpt.left=='b' || tf.hx_mpt.right=='b'" ]
	（Vừa nắm chặt[Hxn n=b] nhỏ của Sylvie, vừa đẩy hông một cách mãnh liệt.
	[else]
	（Di chuyển hông mạnh mẽ và khuấy động[Hxn n=iv] nhỏ bằng[Hxn n=p].
	[endif]
[else]
	[if exp="tf.hx_mpt.left=='c' && tf.hx_mpt.right=='b'" ]
	（Vuốt ve vùng nhạy cảm của Sylvie trong khi di chuyển hông nhẹ nhàng.
	[elsif exp="tf.hx_mpt.left=='c'" ]
	（Di chuyển hông trong khi nghịch ngợm[Hxn n=c] bằng ngón tay, tập trung cảm giác của Sylvie vào[Hxn n=v].
	[elsif exp="tf.hx_mpt.left=='b' || tf.hx_mpt.right=='b'" ]
	（Vừa nắm chặt[Hxn n=b] nhỏ của Sylvie, vừa từ từ đưa[Hxn n=p] ra vào.
	[else]（Từ từ thưởng thức sức nóng của[Hxn n=iv] của Sylvie qua[Hxn n=p].
	[endif]
[endif][p][jump/ tg=*v_calc ]

;;抜きテキスト
*tx_p_off
[cm][if exp="tf.hx_state.wet<=300" ][xf/ m=ein e=half][else][xf/ m=all][endif]
[_]（Rút[Hxn n=p] ra khỏi Sylvie.[p]
;[Hx/ z_b=&tf.hx_state.z_iout][se/ st=s-wet1 ]
[if exp="tf.hx_img.ppp_out>=6" ]
	（[Hxn n=v] đang run rẩy và tiếp tục phun ra lượng[Hxn n=z] tích tụ ở[Hxn n=u].[lr]
	（Thấy rằng bụng của Sylvie đã phình to dần dần trở nên phẳng hơn.[p]
[elsif exp="tf.hx_img.ppp_out>=5" ]
	（Ngay khi rút[Hxn n=p] ra, một lượng lớn[Hxn n=z] phun ra từ[Hxn n=v] với sức mạnh như phun trào.[p]
[elsif exp="tf.hx_img.ppp_out>=4" ]
	（Lượng[Hxn n=z] không thể chứa nổi trong[Hxn n=u] đang chảy nhão từ[Hxn n=v] của Sylvie.[p]
[elsif exp="tf.hx_img.ppp_out>=3" ]
	（Lượng[Hxn n=z] tích tụ trong[Hxn n=u] đang chảy xuống, tạo thành một vũng nước đục quanh mông.[p]
[elsif exp="tf.hx_img.ppp_out>=2" ]
	（Lượng[Hxn n=z] phun ra từ[Hxn n=u] đang tràn ra từ[Hxn n=v].[p]
[else][endif][jump/ tg=*desc_calc ]

;;Đối thoại piston
*v_calc
[cm][random n=3][jump/ tg=*tx_calc_ cond="tf.r>=2"]
[syl][Hx_text_5sep r=2]
[if exp="tf.r2==1" ][random n=3]
	[if exp="tf.r==1" ][xf/ m=en][name h=1]…[Hxns n=v ex=1 b=của em]cảm giác của mình…có được không?[p]
	[elsif exp="tf.r==2" ][xf/ m=oea]ah…♡[Hxns n=p ex=1]…thật tuyệt…♡[p]
	[else][xf/ m=non_i][name h=1]của[Hxns n=p ex=1]…to quá…♡[p]
	[endif]
[elsif exp="tf.r2==2" ][random n=4]
	[if exp="tf.r==1" ][xf/ m=oea]Em…[name h=1 k=1]với[Hxns n=x ex=1]đang[Hxns n=v ex=1]…♡[r][Hxns n=p ex=1]gắn kết♡♡[p]
	[elsif exp="tf.r==2" ][xf/ m=non_o][name h=1]Cũng…[Hxns n=p ex=1]có thấy thoải mái không? [p]
	[elsif exp="tf.r==3" ][xf/ m=all][name h=1 sepa=…]của[Hxns n=p ex=1]…hưm…♡[p]
	[else][xf/ m=non_i]À…[Hxns n=p ex=1 y=đã]à…♡[p]
	[endif]
[elsif exp="tf.r2==3" ][random n=4]
	[if exp="tf.r==1" ][xf/ m=non_i][name h=1]và[Hxns n=x ex=1]…♡[r]thoải mái…♡♡[p]
	[elsif exp="tf.r==2" ][xf/ m=non_o][name h=1]…[Hxns n=v ex=1 b=là của tôi]thoải mái…không? ♡♡[p]
	[elsif exp="tf.r==3" ][xf/ m=oea][name h=1 k=1]của[Hxns n=p ex=1]…hưm…♡♡[p]
	[else][xf/ m=oea]À…♡[Hxns n=v ex=1]♡thích…thoải mái như thế này…♡♡[p]
	[endif]
[elsif exp="tf.r2==4" ][random n=4]
	[if exp="tf.r==1" ][xf/ m=oea]À̃♡♡[name h=1 k=1][Hxns n=x ex=1 b=và]thích♡…thích lắm…！♡♡[p]
	[elsif exp="tf.r==2" ][xf/ m=oea]À…♡[Hxns n=p ex=1 y=là]tốt…♡♡[r]
					Em[Hxns n=v ex=1 b=là của tôi]…đã rối bời rồi…♡！♡♡[p]
	[elsif exp="tf.r==3" ][xf/ m=oea][name h=1 k=1]của[Hxns n=p ex=1]…À à！♡♡[p]
	[else][xf/ m=oea]À♡À…！♡[Hxns n=v ex=1]♡♡tốt…[Hxns n=p ex=1 y=là]thoải mái…♡♡[p]
	[endif]
[else][random n=5]
	[if exp="tf.r==1" ][xf/ m=oea]À̃♡♡[Hxns n=p ex=1]thích…[Hxns n=x ex=1]thích lắm…！♡♡[p]
	[elsif exp="tf.r==2" ][xf/ m=oea][Hxns n=x ex=1]thích…♡♡[Hxns n=p ex=1]nhiều hơn nữa！♡♡♡[p]
	[elsif exp="tf.r==3" ][xf/ m=oea]À̃！♡♡[Hxns n=v ex=1]…rối bời♡♡…♡[r]Em không biết nữa…♡！♡♡[p]
	[elsif exp="tf.r==4" ][xf/ m=oea][name h=1 k=1]của[Hxns n=p ex=1]…♡♡…À à！♡♡[p]
	[else][xf/ m=oea]À̃！♡[Hxns n=v ex=1]♡…[Hxns n=v ex=1]là…♡…♡♡[r]À̃！♡！♡♡♡[p]
	[endif]
[endif][jump/ tg=*desc_calc ]

;;共通セリフ
*tx_calc
[cm][random n=3][jump/ tg=*v_calc cond="tf.hx_mpt.ppp==1 && tf.r==1"]
*tx_calc_
[call target=*nedari cond="tf.hx_y.feel==0" ]

[Hx_text_5sep r=2][syl]
[if exp="tf.r2==1" ][random n=11]
;1
	[if exp="tf.r==1" ][xf/ m=en]Hưm…！ [lr][xf/ m=en]À…không sao đâu.[p]
	[elsif exp="tf.r==2" ][xf/ m=en]Hừm…[lr][xf/ m=en]Xin hãy làm từ từ.[p]
	[elsif exp="tf.r==3" ][xf/ m=en]Hừm…hưm…。[p]
	[elsif exp="tf.r==4" ][xf/ m=en]Hưm…xin hãy nhẹ nhàng.[p]
	[elsif exp="tf.r==5" ][xf/ m=oea]Hừm….[name h=1]…[p]
	[elsif exp="tf.r>=10" ][xf/ m=ein]Hưm…。[p]
	[elsif exp="tf.r>=8" ][xf/ m=in][name h=1]…hưm…。[p]
	[elsif exp="tf.r>=6" ][xf/ m=non_o]À…hưm.[p]
	[endif]
[elsif exp="tf.r2==2" ][random n=10]
;2
	[if exp="tf.r==1" ][xf/ m=oea]Nhẹ nhàng và…em thích…♡[p]
	[elsif exp="tf.r==2" ][xf/ m=oea][name h=1]♡Hãy chạm vào em nhiều hơn…♡[p]
	[elsif exp="tf.r==3" ][xf/ m=non_i]Dần dần, [Hxns n=v h=1]trở nên thoải mái hơn…。[p]
	[elsif exp="tf.r==4" ][xf/ m=ein]Hưm…[name h=1]…♡[p]
	[elsif exp="tf.r==5" ][xf/ m=non_i]Hả…hừm…。[name h=1]…♡[p]
	[elsif exp="tf.r==6" ][xf/ m=en][name h=1]…。[p]
	[elsif exp="tf.r==7" ][xf/ m=oea]À…♡[p]
	[elsif exp="tf.r==8" ][xf/ m=ein]Hưm…♡[p]
	[elsif exp="tf.r==9" ][xf/ m=non_i]Hừm…♡[p]
	[elsif exp="tf.r==10" ][xf/ m=oea]À…hưm♡[p]
	[endif]
[elsif exp="tf.r2==3" ][random n=10]
;3
	[if exp="tf.r==1" ][xf/ m=oea]À♡Hả…♡[p]
	[elsif exp="tf.r==2" ][xf/ m=all]Hưm♡hưm♡[p]
	[elsif exp="tf.r==3" ][xf/ m=non_o]Hưm！♡[name h=1]♡[p]
	[elsif exp="tf.r==4" ][xf/ m=non_i][name h=1]♡[r]Cái này[Hxns n=v h=1]thì…thoải mái…♡[p]
	[elsif exp="tf.r==5" ][xf/ m=all]Em, [name h=1]với…[Hxns n=x h=1]♡[p]
	[elsif exp="tf.r==6" ][xf/ m=non_i]Mãi mãi, [name h=1 k=1]em muốn[Hxns n=x h=1]làm như vậy…♡[p]
	[elsif exp="tf.r==7" ][xf/ m=non_o]Hưm…♡[p]
	[elsif exp="tf.r==8" ][xf/ m=non_o]Hừm…♡[p]
	[elsif exp="tf.r==9" ][xf/ m=non_i]À…hưm♡[p]
	[elsif exp="tf.r==10" ][xf/ m=non_i]À♡hưm♡♡[p]
	[endif]
[elsif exp="tf.r2==4" ][random n=11]
;4
	[if exp="tf.r==1" ][xf/ m=oea]Hưm̃♡♡♡[p]
	[elsif exp="tf.r==2" ][xf/ m=oea]Hừ̃̃♡…Hả̃̃♡♡♡[p]
	[elsif exp="tf.r==3" ][xf/ m=all][name h=1]♡[name h=1 k=1]♡♡[p]
	[elsif exp="tf.r==4" ][xf/ m=all]Hừ̃♡♡[Hxns n=x h=1]Tốt quá♡[r][Hxns n=v h=1]Thật thoải mái♡♡[p]
	[elsif exp="tf.r==5" ][xf/ m=all][name h=1 k=1]♡♡[Hxns n=v h=1]Thật thoải mái và♡em đã…♡♡[p]
	[elsif exp="tf.r==6" ][xf/ m=oea]À à à♡♡[p]
	[elsif exp="tf.r==7" ][xf/ m=all]Hưm̃♡♡[p]
	[elsif exp="tf.r==8" ][xf/ m=all]Hữ♡[name h=1 k=1]♡Chỗ đó♡[Hxns n=v h=1]♡Không được̃♡♡[p]
	[elsif exp="tf.r==9" ][xf/ m=all]Hưm♡Hả♡[p]
	[elsif exp="tf.r==10" ][xf/ m=oea]Hưm！[lr][xf/ m=oa]Hừ♡[Hxns n=p h=1]♡♡[p]
	[elsif exp="tf.r==11" ][xf/ m=all]Hả̃♡Hừ̃♡♡[p]
	[endif]
[else][random n=15]
;5
	[if exp="tf.r==1" ][xf/ m=all]Hừm♡Hả♡Hít vào♡[p]
	[elsif exp="tf.r==2" ][xf/ m=all][name h=1]♡！！[name h=1 k=1]♡♡！！！♡♡[p]
	[elsif exp="tf.r==3" ][xf/ m=all]Hữ♡♡[Hxns n=v h=1]Thật thoải mái♡[r][Hxns n=x h=1]Thật thoải mái♡♡[p]
	[elsif exp="tf.r==4" ][xf/ m=all][Hxns n=x h=1]Thật thoải mái và♡[Hxns n=v h=1]Nó trở nên tồi tệ♡♡[p]
	[elsif exp="tf.r==5" ][xf/ m=all]Hưm♡[name h=1 k=1]♡Chỗ đó♡Không được♡♡[p]
	[elsif exp="tf.r>=14" ][xf/ m=oea]Hưm[Hxns n=v h=1]Hưm̃♡♡[p]
	[elsif exp="tf.r>=12" ][xf/ m=non_o]Hưm̃！！♡[lr]Hừ̃！！！♡♡[p]
	[elsif exp="tf.r>=10" ][xf/ m=non_o]Hả̃♡Hừ̃♡♡[p]
	[elsif exp="tf.r>=8" ][xf/ m=all][Hxns n=p h=1]Hữ！！♡♡Hừ̃！！！♡♡♡[p]
	[elsif exp="tf.r>=6" ][xf/ m=oea]Hữ♡♡Hữ♡♡♡[p]
	[endif]
[endif][jump/ tg=*desc_calc ]

;;ねだりセリフ
*nedari
[cm][syl][if exp="f.state.lust>=2000 && tf.hx_state.act==6 || f.state.lust<=1999 && f.state.lust>=1000 && tf.hx_state.act==9 || f.state.lust<=999 && f.state.lust>=500 && tf.hx_state.act==12 || f.state.lust<=499 && f.state.lust>=250 && tf.hx_state.act==15" ]
	[f/x ei=nh m=e y=conf]
	[name h=1]…？[lr]
	Thế… vẫn chưa phải…[Hxns n=v] sử dụng [Hxns n=x ex=1] được… có được không?♡[p]
	[clearstack][jump/ st=H/Hx_sys tg=*tx_end ]
[elsif exp="f.state.lust>=2000 && tf.hx_state.act==11 || f.state.lust<=1999 && f.state.lust>=1000 && tf.hx_state.act==16 || f.state.lust<=999 && f.state.lust>=500 && tf.hx_state.act==21 || f.state.lust<=499 && f.state.lust>=250 && tf.hx_state.act==26" ]
	[f/x e=half ei=nh m=e y=conf]
	[name h=1]…、bây giờ có lẽ [name h=1]… [Hxns n=p ex=1] có thể cho vào không?…♡♡[lr]
	Thế… [Hxns n=x ex=1] muốn được như vậy…。[p]
	[clearstack][jump/ st=H/Hx_sys tg=*tx_end ]
[elsif exp="f.state.lust>=2000 && tf.hx_state.act==16 || f.state.lust<=1999 && f.state.lust>=1000 && tf.hx_state.act==24 || f.state.lust<=999 && f.state.lust>=500 && tf.hx_state.act==30 || f.state.lust<=499 && f.state.lust>=250 && tf.hx_state.act==40" ]
	[f/x ei=nh m=e y=unc]
	ư… đừng có bắt nạt [name h=1]… hãy [Hxns n=p ex=1] dùng [Hxns n=x]…♡[lr]
	[name h=1]… [Hxns n=p]…♡[Hxns n=v ex=1 b=của em]… [Hxns n=x ex=1] muốn [Hxns n=z ex=1] được như vậy♡♡♡[p]
	[clearstack][jump/ st=H/Hx_sys tg=*tx_end ][endif]
[return]

;; Hình thức mô tả
*desc_calc
[cm][random n=4]
[jump/ st=H/Hx_sys tg=*tx_end cond="tf.r>=3 || f.g_config.repeat_mode==1 && tf.r==1"]
[Hx_text_5sep r=2 ][_]
[if exp="tf.r2==1" ][random n=7]
	[if exp="tf.hx_mpt.left=='hands' || tf.hx_mpt.right=='hands'" ][else][eval exp="tf.r=tf.r+1" ][endif]
	[if exp="tf.r==1" ]（Từ lòng bàn tay của Sylvie nắm chặt, một chút căng thẳng truyền đến.[p]
	[elsif exp="tf.r==2" ]（Dù có phần vụng về, Sylvie dường như đang cố gắng chấp nhận chúng tôi.[p]
	[elsif exp="tf.r==3" ]（Phản ứng của Sylvie có chút lúng túng.[p]
	[elsif exp="tf.r==4" ]（Sylvie vẫn có vẻ căng thẳng, cơ thể hơi cứng lại.[p]
	[elsif exp="tf.r==5" ]（Có vẻ như Sylvie đang cố gắng bình tĩnh, nhưng vẫn còn căng thẳng.[p]
	[elsif exp="tf.r==6" ]（Có vẻ như sự căng thẳng mạnh hơn sự hưng phấn, [Hxn n=v] chỉ hơi ẩm mà không đến nỗi ướt.[p]
	[elsif exp="tf.r==7" ]（Có một chút cảm giác sợ hãi, nhưng không có vẻ gì là không muốn.[p]
	[endif]

[elsif exp="tf.r2==2" ]
	[if exp="tf.hx_mpt.left=='hands' && tf.hx_mpt.right=='hands'" ][random n=15]
	[elsif exp="tf.hx_mpt.left=='hands' || tf.hx_mpt.right=='hands'" ][random n=13]
	[else][random n=11][endif]
	
	[if exp="tf.r==1" ]（Từ ánh nhìn dịu dàng của Sylvie, cảm giác tin tưởng tràn đầy.[p]
	[elsif exp="tf.r==2" ]（Có vẻ như đã bình tĩnh lại, nhịp thở hơi chậm lại.[p]
	[elsif exp="tf.r==3" ]（[Hxn n=v] của Sylvie bắt đầu có chút ẩm ướt.[p]
	[elsif exp="tf.r==4" ]（Sylvie có vẻ đang thư giãn, cơ thể không còn quá căng thẳng.[p]
	[elsif exp="tf.r==5" ]（Sylvie dường như đang cố gắng tập trung vào những vuốt ve.[p]
;	6,7,8
	[elsif exp="tf.r==9" ]（Đôi khi có phản ứng nhỏ trước những vuốt ve của chúng tôi.[p]
	[elsif exp="tf.r==10" ]（Âm thanh nhỏ của Sylvie thở ra được nghe rất rõ ràng.[p]
	[elsif exp="tf.r==11" ]（Sylvie chấp nhận những vuốt ve mà không phản kháng.[p]
	[elsif exp="tf.r==12" ]（Có vẻ như Sylvie đã bắt đầu cảm nhận được khoái cảm, cơ thể nhẹ nhàng toát mồ hôi.[p]
	[elsif exp="tf.r>=13" ]（Đôi tay của Sylvie nắm chặt bắt đầu toát mồ hôi nhẹ.[p]
	[endif]

[elsif exp="tf.r2==3" ]
	[if exp="tf.hx_mpt.left=='hands' && tf.hx_mpt.right=='hands'" ][random n=23]
	[elsif exp="tf.hx_mpt.left=='hands' || tf.hx_mpt.right=='hands'" ][random n=21]
	[else][random n=20][endif]
	[if exp="tf.r==1" ]（Sylvie thở sâu, có vẻ như đang cảm nhận sự giao hòa.[p]
	[elsif exp="tf.r==2" ]（Nhịp thở của Sylvie dần trở nên sâu hơn.[p]
	[elsif exp="tf.r==3" ]（Dần dần, những hơi thở của Sylvie bắt đầu nóng lên.[p]
	[elsif exp="tf.r==4" ]（Từ [Hxn n=v] của Sylvie, có thể thấy rõ [Hxn n=w] tràn đầy.[p]
	[elsif exp="tf.r==5" ]（[Hxn n=w] từ [Hxn n=v] của Sylvie chảy xuống chân, thấm vào ga trải giường.[p]
	[elsif exp="tf.r==6" ]（Sylvie thở sâu với biểu cảm tan chảy.[p]
	[elsif exp="tf.r==7" ]（Sylvie nhìn chúng tôi với ánh mắt ngây ngất.[p]
	[elsif exp="tf.r==8" ]（Đôi khi, Sylvie uốn éo như đang quyến rũ.[p]
	[elsif exp="tf.r==9" ]（Phát ra tiếng rên rỉ ngọt ngào như đang thúc giục.[p]
	[elsif exp="tf.r==10" ]（Sylvie đang rên rỉ như đang mời gọi.[p]
	[elsif exp="tf.r==11" ]（Sylvie hơi nâng hông lên như đang cầu xin.[p]
	[elsif exp="tf.r==12" ]（Mùi hương gợi dục lan tỏa trong phòng.[p]
	[elsif exp="tf.r==13" ]（Sylvie thở hổn hển, nhỏ bé [Hxn n=b] lên xuống mạnh mẽ.[p]
;	14,15,16
	[elsif exp="tf.r==17" ]（Cơ thể của Sylvie thỉnh thoảng rung lên nhẹ.[p]
	[elsif exp="tf.r==18" ]（Sylvie bắt đầu phát ra tiếng rên gợi cảm.[p]
	[elsif exp="tf.r==19" ]（Có vẻ như cơ thể Sylvie đang cảm nhận rõ ràng khoái cảm.[p]
	[elsif exp="tf.r==20" ]（Sylvie hoàn toàn chìm đắm trong khoái lạc.[p]
	[elsif exp="tf.r>=21" ]（Từ những ngón tay đan chéo của Sylvie, một cảm giác tin tưởng rõ ràng truyền đến.[p]
	[endif]
	[jump/ st=H/Hx_sys tg=*tx_end ]

[elsif exp="tf.r2==4" ]
	[if exp="tf.hx_mpt.left=='hands' && tf.hx_mpt.right=='hands'" ][random n=27]
	[elsif exp="tf.hx_mpt.left=='hands' || tf.hx_mpt.right=='hands'" ][random n=25]
	[else][random n=21][endif]
	[if exp="tf.r==1" ]（Cơ thể của Sylvie nóng bừng và đang phát sốt.[p]
	[elsif exp="tf.r==2" ]（Sylvie thở ra những hơi thở nóng bỏng trong khi phát ra âm thanh từ cổ họng.[p]
	[elsif exp="tf.r==3" ]（[Hxn n=v] từ cơ thể tràn ra [Hxn n=w] đang nhỏ giọt và kéo sợi xuống.[p]
	[elsif exp="tf.r==4" ]（[Hxn n=v] của Sylvie đang nhỏ giọt chất lỏng dính, tạo thành những vết ố lớn trên ga trải giường.[p]
	[elsif exp="tf.r==5" ]（Sylvie bắt đầu nâng hông lên một cách khiêu khích.[p]
	[elsif exp="tf.r==6" ]（Sylvie không hề cố gắng để giấu đi biểu cảm buông thả của mình.[p]
	[elsif exp="tf.r==7" ]（Biểu cảm với đôi mắt lơ đãng của cô ấy cho thấy cô đang bị cuốn vào khoái cảm.[p]
	[elsif exp="tf.r==8" ]（Sylvie tiếp nhận khoái cảm và liên tục phát ra những tiếng rên rỉ mê đắm.[p]
	[elsif exp="tf.r==9" ]（Sylvie vật vã dữ dội trước khoái cảm mà chúng tôi mang lại, có vẻ như không thể chịu đựng được nữa.[p]
;	10,11,12
	[elsif exp="tf.r==13" ]（Đôi khi, Sylvie ngả lưng và như đang đón nhận những cảm giác nhỏ bé [Hxn n=ex].[p]
	[elsif exp="tf.r==14" ]（Cơ thể Sylvie run rẩy từng hồi, phản ứng lại khoái cảm.[p]
	[elsif exp="tf.r==15" ]（Cô ấy có vẻ như đang đến gần với [Hxn n=ex].[p]
	[elsif exp="tf.r==16" ]（Âm thanh khi da chạm da ngày càng lớn, phát ra những âm thanh thô thiển.[p]
	[elsif exp="tf.r==17" ]（Mỗi khi bị cơn sóng khoái cảm tấn công, hông của Sylvie lại nhấc lên.[p]
	[elsif exp="tf.r==18" ]（Sylvie bị chìm đắm trong khoái cảm, cơ thể nhỏ bé của cô ấy làm cho mùi hương gợi dục lan tỏa trong phòng.[p]
	[elsif exp="tf.r==19" ]（Mồ hôi dính lại đang chảy giữa làn da chạm vào nhau.[p]
	[elsif exp="tf.r==20" ]（Sylvie bắt đầu đáp lại một cách chủ động trước khoái cảm mà chúng tôi mang đến.[p]
	[elsif exp="tf.r==21" ]（Cô ấy không còn cố gắng kiềm chế tiếng rên của mình, cổ họng rung lên mạnh mẽ.[p]
	
	[elsif exp="tf.r==22 || tf.r==24 || tf.r==26" ]（Cảm nhận được sức mạnh từ bàn tay nắm chặt của Sylvie đôi khi rất mạnh.[p]
	[elsif exp="tf.r==23 || tf.r==25 || tf.r==27" ]（Cảm nhận được nhiệt độ cơ thể nóng bừng từ bàn tay của Sylvie đang nắm chặt.[p]
	[endif]
[elsif exp="tf.r2==5" ]
;	[if exp="tf.hx_act=='off' || tf.hx_act=='hands' || tf.hx_act=='legs' || tf.hx_act=='open' || tf.hx_act=='non'" ][random n=9]
	[if exp="tf.hx_mpt.left=='hands' && tf.hx_mpt.right=='hands'" ][random n=27]
	[elsif exp="tf.hx_mpt.left=='hands' || tf.hx_mpt.right=='hands'" ][random n=25]
	[else][random n=21][endif]
	
	[if exp="tf.r==1" ]（Ướt sũng [Hxn n=v] đang động đậy để tìm kiếm khoái cảm hơn nữa.[p]
	[elsif exp="tf.r==2" ]（Dòng [Hxn n=w] chảy không ngừng đã làm cho phần dưới của Sylvie ướt sũng.[p]
	[elsif exp="tf.r==3" ]（Từ đôi mắt vô hồn của Sylvie, không còn cảm nhận được lý trí.[p]
	[elsif exp="tf.r==4" ]（Giường ướt sũng bởi mồ hôi và [Hxn n=w], không thể phân biệt được.[p]
	[elsif exp="tf.r==5" ]（Sylvie bị cuốn vào làn sóng khoái cảm mãnh liệt, thở hổn hển.[p]
	[elsif exp="tf.r==6" ]（Không biết từ lúc nào cơ thể mình cũng ướt sũng bởi mồ hôi và [Hxn n=w] của Sylvie.[p]
	[elsif exp="tf.r==7" ]（Tất cả các dịch thể cơ thể của nhau đang hòa quyện, không thể phân biệt được nữa.[p]
	[elsif exp="tf.r==8" ]（Ý thức của Sylvie dường như đã mờ mịt, nhưng không có dấu hiệu từ chối.[p]
	[elsif exp="tf.r==9" ]（Mùi hôi thối ngột ngạt của mồ hôi, [Hxn n=w] và [Hxn n=z] đang lan tỏa trong phòng.[p]
;	10,11,12
	[elsif exp="tf.r==13" ]（Sylvie thè lưỡi ra một cách buông thả, với biểu cảm khó hiểu giữa đau đớn và hạnh phúc, vẫn liên tục phát ra âm thanh vui sướng.[p]
	[elsif exp="tf.r==14" ]（Dường như đang lặp đi lặp lại [Hxn n=ex], cơ thể run rẩy liên tục.[p]
	[elsif exp="tf.r==15" ]（Sylvie đang co giật toàn thân, tiếp tục tận hưởng khoái cảm.[p]
	[elsif exp="tf.r==16" ]（Hình ảnh tận hưởng khoái cảm như vậy thật khác xa với Sylvie thường ngày.[p]
	[elsif exp="tf.r==17" ]（Bị kích thích vào các điểm nhạy cảm, Sylvie liên tục phát ra những âm thanh không thể nào xấu hổ hơn.[p]
	[elsif exp="tf.r==18" ]（Sylvie đang gào thét như một con thú trong cơn thịnh nộ, nhưng biểu cảm của cô lại có chút gì đó hạnh phúc.[p]
	[elsif exp="tf.r==19" ]（Âm thanh nước va chạm mãnh liệt khi cả hai khao khát lẫn nhau vang vọng khắp phòng.[p]
	[elsif exp="tf.r==20" ]（Khao khát oxy, miệng mở và đóng như cá, cùng lúc [Hxn n=b] cũng lên xuống một cách mạnh mẽ.[p]
	[elsif exp="tf.r==21" ]（Dù chạm vào bất cứ đâu, toàn thân Sylvie cũng phản ứng như một điểm nhạy cảm.[p]
	
	[elsif exp="tf.r==22 || tf.r==24 || tf.r==26" ]（Hai bàn tay đan chéo vào nhau đã ướt sũng bởi mồ hôi của cả hai.[p]
	[elsif exp="tf.r==23 || tf.r==25 || tf.r==27" ]（Ngón tay của Sylvie đang run rẩy một cách không đều, đôi lúc dường như buông lỏng nhưng lại siết chặt liên tục.[p]
	[endif]
[endif][jump/ st=H/Hx_sys tg=*tx_end ]

;;Văn bản cao trào
*tx_s_ex
[Hx_text_5sep r=2]

[random n=4][syl][xf/ex]
[if exp="tf.hx_s.ex_sum<=2 && tf.r<=2" ][xf/ m=ein e=non]
	À…[if exp="f.g_config.x_speak>=1" ][Hxns n=v h=1]Em sẽ đến…!♡[endif]Ước…!♡[p]
	
[elsif exp="tf.hx_s.ex_sum<=2" ][xf/ m=ein e=non]
	Ưm…[if exp="f.g_config.x_speak>=1" ][Hxns n=v h=1]…đến…[endif]♡♡♡[p]

[elsif exp="(tf.hx_s.ex_sum<=4 || tf.r3<=3) && tf.r<=2" ][xf/ m=all e=non]
	Ư…♡[if exp="f.g_config.x_speak>=1" ][Hxns n=v h=1]Em đến…!!♡♡
			[else]Hí…!!!♡♡[endif][p]
[elsif exp="tf.hx_s.ex_sum<=4 || tf.r3<=3" ][xf/ m=oea e=non]
	À…!♡À…!♡[Hxns n=p h=1 y=của]♡♡[lr]
	[xf/ex][xf/ m=all e=non]Là…♡♡Hí…♡♡♡[p]

[elsif exp="tf.r==1" ][xf/ m=all e=non]
	À!♡[if exp="f.g_config.x_speak>=1" ][Hxns n=v h=1]Sắp rồi…[Hxns n=v h=1]Sắp rồi…!!♡♡[else]♡Ôi!!♡♡♡[endif][p]
[elsif exp="tf.r==2" ][xf/ m=oea e=non]
	À[Hxns n=p h=1 y=của][Hxns n=z]…♡À̃̃!♡♡！♡♡！[lr]
	[xf/ex][xf/ m=non_i e=non]À…!♡Ôi…!♡♡♡[p]
[elsif exp="tf.r==3" ][xf/ m=all e=non]
	À…[Hxns n=p h=1 y=của]… 
	[if exp="f.g_config.x_speak>=1" ][Hxns n=v h=1]…Sắp[endif] rồi…♡！！♡♡♡[lr]
	[xf/ex][xf/ m=non_i e=non]Uuh…ô♡À♡♡…♡♡[p]
[elsif exp="tf.r==4" ][xf/ m=oea e=non]
	ÀÀ[Hxns n=v h=1]♡♡ÀÀ!!♡！♡♡[lr]
	[xf/ m=non_o e=non][xf/ m=in e=non]Hii…♡♡Ngủ…!♡♡♡[p]
	[eval exp="tf.hx_y.feel+=60" cond="tf.hx_mpt.ppp==1" ]
[endif]

[if exp="tf.hx_mpt.ppp==1" ]
	[if exp="tf.r2==1" ][eval exp="tf.hx_y.feel+=20"]
	[elsif exp="tf.r2==2" ][eval exp="tf.hx_y.feel+=30"]
	[elsif exp="tf.r2==3" ][eval exp="tf.hx_y.feel+=40"]
	[elsif exp="tf.r2==4" ][eval exp="tf.hx_y.feel+=50"]
	[elsif exp="tf.r2==5" ][eval exp="tf.hx_y.feel+=60"][endif]
[endif]
[Hx/ squi=00][return]


*tx_ex_both
[Hx_text_5sep r=2][random n=4]
[syl][if exp="tf.r2==1" ]
	[xf/ex][xf/ m=in e=non]
	Um…[if exp="f.g_config.x_speak>=1" ][Hxns n=v ex=1]Sắp rồi…！♡[else]Um̃̃!♡[endif][p]
[elsif exp="tf.r2==2" ]
	[xf/ex][xf/ m=in e=non]
	Um[if exp="f.g_config.x_speak>=1" ][Hxns n=v ex=1]…sắp[endif] rồi…♡♡♡[p]
[elsif exp="tf.r2==3 && tf.r<=2" ]
	[xf/ex][xf/ m=ein e=non]
	Um̃̃…♡
	[if exp="f.g_config.x_speak>=1" ][Hxns n=v ex=1]Sắp sắp̃̃…！！♡♡
	[else]Hii!!!♡♡[endif][p]
[elsif exp="tf.r2==3" ]
	[xf/ex][xf/ m=oea e=non]
	À…！♡Ôi…！♡[Hxns n=p y=của][Hxns n=z]…♡♡[lr]
	[xf/ex][xf/ m=oea e=non]Là…♡♡Hii…♡♡♡[p]

[elsif exp="tf.r==1" ]
	[xf/ex][xf/ m=oea e=non]
	À!!♡
	[if exp="f.g_config.x_speak>=1" ][Hxns n=v]Sắp…[Hxns n=v ex=1]Sắp…！！♡♡
	[else]♡Ôi!!♡♡♡[endif][p]
[elsif exp="tf.r==2" ]
	[xf/ex][xf/ m=oea e=non]
	À[Hxns n=p y=của]…♡À̃̃！♡♡！♡♡！[lr]
	[xf/ex][xf/ m=oea e=non]À…！♡Ôi…！♡♡♡[p]
[elsif exp="tf.r==3" ]
	[xf/ex][xf/ m=non_o e=non]
	[if exp="f.g_config.x_speak>=1" ][Hxns n=v ex=1]…Sắp[endif] rồi…♡！！♡♡♡[lr]
	[xf/ex][xf/ m=oea e=non]Uuh…ô♡À♡♡…♡♡[p]
[else]
	[xf/ex][xf/ m=oea e=non]
	ÀÀ♡♡ÀÀ!!♡！♡♡[lr]
	[xf/ex][xf/ m=oea e=non]Hii…♡♡Ngủ…!♡♡♡[p]
[endif]
[Hx/ squi=00][return]

*tx_y_ex_in
[syl][if exp="tf.hx_state.wet<=150" ]
	[Hx/ ef2=ex0][xf/ex][xf/ m=all e=non]
	Um…！[name h=1]…[Hxns n=p ex=1][Hxns n=z ex=1] đang… vào♡[p]
	[eval exp="tf.hx_s.feel+=30" ]
[elsif exp="tf.hx_state.wet<=250" ]
	[xf/ex][xf/ m=ein e=non]
	Um…u…hừm…！[name h=1]…[name h=1 k=1]…♡[p]
	[eval exp="tf.hx_s.feel+=30" ]
[elsif exp="tf.hx_state.wet<=600" ]
	[xf/ex][xf/ m=non_o e=non]
	Hừ♡♡[name h=1 k=1][Hxns n=p ex=1] từ[Hxns n=z ex=1]… rất nhiều♡[p]
	[eval exp="tf.hx_s.feel+=40" ]
[elsif exp="tf.hx_state.wet<=1000" ]
	[xf/ex][xf/ m=oea e=non]
	À̃̃！♡[name h=1 k=1]̃♡♡♡♡[p]
	[eval exp="tf.hx_s.feel+=50" ]
[else]
	[xf/ex][xf/ m=en e=non]
	À̃̃!♡♡À̃̃!♡[Hxns n=p ex=1]…♡♡♡[p]
	[eval exp="tf.hx_s.feel+=60" ]
[endif][Hx/ squi=00][return]

*tx_y_ex_out
[if exp="tf.hx_state.wet<=150" ]
	[Hx/ ef2=ex0][xf/ m=ein]
	Um…！[lr]…Hừm, [Hxns n=p ex=1]Cảm giác… có tốt không? [name h=1]♡[p]
[elsif exp="tf.hx_state.wet<=250" ]
	[xf/ m=non_i]
	[name h=1]…♡[Hxns n=z ex=1]Nhiều như vậy♡[p]
[elsif exp="tf.hx_state.wet<=600" ]
	[xf/ m=non_i]
	[name h=1]…[Hxns n=z ex=1]Mùi hương…♡♡[lr]
	Tôi…[name h=1][Hxns n=p ex=1][Hxns n=z ex=1] sẽ nhuốm màu…♡♡[p]
[elsif exp="tf.hx_state.wet<=1000" ]
	[xf/ m=non_i]
	Hã̃♡♡[Hxns n=p ex=1][Hxns n=z ex=1]Hơn nữa…[Hxns n=p ex=1][Hxns n=z ex=1] hãy cho tôi…♡♡♡[p]
[else]
	[xf/ m=oea]
	Hã̃…♡Hã̃…♡♡[p]
[endif][return]


*tx_y_ex_after_s_in
[syl][if exp="tf.hx_state.wet<=250" ]
	[xf/ex][xf/ m=oea e=non]
	Hả♡Hìu…！[Hxns n=z ex=1]♡[Hxns n=v ex=1]…Ở bên trong…[Hxns n=z ex=1]♡♡[p]
[elsif exp="tf.hx_state.wet<=600" ]
	[xf/ex][xf/ m=non_i e=non]
	[name h=1]…[Hxns n=z ex=1]…Ra ngoài rồi♡[Hxns n=p ex=1][Hxns n=z ex=1]♡[lr]
	[xf/ m=all]Của tôi[Hxns n=v ex=1]…ở bên trong…♡♡♡[p]
[elsif exp="tf.hx_state.wet<=1000" ]
	[xf/ex][xf/ m=in e=non]
	Ưm̃̃！♡♡[name h=1]…[Hxns n=p ex=1][Hxns n=z ex=1]…♡Uuh…！！♡♡♡[p]
[else]
	[xf/ex][xf/ m=oea e=non]
	Õ…[Hxns n=v ex=1]♡♡Ôi…♡♡♡[p]
[endif]
[Hx/ squi=00][return]


*tx_y_ex_after_s_out
[syl][if exp="tf.hx_state.wet<=250" ]
	[xf/ex][xf/ m=all e=non]
	Hả♡Hìu…♡[p]
[elsif exp="tf.hx_state.wet<=600" ]
	[xf/ex][xf/ m=non_i e=non]
	Ha！♡♡[name h=1]…♡♡♡[p]
[elsif exp="tf.hx_state.wet<=1000" ]
	[xf/ex][xf/ m=in e=non]
	Ũ̃！♡♡Uuh…！！♡♡♡[p]
[else]
	[xf/ex][xf/ m=oea e=non]
	Õ[Hxns n=p ex=1]…♡♡Ôi…♡♡♡[p]
[endif]
[Hx/ squi=00][return]

;;Kết thúc
*tx_stop
[syl][eval exp="f.act.time='nonp'" ]

[if exp="tf.hx_state.wet<=80" ]
	[f/x ei=nh m=e y=def]Eh… kết thúc, phải không?[p]
	[f/x e=half ei=nh m=n]…Vâng, tôi hiểu rồi。[p]
[elsif exp="tf.hx_state.wet<=150" ]
	[f/x ei=nh m=e y=def]Eh… kết thúc, phải không?[lr]
	[f/x y=conf]em ơ, vẫn còn…[p]
	[f/x e=half ei=nh m=n]…Không, em hiểu rồi。[p]
[elsif exp="tf.hx_state.wet<=250" ]
	[f/x ei=nh m=e y=def]Hừm… Eh, kết thúc… phải không?[lr]
	[f/x e=half ei=nh m=n]Um… tôi đã hiểu…[p]
	[f/x y=conf][name h=1]Thật xấu hổ…[p]
[elsif exp="tf.hx_state.wet<=600" ]
	[f/x e=half ei=nh m=et y=conf]Hừm… Hả… kết thúc, phải không?[p]
	Thật không…。[p]
[elsif exp="tf.hx_state.wet<=1000" ]
	[f/x e=half ei=nh m=et y=conf]Hừm… Hả… kết thúc, phải không?[p]
	Còn… em vẫn ổn mà…[p]
[else]
	[xf/ m=oea]Hừ̃̃♡Hừ̃̃♡♡[p]
	[_] (Đã đến giới hạn rồi… Hôm nay chỉ đến đây thôi[p]
	[eval exp="f.act.time='sex'" ]
[endif]
[jump/ tg=*end ]


*tx_end_y
[_] (Đã đến giới hạn sức lực rồi, hôm nay chỉ đến đây thôi。[p]
[eval exp="f.act.time='nonp'" ][jump/ tg=*end ]

*tx_end_s
[if exp="tf.hx_state.style=='mngr'" ][Hx/man you=left syl=non][Hx/man you=right syl=non]
[else][Hx/man you=left syl=leg][Hx/man you=right syl=leg][endif]
[p_show p=off cond="tf.hx_mpt.ppp==1"]
[syl][if exp="tf.hx_state.wet>=1500" ]Hả… ũ♡ Có… ã♡♡
[elsif exp="tf.hx_state.wet>=1000" ]Hừm̃♡ Hừm̃♡♡
[elsif exp="tf.hx_state.wet>=500" ]Hừm…♡ Hìu…♡
[else]Hừm…♡ Hả…♡[endif]
[p]
[_] (Có vẻ như Sylvie đã đến giới hạn, hôm nay chỉ đến đây thôi。[p]
[eval exp="f.act.time='sex'" ]
[jump/ tg=*end ]

*morning
[Hx/man you=left syl=leg][Hx/man you=right syl=leg]
[p_show p=off cond="tf.hx_mpt.ppp==1"]
[syl]Hả… ũ♡ Có… ã♡♡[p]
[_] (Mặt trời đã bắt đầu lên rồi. Cả hai đều mệt mỏi…。[p]
[black]
Bị ngất đi và rơi vào giấc ngủ như bùn…。[p]
[eval exp="f.act.time='sexmax'" ]
[jump/ tg=*end ]

*end
[cm][cancelskip][black][stop_bgm][load_dress][clearfix][clearstack][free_tx]
[iscript]
if(tf.hx_s.ex_sum>=1){f.state.sexless=0, f.temp_flg.sexless_c=0;}
else{f.state.sexless+=2;}

f.h_count.ext+=tf.hx_s.ex_sum
f.h_count.cum+=tf.hx_y.ex_in, f.h_count.kake+=tf.hx_y.ex_out

f.h_count.ext_v+=tf.hx_s.ex_v, f.h_count.ext_c+=tf.hx_s.ex_c
f.h_count.ext_b+=tf.hx_s.ex_b, f.h_count.ext_m+=tf.hx_s.ex_m


if(tf.hx_state.wet>=100){f.state.lust+=1;}
if(tf.hx_state.wet>=300){f.state.lust+=1;}
if(tf.hx_state.wet>=600){f.state.lust+=1;}
if(tf.hx_state.wet>=900){f.state.lust+=1;}
if(tf.hx_state.wet>=1200){f.state.lust+=1;}
if(tf.hx_state.wet>=1500){f.state.lust+=1;}

tf.hx_y.ex_in+=tf.hx_y.ex_out
if(tf.hx_s.ex_sum==tf.hx_y.ex_in){f.x_count.sex+=tf.hx_s.ex_sum;}
else if(tf.hx_s.ex_sum>tf.hx_y.ex_in){f.x_count.sex+=tf.hx_y.ex_in;}
else if(tf.hx_s.ex_sum<tf.hx_y.ex_in){f.x_count.sex+=tf.hx_s.ex_sum;}

f.fol_info.scene='room'
[endscript]
[reload_file_path]
[set_win_frame]…。[p][day_end]
