;;好意
*好き
[cm][syl][eval exp="f.t_love+=1" ][eval exp="f.state.love+=1" ]
[random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_好き/嬉しい'" ]
	[f/ m=s]Cảm ơn anh rất nhiều.[lr_]
	[m/re]Em rất vui vì anh nghĩ như vậy.[p_]
	[f/ e=smile c=p m=s]... Thật sự thật sự.[p_]
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_好き/私も'" ]
	[f/ m=s]Vâng, em cũng rất yêu [name].[lr_]
	[f/ c=p m=s]Em thích đến nỗi không chịu nổi.[p_]
[else][eval exp="f.act.last='c_好き/私も'" ]
	[f/ m=s][name], em cũng rất thích [name].[lr_]
	[f/ e=smile m=s]Thích, rất thích ♡[p_]
[endif][jump/ tg=*end_talk ]

*愛してる
[if exp="f.state.love<=1500" ][jump/ tg=*non ][endif]
[if exp="f.act.last=='c_嫉妬'" ][jump/ tg=*嫉妬>愛してる ][endif]
[cm][syl][eval exp="f.state.love+=2" ][eval exp="f.t_love+=1" ]
[random n=4]
[if exp="tf.r==1" ][eval exp="f.act.last='c_愛してる'" ]
	[f/ e=cl c=p]…。[p_]
	[f/ y=c c=p]Xin lỗi.[lr_]
	[m/re]Em rất vui, không biết nói gì cả…[p_]
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_愛してる'" ]
	[f/ c=p m=s]Cảm ơn anh.[p_]
	Em cũng yêu [name].[lr_]
	[f/ e=cl c=p m=s]Em yêu anh…[p_]
[elsif exp="tf.r==3" ][eval exp="f.act.last='c_愛してる'" ]
	[f/ y=c c=p]... Thật sao?[lr_]
	[m/re]Em sẽ tin đấy nhé?[p_]
	[f/ e=cl c=p]Em sẽ trân trọng những lời này… mãi mãi trân trọng.[p_]
[elsif exp="tf.r==4" ][eval exp="f.act.last='c_愛してる'" ]
	[f/ y=c c=p]... Em sẽ không còn nghĩ về chuyện “nếu bị phản bội” nữa.[p_]
	[f/ e=cl c=p][name]… Em yêu anh.[p_]
[endif][jump/ tg=*end_talk ]

*ありがとう
;[if exp="f.act.last=='c_助かってる/これからも' || f.act.last=='c_助かってる/もっと頑張る'" ]
;	[jump/ tg=*助かる/これからも>ありがとう ][endif]
[cm][syl][eval exp="f.state.love+=1" ][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_ありがとう/ありがとう'" ]
	[f/ m=s]Vâng… nhưng thực ra, người phải nói lời cảm ơn là em.[lr_]
	[f/ e=smile m=s]Cảm ơn anh rất nhiều, [name].[p_]
;	→Không có chi
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_ありがとう/出来てるかな'" ]
	[f/ m=s]Không biết nói “Không có chi” có ổn không nhỉ?[lr_]
	[f/ e=smile m=s]Nếu em có thể làm được điều gì để anh thấy biết ơn thì tốt quá.[p_]
;	→Đã giúp được/Đã làm được
[endif][jump/ tg=*end_talk ]

*助かる
[if exp="f.act.last=='c_ありがとう/出来てるかな'" ][jump/ tg=*出来てる ][endif]
*助かってる
[cm][syl][eval exp="f.state.love+=1" ][random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_助かってる/これからも'" ]
	[f/]Vậy à?[lr_]
	[f/ e=cl]Nhưng, bây giờ thì em vẫn chưa thể báo đáp ơn anh được.[p_]
	[f/ m=s]Em sẽ cố gắng giúp đỡ anh hết sức có thể từ bây giờ trở đi.[p_]
;	→Xin hãy, em mong đợi, đã đủ rồi, cảm ơn anh
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_助かってる/もっと頑張る'" ]
	[f/ m=s]Dù em không thể làm được nhiều nhưng nếu như có thể giúp ích được một chút thì thật tốt.[lr_]
	[f/ e=smile m=s]Nếu anh muốn em làm gì ngoài những việc giúp đỡ hàng ngày thì cứ nói nhé.[p_]
;	→Đã đủ rồi, cảm ơn anh
[else][eval exp="f.act.last='c_助かってる/もっと頑張る'" ]
	[f/ m=s]Thật sao?[lr_]
	[m/re]Nhưng em muốn giúp đỡ nhiều hơn nữa.[p_]
	[f/ e=smile m=s]Nếu là vì [name], em sẽ cố gắng hết sức mình để làm bất cứ điều gì có thể ♡[p_]
[endif][jump/ tg=*end_talk ]

;;問いかけ
*楽しい？
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_楽しい？/はい'" ]
	[f/ e=smile m=s]Vâng, rất vui vẻ đấy.[lr_]
	[f/ m=s][name] ở bên cạnh thì lúc nào cũng vậy.[p_]
;	→Thật tốt, ở đây cũng vui, vui quá
[else][eval exp="f.act.last='c_楽しい？/はい'" ]
	[f/ m=s]Đúng vậy.[lr_]
	[m/re]Đi chơi, giúp đỡ, ăn những món ngon,[lr_]
	[f/ e=smile m=s]Mỗi ngày đều có những điều thú vị, thật sự rất vui.[p_]
;	→Thật tốt, ở đây cũng vui, vui quá
[endif][jump/ tg=*end_talk ]

*幸せ？ 
[cm][syl][random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_幸せ？/ありがとう'" ]
	[f/ e=cl]Hạnh phúc là gì, trước đây em không hiểu lắm nhưng…[lr_]
	[f/ m=s]Em nghĩ rằng cuộc sống hiện tại là hạnh phúc.[p_]
	[f/ e=smile m=s]Cảm ơn anh rất nhiều, [name].[p_]
;	→Thật tốt, ở đây cũng hạnh phúc, không có chi, ngược lại
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_幸せ？/怖いぐらい'" ]
	[f/ m=s]Vâng, em hạnh phúc.[lr_]
	[f/ e=cl]So với cuộc sống trước khi đến đây, hạnh phúc quá mức đến mức em thấy sợ.[p_]
;	→Ở đây cũng hạnh phúc, không sao/ yên tâm, sẽ quen thôi
[else][eval exp="f.act.last='c_幸せ？/一緒だから'" ]
	[f/ e=smile m=s]Vâng, em rất hạnh phúc.[lr_]
	[f/ m=s]Bởi vì [name] ở bên cạnh.[p_]
;	→Thật tốt, ở đây cũng hạnh phúc
[endif][jump/ tg=*end_talk ]

*元気？
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_元気？/はい'" ]
	[f/ m=s]Vâng, em khỏe.[lr_]
	[m/re]Em cảm thấy cơ thể cũng đã khỏe mạnh hơn so với trước đây.[p_]
;	→Thật tốt
[else][eval exp="f.act.last='c_元気？/はい'" ]
	[f/ m=s]Vâng, không có chỗ nào đau và cũng không thấy khó chịu.[lr_]
	[f/ e=smile m=s]Sức khỏe thật tuyệt vời.[p_]
;	→Thật tốt
[endif][jump/ tg=*end_talk ]

*大丈夫？
*無理してない？
[cm][syl][random n=2]
[if exp="tf.r==1" ]
	[f/ m=s]Em ổn mà.[lr_]
	Trước đây có thể tiêu tốn nhiều sức lực, nhưng,[r]
	[m/re]Em cảm thấy cuộc sống đang rất đầy đủ.[p_]
;	→Thật tốt
[else]
	[f/ m=s]Em không làm quá sức đâu nhé?[lr_]
	[f/ e=smile m=s]Công việc và giúp đỡ cũng rất vui, nên mệt mỏi cũng thấy dễ chịu.[p_]
;	→Thật tốt
[endif][eval exp="f.act.last='c_無理してない？/はい'" ][jump/ tg=*end_talk ]

*欲しいものある？
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_欲しいもの/特に'" ]
	[f/ e=cl]Hmm... Chả có gì đặc biệt nghĩ ra cả.[lr_]
	[f/ m=s]Nhận được quá nhiều thứ, chỉ còn sức để tận hưởng những gì đang có.[p_]
;	→Nếu nghĩ ra thì hãy nói nhé
[else][eval exp="f.act.last='c_欲しいもの/ぎゅって'" ]
	[f/ c=p m=s]Hmm... Vậy thì, có thể ôm em một cái không?[lr_]
	[f/ y=c]... Không phải là như thế đâu nhỉ?[p_]
;	→Ôm chặt, không đúng
[endif][jump/ tg=*end_talk ]

*痛くない？
[cm][syl]
[eval exp="f.act.last='c_痛くない？'" ]
	[f/ m=s]Vâng, gần như không đau chút nào.[lr_]
	Một chút nhạy cảm, thỉnh thoảng có hơi nhói nhưng mà.[p_]
[jump/ tg=*end_talk ]

;;感想/感情ポジティブ
*嬉しい
[cm][syl][if exp="f.act.last=='c_楽しい？/はい'" ][jump/ tg=*楽しい？/はい>嬉しい ][endif]
[eval exp="f.act.last='c_嬉しい'" ]
	[f/ m=s]Có điều gì làm anh vui không?[lr_]
	[f/ e=smile m=s]Khi thấy [name] vui, em cũng cảm thấy vui vẻ theo.[p_]
[jump/ tg=*end_talk ]

*楽しい
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_楽しい'" ]
	[f/ e=smile m=s]Vâng, thật vui vẻ.[lr_]
	[f/ m=s]Bên cạnh [name], làm gì cũng thấy vui.[p_]
[else]
	[f/]Thật sao?[p_]
	[f/ e=cl]Hầu hết mọi thứ đều mới mẻ và vui vẻ với em,[r]
	[m/re]nhưng thỉnh thoảng em tự hỏi không biết [name] có cảm thấy như vậy không.[lr_]
	[f/ m=s]Nếu anh cũng đang vui vẻ cùng em thì em rất hạnh phúc.[p_]
[endif][jump/ tg=*end_talk ]

*幸せ
[cm][syl][eval exp="f.state.love+=1" ][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_幸せ'" ]
	[f/ m=s]Thật sao?[lr_]
	[f/ e=smile m=s]Nếu anh cảm thấy như vậy khi ở bên em thì em cũng rất hạnh phúc.[p_]
[else][eval exp="f.act.last='c_幸せ'" ]
	[f/ m=s]Em cũng vậy, bên cạnh [name] em thấy hạnh phúc mà?[lr_]
	[f/ e=cl m=s]Khi [name] nói như vậy thì càng thêm... [p_]
[endif][jump/ tg=*end_talk ]

;;感想/感情ネガティブ
*お腹すいた
[cm][syl]
[if exp="f.act.time<=2" ][eval exp="f.act.last='c_お腹すいた午前/早めに'" ]
	[f/]Anh đã thấy đói bụng rồi sao?[lr_]
	[f/ m=s]Vậy thì hôm nay em chuẩn bị bữa trưa sớm một chút nhé.[p_]
[elsif exp="f.act.time==3" ][eval exp="f.act.last='c_お腹すいた昼/何にしましょう'" ]
	[f/]Chắc hẳn đã đến giờ ăn trưa rồi nhỉ.[lr_]
	[f/ m=s]Hôm nay em ăn gì đây?[p_]
[elsif exp="f.act.time==4" ][eval exp="f.act.last='c_お腹すいた食後/デザートでも？'" ]
	[f/]Bữa trưa có đủ no không?[lr_]
	[f/ e=cl]Chắc em chỉ uống trà cho đỡ đói thôi…[lr_]
	[f/ e=smile m=s]À, đi ăn món tráng miệng sau bữa ăn thì sao nhỉ?[p_]
[else][eval exp="f.act.last='c_お腹すいた午後/そろそろ夕食'" ]
	[f/]Đúng vậy, em cũng cảm thấy hơi đói bụng rồi.[lr_]
	[f/ m=s]Có lẽ em nên chuẩn bị bữa tối thôi?[p_]
[endif][jump/ tg=*end_talk ]

*体調が悪い
[cm][syl][random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_体調悪い'" ]
	[f/ y=c]Anh có ổn không?[lr_]
	[m/re]Nếu anh không khỏe thì hãy nằm xuống một chút nhé?[p_]
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_体調悪い'" ]
	[f/ y=c]Anh có ổn không?[lr_]
	[m/re]Nếu bị cảm thì anh nên nghỉ ngơi sớm nhé.[p_]
	[m/re]Có điều gì em có thể giúp anh không?[p_]
[else][eval exp="f.act.last='c_体調悪い'" ]
	[f/]Anh mệt sao?[lr_]
	[f/ y=c]Nếu có điều gì em có thể làm được thì hãy nói cho em biết nhé.[p_]
[endif][jump/ tg=*end_talk ]

*眠い
[cm][syl]
[if exp="f.act.time<=2" ][eval exp="f.act.last='c_眠い朝'" ]
	[f/]Vẫn chưa tỉnh táo sao?[lr_]
	[f/ m=s]Thử rửa mặt bằng nước lạnh xem sao nhé.[p_]
[elsif exp="f.act.time<=4" ][eval exp="f.act.last='c_眠い昼'" ]
	[f/ y=c]Trước và sau bữa trưa thì thường thấy buồn ngủ nhỉ.[lr_]
	[f/ e=cl]Em cũng hơi gật gù một chút.[p_]
[else][eval exp="f.act.last='c_眠い午後'" ]
	[f/ y=c]Có lẽ anh mệt mỏi…[lr_]
	[m/re]Hôm nay anh có muốn nghỉ sớm một chút không?[p_]
[endif][jump/ tg=*end_talk ]

;寒い/さむい
;*cold
;
;[jump/ tg=*end_talk ]

;;評価
*貧乳
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_貧乳/成長する'" ]
	[f/ e=cl m=n]…。[p_]
	[m/re]Chắc chắn là sẽ còn phát triển nữa.[lr_]
	[m/re]Nhất định….[p_]
;	→成長する/大きくなる、可愛い/好き、小さいままで
[else][eval exp="f.act.last='c_貧乳/成長する'" ]
	[f/ y=c]Rốt cuộc thì, liệu to hơn có trông hấp dẫn hơn không nhỉ,chắc là phải cỡ cô chủ shop mới làm anh hài lòng nhỉ?[lr_]
	[m/re]Anh ráng chờ nhé.[p_]
;	→成長する/大きくなる、可愛い/好き、小さいままで
[endif][jump/ tg=*end_talk ]

*ちっちゃい
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_ちっちゃい/そうかも'" ]
	[f/]Có lẽ em nhỏ con hơn bình thường một chút.[lr_]
	[f/ e=cl]Có thể là do cuộc sống trước đây của em nữa.[p_]
;	→Ngực to hơn, dễ thương
[else][eval exp="f.act.last='c_ちっちゃい/役に立てない'" ]
	[f/]Đúng vậy.[lr_]
	[f/ e=cl]Sức lực cũng không nhiều lắm, nếu em lớn hơn một chút[r]
	[m/re][name] có thể sẽ giúp ích được cho anh nhiều hơn...。[p_]
;	→Ngực to hơn, ổn mà, đã giúp đủ nhiều rồi
[endif][jump/ tg=*end_talk ]

*可愛い
[if exp="f.act.last=='c_偉い/何かした？'" ][jump/ tg=*偉い/何かした？>可愛い ][endif]
[cm][syl][eval exp="f.state.love+=1" ][random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_可愛い/そうなのかな'" ]
	[f/ e=cl]Thành thật mà nói, em không biết mình có xứng đáng với lời khen đó không.[lr_]
	[f/ e=smile m=s]Nhưng nếu anh nghĩ như vậy thì chắc là đúng rồi.[p_]
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_可愛い/もっと好かれたい'" ]
	[f/ m=s]Cảm ơn anh.[lr_]
	[f/ e=smile m=s]Em muốn trở nên dễ thương hơn và được anh yêu thích nhiều hơn.[p_]
[else][eval exp="f.act.last='c_可愛い/信じれる'" ]
	[f/ e=cl]Nếu là em của ngày trước, có lẽ em sẽ không hiểu mình đang nói gì.[lr_]
	[f/ m=s]Nhưng bây giờ, em có thể tin rằng "anh đã khiến em trở nên đáng yêu hơn.".[p_]
[endif][jump/ tg=*end_talk ]

*綺麗
[cm][syl][eval exp="f.state.love+=1" ][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_綺麗/そうありたい'" ]
	[f/]Vậy sao?[lr_]
	[f/ e=cl m=s]Em muốn trở thành người phụ nữ tuyệt vời để dù đi bên cạnh anh,[r]
	[m/re]anh cũng không thấy xấu hổ.[p_]
;	→Em tuyệt vời mà, hãy tự tin lên
[else][eval exp="f.act.last='c_綺麗/わからない'" ]
	[f/]Về khuôn mặt của em... em không rõ lắm.[lr_]
	[f/ e=smile m=s]Nhưng em rất vui vì anh nói vậy.[p_]
;	→Hãy tự tin lên
[endif][jump/ tg=*end_talk ]

*笑顔がかわいい
[if exp="f.act.last=='c_偉い/何かした？'" ][jump/ tg=*偉い/何かした？>可愛い ][endif]
[cm][syl][eval exp="f.act.last='c_笑顔がかわいい'" ][random n=2]
[if exp="tf.r==1" ]
	[f/ m=s]Cảm ơn anh.[lr_]
	[f/ e=smile m=s]Nhưng người khiến em mỉm cười chính là anh đó.[p_]
[else]
	[f/ e=smile m=s]Hihi[lr_]
	[m/re]Khi anh nói như vậy, em lại muốn cười nhiều hơn nữa.[p_]
[endif][jump/ tg=*end_talk ]

*偉い
[cm][syl][random n=2][if exp="f.state.love<=1000" ][eval exp="tf.r=1" ][endif]
[if exp="tf.r==1" ][eval exp="f.act.last='c_偉い/何かした？'" ]
	[f/]Ừm…[lr_]
	[f/ m=s]Em đã làm gì để được khen ngợi vậy nhỉ?[p_]
;	→Công việc, việc nhà, dễ thương
[else][eval exp="f.act.last='c_偉い/撫でて'" ]
	[f/ m=s]Em có giúp ích được cho anh không?[lr_]
	[f/ e=smile m=s]...Vậy, anh có thể xoa đầu em được không?[p_]
[endif][jump/ tg=*end_talk ]

*えろい
[if exp="f.state.lust<=300" ][jump/ tg=*non ][endif]
[cm][syl][add_lust_act][random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_えろい/誰のせい？'" ]
	[f/ y=c e=cl c=p]Ư… Anh thật là nhẫn tâm mà…[lr_]
	[f/ y=c ei=h]…Anh nghĩ là lỗi của ai đây?[p_]
;	→Sylvie, xin lỗi
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_えろい/あなたのせい'" ]
	[f/ e=cl c=p]…Vì anh mới khiến em như vậy đấy.[lr_]
	[f/ y=c ei=h]Anh phải chịu trách nhiệm đấy nhé.[p_]
;	→Chịu trách nhiệm
[else][eval exp="f.act.last='c_えろい/嫌い？'" ]
	[f/ y=c c=p]…Anh ghét em như thế này sao?[name]?[p_]
;	→Thích, dịu dàng hơn
[endif][jump/ tg=*end_talk ]

*優しいね
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_優しい/あなたのおかげ'" ]
	[f/ e=smile m=s]Em có thể dịu dàng như vậy là nhờ anh đối xử dịu dàng với em mà.[p_]
[else][eval exp="f.act.last='c_優しい/あなたの方が'" ]
	[f/ m=s]Vậy sao?[lr_]
	[f/ e=smile m=s]Em nghĩ rằng anh mới là người dịu dàng hơn nhiều.[p_]
;	→Cảm ơn, không hẳn vậy
[endif][jump/ tg=*end_talk ]

*天使
[cm][syl][eval exp="f.act.last='c_天使'" ]
	[f/ y=c m=s ]Em không còn là nô lệ đáng thương nữa, nhưng[r]
	em không thể trở thành thứ gì đó thần thánh được.[p_]
;	→Succubus
[jump/ tg=*end_talk ]

*サキュバス
[jump/ tg=*end_talk ]

;;甘える
*助けて
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_助けて'" ]
	[f/ y=c]Có chuyện gì không ạ?[lr_]
	[m/re]Nếu được, anh cứ nói cho em nghe bất cứ điều gì.[p_]
[else][eval exp="f.act.last='c_助けて'" ]
	[f/ y=c]Anh ổn không?[lr_]
	[m/re]Em có thể giúp được gì không nhỉ?[p_]
[endif][jump/ tg=*end_talk ]

*応援して
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_応援して'" ]
	[f/ m=s]？[p_]
	[f/ e=smile m=s]À… Cố lên nhé, [name]♡[p_]
[else][eval exp="f.act.last='c_応援して'" ]
	[f/ m=s]…？[p_]
	[f/ m=s]Em tin rằng [name] chắc chắn sẽ làm được, cố lên nhé.[p_]
[endif][jump/ tg=*end_talk ]

*撫でて
[cm][syl][random n=2]
	[f/]Em đang [name] sao?[lr_]
	[f/ m=s]Vâng, vậy em xin phép nhé.[p_]
[if exp="tf.r==1" ][eval exp="f.act.last='c_撫でて'" ]
	[f/ m=s]…Khi [name] vuốt ve em, cũng có cảm giác như thế này sao?[p_]
[else][eval exp="f.act.last='c_撫でて'" ]
	[f/ e=cl m=s]…Cảm ơn anh luôn, [name].[p_]
[endif][jump/ tg=*end_talk ]

;甘えたい/慰めて/なでて/あまえたい
;*寂しい
;
;[jump/ tg=*end_talk ]

;*眠れない
;
;[jump/ tg=*end_talk ]

*ごめん
[if exp="f.act.last=='c_嫉妬'" ][jump/ tg=*嫉妬>ごめん ][endif]
[cm][syl][eval exp="f.act.last='c_ごめん'" ]
	[f/]Có chuyện gì không vậy?[lr_]
	[f/ m=s]Anh không làm gì để phải xin lỗi em đâu.[p_]
[jump/ tg=*end_talk ]

;;Yêu cầu
*笑って
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_笑って'" ]
	[f/]Nói đột ngột như vậy thì…[lr_]
	[f/ e=smile m=s]…Em có thể cười được rồi.[lr_]
	[f/ m=s]Có lẽ đây là cảm giác hạnh phúc nhỉ.[p_]
[else][eval exp="f.act.last='c_笑って'" ]
	[f/ e=smile m=s]…Vâng♡[p_]
	[f/ m=s]Ngày trước có lẽ em không thể làm được, nhưng bây giờ, [r]
	em có thể tự nhiên mà cười.[p_]
[endif][jump/ tg=*end_talk ]

*抱きしめて
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_抱きしめて'" ]
	[f/ c=p m=s]Vâng, em xin phép…[lr_]
	[f/ e=smile c=p m=s]Hihi…♡[p_]
[else][eval exp="f.act.last='c_抱きしめて'" ]
	[f/ e=smile m=s]Vâng, em rất vui lòng♡[lr_]
	[f/ e=cl c=p m=s]…Ấm áp quá.[p_]
[endif][jump/ tg=*end_talk ]

*こっちきて
[cm][syl][eval exp="f.act.last='c_こっちきて'" ]
	[f/ e=smile m=s]Vâng…♡[lr_]
	[f/ c=p m=s]…Chỉ cần ở gần [name], em đã cảm thấy hạnh phúc lắm rồi.[p_]
[jump/ tg=*end_talk ]

*キスして
[if exp="f.x_count.sex>=1" ][else][jump/ tg=*non ][endif]
[cm][syl][eval exp="f.state.love+=1, f.h_count.kiss+=1" ][mouth_up_little]

[if exp="f.state.lust>=600 || f.state.mood=='lust'" ][else][eval exp="f.act.last='c_キスして/バード'" ]
	[f/ c=p m=s]Vâng, anh có thể cúi xuống một chút được không?[p_]
	[f/ e=cl c=p]…Ưm.[l_]
	[m/re]Chụt…[lr_]
	[f/ c=p m=s]Khi em là người bắt đầu, cảm giác thật mới mẻ.[p_]
[jump/ tg=*end_talk ][endif]

[eval exp="f.act.last='c_キスして/ディープ'" ]
[random n=2][add_lust_act][mouth_up_little]
[if exp="tf.r==1" ]
	[f/ c=p m=s]Vâng, [l_]
	[f/ e=cl c=p]Ừm…。[p_]
	[_]Khi môi chạm vào nhau, lưỡi đã lấn vào miệng[p_]
	[syl]
	Chụt… lưỡi…。[lr_]
	Ừm… hà… húp…。[p_]
	[m/re] phà…[lr_]
	[f/ y=c ei=h]…[name]♡[p_]
[else]
	[f/ c=p m=s]Vâng, [l_][f/ e=cl c=p]Ừm…。[p_]
	[_]Hơi thở nóng và lưỡi lấn vào miệng.[p_]
	[syl]
	Chụt… phà…[lr_]
	Ừm… hà… húp…[lr_]
	Chụt… lưỡi[p_]
	[m/re] phà…[p_]
	[f/ y=c ei=h]…[name]♡[p_]
[endif][jump/ tg=*end_talk ]

*そばにいて
[cm][syl][eval exp="f.state.love+=1" ][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_そばにいて/離れません'" ]
	[f/ e=smile m=s]Vâng, tất nhiên rồi。[lr_]
	[f/ c=p m=s][name] nếu mong muốn thì em sẽ không rời xa♡[p_]
[else][eval exp="f.act.last='c_そばにいて/こちらからも'" ]
	[f/ m=s]Thực ra, em muốn từ phía mình。[lr_]
	[f/ e=cl m=s]Xin hãy ở bên em mãi mãi…♡[p_]
[endif][jump/ tg=*end_talk ]

*胸触らせて
[jump/ tg=*end_talk ]

*手握って
[cm][syl]
	[f/ m=s]Vâng[p_][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_手握って/小さい？'" ]
	[m/re]…[name] tay lớn nhỉ。[lr_]
	[f/]Chỉ là tay em nhỏ thôi… phải không?[p_]
[else][eval exp="f.act.last='c_手握って/優しい'" ]
	[f/ e=cl m=s]…Tay dịu dàng nhỉ。[p_]
[endif][jump/ tg=*end_talk ]

;;要望
*抱きしめたい
[cm][syl][eval exp="f.act.last='c_抱きしめたい'" ]
	[f/ e=smile m=s]Tất nhiên là được rồi?[p_]
	[f/ e=cl c=p m=s]…Siết chặt[lr_]
[random n=3]
[if exp="tf.r==1" ]
	[m/re]Hihi…[name]…♡[p_]
[elsif exp="tf.r==2" ]
	[m/re]Ừm… ấm áp[p_]
[else]
	[m/re]…Hạnh phúc quá.[p_]
[endif][jump/ tg=*end_talk ]

*撫でていい？
[cm][syl][eval exp="f.act.last='c_撫でていい？'" ]
	[f/]Giờ mà còn xác nhận, có chuyện gì sao?[lr_]
	[f/ e=smile m=s]Tất nhiên là được rồi。[lr_]
	[f/ m=s]Làm sao có thể nói không chứ?[p_]
[jump/ tg=*end_talk ]

*キズ触らせて
[jump/ tg=*end_talk ]
*いたずらしたい
[jump/ tg=*end_talk ]
*キスしたい
[jump/ tg=*end_talk ]

*シルヴィ
[if exp="f.state.love>=1000" ][random n=4][else][random n=3][endif]
[cm][syl][eval exp="f.act.last='c_シルヴィ/はい？'" ]
[if exp="tf.r==1" ]
	[f/ m=s]Vâng, có gì không [name]?[p_]
[elsif exp="tf.r==2" ]
	[f/ m=s]Vâng, có gì vậy?[p_]
[elsif exp="tf.r==3" ]
	[f/ m=s]Vâng, có việc gì không?[p_]
[else][eval exp="f.act.last='c_シルヴィ/はい♡'" ]
	[f/ e=smile c=p m=s]Vâng, em là Sylvie của anh, [name]♡[p_]
[endif][jump/ tg=*end_talk ]

*お姉ちゃん
[jump/ tg=*end_talk ]
*お母さん
[jump/ tg=*end_talk ]

;;挨拶
*おはよう
[cm][syl]
[if exp="f.act.time<=2" ][eval exp="f.act.last='c_おはよう朝'" ]
	[f/ m=s]Vâng, chào buổi sáng[lr_]
	[m/re]Hy vọng hôm nay sẽ có điều tốt đẹp xảy ra.[p_]
[elsif exp="f.act.time<=4" ][eval exp="f.act.last='c_おはよう昼'" ]
	[f/ m=s]Vâng. Chào buổi sáng.[lr_]
	[f/]Nhưng mà, đã trưa rồi nhỉ?[p_]
[else][eval exp="f.act.last='c_おはよう夜'" ]
	[f/ y=c]Chắc sắp đến giờ “chào buổi tối” rồi nhỉ…[p_]
[endif][jump/ tg=*end_talk ]

*こんばんわ
[cm][syl]
[if exp="f.act.time<=2" ][eval exp="f.act.last='c_こんばんわ朝'" ]
	[f/]Có vẻ hơi sớm đấy nhỉ.[lr_]
	[f/ m=s]Mới chỉ vừa dậy thôi mà.[p_]
[elsif exp="f.act.time<=4" ][eval exp="f.act.last='c_こんばんわ昼'" ]
	[f/]Vâng, chào buổi tối…[p_]
	[m/re]Có vẻ hơi sớm cho “chào buổi tối” nhỉ?[p_]
[else][eval exp="f.act.last='c_こんばんわ夜'" ]
	[f/ m=s]Vâng, chào buổi tối.[lr_]
	[f/]Có chuyện gì vậy? Tự nhiên lại nghiêm túc thế?[p_]
[endif][jump/ tg=*end_talk ]

*こんにちは
[cm][syl]
[if exp="f.act.time<=1" ][eval exp="f.act.last='c_こんにちは朝'" ]
	[f/]Có vẻ hơi sớm để nói “xin chào” nhỉ…?[p_]
[elsif exp="f.act.time<=4" ][eval exp="f.act.last='c_こんにちは昼'" ]
	[f/ m=s]Vâng, xin chào.[lr_]
	[f/]Có chuyện gì vậy? Tự nhiên lại nghiêm túc thế?[p_]
[else][eval exp="f.act.last='c_こんにちは夜'" ]
	[f/ m=s]Chắc sắp đến giờ chào buổi tối rồi nhỉ?[p_]
[endif][jump/ tg=*end_talk ]

*お疲れ様
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_お疲れ様'" ]
	[f/ m=s]Vâng, [name] cũng đã vất vả rồi.[p_]
[else][eval exp="f.act.last='c_お疲れ様'" ]
	[f/ m=s]Cảm ơn.[p_]
	[m/re]Nhưng em không làm được gì to tát cả?[p_]
[endif][jump/ tg=*end_talk ]

;;行動
*じー
[cm][syl][random n=4][eval exp="f.act.last='c_じー'" ]
[if exp="tf.r==1" ]
	[f/ m=sn]…?[p_]
[elsif exp="tf.r==2" ]
	[f/]…Có chuyện gì không, [name]?[p_]
[elsif exp="tf.r==3" ]
	[f/ c=p]…Có gì trên mặt em à?[p_]
[else]
	[f/ e=cl c=p]…Bị nhìn nhiều như vậy, thật sự hơi xấu hổ.[p_]
[endif][jump/ tg=*end_talk ]

*ぎゅー
[if exp="f.act.last=='c_欲しいもの/ぎゅって'" ][jump/ tg=*欲しいもの/ぎゅって>する ][endif]
[jump/ tg=*non ]

*キスする
[jump/ tg=*end_talk ]

;;その他
*オーレリア
;[if exp="f.count.Aur_t>=1" ][eval exp="f.sub_chara.Aur=2" ][endif]
[if exp="f.sub_chara.Aur>=1" ][else][jump/ tg=*non ][endif]
[if exp="f.temp_flg.jealous>=4 && f.x_count.sex>=1" ][jump/ tg=*嫉妬 ][endif]
[cm][syl][random n=17]
;[eval exp="f.commu.Aur+=1" ]
[if exp="tf.r==1" ]
	[f/ y=c]Người đó, đẹp nhưng có chút đáng sợ không nhỉ？[lr_]
	[m/re]Nói sao nhỉ, cảm giác không dễ nắm bắt…。[p_]
[elsif exp="tf.r==2" ]
	[f/]…Là người lớn hơn nhỉ, nhân viên cửa hàng đó.[lr_]
	[f/ e=cl]Không, chỉ là ấn tượng mạnh mẽ thôi, chứ không có ý nghĩa sâu xa gì cả。[p_]
[elsif exp="tf.r==3" ]
	[f/ m=s]Thật là một người rất sành điệu.[lr_]
	[m/re]Quả nhiên là người làm trong ngành thời trang mà.[p_]
[elsif exp="tf.r==4" ]
	[f/]…Không hiểu sao,mỗi lần đi ngang qua của tiệm đó.[lr_]
	[f/ e=cl]Anh lại liếc nhìn vào đó,có lúc lại nhìn vào một lúc lâu nữa。[p_]	
[elsif exp="tf.r==5" ]
	[f/ y=c]Này,lúc mua hàng ấy,em thấy anh có liếc mắt vào ngực cô ấy？[lr_]
	[m/re]Nói sao nhỉ,chắc anh chỉ ấn tượng với bộ ngực cô ấy thôi đúng không? 。[p_]
[elsif exp="tf.r==6" ]
	[f/ y=c]Sao em thấy anh có vẻ hứng thú với cô chủ shop đó nhỉ[lr_]
	[m/re]Có khi nào anh thấy cô chủ shop đó đẹp không,này đừng bỏ em nhé…。[p_]
[elsif exp="tf.r==7" ]
	[f/ y=c]Có vẻ hôm trước em nói anh có hứng thú với cô chủ shop đó[lr_]
	[m/re]Nên có khi nào lúc anh ra ngoài vào buổi tối là để gặp cô ấy không?。[p_]
[elsif exp="tf.r==8" ]
	[f/ y=c]Có lúc anh về vào buổi tối[lr_]
	[m/re]Người anh có mùi nước hoa của phụ nữ,anh đã gặp ai à,có tiếp xúc gì không(chắc em ấy đang nhắc đên Autelia)[p_]
[elsif exp="tf.r==9" ]
	[f/ y=c]Anh nghĩ rằng cỡ ngực em như này là đủ không[lr_]
	[m/re]Chắc phải to như cô chủ shop mới làm anh hài lòng nhỉ,à không,em xin lỗi[p_]
[elsif exp="tf.r==10" ]
	[f/ y=c]Không,em không muốn nói về người đó đâu[lr_]
	[m/re](có vẻ như em ấy biết tôi đã ngoại tình với người phụ nữ đó)[p_]
[elsif exp="tf.r==11" ]
	[f/ y=c]Anh à![lr_]
	[m/re]Đừng bỏ rơi em nhé,em không muốn mất anh đâu,híc híc(nhìn như em ấy như muốn khóc ấy)[p_]
[elsif exp="tf.r==12" ]
	[f/]…anh với bà cô chủ shop đó có thân không.[lr_]
	[f/ e=half c=p]Sao lúc nào gặp cũng tán chuyện vậy?。[p_]
[elsif exp="tf.r==13" ]
	[f/ y=c]Anh có quen biết gì với cô chủ shop từ trước không[lr_]
	[f/ e=half c=p]Nhìn hai người có vẻ thân thiết vậy[p_]
[elsif exp="tf.r==14" ]
	[f/ y=c]hừmmmmmm[lr_]
	[m/re]Cảm giác như,....anh yêu 2 người cùng lúc ấy[p_]
[elsif exp="tf.r==15" ]
	[f/ y=c]hừmmmmmm[lr_]
	[m/re]Anh thấy cô chủ shop đó,có hơi bự quá không[p_]
[elsif exp="tf.r==16" ]
	[m/re]Trông cô ấy như có gia đình rồi ấy[lr_]
	[f/ e=cl]Nên anh không làm được gì đâu[p_]
[else]
	[f/ m=s]Cửa hàng của người đó có rất nhiều trang phục tuyệt vời.[lr_]
	[m/re]Có vẻ như cũng có nhiều sản phẩm hiếm lạ.[p_]
[endif][eval exp="f.act.last='c_woman'" ][jump/ tg=*end_talk ]

*ネフィー
[cm][syl]
[if exp="f.sub_chara.Neph>=1" ][else][jump/ tg=*non ][endif]
[if exp="f.commu.Neph>=1" ][else][eval exp="f.commu.Neph=1" ]
    [f/ y=c]Ơ, anh là ai vậy nhỉ?[lr_]
    [f/ m=s]…À, tên của cô phục vụ đó là gì nhỉ.[p_][endif]
[if exp="f.temp_flg.jealous>=4 && f.x_count.sex>=1" ][jump/ tg=*嫉妬 ][endif]

[random n=21][eval exp="f.commu.Neph+=1" ]
[if exp="tf.r==1" ]
    [f/]Lúc nào cũng loạng choạng như vậy mà không làm rơi đồ thật là giỏi.[lr_]
    [m/re]Thật đáng kinh ngạc.[p_]
[elsif exp="tf.r==2" ]
    [f/]Đó là một người hơi lạ lùng, phải không anh?[lr_]
    [f/ e=cl]Tự nhiên theo kiểu gì ấy…[p_]
[elsif exp="tf.r==3" ]
    [f/]Chỉ có một mình cô ấy mặc khác với các nhân viên khác nhỉ.[lr_]
    [m/re]Không biết cô ấy là đặc biệt hay điều này cũng không phải là hiếm nhỉ?[p_]
[elsif exp="tf.r==4" ]
    [f/ m=s]Là người có bím tóc dài đó, phải không anh?[p_]
    [m/re]Dù vậy, em chưa từng thấy tóc cô ấy vướng hoặc đụng vào xung quanh,[lr_]
    [f/ e=cl]chưa thấy xảy ra vấn đề gì cả.[p_]
[elsif exp="tf.r==5" ]
    [f/ m=s]Anh thích nói về phụ nữ nhỉ?[p_]
    [m/re]Dù vậy, cô ấy có hấp dẫn không mà anh hỏi nhiều thế,[lr_]
    [f/ e=cl]mà chắc không có gì đâu nhỉ.[p_]
[elsif exp="tf.r==6" ]
    [f/ m=s]hết cô chủ shop,ông bán hàng,rồi tới cô phục phụ?[p_]
    [m/re]anh có vẻ tò mò về người khác nhiều nhỉ,[lr_]
    [f/ e=half ei=h]ruốt cuộc anh muốn gì đây?.[p_]
[elsif exp="tf.r==7" ]
    [f/ m=s]Cô ấy có bím tóc dài ,người có dáng vẻ mảnh mai,chuẩn kiểu mẫu phụ nữ nhỉ?[p_]
    [m/re]Dù vậy,em vẫn muốn trở thành một người có dáng vẻ như cô ấy ,[lr_]
    [m/re]chắc hợp gu anh nhỉ.[p_]
[elsif exp="tf.r==8" ]
    [f/ m=s]Cô ấy cũng xinh mà nhỉ,vừa xinh vừa tài năng[p_]
    [m/re]Em cũng muốn trở thành một người như cô ấy,[lr_]
    [f/ e=half c=p m=s]Để trở thành vợ anh trong tương lai hì hì.[p_]
[elsif exp="tf.r==9" ]
    [f/ e=half ei=h]Cô ấy cũng xinh mà nhỉ,nên anh mới nhìn cô ấy chằm chằm như vậy chứ,đúng không?[p_]
    [f/ e=half ei=h]Nah,em thấy hết đấy,em thấy anh đôi lúc nhìn cô ấy chằm chằm luôn mà,[lr_]
    [f/ y=c e=half ei=h]đừng làm như thế nữa nhé.[p_]
[elsif exp="tf.r==10" ]
    [f/ m=s]chắc em lớn như cô phục vụ đó mới hợp gu anh nhỉ[p_]
    [f/ e=half ei=h]Anh có vẻ thích cô phục vụ đó mà,[lr_]
    [f/ e=cl]chắc cũng tình tứ lắm nhỉ,à không em xin lỗi.[p_]
[elsif exp="tf.r==11" ]
    [f/ e=half ei=h]Cô ấy cũng xinh mà nhỉ,nên chắc lúc ra ngoài anh cũng gặp cô ấy đúng không?[p_]
    [f/ e=half ei=h]Chắc có hẹn hò gì nhỉ,có lúc về thấy miệng có mùi bánh với cà phê mà[lr_]
    [f/ y=c e=cl]Haizzz,tệ thật đấy.[p_]
[elsif exp="tf.r==12" ]
    [f/ m=s]Anh có vẻ nói nhiều về cô phục vụ đó nhỉ[p_]
    [f/ e=half ei=h]Hay là anh crush cô ấy rồi,[lr_]
    [f/ y=c e=half ei=h]À không,em không cố ý.[p_]
[elsif exp="tf.r==13" ]
    [f/ y=c e=half ei=h]Ngực của cô phục vụ đó chắc đủ để thõa mãn anh nhỉ[p_]
    [f/ e=cl]Em cũng không muốn nói về cô ấy đâu,[lr_]
    [f/ e=cl]mà anh cứ ép nói.[p_]
[elsif exp="tf.r==14" ]
    [m/re]Cô phục vụ đó có dáng vẻ mảnh mai nhỉ[p_]
    [f/ e=cl]Cô ấy có 2 màu mắt lận,[lr_]
    [f/ e=cl]Trông hơi lạ.[p_]
[elsif exp="tf.r==15" ]
    [f/ m=s]Cô ấy có vẻ nhanh nhẹn nhỉ,cảm giác như có kinh nghiệm lâu năm rồi ấy[p_]
    [f/ e=cl]phục vụ mà nhìn như vũ công bale ấy,[lr_]
    [m/re]chắc cô ấy cũng có học nhảy.[p_]
[elsif exp="tf.r==16" ]
    [m/re]Em muốn học nhảy như cô phục vụ đó[p_]
    [m/re]Nhảy giỏi,đẹp,dẻo nữa,[lr_]
    [f/ e=half c=p m=s]Để nhảy cho anh coi nữa chứ hì hì.[p_]
[elsif exp="tf.r==17" ]
    [f/ e=half ei=h]Nhìn như anh tăm tia cả cô phục vụ lẫn cô chủ shop[p_]
    [f/ e=half ei=h]Anh đa tình quá đấy,[lr_]
    [f/ e=cl]Anh chả chung thủy gì hết.[p_]
[elsif exp="tf.r==18" ]
    [f/ e=half c=p m=s]Anh nghĩ rằng liệu em có hấp dẫn bằng cô phục vụ đó không[p_]
    [f/ e=half ei=h]Anh chả yêu em ,anh chả thương em,anh chả chung thủy gì hết,[lr_]
    [f/ e=cl]haizzz,anh thật là.[p_]
[elsif exp="tf.r==19" ]
    [f/ e=half ei=h]Hết cô chủ shop rồi tới cô phục vụ,rốt cuộc anh muốn gì đây[p_]
    [f/ e=cl]Anh thích 2 người cùng lúc hả,[lr_]
    [f/ e=half c=p]Anh thật là,trời ạ,chả biết nói gì luôn.[p_]
[elsif exp="tf.r==20" ]
    [f/ e=half c=p]Anh nói về cô ấy hoài[p_]
    [f/ e=half c=p]anh mê gái thế,[lr_]
    [f/ y=c e=half ei=h]Đừng bỏ em đấy nhé.[p_]
[else]
    [f/ y=c]Làm sao nhỉ… một người có vẻ lảo đảo như say rượu nhưng lại rất kỳ lạ.[lr_]
    [f/]Thế mà không thấy có dấu hiệu mệt mỏi khi nhảy nhót như thế,[lr_]
    [f/ m=s]chưa thấy cô ấy mắc lỗi gì, trông có vẻ rất nhanh nhẹn.[p_]
[endif][eval exp="f.act.last='c_woman'" ][jump/ tg=*end_talk ]

*フェルム
[cm][syl][eval exp="f.act.last='c_フェルム'" ]
[if exp="f.sub_chara.Ferr>=1" ][else][jump/ tg=*non ][endif]
[if exp="f.commu.Ferr>=1" ][else][eval exp="f.commu.Ferr=1" ]
	[f/ y=c]Ừm, đó là ai vậy?[p_]
	[f/]…À, tên của người thương nhân đó là gì nhỉ.[lr_]
	[f/ e=cl]Nhắc mới nhớ, hình như đã được gọi như vậy…[p_]
	[f/]Anh gặp ông ấy khi đi ra ngoài một mình à?[p_]
	[f/ y=c e=cl]Lần tới, em muốn cảm ơn ông ấy đàng hoàng…[lr_]
	[f/ y=c]Nếu lần tới, anh gặp ông ấy mà em không có ở đó, xin hãy giúp em truyền lời cảm ơn được không?[p_]
	[f/ e=cl]Ông ấy đã cứu sống em và đưa em đến chỗ của [name].[lr_]
	[f/ m=s]Hạnh phúc hiện tại của em cũng là nhờ có ông ấy.[p_]
[jump/ tg=*end_talk ][endif]
[random n=15][eval exp="f.commu.Ferr+=1" ]
[if exp="tf.r==1" ]
	[f/]Người thương nhân đó thường xuyên đến thị trấn này nhỉ.[lr_]
	[f/ m=s]Chắc công việc của ông ấy thuận lợi.[p_]
[elsif exp="tf.r==2" ]
	[f/ e=cl]Người thương nhân đó có vẻ đã quen với việc di chuyển đường dài.[lr_]
	[f/ m=s]Chắc là ông ấy thường phải đi xa vì công việc.[p_]
[elsif exp="tf.r==3" ]
	[f/]Ông ấy nhập hàng từ nước ngoài à?[lr_]
	[m/re]Nhớ lại thì, khi ông ấy đưa em đến đây,[r]
	[m/re]em cũng thấy một số hành lý với những chữ mà em không đọc được.[p_]
[elsif exp="tf.r==4" ]
	[f/ e=cl]Ông ấy không thân thiện lắm, nhưng cũng không thô bạo với em.[lr_]
	[f/]Lúc đó em có cảm giác mình giống như một “món hàng”,[r]
	và em đã nghĩ có lẽ em chỉ là một “sản phẩm”.[p_]
	[f/ m=s]Nhưng, ông ấy đã đưa em đến chỗ của [name],[r]
	cho nên chắc là ông ấy đã xem em là con người.[p_]
[elsif exp="tf.r==5" ]
	[f/]Hình như trước đây anh đã từng cứu ông ấy phải không?[lr_]
	[f/ y=c]Ông ấy đã gặp nguy hiểm gì chăng…[p_]
	[f/ e=cl]Ít nhất trong khoảng thời gian em ở cùng với ông ấy,[r]
	em không thấy ông ấy làm việc gì nguy hiểm.[p_]
[elsif exp="tf.r==6" ]
	[f/ e=cl]Ông ấy trông có vẻ hơi đáng sợ.[lr_]
	[f/ m=s]Nhưng, vì ông ấy đã không bỏ rơi em,[r]
	[m/re]nên em nghĩ chắc ông ấy không phải là người xấu.[p_]
[elsif exp="tf.r==7" ]
	[f/ e=cl]Ông ấy không biết có thân với anh không.[lr_]
	[f/ m=s]hai người có vẻ thân thiết phết,không biết có tình cảm gì không[r]
	[f/ y=c e=half c=p m=s]À không,em đùa đấy:)).[p_]
[elsif exp="tf.r==8" ]
	[f/ e=cl]Chắc anh gặp ông ấy khi ra ngoài cx nhiều nhỉ.[lr_]
	[f/ e=half c=p m=s]lâu lâu lại thấy đem rượu về mà,[r]
	[f/ e=half c=p m=s]chắc anh thân lắm nên mới mua rượu ủng hộ đúng không.[p_]
[elsif exp="tf.r==9" ]
	[f/ e=cl]Ông ấy trông có vẻ hơi lớn tuổi nhỉ.[lr_]
	[f/ m=s]mặt nhìn cx hơi nhăn nheo,[r]
	[m/re]ông ấy hút thuốc hơi nhiều.[p_]
[elsif exp="tf.r==10" ]
	[f/ e=cl]Ông thương nhân ấy,anh thích nói nhiều về ổng nhỉ.[lr_]
	[f/ e=half ei=h]Không biết,có phải là anh GAAAAYYYYY không,[r]
	[f/ e=half c=p m=s]À không,em đùa đấy,:))).[p_]
[elsif exp="tf.r==11" ]
	[f/ e=cl]Ông ấy trông có vẻ hơi đáng sợ.[lr_]
	[f/ m=s]Nhưng, vì lí do nào đó trông anh có vẻ thân thiết với ông ấy,[r]
	[f/ e=half ei=h]Không biết là có làm gì chưa.[p_]
[elsif exp="tf.r==12" ]
	[f/ e=cl]ít ra thì ông ấy không làm gì em.[lr_]
	[f/ y=c e=half ei=h]Còn anh thì,.....[r]
	[f/ e=half c=p m=s]Biến em thành cô bé biến thái,đúng rồi chứ còn gì nữa:)).[p_]
[elsif exp="tf.r==13" ]
	[f/ e=cl]Không biết 2 người có qua lại gì với nhau chưa.[lr_]
	[f/ y=c e=half ei=h]Sao có lúc em ngửi miệng anh có mùi tinh trùng nhỉ[r]
	[f/ e=half c=p]Nếu như em nghĩ thì eo,kinh quá đấy.[p_]
[elsif exp="tf.r==14" ]
	[f/ e=half c=p]Anh thực sự là một người có gu lạ đấy.[lr_]
	[f/ e=half c=p]thích ông bán rượu,.....[r]
	[f/ e=half c=p]úi ghe vãi.[p_]
[elsif exp="tf.r==15" ]
	[f/ e=cl]Anh giao lưu với ông bán rượu đó ít thôi nhé.[lr_]
	[f/ y=c e=half ei=h]kẻo bị bệnh truyền nhiễm đấy,.....[r]
	[f/ e=half c=p]Em không muốn anh bị bệnh đâu.[p_]
[endif][jump/ tg=*end_talk ]


;;返答
*嫉妬
[cm][syl][random n=2]
[if exp="tf.r==1" ]
	[f/ e=cl]…Anh thích nói chuyện về những người phụ nữ khác nhỉ.[lr_]
	[m/re]Không, không sao đâu mà.[p_]
[else]
	[f/ e=cl]…Toàn nói về người khác thôi nhỉ.[lr_]
	[m/re]Không, không có gì đâu mà.[p_]
[endif][eval exp="f.act.last='c_嫉妬'" ][jump/ tg=*end_talk ]

*嫉妬>愛してる
[cm][syl][eval exp="f.state.love+=2" ][eval exp="f.t_love+=1" ]
[eval exp="f.act.last='c_嫉妬>愛してる'" ]
	[f/ e=cl]…Em biết mà.[lr_]
	[f/ y=c c=p]…Em cũng yêu anh nhất, [name] ạ.[p_]
[jump/ tg=*end_talk ]

*嫉妬>ごめん
[cm][syl][eval exp="f.act.last='c_嫉妬>ごめん'" ]
	[f/ e=cl]…Có chuyện gì à?[p_]
	[f/ e=cl m=s]…Hì hì[p_]
[jump/ tg=*end_talk ]

;;お菓子
*ケーキ
[jump/ tg=*end_talk ]
*クッキー
[jump/ tg=*end_talk ]
*お菓子
[jump/ tg=*end_talk ]
*アップルパイ
[jump/ tg=*end_talk ]
*パンケーキ
[jump/ tg=*end_talk ]
*チョコケーキ
[jump/ tg=*end_talk ]

*医者
[jump/ tg=*end_talk ]

*おっぱい
[cm][syl][eval exp="f.act.last='c_胸'" ]
[f/ y=c]Chắc [name] cũng cảm thấy hấp dẫn với những người phụ nữ phong phú nhỉ?[lr_]
[f/ y=c e=cl]Mỗi lần gặp nhân viên cửa hàng đó, em lại cảm thấy hơi chạnh lòng…[p_]
[jump/ tg=*end_talk ]

*料理
[cm][syl][random n=3]
[if exp="tf.r==1" ][eval exp="f.act.last='c_料理'" ]
	[f/]Món em làm có hợp khẩu vị không nhỉ?[lr_]
	[f/ m=s]Xin hãy cho em biết sở thích của anh nhé.[p_]
[elsif exp="tf.r==2" ][eval exp="f.act.last='c_料理'" ]
	[f/ m=s]Thỉnh thoảng em có hơi thất bại một chút, nhưng em nghĩ mình học hỏi khá nhanh.[lr_]
	[f/ e=smile m=s]Em sẽ cố gắng nấu ăn ngày càng ngon hơn, hãy chờ đợi nhé.[p_]
[else][eval exp="f.act.last='c_料理'" ]
	[f/ m=s]Em muốn có thể nấu được nhiều món hơn.[lr_]
	[m/re]Nếu [name] muốn ăn gì, em sẽ làm tất cả cho anh♡[p_]
[endif][jump/ tg=*end_talk ]

*えんいー
Vâng, Eniiiii?
…bò phì nhã̃
[jump/ tg=*end_talk ]

*傷跡
[cm][syl][random n=2]
[if exp="tf.r==1" ][eval exp="f.act.last='c_傷跡'" ]
	[f/ e=cl]Chắc chắn là vết thương này sẽ không bao giờ lành lại nhỉ.[lr_]
	[f/ m=s]Nhưng, nếu [name] không để ý thì em cũng không buồn lắm đâu.[p_]
[else][eval exp="f.act.last='c_傷跡'" ]
	[f/ y=c e=cl]Ký ức về khi bị thương này thật mạnh mẽ.[p_]
	[m/re]Nó rất đau, rất đáng sợ,[r]
	em đã cảm thấy có điều gì tồi tệ sẽ xảy ra và không thể ngừng khóc.[p_]
	[f/]Nhưng mà, chuyện đó đã qua rồi.[lr_]
	[f/ e=cl]Em biết rằng chỉ ngồi than khóc thì cũng chẳng ích gì.[p_]
[endif][jump/ tg=*end_talk ]

*ほにゃらら
Vâng?
Honyarara?
…Honyarara?
[jump/ tg=*end_talk ]

;;特殊
*呼び名を変えて
[cm][jump/ st=sys/system tg=*name_call_change ]
*着替えて
[cm][syl]
	[f/ m=s]Vâng, em hiểu rồi.[p_]
	[m/re]Em nên thay đồ nào nhỉ?[p_]
[jump/ st=sys/dress tg=*change_dress ]

*仕事
*仕事をしてる
[if exp="f.act.last=='c_偉い/何かした？'" ][jump/ tg=*偉い/何かした？>仕事 ][endif]
*仕事をしよう
[jump/ tg=*non cond="f.got_dress1.nurse!=1"]
[cm][syl]
[if exp="f.daily.work==1" ][eval exp="f.act.last='c_仕事をしよう/もう閉めた'" ]
	[f/ y=c]À, hồi nãy em đã đóng cửa phòng khám rồi phải không…？[p_]
[jump/ tg=*end_talk ]
[elsif exp="f.act.time>=5" ][eval exp="f.act.last='c_仕事をしよう/もう遅い'" ]
	[f/ y=c]Giờ đã trễ rồi, mở cửa phòng khám cũng không có bệnh nhân đâu…。[p_]
[jump/ tg=*end_talk ][endif]
[jump/ st=talk/room tg=*work ]

*出かけよう
[if exp="f.act.time<=4 && (f.daily.out==0 || f.daily.out=='syl')" ][cm][syl][jump/ st=talk/town tg=*out_choice ][endif]
[jump/ tg=*non ]
*出かけてくる
[if exp="(f.act.time>=5 && f.state.step>=6 || f.act.time<=4) && (f.daily.out==0 || f.daily.out=='syl')" ]
[cm][syl][jump/ st=talk/town tg=*alone ][endif]
[jump/ tg=*non ]

*お茶にしよう
[if exp="f.act.time>=3 && f.act.time<=4 && f.daily.tea==0" ]
[cm][jump/ st=talk/room tg=*tea_menu ][endif]
[jump/ tg=*non ]
*お酒を飲もう
[if exp="f.act.time==6 && f.item.p_wine>=1" ]
[cm][jump/ st=talk/wine tg=*wine ][endif]
[jump/ tg=*non ]

*おやすみ
[if exp="f.act.time<=4" ][jump/ tg=*non ][endif]
[cm][syl]
	[f/]Hôm nay chủ nhân đi ngủ sớm hơn bình thường một chút nhỉ, có phải hôm nay mệt không?[lr_]
	[f/ m=s]Vậy thì em cũng sẽ chuẩn bị đi ngủ ngay đây.[p_]
[jump/ st=talk/room tg=*night ]

*¥e
[_][close][eval exp="f.act.system=1" ][return_menu]

;;特殊_h
*脱いで
[jump/ tg=*non cond="f.state.lust<=50"]
[cm][syl]
[if exp="f.state.lust<=300 && (f.d_dress.type=='onp' && f.d_dress.n=='non' || f.d_dress.type=='up' && f.d_dress_a.n=='non' && f.d_dress_b.n=='non')" ]
	[f/ c=p]Nhưng em đã không mặc quần áo rồi mà...[p_][eval exp="f.act.last='c_脱いで/もう脱いでる'" ][jump/ tg=*end_talk ]
[elsif exp="f.d_under_b.n=='non' && f.d_under_p.n=='non' && (f.d_dress.type=='onp' && f.d_dress.n=='non' || f.d_dress.type=='up' && f.d_dress_a.n=='non' && f.d_dress_b.n=='non')" ]
	[if exp="f.state.lust>=300" ][f/ e=half c=p m=s][else][f/ c=p][endif]
	Dù anh nói vậy, em đã cởi rồi mà...?[p_][eval exp="f.act.last='c_脱いで/もう脱いでる'" ][jump/ tg=*end_talk ]
[endif]

[iscript]
if(f.d_dress.type=='onp'){f.d_dress.n='non', f.d_dress.sub_c=0, f.d_dress.sub_p=0, f.d_dress.slv=0, f.d_dress.h='xxx';}
else{f.d_dress_a.n='non', f.d_dress_a.sub_c=0, f.d_dress_a.sub_p=0, f.d_dress_a.slv=0, f.d_dress_a.h='xxx'
	f.d_dress_b.n='non', f.d_dress_b.sub_c=0, f.d_dress_b.h='xxx';}
if(f.state.lust>300){
f.d_under_b.n='non', f.d_under_b.sub_c=0, f.d_under_b.h=0
f.d_under_p.n='non', f.d_under_p.sub_c=0, f.d_under_p.h=0;}
[endscript]

[if exp="f.state.lust<=300" ]
	[f/ c=p]Bây giờ sao?[lr_]
	[f/ e=cl c=p]Vâng... em hiểu rồi.[p_][set_black][dress_set][wait time=300][hide_black]
	…。[lr_]
	[f/ c=p]Vậy thì... chủ nhân muốn làm gì tiếp theo?[p_]
[elsif exp="f.state.lust<=500" ]
	[f/ c=p]...Vâng.[lr_]
	[set_black][dress_set][under_b_set][under_p_set][wait time=300][hide_black]
	[f/ e=cl m=n]…。[lr_]
	[f/ ei=h m=s]Em đã cởi rồi đó, chủ nhân?[p_]
[else]
	[f/ ei=h]…Vâng♡[lr_]
	[set_black][dress_set][under_b_set][under_p_set][wait time=300][hide_black]
	[f/ e=cl m=n]…。[lr_]
	[f/ y=c e=half ei=h m=s]Em đã cởi rồi… chủ nhân♡[p_]
[endif]
[eval exp="f.act.last='c_脱いで/はい'" ][add_lust_act][jump/ tg=*end_talk ]



*セックス
[if exp="f.state.lust<=100" ][jump/ tg=*non ][endif]
[cm][syl]
[if exp="f.act.time>=4" ][jump/ st=H/Hx_sys tg=*bed ][endif]
[if exp="f.state.lust<=500" ]
	[f/ c=p]Ơ, ngay bây giờ luôn sao?[lr_]
	[m/re]Nhưng trời vẫn chưa tối mà…。[p_]
	[f/ e=cl c=p]Không, em không thấy phiền đâu.[lr_]
	[f/ c=p m=s]Vậy thì vào phòng ngủ nhé…。[p_]
	[jump/ st=H/Hx_sys tg=*bed ]
[else]
	[f/ c=p]Giờ này luôn sao?[p_]
	[f/ c=p m=s]Không, không sao đâu.[lr_]
	[f/ e=half c=p m=s]Lúc nào em cũng sẵn sàng♡[p_]
	[jump/ st=H/Hx_sys tg=*bed ]
[endif]

*淫語を教える
[cm][jump/ st=sys/system tg=*h_word ]


;;オリジナル衣装ボタン
*original_dress
[_][if exp="f.ori_c==1" ][eval exp="f.ori_c=0" ]（Đã tắt hiển thị nút trang phục gốc）[p_]
[else][eval exp="f.ori_c=1" ]（Đã bật hiển thị nút trang phục gốc）[p_][endif]
[eval exp="f.act.system=1" ][return_menu]


;;会話返答
*偉い/何かした？>仕事
[cm][syl]
[random n=2][eval exp="f.act.last='c_偉い/何かした？>仕事'" ]
	[f/]Là công việc à?[p_]
[if exp="tf.r==1" ]
	[f/ m=s]Nhưng em vẫn chưa làm được gì to tát cả,[r]
	em thấy chủ nhân tự làm nhiều thứ một mình thật tuyệt vời.[p_]
[else]
	[f/ m=s]Chuyện nhỏ như vậy mà cũng giúp ích được cho chủ nhân sao.[lr_]
	[f/ e=smile m=s]Em được tặng bộ đồ làm việc, dù chỉ là một hình thức thôi nhưng em thấy vui nếu có thể giúp ích dù chỉ một chút.[p_]
[endif][jump/ tg=*end_talk ]

*家事
[if exp="f.act.last=='c_偉い/何かした？'" ][jump/ tg=*偉い/何かした？>家事 ][endif]
[jump/ tg=*non ]
*偉い/何かした？>家事
[cm][syl][random n=2]
	[f/] Có phải nói về việc nhà không？[p_]
[if exp="tf.r==1" ][eval exp="f.act.last='c_偉い/何かした？>家事'" ]
	[f/ m=s] Hy vọng có thể giảm bớt gánh nặng cho [name] một chút…。[lr_]
	[f/ e=smile m=s] Nếu có việc gì khác ngoài việc giúp đỡ hàng ngày thì hãy nói với em nhé。[p_]
[else][eval exp="f.act.last='c_偉い/何かした？>家事'" ]
	[f/ e=cl] Em nghĩ mình nên có thể giúp ích nhiều hơn nữa…。[lr_]
	[f/] Quả thật, việc nấu ăn là điều cần cải thiện nhiều nhất.[p_]
	[f/ m=s] Nếu có thể nấu nhiều món ăn ngon…[lr_]
	[f/ e=smile c=p m=s] Thì lúc đó anh có khen em nữa không？[p_]
[endif][jump/ tg=*end_talk ]

*偉い/何かした？>可愛い
[cm][syl][random n=2]
	[f/] Ủa…？[lr_]
[if exp="tf.r==1" ][eval exp="f.act.last='c_偉い/何かした？>可愛い'" ]
	[f/ y=c m=s] Cái đó, có phải là việc đáng khen không nhỉ？[lr_]
	[f/ y=c e=smile m=s ] Em rất vui, nhưng không biết nên đáp lại thế nào…。[p_]
[else][eval exp="f.act.last='c_偉い/何かした？>可愛い'" ]
	[f/] Không phải là đã làm gì cả sao？[lr_]
	[f/ e=smile m=s] …Em không rõ lắm nhưng nếu [name] vui thì em cũng thấy vui.[p_]
[endif][jump/ tg=*end_talk ]


*どういたしまして
[if exp="f.act.last=='c_ありがとう/ありがとう'" ][jump/ tg=*ありがとう/ありがとう>どういたしまして ][endif]
[if exp="f.act.last=='c_幸せ？/ありがとう'" ][jump/ tg=*ありがとう/ありがとう>どういたしまして ][endif]
[jump/ tg=*non ]

*ありがとう/ありがとう>どういたしまして
[cm][syl][eval exp="f.act.last='c_ありがとう/ありがとう>どういたしまして'" ]
	[f/ m=s] Vâng. Cảm ơn anh.[lr_]
	[f/ e=cl m=s] Thật sự….[p_]
[jump/ tg=*end_talk ]

*出来てる
[if exp="f.act.last=='c_ありがとう/出来てるかな'" ][jump/ tg=*ありがとう/出来てるかな>出来てる ][endif]
[jump/ tg=*non ]
*ありがとう/出来てるかな>出来てる
[cm][syl][random n=2][eval exp="f.act.last='c_ありがとう/出来てるかな>出来てる'" ]
	[f/ m=s] Thế à？[lr_]
[if exp="tf.r==1" ]
	[m/re] Nhưng em muốn giúp đỡ anh nhiều hơn nữa.[p_]
	[f/ e=smile c=p m=s] Em muốn anh cảm ơn em nhiều hơn nữa….[p_]
[else]
	[m/re] Lý do lớn nhất để em cố gắng là làm anh vui nên…[lr_]
	[f/ e=smile m=s] Nếu anh cảm thấy như vậy thì em rất vui.[p_]
[endif][jump/ tg=*end_talk ]

*お願い
[if exp="f.act.last=='c_助かってる/これからも'" ][jump/ tg=*助かる/これからも>期待してる ][endif]
[jump/ tg=*non ]

*期待してる
[if exp="f.act.last=='c_助かってる/これからも'" ][jump/ tg=*助かる/これからも>期待してる ][endif]
[jump/ tg=*non ]

*助かる/これからも>期待してる
[cm][syl][random n=2][eval exp="f.act.last='c_助かる/これからも>期待してる'" ]
[if exp="tf.r==1" ]
	[f/ e=smile m=s] Vâng, hãy giao cho em.[lr_]
	[f/ m=s][name] nếu anh có việc gì cần nhờ thì đừng ngần ngại nhé.[p_]
[else]
	[f/ m=s] Vâng, hãy mong đợi đi.[lr_]
	[f/ e=smile m=s] Em chắc chắn sẽ giúp anh nhiều hơn nữa.[p_]
[endif][jump/ tg=*end_talk ]

*もう十分
[if exp="f.act.last=='c_助かってる/これからも' || f.act.last=='c_助かってる/もっと頑張る'" ][jump/ tg=*助かる/これからも>十分 ][endif]
[jump/ tg=*non ]
*助かる/これからも>十分
[cm][syl][random n=2][eval exp="f.act.last='c_助かる/これからも>十分'" ]
	[f/] Thế à？[p_]
[if exp="tf.r==1" ]
	[f/ e=cl] …Không. Không phải như vậy đâu.[lr_]
	[f/ m=s] Em nghĩ chắc chắn vẫn còn nhiều việc có thể làm.[p_]
[else]
	[f/ m=s] Không, nhưng hãy để em cố gắng thêm một chút nữa.[lr_]
	[m/re][name] sẽ không làm phiền anh đâu.[p_]
[endif][jump/ tg=*end_talk ]

;*助かる/これからも>ありがとう
[cm][syl][jump/ tg=*non ]
;[if exp="f.act.last=='c_助かってる/これからも' || f.act.last=='c_助かってる/もっと頑張る'" ][else][jump/ tg=*non ][endif]
;[eval exp="f.act.last='c_'" ][random n=2]
;[if exp="tf.r==1" ]
;[else]
;[endif][jump/ tg=*end_talk ]

*良かった
[if exp="f.act.last=='c_楽しい？/はい'" ][jump/ tg=*楽しい？/はい>良かった ][endif]
[if exp="f.act.last=='c_幸せ？/ありがとう' || f.act.last=='c_幸せ？/一緒だから'" ][jump/ tg=*幸せ？/はい>良かった ][endif]
[if exp="f.act.last=='c_元気？/はい'" ][jump/ tg=*元気？/はい>良かった ][endif]
[if exp="f.act.last=='c_無理してない？/はい'" ][jump/ tg=*無理してない？/はい>良かった ][endif]
[jump/ tg=*non ]

*楽しい？/はい>良かった
[cm][syl][jump/ tg=*non ]
;[eval exp="f.act.last='c_'" ][random n=2]
;[if exp="tf.r==1" ]
;[else]
;[endif][jump/ tg=*end_talk ]

*無理してない？/はい>良かった
[cm][syl][random n=2][eval exp="f.act.last='c_無理してない？/はい>良かった'" ]
[if exp="tf.r==1" ]
	[f/ m=s]Em nghĩ sức khỏe đã được cải thiện hơn so với trước đây, nên anh không cần phải lo lắng quá đâu.[lr_]
	[f/ e=smile m=s][name] rất vui khi được anh coi trọng như vậy.[p_]
[else]
	[f/ m=s]Có thể em trông có vẻ mệt, nhưng [r]
	em chỉ đang vui vẻ và hơi quá nhiệt tình thôi, nên đừng lo lắng nhé.[p_]
[endif][jump/ tg=*end_talk ]

*幸せ？/はい>良かった
[cm][syl]
[jump/ tg=*non ]
;[eval exp="f.act.last='c_'" ][random n=2]
;[if exp="tf.r==1" ]
;[else]
;[endif][jump/ tg=*end_talk ]

*こっちも楽しい
[if exp="f.act.last=='c_楽しい？/はい'" ][jump/ tg=*楽しい？/はい>こっちも楽しい ][endif]
[jump/ tg=*non ]
*楽しい？/はい>こっちも楽しい
[cm][syl][random n=2][eval exp="f.act.last='c_楽しい？/はい>こっちも楽しい'" ]
[if exp="tf.r==1" ]
	[f/ m=s]Vậy sao?[lr_]
	[f/ e=smile m=s][name] thật sự hạnh phúc khi được cùng nhau tận hưởng khoảng thời gian này.[p_]
[else]
	[f/ m=s]Thật tốt khi nghe điều đó.[p_]
	[f/ e=cl][name] rất tốt bụng nên thỉnh thoảng em cảm thấy anh đang cố gắng làm theo ý mình.[lr_]
	[f/ e=smile m=s]Nghe anh nói vậy làm em yên tâm.[p_]
[endif][jump/ tg=*end_talk ]

*楽しい？/はい>嬉しい
[cm][syl][jump/ tg=*non ]
;[eval exp="f.act.last='c_'" ][random n=2]
;[if exp="tf.r==1" ]
;[else]
;[endif][jump/ tg=*end_talk ]


*幸せ？/はい>こっちも幸せ
;[cm][syl][jump/ tg=*non ]
;[eval exp="f.act.last='c_'" ][random n=2]
;[if exp="tf.r==1" ]
;[else]
;[endif][jump/ tg=*end_talk ]

*幸せ？/はい/ありがとう>どういたしまして
;[cm][syl][jump/ tg=*non ]
;[eval exp="f.act.last='c_'" ][random n=2]
;[if exp="tf.r==1" ]
;[else]
;[endif]
;[jump/ tg=*end_talk ]

*こちらこそ
[if exp="f.act.last=='c_幸せ？/ありがとう'" ][jump/ tg=*幸せ？/ありがとう>こちらこそ ][endif]
[jump/ tg=*non ]
*幸せ？/ありがとう>こちらこそ
[cm][syl][eval exp="f.act.last='c_幸せ？/ありがとう>こちらこそ'" ]
	[f/ e=cl m=s][name] có vẻ như em thực sự nghĩ như vậy.[p_]
	[f/]Vì vậy, "Không có gì" có lẽ là câu trả lời đúng, nhưng…[lr_]
	[f/ e=smile m=s]Thế nhưng em muốn nói lại "Cảm ơn anh", [name].[p_]
[jump/ tg=*end_talk ]

*大丈夫
*安心して
[if exp="f.act.last=='c_ありがとう/出来てるかな'" ][jump/ tg=*ありがとう/出来てるかな>大丈夫 ][endif]
[if exp="f.act.last=='c_幸せ？/怖いぐらい'" ][jump/ tg=*幸せ？/怖いぐらい>大丈夫 ][endif]
[jump/ tg=*non ]

*幸せ？/怖いぐらい>大丈夫
[eval exp="f.act.last='c_幸せ？/怖いぐらい>大丈夫'" ]
[if exp="f.state.love>=1500" ][jump/ tg=*幸せ？/怖いぐらい>大丈夫b ][endif]
[cm][syl]
	[f/ m=s]…vâng, đúng vậy.[lr_]
	[f/ e=smile m=s][name] có mặt ở đây thì sẽ không có gì đáng sợ cả.[p_]
[jump/ tg=*end_talk ]
*幸せ？/怖いぐらい>大丈夫b
[cm][syl][random n=2]
[if exp="tf.r==1" ]
	[f/ m=s]Vâng. Cảm ơn anh.[p_]
	[m/re]Nhưng em không nghĩ nghiêm trọng đến vậy đâu.[lr_]
	[f/ e=smile m=s][name] có mặt ở đây thì sẽ không có gì đáng sợ cả.[p_]
[else]
	[f/ m=s]Đúng vậy.[lr_]
	[f/ e=smile m=s][name] có mặt ở đây thì sẽ không có gì phải sợ cả nhỉ.[p_]
[endif][jump/ tg=*end_talk ]

;幸せ？>怖いぐらい>慣れるよ
*慣れるよ
[if exp="f.act.last=='c_幸せ？/怖いぐらい'" ][jump/ tg=*幸せ？/怖いぐらい>慣れるよ ][endif]
[jump/ tg=*non ]
*幸せ？/怖いぐらい>慣れるよ
[cm][syl][random n=2][eval exp="f.act.last='c_幸せ？/怖いぐらい>慣れるよ'" ]
[if exp="tf.r==1" ]
	[f/]Có phải vậy không?[lr_]
	[f/ e=cl]Em đã quen rồi… liệu có ổn không nhỉ.[p_]
[else]
	[f/ y=c e=cl]Nếu quen thì sẽ lại trở nên đáng sợ.[p_]
	[f/ y=c]…À, xin lỗi, [lr_]
	[f/ m=s]Nghĩ tiêu cực như vậy là không tốt nhỉ.[p_]
[endif][jump/ tg=*end_talk ]

*思いついたら言って
[if exp="f.act.last=='c_欲しいもの/特に'" ][jump/ tg=*欲しいもの/特に>思いついたら ][endif]
[jump/ tg=*non ]
*欲しいもの/特に>思いついたら
[cm][syl][random n=2][eval exp="f.act.last='c_欲しいもの/特に>思いついたら'" ]
	[f/ m=s]Em đã hiểu rồi.[p_]
	[f/ e=cl]Nhưng, em đã nhận được chỗ ngủ, đồ ăn, và cả quần áo rồi…[lr_]
	[f/ y=c]Em không nghĩ ra điều gì khác mà mình muốn nữa…[p_]
[jump/ tg=*end_talk ]

*欲しいもの/ぎゅって>する
[cm][random n=3][eval exp="f.act.last='c_欲しいもの/ぎゅって>する'" ]
[_][f/ m=sn]（Ôm Sylvie vào lòng[p_]
[syl][if exp="tf.r==1" ]
	[f/ e=smile m=s]Hihi…♡[lr_]
	[f/ c=p m=s]Cảm ơn anh, [name]♡[p_]
[elsif exp="tf.r==2" ]
	[f/ c=p m=s][name]♡[lr_]
	[f/ e=smile c=p m=s]Đây là điều em luôn muốn♡[p_]
[else]
	[f/ e=cl c=p]Ừm…[lr_]
	[f/ c=p m=s]Với điều này, chỉ cần vậy thôi là em đã hạnh phúc…♡[p_]
[endif][jump/ tg=*end_talk ]

*そうじゃない
*違う
[if exp="f.act.last=='c_欲しいもの/ぎゅって'" ][jump/ tg=*欲しいもの/ぎゅって>違う ][endif]
[jump/ tg=*non ]
*欲しいもの/ぎゅって>違う
[cm][syl][eval exp="f.act.last='c_欲しいもの/ぎゅって>違う'" ]
	[f/ e=cl]Ừm, vậy thì chắc là không có gì đặc biệt nhỉ.[lr_]
	[f/ m=s]Điều em mong muốn bây giờ chỉ là được ở bên [name] thôi.[p_]
[jump/ tg=*end_talk ]


;;end
*non
[_][eval exp="f.act.system=1" ][return_menu]

*end_talk
[_][eval exp="f.temp_flg.commu_c+=1" ]
[eval exp="f.daily.communicate+=1" ]

[if exp="f.daily.communicate==3" ][eval exp="f.daily.communicate=0" ]
[eval exp="f.daily.talk+=1" ][endif]
[if exp="f.temp_flg.commu_c>=3" ][eval exp="f.temp_flg.commu_c=0" ][eval exp="f.act.time+=1" ][endif]
[if exp="f.act.last=='c_woman'" ][eval exp="f.temp_flg.jealous+=1" ][else][eval exp="f.temp_flg.jealous=0" ][endif]

[if exp="f.act.last_tf=='sel_comu'" ][eval exp="f.act.last_tf=0" ][set_time][jump/ st=talk/c_words tg=*select_commu ]
[else][return_menu][endif]
