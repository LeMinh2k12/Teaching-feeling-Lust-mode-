;;opening---------------------------------------------------------------------------------------------------------------------------
*opening
;[jump/ st=talk/intro tg=*step1 ]
;[eval exp="f.state.step=6" ][jump/ st=talk/room tg=*intro_step6 ]
[cm][bg/ g=bg/ st=door][bgm st=IF]
[_]（Mới sáng sớm và mặt trời vừa lên không lâu.[lr]
Từ phía cửa ra vào, âm thanh gõ cửa điềm tĩnh vang lên.[p]
(Hôm nay tôi không có kế hoạch mời ai đến và[r]
cũng không có người quen nào đến mà không đặt hẹn trước.[l]Ai nhỉ?[p]
[c_mod n=sub t=100 st=sys/sub/fel_a_smile ][c_show n=sub t=100 w=t ]

[Ferr]
Xin chào, thưa bác sĩ.[p]
[_]（Khi mở cửa, một người đàn ông trung niên đáng ngờ đang đứng trước nhà.[p]
[Ferr]
Bác sĩ còn nhớ tôi không?[lr]
Ngày xưa tôi đã được bác sĩ cứu mạng.[p]
[_]（Tôi đối chiếu gương mặt của người đàn ông với ký ức của mình.[lr]
…Nói ra thì, đây là khuôn mặt em đã từng thấy.[p]
[Ferr]
Đúng vậy, ngày xưa khi tôi ngã quỵ ở vùng ngoại ô này, anh đã cứu tôi.[p]
Dù có lẽ anh cũng nhận thấy đó là do một rắc rối không đáng có,[lr]
chắc đó là bản tính của một vị bác sĩ.[p]
Dù sao đi nữa, lúc đó tôi đã rời đi mà không thể cảm ơn anh, thật xin lỗi.[lr]
Nhân tiện ghé qua thị trấn gần đây, hôm nay tôi đến để gửi lời cảm ơn.[p]
[_]（Dù là một người đàn ông có phần đáng nghi, nhưng nói là đã đến để cảm ơn.[r]
Tạm thời pha trà tiếp đãi một chút vậy…[p]
[Ferr]
Không cần đâu, tôi không có ý định làm phiền lâu đâu.[p]
Tạm thời cái này…[lr]
Khi đó tôi không có tiền, không thể trả phí điều trị.[p]
[_]（Người đàn ông lấy một phong bì từ trong túi ra và đưa cho em.[lr]
Khi mở ra, bên trong có một số tiền nhiều hơn mức để gọi là phí điều trị.[p]
[Ferr]
Đây là một chút xin lỗi vì đã chậm trễ trong việc thanh toán.[lr]
Xin bác sĩ đừng ngại mà nhận lấy.[p]
Ngoài ra, tôi còn mang theo một thứ nữa…[r]
Những gì tôi sắp nói mong bác sĩ giữ kín được không?[p]
…Quả nhiên, bác sĩ thật hiểu chuyện.[lr]
…Này, lại đây.[p]
[anim/ n=sub x=235][c_mod n=syl st=body/single/s ][c_show n=syl t=100 x=300 w=t ]
[_]（Khi người đàn ông gọi phía sau cánh cửa, một cô bé xuất hiện từ góc khuất cửa[p]

[Ferr]
Gần đây, có một nhà tài phiệt qua đời do tai nạn.[lr]
Vì không có gia đình thân thiết nào,[r]
nên chính quyền và những người tự xưng là bà con hay bạn bè đã nhanh chóng lấy đi tài sản.[p]
Tôi cũng có chút quan hệ nên được hưởng một phần, nhưng[lr]
đồng thời cũng bị ép nhận vài thứ rắc rối.[lr]
Vâng, đây là một trong số đó.[p]
Hiện tại tôi chỉ là một thương gia bình thường,[lr]
tự quảng cáo là "bán mọi thứ," nên được giao bán nốt thứ này… nhưng mà…[p]
Buôn bán người thì, nếu là sản phẩm có thể làm lao động chân tay còn dễ,[r]
nhưng một đứa nhóc như thế này thì khó mà tìm được người mua đáng tin ngay lập tức.[lr]
Làm vội vàng quá, tôi cũng có thể gặp rắc rối.[p]
Vì thứ này không tốn kém gì nên tôi nghĩ cũng không cần phải hành động thiếu suy xét,[r]
thậm chí đã nghĩ đến việc xử lý hoặc vứt bỏ nó…[lr]
Nhưng ngay cả tôi cũng có lòng nhân ái và sự thương cảm.[p]
Tôi không muốn gặp rắc rối hay thiệt hại, nhưng khi suy nghĩ về việc tìm một nơi nhận nuôi tốt,[lr]
tôi đã nhớ ra lần anh cứu tôi khi đang ở thị trấn này vì công việc kinh doanh hiện tại.[p]
Nhìn anh, có vẻ anh vẫn sống một mình như trước,[lr]
tôi tự nghĩ, có lẽ cuộc sống của anh đôi khi cũng có chút cô đơn… dù là quan tâm hơi thừa…[p]
Dù câu chuyện có hơi đột ngột, anh có muốn nhận nuôi đứa bé này không?[p]

[_]（Nên làm gì đây?[l]
[choice_xy][btn/ l=y tg=*ok gr=ch/first2 ][btn/ tg=*no gr=ch/first1 ][s]

*no
[cm][c_mod n=sub st=sys/sub/fel_a_def ]
[Ferr]Vậy sao.[lr]
Thôi thì, đây là một câu chuyện đột ngột, không miễn cưỡng được.[p]
Cảm ơn anh đã dành thời gian cho tôi.[lr]
Vậy, chúng tôi xin phép rời đi.[p]
[black]
[_]（Người đàn ông và cô bé rời đi[p]
[eval exp="f.game_over='first'" ][jump/ tg=*game_over ]

*ok
[cm][Ferr]
Vậy sao, tôi và cô bé này cũng được giải thoát.[p]
Cô bé này là một nô lệ không có ai thân thích.[lr]
Anh có thể cho làm việc nhà,[r]
hoặc nếu anh có sở thích đó, biến cô bé thành đồ chơi cũng không ai trách cứ…[p]
Hãy nghe câu chuyện chi tiết từ cô bé này.[lr]
Vậy, tôi xin phép.[p]
Xin cảm ơn anh một lần nữa vì đã cứu tôi vào ngày hôm đó.[p]
[c_hide n=sub t=100 ][anim/ n=syl x=648 ][wait time=200]
[_]（Người đàn ông rời đi[p]
[c_mod n=syl t=100 st=body/single/s-t ][c_mod n=sub ]

Xin chào anh, em tên là Sylvie.[lr]
[syl]
Cảm ơn anh đã nhận nuôi em.[p]
Em không thể làm việc nặng, nhưng nếu anh yêu cầu, em nghĩ mình có thể làm những việc vặt đơn giản.[p]
[c_mod n=syl t=100 st=body/single/s-c ]
Tuy nhiên, chủ nhân trước của em nói rằng cách sử dụng có giá trị nhất là nghe tiếng thét của em.[p]
[c_mod n=syl t=100 st=body/single/s-t ]
…Xin hãy nhẹ nhàng với em.[p]
[stop_bgm][black]
[jump/ st=talk/intro tg=*step1 ]

;;夕食初回-----------------------------------------------------------
*feed
[eval exp="f.fol_info.eat_situ='intro'" ]
[black][_]…。[p_]
（Trời cũng đã tối rồi.[r]
Đến giờ ăn tối rồi…。[p_]
（Tôi bảo Sylvie ngồi vào bàn.[p_]
[set_dinner][bgm st=IF][f/ ei=y m=n][show_dinner][syl]
[f/ ei=y]Bữa ăn… mà em không cần phải hét lên vẫn được ăn sao?[p_]
[f/ e=cl]Chủ nhân thật nhân từ.[lr_]
[f/ ei=y]Em cảm ơn chủ nhân.[p_]

[_]（Vậy nên chuẩn bị bữa ăn cho Sylvie thế nào đây？[p_]
[choice_xy][btn/ l=y tg=*human gr=ch/food2 ][btn/ tg=*pet gr=ch/food1 ][s]

*pet
[cm][set_black][f/ es=s ei=y m=n][c_mod n=win st=00 ]
[chara_part name="dinner" food="TF/sys/food/intro/food_a.png" allow_storage=true ]
[_]（Không muốn tiêu xài hoang phí.[lr_]
Chỉ cho bánh mì và nước là đủ rồi.[p_][hide_black]
[syl][f/ e=cl]Em cảm ơn chủ nhân.[p_][black]
[_]（Sylvie lặng lẽ bắt đầu ăn phần ăn được đưa cho…。[p_]
[eval exp="f.intro.flag='pet'" ][jump/ tg=*her_room ]

*human
[cm][eval exp="f.intro.trust+=3" ][eval exp="f.intro.ex_trust+=1" ][eval exp="f.intro.flag='human'" ]
[set_black][f/ es=s ei=y m=n][c_mod n=win st=00 ]
[chara_part name="dinner" food="TF/sys/food/intro/food_b.png" allow_storage=true ]
[_]（Từ hôm nay sẽ nấu phần ăn cho hai người.[lr_]
Dù một người hay hai người cũng không khác nhau là mấy.[p_][hide_black]

[syl][f/ ei=y]Hôm nay có khách nào đến sao?[lr_]
[m/re]Em có nên trốn ở đâu đó không nhỉ…[p_]
[_]（Nhìn bữa ăn đã được dọn ra bàn, cô ấy có vẻ không nghĩ đây là phần của mình.[p_]
[syl][f/ y=c es=s ei=y]…Đây là bữa ăn của em, phải không?[p_]
[m/re]Chủ nhân trước chỉ cho em bánh mì và nước thôi…[p_]
[m/re]Em… có thể ăn… cái này sao?[p_]
…[lr_]
[m/re]…Vậy thì. Em, em xin phép dùng bữa.[p_]
;[y/def]
[set_black]
;[eating][chara_part name="dinner" food="TF/sys/food/d_carbonara_.png" allow_storage=true ]
[_]（Sylvie rụt rè cầm lấy cái nĩa, bắt đầu ăn một cách lúng túng.[lr]
Cô ấy không có vẻ gì là đang thưởng thức bữa ăn với khuôn mặt căng thẳng.[p]
;[set_black]
;[chara_part name="dinner" arm="TF/body/din_a1.png" arm_b="TF/body/din_a2.png"  allow_storage=true ]
[chara_part name="dinner" food="00.png" allow_storage=true wait=true ]
…。[f/ e=cl][p_][hide_black]
[syl][m/re]…Em ăn xong rồi ạ.[p_]
[f/ y=c ei=y m=n]
[_]（Sau khi dùng bữa xong, Sylvie có vẻ hơi bối rối và lảng tránh ánh mắt.[p_]
[syl][f/ y=c ei=y]À, chủ nhân.[lr_]
[m/re]…Đây là lần đầu tiên em được ăn một bữa ngon như thế này.[p_]
[m/re]Cũng là lần đầu tiên em được ăn no đến thế.[lr_]
[f/ y=c e=cl]…Cảm ơn… anh.[p_]
[_]（Dù không có vẻ gì là nói dối, ánh mắt cô ấy vẫn lộ rõ sự lo âu và nghi ngờ.[lr_]
Có vẻ như cô ấy vẫn đang bối rối vì sự khác biệt trong cách đối xử này.[p_]

;;寝床案内-----------------------------------------------------------
*her_room
[black]（Trời đã tối rồi. Đã đến lúc chuẩn bị đi ngủ…。[p_][set_stand][f/ ei=y m=n][bg/ g=bg/ st=room][show_stand]

[syl][f/ ei=y]Chủ nhân.[r]
Em nên ngủ ở đâu đây?[p_]
[_]（Giường ngủ của cô ấy…。[lr_]
May mắn là vẫn còn phòng trống.[p_]
	[set_stand][f/ ei=y][bg/ g=bg/ st=bed][show_stand]
[syl][f/ ei=y]Em có thể sử dụng phòng này sao?[lr_]
[f/ y=c ei=y]Và chiếc giường này nữa? Em ngủ dưới sàn cũng được mà…。[p_]
[_]（Phòng khám ở chỗ khác, nhưng đây là phòng và giường dự phòng phòng khi có bệnh nhân khẩn cấp đến đây.[p_]
[syl][f/ e=cl m=n]…。[p_]
[f/ ei=y]…Vậy thì, em xin phép sử dụng, cảm ơn anh.[p_]

[if exp="f.intro.flag=='pet' || f.intro.rape>=1" ]
	[f/ ei=y]Chúc ngủ ngon, chủ nhân.[p_]
	[stop_bgm][black]…。[p_][jump/ st=talk/intro tg=*show_bace ]
[elsif exp="f.intro.flag=='human'" ]
	[f/ y=c ei=y]…À, chủ nhân.[p_]
	[m/re]Em… từ giờ sẽ ra sao?[lr_]
	[m/re]Có phải em sẽ phải chịu đựng những điều rất đau đớn hoặc đáng sợ không?[p_][endif]

[_]（Cô ấy có vẻ nghĩ rằng sẽ có điều gì đó không tốt trong cách đối xử ở đây.[p_]
[choice_xy][btn/ l=y tg=*ll_not gr=ch/noidont ][btn/ tg=*silent gr=ch/silent_r ][s]

*ll_not
[cm][eval exp="f.intro.ex_trust+=1" ][eval exp="f.intro.trust+=1" ]
[syl][m/re]Thật sao? Thật sự là như vậy sao?[p_]
[m/re]Em có thể khiến anh vui bằng cách làm cho em đau đớn.[lr_]
[m/re]Chủ nhân trước đây rất vui khi nghe tiếng hét của em…。[p_]
[m/re]Nếu có thể, em sẽ giúp đỡ những việc khác nữa.[lr_]
[f/ y=c e=cl]Em ăn ít cũng được mà.[p_]
[m/re]Vậy nên xin chủ nhân hãy nhẹ nhàng với em.[p_]
[_]（Câu trả lời của tôi dường như vẫn chưa được cô ấy tin tưởng lắm.[p_]
[syl][f/ y=c ei=y]A… xin… xin lỗi anh.[lr_]
[f/ y=c e=cl]Vậy, chúc ngủ ngon, chủ nhân.[p_]
[black]…。[p_][stop_bgm][return_bace]

*silent
[cm][_] (Phớt lờ câu hỏi, tôi đã ra khỏi phòng.[p_]
[syl][m/re] À…。[p_][black]…。[p_][stop_bgm][return_bace]

;;家事申し出/step2へ---------------------------------------------------------
*to_next
[stop_bgm][black]…。[p_][set_stand][f/ ei=y m=n][bg/ g=bg/ st=room][bgm st=IF][show_stand]

[syl][m/re]À, chủ nhân.[lr_]
[m/re]Có gì em cũng có thể giúp không?[p_]
[_]（Khi đang chuẩn bị đi ngủ, Sylvie e thẹn lên tiếng.[p_]
[syl][f/ y=c ei=y]Thấy chủ nhân làm việc nhà mà em chỉ đứng nhìn…。[p_]
[_]（Có lẽ em đang lo lắng rằng nếu không có vai trò thì sẽ bị bỏ rơi.[p_]
[choice_xy][btn/ l=y tg=*job gr=ch/job ][btn/ tg=*ignore gr=ch/ignore ][s]

*job
[cm][eval exp="f.intro.ex_trust+=1" ][eval exp="f.intro.trust+=1" ]
[syl][f/ e=cl]Vâng, em hiểu rồi.[lr_]
[f/ ei=y]Dọn dẹp và rửa bát đúng không ạ?[p_]
[m/re]Em sẽ cố gắng hết sức.[p_]
[stop_bgm][jump/ st=talk/intro tg=*step2 ]

*ignore
[cm][syl]
[f/ y=c ei=y]À… xin lỗi.[lr_]
[f/ y=c e=cl]Không có gì cả.[p_]
[stop_bgm][jump/ st=talk/intro tg=*step2 ]

;; Giữa 2 và 3 - Kết thúc cái chết -----------------------------------------------------------
*dead_end
[cm][bgm st=IF][bg/ g=bg/ st=room][_]（Sáng hôm sau, Sylvie vẫn chưa ra khỏi phòng đã được giao cho.[lr_]
[black]
Khi vào phòng kiểm tra, Sylvie đang quằn quại với vẻ mặt đau đớn.[p_]
(Khi đặt tay lên trán thì thấy có vẻ cô ấy bị sốt nặng.[lr_]
Cô ấy vẫn bình thản nên không dám chạm vào, nhưng nghĩ lại thì tối qua cô ấy cũng đã có vẻ rất mệt mỏi.[p_]
(Có vẻ như cô ấy không thể ăn được gì.[lr_]
Cô ấy còn nôn ra cả thuốc được cho.[p_]
(...Vài ngày sau, cô ấy đã qua đời.[lr_]
Có lẽ cô ấy đã yếu từ trước khi đến đây.[p_]
…。[p_][stop_bgm]
[eval exp="f.game_over='second'" ][jump/ tg=*game_over ]
;[jump/ st=sys/system tg=*game_over ]

;; Bước ra ngoài lần đầu tiên / đến bước 3 ---------------------------------------------------------
*to_step3
[if exp="f.intro.rape>=1 || f.intro.flag=='pet'" ][jump/ tg=*dead_end ][endif]
[set_stand][stop_bgm][bg/ g=bg/ st=room][f/ m=n][show_stand][eval exp="f.act.time=0" ]
…。[p_][bgm st=IF]
[eval exp="f.state.step=3,f.act.time=2,f.intro.nade_t=1" ]
[eval exp="f.intro.intro_t=1,f.daily.out=1,f.count.day+=1" ]

[_]（Sáng, khi bước ra khỏi phòng, Sylvie đang ngắm nhìn ra ngoài cửa sổ.[p_]
[syl][f/]Chào buổi sáng, chủ nhân.[lr_]
[m/re]Hôm nay, có phải là nghỉ việc không ạ?[p_]
[m/re]Thay vào đó, có phải buổi sáng sẽ đi mua sắm… không ạ?[lr_]
[m/re]Vâng, xin chào và đi nhé.[p_]

[_]（…Nghĩ lại thì từ khi đến đây, tôi chưa từng cho Sylvie ra ngoài một lần nào.[p_]
[choice_xy][btn/ l=y tg=*together gr=ch/together ][btn/ tg=*alone gr=ch/alone ][s]

*alone
[cm][syl][m/re]Vậy, chú ý an toàn nhé.[lr_]
[m/re]Em sẽ dọn dẹp phòng trước.[p_]
[eval exp="f.intro.flag='alone'" ][eval exp="f.intro.ex_trust=f.intro.ex_trust-3" ]

[black][_]（Đi mua sắm một mình, mua những thứ cần thiết và trở về…。[p_]
[stop_bgm][_][bgm st=SG][return_bace]

*together
[cm][eval exp="f.intro.ex_trust+=1" ]

[syl]…。[lr_]
[f/]Em cũng đi cùng sao?[p_]
[f/ e=cl m=n]…。[p_]
[f/]Vâng, em hiểu rồi.[lr_]
[m/re]Dù không thể mang vác những món đồ quá nặng, nhưng em sẽ đi cùng…。[p_]

[black][stop_bgm]…。[p_][set_stand][bg/ st=town][f/ m=n][show_stand][bgm st=OB]

[_]…。[p_]
(Sylvie lặng lẽ đi theo sau.[p_]
(Xem bề ngoài có vẻ bình tĩnh, nhưng nếu nhìn kỹ thì ánh mắt của cô ấy đang lướt qua trái phải một cách vội vàng.[lr_]
Có lẽ cô ấy chưa bao giờ ra ngoài phố.[p_]
[choice_xy][btn/ l=y tg=*cafe_first gr=ch/road_l ][btn/ tg=*d_shop_first gr=ch/road_s ][s]


;;初喫茶---------------------------------------------------------
*cafe_first
[cm][eval exp="f.daily.out=1, f.act.time+=1, f.count.cafe+=1" ]
	(Đi bộ trên con đường thường ngày và hướng đến cửa hàng mà mình muốn đến.[p_]
[black][stop_bgm]…。[p_][set_stand][bg/ st=town][f/ m=n][show_stand][bgm st=OB]
	[syl]…。[p_]
	[_]（Sau một lúc đi bộ, chân của Sylvie bỗng dừng lại.[p_]
	[syl][f/ e=cl]À, xin lỗi. Không có gì đâu.[p_]
	[_]（Đột nhiên, một mùi hương ngọt ngào xộc vào mũi.[lr_]
	Có vẻ như cô ấy bị thu hút bởi mùi hương từ quán cà phê gần đó.[p_]
	(Có lẽ chúng ta nên ăn trưa sớm một chút.[p_]
	[syl][f/]…Trưa nay, ở đây sao?[p_]
[black][bg/ st=cafe][bgm st=JH]…。[p_]
[c_mod n=sub t=500 st=sys/sub/nephy ][c_show n=sub t=100 w=t ]
[eval exp="f.intro.cafe=1" ]

[Neph]
Xin chào, quý khách! [p_]
[_]（Khi vào trong quán, một nhân viên với cách nói lạ lùng đã chạy tới với những động tác hài hước.[p_]

[Neph]
Hai người đúng không ạ? [p_]
Mời đi theo tôi! [p_]
[_]（Ngồi xuống cùng Sylvie tại bàn được hướng dẫn.[p_]

[black][eval exp="f.fol_info.eat_situ='sweets'" ]…。[p_][set_dinner][f/ m=n][show_dinner]
…。[p_]
	(Xem thực đơn và gọi một cái sandwich cho mình.[p_]
	Sylvie ngó nghiêng xung quanh một cách hiếu kỳ, và dừng mắt vào cái bánh pancake mà khách ở bàn đối diện đã gọi.[p_]
	Đặt món cho Sylvie thì…[p_]
	[choice_xy][btn/ l=y tg=*pancake gr=ch/pancake ][btn/ tg=*sand gr=ch/sand ][s]

*sand
[cm][_]（Đặt một cái sandwich cho Sylvie cũng được mà.[lr_]
	Gọi 2 cái sandwich.[p_]
[set_black][c_mod n=win st=00 ]
[chara_part name="dinner" food="TF/sys/food/intro/not_poison.png" allow_storage=true ]
…。[p][hide_black]（Một lúc sau, những món đã gọi được mang lên bàn.[p_]

[syl][f/ es=s]Đây là phần của tôi sao?[lr_]
[f/ e=cl]Cảm ơn. Em sẽ ăn đây.[p_]
[_]（Cả hai nhanh chóng ăn hết sandwich và rời quán.[lr_]
	Hãy nhanh chóng mua sắm và trở về.[p_]
[black][stop_bgm]…。[p_]
[_][bgm st=SG][return_bace]

*pancake
[cm][eval exp="f.intro.ex_trust+=1, f.state.love+=5, f.temp.food_sel='pancake'" ]
[eval exp="f.count_cafe.pancake=1" ]
[_]Có vẻ như Sylvie rất quan tâm đến cái pancake.[lr]
Mình sẽ gọi món giống như cô ấy.[p_]
[set_black][c_mod n=win st=00 ][mod_food st=pancake ]
…。[p][hide_black]（Sau một thời gian, món đã gọi được mang đến bàn.[p_]
[syl][f/ es=s]À, cái này…? Dành cho tôi à?[lr_]
[f/ y=c]…Em có thể ăn cái này… phải không?[p_]
[syl][f/ es=s]Vậy thì, em xin ăn…。[p_]
[set_food2][f/ m=mgmg e=cl]…。[p]
[f/ es=s]…Ừm, mềm thật.[lr_]
[f/ es=s m=s]…Ngọt quá.[p_]
[_]（Thật hiếm khi Sylvie có động tác nhanh nhẹn như vậy, [r]
Cô ấy bắt đầu đưa pancake vào miệng một cách nhanh chóng.[p_]
(Có vẻ như bữa trưa ngọt ngào rất hợp khẩu vị cô ấy.[p_]
[ate][f/ e=cl m=n]…。[p_][hide_black]
[syl][m/re]Ừm, cảm ơn vì bữa ăn.[p_]
[f/]Ngon quá.[lr_][f/ m=s]…Rất ngon.[p_]
[m/re]…Cảm ơn bạn.[p_]
[_]（Sylvie lần đầu tiên thể hiện một biểu cảm nhẹ nhàng trên gương mặt.[p_]
[syl][f/ e=cl m=n]…![p]
[_]（Có lẽ cô ấy cũng nhận ra điều đó, và khi ánh mắt chạm nhau, cô ấy vội vã điều chỉnh lại biểu cảm.[p_]
(Dù sao đi nữa, mình cũng đã ăn xong bữa trưa.[lr_]
Hãy nhẹ nhàng mua sắm và trở về thôi.[p_]
[stop_bgm][black]…。[p_]
[bgm st=SG][return_bace]

;; Cửa hàng quần áo đầu tiên ---------------------------------------------------------
*d_shop_first
[cm][black][eval exp="f.intro.d_shop=1, f.count.d_shop=0" ][_]
(Mình đi bộ trên con đường không quen thuộc vào trung tâm thành phố.[p_]
(…Bỗng thấy một cửa hàng với không khí kỳ lạ.[lr_]
Có vẻ như đây là một cửa hàng quần áo, nhưng không thể nhìn thấy bên trong từ bên ngoài, thật khó để đánh giá cửa hàng này.[p]
Thử mở cửa ra xem.[p_]
[bgm st=BR][bg/ st=d_shop]
…。[p_]
(Có vẻ như bên trong là cửa hàng chuyên bán đồ nữ.[lr_]
Nhiều mẫu thiết kế kỳ lạ và phong cách độc đáo cũng xuất hiện.[p_]
[c_mod n=syl t=100 st=body/single/s- ][c_mod n=sub t=100 st=sys/sub/Aurelia_a ]
[c_show n=syl t=100 x=300 ][c_show n=sub t=100 x=235 w=t ]

[Aur]
À, xin chào quý khách.[p_]
[_]（Khi đang xem quanh cửa hàng, một người phụ nữ với không khí kỳ lạ tiến lại gần.[p_]
[Aur]
Ôi, hôm nay cô gái này đến để tìm đồ cho mình à?[lr_]
Đúng vậy chứ? Hãy cho tôi biết là đúng.[r]Không, chắc chắn là đúng rồi.[p_]
Bởi vì, tôi xin lỗi khi phải nói điều này, [r]Trang phục của cô ấy không thể không chú ý đến từ góc độ người bán đồ như tôi.[p_]
Chờ một chút nhé? [r]Tôi sẽ tìm cho cô ấy bộ đồ hoàn hảo.[p_]
Nào, nào, hãy lại đây nào.[p_]
[c_mod n=syl t=100 st=body/single/s-t- ]
[syl]Hả…? À.[p_]
[_]（Chưa kịp ngăn cản, người phụ nữ kỳ lạ đã kéo Sylvie vào sâu trong cửa hàng.[p_]

[set_black]…。[p_]
[c_mod n=syl t=100 st=body/single/s-cl ][hide_black]

[Aur]
Xin lỗi vì đã để quý khách chờ lâu.[p_]
Quý khách thấy thế nào? Không thể nhận ra nổi phải không?[p_]
[_]（Sylvie đang khoác lên mình bộ trang phục thanh lịch hơn một chút.[lr_]
Có vẻ như cô ấy không quen mặc nên trông có phần không thoải mái.[p_]
[Aur]
Thật không thể chấp nhận được khi một cô gái ở độ tuổi này lại chỉ mặc một mảnh vải tồi tàn như vậy.[lr_]
Chắc chắn rằng bộ này sẽ đẹp hơn rất nhiều, đúng không?[p_]
Tôi thật sự khuyên quý khách nên mua bộ trang phục này.[p_]
[_]（Mình nên làm gì bây giờ?[l]
[choice_xy][btn/ l=y tg=*buy gr=ch/buy ][btn/ tg=*not_buy gr=ch/not_d_buy ][s]

*not_buy
[cm][Aur]Ôi, thật là đáng tiếc…。[lr_]
Nhưng nếu quý khách thay đổi ý định thì hãy quay lại nhé.[p_]
Chúng tôi luôn sẵn sàng chào đón quý khách.[p_][eval exp="f.daily.out=1" ]
[_][stop_bgm][black]…。[p_][bgm st=SG][return_bace]


*buy
[cm]
[iscript]
f.d_dress= {n:'boro', type:'up', sub_p:0, c1:2, c2:2, c3:7, c1b:20, c2b:0, c3b:0}	
f.d_dress_a= {n:'first', type:'non', sub_p:0, c1:7, c2:2, c3:7, c1b:0, c2b:20, c3b:0}	
f.d_dress_b= {n:'first', c1:2, c2:7, c3:7, c1b:20, c2b:0, c3b:0 }
f.d_eri= {n:'first__a', c1:7, c2:2, c3:2, c1b:0, c2b:20, c3b:10}
f.d_under_b= {n:'simple', c1:7, c2:7, c1b:0, c2b:0}	
f.d_under_p= {n:'simple', c1:7, c2:7, c1b:0, c2b:0}	
f.d_socks= {n:'simple_s', c1:7, c2:7, c1b:0, c2b:0}	
f.d_pin= {n:'thin', type:'single', sub_c:2, c1:2, c2:2, c1b:10, c2b:10}
f.d_ribbon= {n:'thin', type:'poney', c1:2, c2:7, c1b:10, c2b:0}	

f.intro.ex_trust+=1, f.state.love+=3
f.intro.wear=1, f.daily.out=1
[endscript][load_d_info_all]

[Aur]Quý khách ơi, đó là một quyết định rất khôn ngoan.[lr_]
Cách ăn mặc có thể ảnh hưởng đến phẩm giá của mỗi người.[p_]
Với bộ đồ này, cô gái này cũng sẽ trở thành một quý cô xinh đẹp xứng đáng với quý khách.[p_]
[_]（Mình đã nửa ép buộc mua toàn bộ trang phục mới cho Sylvie.[p_]
[black][bgm st=OB]…。[p_]
[set_stand][bg/ st=town][f/][show_stand]

[syl][f/ y=c]…Chủ nhân ơi.[p_]
[m/re]Món đồ này thật là lãng phí cho em…。[lr_]
[m/re]Có lẽ nên đi đổi lại ngay bây giờ thì tốt hơn…。[p_]
[choice_xy][btn/ l=y tg=*cute gr=ch/cute ][btn/ tg=*bought gr=ch/bought ][s]

*bought
[cm][m/re]Chủ nhân nghĩ như vậy là ổn à…？[p_]
[f/ y=c e=cl]…Vậy thì em sẽ cảm ơn và mặc thử nhé.[p_]
[_][stop_bgm][black]…。[p_][bgm st=SG][return_bace]

*cute
[cm][eval exp="f.intro.ex_trust+=1, f.state.love+=5" ]
[f/ c=p]À, thì…。[lr_]
[m/re]…Cảm ơn rất nhiều.[p_]
[f/ y=c]Nhưng mà, em… là nô lệ mà….[lr_]
[f/ y=c e=cl]…Không, không có gì đâu.[p_]
[_][stop_bgm][black]…。[p_][bgm st=SG][return_bace]


*d_shop_second
[cm][black][bgm st=BR][bg/ st=d_shop]
[c_mod n=sub t=100 st=sys/sub/Aurelia_a ][c_show n=sub t=100 w=t ]

[Aur]
Ôi ôi, xin chào quý khách.[r] Có phải quý khách đã thay đổi ý định rồi không?[lr]
Bộ trang phục hôm trước vẫn còn đó nhé.[p_]
[_]（Mình nên làm gì bây giờ?[l]
[choice_xy][btn/ l=y tg=*buy gr=ch/buy ][btn/ tg=*not_buy gr=ch/not_buy ][s]

;;Bị cảm/ bước 4--------------------------------------------------------- 
*to_step4
[bgm st=IF][black]…。[p_][set_stand][f/ y=c e=cl c=p m=n][bg/ g=bg/ st=room][show_stand]
[syl][m/re]Chào buổi sáng… *kh cough*.[p_]
[_]（Buổi sáng, Sylvie ra khỏi phòng với vẻ mặt rất mệt mỏi.[lr_]
Có vẻ như cô ấy đang không khỏe.[p_]
[syl][f/ y=c e=half c=p]Xin lỗi…。[lr_]
[m/re]Có lẽ em đã bị cảm rồi.[p_]
[_]（Mình đặt tay lên trán cô ấy…。[lr_]
Chỉ cần chạm vào cũng cảm nhận được độ nóng cao.[p_]

[if exp="f.intro.ex_trust>=5 && f.state.love>45 && f.intro.trust>40 && f.count_cafe.pancake>=1 && f.intro.wear==1" ][else]
[jump/ tg=*leave ][endif]
[choice_xy][btn/ l=y tg=*care gr=ch/care ][btn/ tg=*leave gr=ch/leave ][s]

*leave
[cm][_]（Mình sẽ nói với cô ấy rằng cứ nghỉ ngơi đi.[p_]
[syl][f/ y=c e=cl c=p]Vâng, xin lỗi. Hôm nay em sẽ nghỉ ngơi…。[p_]
[black]
[_]（Sức khỏe của Sylvie không tốt hơn sau vài ngày.[lr_]
Có lẽ là do gánh nặng mà cô ấy đã phải chịu đựng từ trước khi đến đây.[p_]
（Cô ấy đã không thể ăn uống hoặc uống thuốc được nữa, [r]
Cơ thể yếu ớt đã trở nên tồi tệ hơn chỉ vì một chút cảm lạnh.[p_]
（Một thời gian sau, Sylvie đã từ từ ra đi…。[p_]
[eval exp="f.game_over='third'" ][jump/ tg=*game_over ]
;[jump/ st=sys/system tg=*game_over ]

*care
[cm][black]…。[p_][set_stand][f/ y=c e=cl c=p m=n][bg/ g=bg/ st=bed][show_stand]
[_]（Mình đặt Sylvie nằm trên giường, chuẩn bị bữa ăn dễ tiêu và thuốc.[p_]
[syl][f/ y=c e=half c=p]…Chủ nhân ơi? Không cần phải làm như vậy đâu.[p_]
[_]（Dù chỉ là cảm cúm, nhưng sốt cao, vẫn nên cẩn thận hơn.[p_]
[stop_bgm]
[black]…。[p_]
[bgm st=IF]
[_]（Quả thật sức khỏe của Sylvie không tốt hơn sau một thời gian.[p_]
[bg/ g=ev st=a ]
[syl][f/ y=c e=cl c=p]Kh cough… C cough…。[p]
[_]（Có lẽ cơ thể cô ấy đã yếu từ trước khi đến đây.[lr]
Dù chỉ là vi khuẩn cảm lạnh, nhưng đã đủ để làm suy yếu cơ thể miễn dịch.[p]
[bg/ g=ev st=b ]
[syl][m/re]Hồi trước khi em bị cảm, không bao giờ kéo dài như vậy…。[p]
[_]（Có lẽ Sylvie không có sức lực để giữ bộ mặt lạnh lùng thường ngày.[lr]
Giọng nói cô ấy yếu ớt, không thể che giấu nỗi đau và lo lắng.[p]
[black]…。[p_]
[bg/ g=ev st=a ]
[syl]…Hửm……[p]
[_]（Mình đã cố gắng hết sức để giúp, nhưng Sylvie vẫn đang chiến đấu với cơn sốt.[p]
[syl]…Xin lỗi… xin lỗi[p]
[_]（Khi ngủ, Sylvie thường xuyên gặp ác mộng.[lr]
[c_mod n=hand_R st=sys/hand/sick ]
…Có lẽ cô ấy đang mơ thấy điều gì tồi tệ.[p]
[c_show n=hand_R t=300 w=t ]
(Mình nhẹ nhàng tránh những sợi tóc dính mồ hôi trên trán cô ấy, và vuốt ve đầu cô ấy một cách nhẹ nhàng trong một lúc.[p]
[syl]…Hửm…[p]
[_]…。[p_]
[bg/ g=ev st=c ]
(Sau một thời gian, hình như biểu cảm của cô ấy đã dịu lại một chút.[p]
[stop_bgm][black]…。[p_][set_stand][bg/ g=bg/ st=bed][f/][show_stand][bgm st=SG]

[syl][f/ e=cl]…Chào buổi sáng.[lr_]
[f/]Em cảm thấy đỡ nhiều rồi.[p_]
[_]（Mình đặt tay lên trán Sylvie.[p_]
…。[p_]
(Có vẻ như sốt đã giảm rồi.[p_]
[syl][f/ y=c e=cl]Xin lỗi vì đã làm phiền.[lr_]
[f/]Em có thể lại làm việc nhà và giúp đỡ rồi, em đã ổn rồi.[p_]
[f/ m=s]…Cảm ơn rất nhiều.[p_]
[eval exp="f.count.day+=5, f.state.love=f.state.love+f.intro.trust" ]
[stop_bgm][black][jump/ st=talk/intro tg=*step4 ]

;;Game Over---------------------------------------------------------------------------------------
*game_over
[stopbgm][hide_message_w][clearstack][clearfix][black]
[tx_img tx1=Game_Over c=white s=90 x=575 y=150]
[btn/ tg=*game_over_hint gr=ch/gaov_hint x=125 y=320 ]
[btn/fix n=role_sys role=load gr=frame/role/gaov_load x=125 y=410 ]
[btn/fix n=role_sys role=title gr=frame/role/gaov_title x=125 y=500 ][s]

*game_over_hint
[cm][clearstack][clearfix][free_tx]
[xy x=375 y=200 s=35 ]
[if exp="f.game_over=='first'" ][tx_img tx1='Không thể bắt đầu nếu không tiếp nhận.' ]
[elsif exp="f.game_over=='second' && f.intro.rape>=1" ][tx_img tx1='Cưỡng hiếp là việc xấu.' ]
[elsif exp="f.game_over=='second' && f.intro.flag=='pet'" ][tx_img tx1='Ăn uống là điều quan trọng.' ][endif]
;third
[if exp="f.game_over=='third'" ]
[xy x=271 y=140 y_add=70 s=35 ]
	[if exp="f.count_cafe.pancake>=1" ][else][tx_img tx1='Bánh sandwich không phải là độc nhưng'][eval exp="f.y.bace+=50" ]
								[tx_img l=y tx1='Đồ ngọt là thuốc cho con gái.' ][endif]
	[if exp="f.intro.wear==1" ][else][tx_img l=y tx1='Hãy mua cho cô ấy bộ đồ đẹp và để cô ấy mặc.' ][endif]
	[if exp="f.intro.ex_trust>=5" ][else][tx_img l=y tx1='Hãy đưa ra quyết định nghĩ cho Sylvie.' ][endif]
	[if exp="f.state.love>45" ][else][tx_img l=y tx1='Độ thân thiện không đủ.' ][endif]
	[if exp="f.intro.trust>40" ][else][tx_img l=y tx1='Độ tin tưởng không đủ.' ][endif]
[endif]
[btn/fix n=role_sys role=load gr=frame/role/gaov_load x=125 y=570 ]
[btn/fix n=role_sys role=title gr=frame/role/gaov_title x=125 y=660 ][s]

;;Tin tưởng?---------------------------------------------------------
*ask
[black]…。[p_][bgm st=IF][set_stand][bg/ g=bg/ st=room][f/ y=c m=n][show_stand]
[syl][m/re]Chủ nhân.[lr_]
[m/re]Chủ nhân không làm điều gì tồi tệ với em đúng không? [p_]
[f/ y=c e=cl]Trước khi đến đây, em… mỗi ngày đều đau đớn và khổ sở…。[lr_]
[m/re]Dù khóc hay cười, cách đối xử cũng không thay đổi.[p_]
[m/re]Em chỉ có thể chấp nhận.[lr_]
[m/re]Nếu cứ buồn bã về điều đó thì em sẽ không thể chịu đựng nổi.[p_]
[f/ y=c]Vì vậy, em đã quyết định không nghĩ về nó nữa.[lr_]
[m/re]Em đã nghĩ rằng sẽ không khóc vì buồn hay cười vì vui nữa.[p_]
[m/re]Dù có hy vọng hay than vãn về bất hạnh, cũng chẳng có gì tốt đẹp cả.[p_]
[m/re]Lúc đầu khi đến đây, em đã nghĩ rằng chủ nhân sẽ không làm điều tồi tệ…。[lr_]
[m/re]Em nghĩ rằng chủ nhân có lẽ sẽ khác những người mà em đã gặp trước đây.[p_]
[m/re]Nhưng em đã cố gắng không mong đợi.[lr_]
[m/re]Nếu lại hy vọng và bị phản bội… em chắc chắn sẽ không chịu đựng nổi nữa…。[p_]
[f/ y=c e=cl]Thế nhưng, chủ nhân vẫn rất dịu dàng và ấm áp…。[lr_]
[m/re]Em không biết phải làm thế nào nữa.[p_]
[f/ y=c]Chủ nhân, em… có thể tin tưởng chủ nhân không?[p_]

[choice_xy][btn/ l=y tg=*say gr=ch/say ][btn/ tg=*act gr=ch/act ][s]


*say
[cm][f/ e=cl m=n]…。[p_]
[m/re]…Em, tin tưởng nhé。[lr_]
[m/re]Những lời đó。[p_]
[f/ y=c]Từ trước đến giờ, em đã không vui vẻ, và cũng đã bỏ qua lòng tốt của chủ nhân, [lr_]
[m/re]Thực sự xin lỗi rất nhiều.[p_][jump/ tg=*c ]

*act
[cm][f/ e=cl]…Chủ nhân lúc nào cũng như vậy, ân cần và [lr_]
[m/re]Chưa từng phản bội đâu nhỉ…。[p_]

*c
[f/ y=c]…Em sẽ cố gắng để giúp đỡ chủ nhân.[lr_]
[m/re]Vậy nên, dù em có cười hay khóc, xin đừng bỏ rơi em…。[p_]
[f/ y=c e=cl]Với chủ nhân vẫn như vậy…。[p_]
[eval exp="f.intro.flag='trust'" ][stop_bgm][black]
[jump/ st=talk/intro tg=*show_bace ]

;;Cùng nhau lên giường/step5へ---------------------------------------------------------
*to_step5
[black][bgm st=IF]…。[p_][set_stand][f/ m=n][bg/ g=bg/ st=bed][show_stand]

[_]（Khi đang chuẩn bị đi ngủ, Sylvie đã đến phòng。[p_]
[syl][f/ y=c]À, chủ nhân. Cái đó…。[lr_]
[m/re]Em hay gặp những giấc mơ đáng sợ lắm.[p_]
[m/re]Về những chuyện trong quá khứ, hay những ý nghĩ tiêu cực, em thường nhớ lại khi ngủ.[lr_]
[m/re]Vì vậy, em thường thức dậy giữa đêm…。[p_]
[f/ y=c e=cl]Vì vậy…。[lr_]
[m/re]À…。[p_]
[_]（Có vẻ như em ấy đang ngại ngùng và chưa tìm ra lời tiếp theo.[p_]
[syl][f/ y=c]Vì vậy, em có một yêu cầu.[lr_]
[m/re]…Liệu có phiền không nếu em ngủ cùng phòng với chủ nhân?[p_]
[_]（Nói như vậy nhưng trong phòng này chỉ có một chiếc giường…。[p_]
[syl][f/ y=c c=p]À, nếu không phiền thì, em muốn ngủ cùng một chiếc giường với…。[lr_]
[m/re]Nếu là với chủ nhân, em chắc chắn sẽ cảm thấy an tâm…。[p_]
[choice_xy][btn/ l=y tg=*agree gr=ch/sleep_with ][btn/ tg=*disagree gr=ch/cant ][s]

*agree
[cm][f/ c=p m=s]Thật sao?[p_]
[f/ y=c c=p]Em biết điều này thật ngọt ngào, nhưng em cảm thấy có lỗi…。[lr_]
[f/ e=cl c=p]Xin hãy cho phép em.[p_]
[stop_bgm][black]

[_]（Em đã nằm trên một chiếc giường với Sylvie.[p_]
(Lúc này, cảm giác bên cạnh có một cô gái vô tư đang thở nhẹ khiến em mất một chút thời gian để ngủ…。[p_]
…。[p_][set_stand][bgm st=SG][f/ m=sn][bg/ g=bg/ st=bed][show_stand]
[_]（Sáng dậy, khi mở mắt ra, có vẻ như Sylvie đã dậy trước, [r]
Ngồi trên mép giường và thay đồ.[p_]
(Có lẽ em đã ngủ quên một chút.[p_]

[syl][m/re]À, chào buổi sáng.[p_]
[f/ m=s]Cảm ơn chủ nhân, hôm qua em đã ngủ sâu hơn mong đợi.[p_]
[m/re]Em không tỉnh dậy cho đến sáng và cũng không gặp giấc mơ xấu nào cả.[lr_]
[f/ e=cl m=s]Cảm ơn chủ nhân.[p_]
[f/ m=s]Hôm nay em đã chuẩn bị bữa sáng, nếu chủ nhân không phiền, xin hãy dùng nhé.[lr_]
[m/re]Chỉ là bánh mì, trứng và thịt xông khói thôi.[p_]

[f/ e=cl m=n]…。[p_]
[f/ y=c c=p]À, cái đó…。[lr_]
[m/re]Nếu chủ nhân không phiền, liệu em có thể tiếp tục ngủ cùng một chút nữa không? [p_]
[stop_bgm][black]…。[p_]
[jump/ st=talk/intro tg=*step5 ]

*disagree
[cm][f/ e=cl]…Đúng vậy nhỉ. Làm phiền chủ nhân nhỉ。[p_]
[m/re]Không có gì cả.[lr_]
[m/re]Xin hãy quên đi.[p_]
[_]（Sylvie đã trở về phòng của mình。[p_]

[eval exp="f.intro.flag='bed'" ][stop_bgm][black]…。[p_]
[jump/ st=talk/intro tg=*show_bace ]

;;Cùng nhau lên giường Re---------------------------------------------------------
*remind
[black][_]（Trước khi đi ngủ, những gì Sylvie đã nói trước đó hiện lên trong đầu em.[p_]
[choice_xy][btn/ l=y tg=*second gr=ch/second ][btn/ tg=*back_step4 gr=ch/nop ][s]

*back_step4
[cm][jump/ st=talk/intro tg=*show_bace ]

*second
[cm][black][bgm st=IF]…。[p_][set_stand][f/ m=n][bg/ g=bg/ st=bed][show_stand]
（Gọi Sylvie.[p_]
[syl][m/re]À…Em có thể tham gia cùng không?[p_][jump/ tg=*agree ]

;;Đề xuất can đảm---------------------------------------------------------
*to_step6
[black][bgm st=IF]…。[p_][set_stand][bg/ g=bg/ st=bed][f/ m=n][show_stand]

[syl][m/re]À, [name]…?[p_]
[_]（Chuẩn bị đi ngủ, khi ngồi xuống giường thì Sylvie đã đến phòng.[p_]
(Gần đây, em thường xuyên ngủ cùng một chiếc giường với Sylvie.[p_]

[syl][f/ e=cl m=n]…。[p_]
[_]（Sylvie ngồi bên cạnh và nhìn lên em.[lr_]
Có cảm giác gì đó khác lạ so với mọi khi.[p_]
[syl][f/ y=c c=p]Em đã nói nhiều lần rồi, [r]
[m/re]Em rất cảm ơn [name].[p_]
[f/ y=c e=cl c=p]Về thức ăn, về quần áo, em đã nhận được rất nhiều.[lr_]
[m/re]Nên em muốn trả ơn một chút.[p_]
[f/ y=c c=p]Vì vậy, em đã nghĩ nhiều thứ, [r]
[m/re]Em chỉ có thể giúp một cách đơn giản thôi.[p_]
[m/re]Vì vậy, cái đó…。[p_]
[m/re]À, [name]。[lr_]
[m/re][name] không có bạn gái hay ai đó đúng không?[p_]
[m/re]Nếu chủ nhân cần một người đi cùng vào ban đêm…。[lr_]
[m/re]C-có thể…Ôm em được không?[p_]
[m/re]Dù em chưa có kinh nghiệm về điều đó, [lr_]
[m/re]Những chuyện như thế…Em có thể làm cho [name] như một người nô lệ…phải không?[p_]
[f/ y=c e=cl c=p]Em, nếu là với [name]…。[lr_]
[m/re]Không, em cũng…muốn được kết nối, dù chỉ là hình thức…[p_]
[f/ y=c c=p]Mu-muốn được kết nối…[p_]
[f/ y=c e=cl c=p]Không, điều đó thật quá đáng.[lr_]
[f/ y=c c=p]Chỉ là em đang nghĩ xem có thể làm gì cho [name].[p_]
[m/re]Em phát triển không tốt và có những vết thương xấu…。[lr_]
[m/re]Em nghĩ mình không có sức hút gì cả.[p_]
[m/re]Dù vậy…Nếu [name] mong muốn, em…。[p_]

[choice_xy]
[if exp="f.g_config.H_setting>=1" ][btn/ l=y tg=*kiss gr=ch/kiss ][endif]
[if exp="f.g_config.H_setting!=4" ][btn/ tg=*sleep gr=ch/sleep ][endif][s]

*sleep
[cm][f/ y=c e=cl]…Vâng, đúng vậy nhỉ.[lr_]
[m/re]Em không thể…。[p_]
[f/]Nhưng, nếu thay đổi ý kiến, xin hãy cho em biết.[p_]
[f/ e=cl]Vậy, chúc ngủ ngon…。[p_]
[eval exp="f.item.miyage='non'" ]
[stop_bgm][black][jump/ st=talk/room tg=*intro_step6 ]

*kiss
[cm][f/ e=cl c=p]Hn…。[p_][save_dress]
[_]（Dù có vẻ hơi cứng nhắc nhưng Sylvie đã dựa vào tôi.[p_]
[syl][m/re][name]…。[p_]

[chara_part name=stand dress_bc1=00.png dress_bc2=00.png dress_bc3=00.png dress_c1=00.png dress_c2=00.png dress_c3=00.png slv_c1=00.png slv_c2=00.png time=200 wait=false allow_storage=true ]
[chara_part name=stand eri_c1=00.png eri_c2=00.png eri_c3=00.png hat=00.png time=200 wait=false allow_storage=true ]
[chara_part name=stand socks_c1=00.png socks_c2=00.png glasses_c2=00.png glasses_c1=00.png time=200 wait=false allow_storage=true ]

…。[p]
;[if exp="f.d_head.tc=='a1' || f.d_head.tt=='a2'" ][else]
;[chara_part name="stand" hat="00.png" time="200" wait="false" allow_storage=true ][endif]

[_]（Lặp lại nụ hôn, từ từ cởi bỏ trang phục của Sylvie.[p_]
[chara_part name=stand under_b_c1=00.png under_b_c2=00.png under_p_c1=00.png under_p_c2=00.png time=200 wait=false allow_storage=true ]

;[eval exp="f.d_pin.hair='nr',f.d_pin.tt='non',f.d_ribbon.tt='non',f.d_ribbon.hair='nr'" ]
;[set_dress_info all=1]
;[combine_all_dress_code]

[syl][f/ c=p]À…。[p_]
[_]（Dùng tay chạm vào má, từ từ hạ xuống, nhẹ nhàng chạm vào bụng dưới.[p_]
[syl][f/ e=cl c=p m=n]Hn…。[p_]
[_]（Khi bắt đầu vuốt ve nhẹ nhàng, [Hxn n=v] từ từ trở nên ẩm ướt.[p_]
[syl][f/ c=p][name]…。[lr_]
[m/re]Em có thể được ôm chứ…。[p_]
[_]（Đặt Sylvie đã bắt đầu thả lỏng xuống giường.[p_]
[stop_bgm][black]

[bgm st=MT][jump/ st=H/xxx tg=*x10 ]

