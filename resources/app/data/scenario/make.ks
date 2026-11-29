;このファイルは削除しないでください！
;
;make.ks はデータをロードした時に呼ばれる特別なKSファイルです。
;Fixレイヤーの初期化など、ロード時点で再構築したい処理をこちらに記述してください。
;

*game_ver_reload
[macro name="game_ver_reload"]
;[call storage="ALL/combine/AB.ks" ][call storage="ALL/combine/AB_Ex.ks" ][call storage="ALL/combine/FreeGames.ks" ]
[call storage="ALL/combine/TF.ks" ]
;make_reload時のみ===
[if exp="mp.re=='load'" ]
	[call storage="first.ks" target="*plugin"][eval exp="sf.playing=f.g_info.playing" ]
	[eval exp="f.g_state.ver=sf.system_ver.TF" cond="sf.playing=='TeachingFeeling'" ]
	[fol_st_reload][dialog_set][reset_shortcut]
[endif]
[endmacro]

[eval exp="f.g_state.awake='awake'" ]
;make.ks はロード時にcallとして呼ばれるため、return必須です。
[return]

