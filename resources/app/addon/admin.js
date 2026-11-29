/* ============================================================
   Teaching Feeling - Bảng Quản Trị (Admin Panel) + God Mode
   Bản mod tiếng Việt
   ============================================================ */
(function () {
  "use strict";

  var GOD_TIMER = null;
  var godMode = false;

  function kag() {
    return window.TYRANO && window.TYRANO.kag ? window.TYRANO.kag : null;
  }
  function F() {
    var k = kag();
    return k && k.stat ? k.stat.f : null;
  }
  function SF() {
    var k = kag();
    return k && k.variable ? k.variable.sf : null;
  }

  /* ---------------- CSS ---------------- */
  var CSS = [
    "#adm-btn{position:fixed;right:14px;bottom:14px;z-index:2147483000;width:44px;height:44px;",
    "border-radius:50%;background:linear-gradient(145deg,#7c5cff,#4b2fd6);color:#fff;font:700 20px/44px Arial;",
    "text-align:center;cursor:pointer;box-shadow:0 6px 18px rgba(0,0,0,.45);user-select:none;opacity:.85}",
    "#adm-btn:hover{opacity:1}",
    "#adm-panel{position:fixed;z-index:2147483001;top:60px;right:24px;width:430px;max-height:82vh;overflow:auto;",
    "background:rgba(18,18,26,.96);color:#e9e9f2;border:1px solid #3b3550;border-radius:14px;",
    "box-shadow:0 18px 50px rgba(0,0,0,.6);font:14px/1.45 'Segoe UI',Arial,sans-serif;display:none;user-select:none}",
    "#adm-panel.show{display:block}",
    "#adm-head{display:flex;align-items:center;justify-content:space-between;padding:12px 14px;cursor:move;",
    "background:linear-gradient(90deg,#3a2b78,#241a4d);border-radius:13px 13px 0 0;border-bottom:1px solid #3b3550}",
    "#adm-head b{font-size:15px;letter-spacing:.4px}",
    "#adm-close{cursor:pointer;padding:2px 8px;border-radius:6px;background:#5a2b3a;color:#fff}",
    "#adm-tabs{display:flex;flex-wrap:wrap;gap:4px;padding:10px 10px 0}",
    ".adm-tab{flex:1 1 auto;text-align:center;padding:7px 6px;border-radius:8px 8px 0 0;background:#232030;",
    "cursor:pointer;font-size:12.5px;color:#b9b4cc}",
    ".adm-tab.on{background:#3a2b78;color:#fff}",
    ".adm-body{padding:12px 14px 16px}",
    ".adm-row{display:flex;align-items:center;gap:8px;margin:7px 0}",
    ".adm-row label{flex:0 0 128px;color:#b9b4cc;font-size:12.5px}",
    ".adm-row input[type=number],.adm-row input[type=text],.adm-row select{flex:1;min-width:0;background:#0e0d14;",
    "color:#fff;border:1px solid #3b3550;border-radius:7px;padding:5px 7px;font-size:13px}",
    ".adm-row input[type=range]{flex:1}",
    ".adm-row .v{flex:0 0 58px;text-align:right;color:#a89cff;font-variant-numeric:tabular-nums}",
    ".adm-btn{display:inline-block;margin:4px 4px 0 0;padding:7px 11px;border-radius:8px;cursor:pointer;",
    "background:#2c2740;border:1px solid #423a63;color:#e9e9f2;font-size:12.5px}",
    ".adm-btn:hover{background:#3a2b78}",
    ".adm-btn.primary{background:linear-gradient(145deg,#7c5cff,#4b2fd6);border-color:#7c5cff}",
    ".adm-btn.danger{background:#5a2b3a;border-color:#7b3b4f}",
    ".adm-hint{color:#8e88a8;font-size:11.5px;margin:6px 0 2px}",
    ".adm-sep{height:1px;background:#3b3550;margin:12px 0}",
    ".adm-live{display:flex;gap:10px;flex-wrap:wrap;background:#100f18;border:1px solid #2e2a44;",
    "border-radius:9px;padding:8px 10px;font-size:12px;color:#cfc9e6}",
    ".adm-live span b{color:#a89cff}",
    ".adm-console{width:100%;box-sizing:border-box;background:#0b0a11;color:#7ef0a2;border:1px solid #3b3550;",
    "border-radius:7px;padding:7px;font:12px Consolas,monospace;resize:vertical;min-height:52px}",
    ".adm-out{font:11.5px Consolas,monospace;color:#8e88a8;margin-top:6px;word-break:break-all}",
    ".adm-god{padding:8px 10px;border-radius:9px;background:#17251a;border:1px solid #2d5136;",
    "display:flex;align-items:center;gap:8px;margin-bottom:10px}",
    ".adm-god.on{background:#1d3324;border-color:#3f7a4d;box-shadow:0 0 12px rgba(70,200,110,.25)}",
    ".adm-god input{transform:scale(1.25);cursor:pointer}",
    ".adm-god b{color:#7ef0a2}",
    "#adm-whisper{position:fixed;left:18px;bottom:20px;z-index:2147482999;max-width:420px;padding:9px 13px;",
    "border-radius:14px 14px 14px 3px;background:rgba(70,22,48,.92);border:1px solid #8a3f66;color:#ffd9ea;",
    "font:13.5px/1.45 'Segoe UI',Arial;box-shadow:0 8px 26px rgba(0,0,0,.5);opacity:0;transition:opacity .45s;",
    "pointer-events:none}",
    "#adm-whisper b{color:#ff8ec4;display:block;font-size:11px;letter-spacing:.6px;margin-bottom:2px}",
    "#adm-gate{position:fixed;inset:0;z-index:2147483600;background:rgba(6,4,10,.82);display:flex;",
    "align-items:center;justify-content:center}",
    ".adm-gate-box{width:520px;max-width:92vw;background:#15121f;border:1px solid #4a2a5e;border-radius:16px;",
    "padding:22px 24px;color:#efe9f7;font:14px/1.55 'Segoe UI',Arial;box-shadow:0 24px 70px rgba(0,0,0,.7)}",
    ".adm-gate-title{font-weight:700;font-size:15px;color:#ff9ecb;letter-spacing:.5px;margin-bottom:10px}",
    ".adm-gate-body{color:#d6cfe6}",
    ".adm-gate-dots{margin:14px 0 4px;color:#ff6fae;letter-spacing:6px;font-size:13px}",
    ".adm-gate-row{display:flex;gap:10px;justify-content:flex-end;margin-top:14px}"
  ].join("");

  /* ---------------- helpers ---------------- */
  function el(tag, attrs, html) {
    var e = document.createElement(tag);
    if (attrs) for (var k in attrs) e.setAttribute(k, attrs[k]);
    if (html !== undefined) e.innerHTML = html;
    return e;
  }

  function num(label, get, set, min, max, step) {
    var row = el("div", { class: "adm-row" });
    var lb = el("label", null, label);
    var inp = el("input", { type: "number", min: min, max: max, step: step || 1 });
    inp.value = get() != null ? get() : 0;
    inp.addEventListener("change", function () {
      var v = parseFloat(inp.value);
      if (isNaN(v)) v = 0;
      set(v);
      refreshLive();
    });
    row.appendChild(lb); row.appendChild(inp);
    return row;
  }

  function slider(label, get, set, min, max) {
    var row = el("div", { class: "adm-row" });
    var lb = el("label", null, label);
    var r = el("input", { type: "range", min: min, max: max, step: 1 });
    var out = el("span", { class: "v" }, "0");
    r.value = get() != null ? get() : 0;
    out.textContent = r.value;
    r.addEventListener("input", function () {
      out.textContent = r.value;
      set(parseInt(r.value, 10));
      refreshLive();
    });
    row.appendChild(lb); row.appendChild(r); row.appendChild(out);
    return row;
  }

  function btn(label, fn, cls) {
    var b = el("span", { class: "adm-btn" + (cls ? " " + cls : "") }, label);
    b.addEventListener("click", function () { try { fn(); } catch (e) { console.error(e); } refreshLive(); });
    return b;
  }

  function setDeep(obj, path, v) {
    if (!obj) return;
    var parts = path.split(".");
    var o = obj;
    for (var i = 0; i < parts.length - 1; i++) {
      if (!o[parts[i]]) o[parts[i]] = {};
      o = o[parts[i]];
    }
    o[parts[parts.length - 1]] = v;
  }
  function getDeep(obj, path) {
    if (!obj) return undefined;
    var parts = path.split(".");
    var o = obj;
    for (var i = 0; i < parts.length; i++) {
      if (o == null) return undefined;
      o = o[parts[i]];
    }
    return o;
  }

  var unlockTables = {
    got_dress1: ["ribbon", "onepiece", "seiso", "wafuku", "maid", "nurse", "peacock", "yin", "gara_onp", "reijou", "alice"],
    got_dress2: ["hanako", "blazer", "sailor_l", "sailor_s", "Yshirt_l", "Yshirt_s"],
    got_dress3: ["skirt_s", "skirt_l", "skirt_check_s", "skirt_check_l", "genes_l", "genes_m", "pants_m"],
    got_dress2x: ["bdoll_a", "bdoll_b"],
    got_dress3x: ["genes_s"],
    got_pin: ["egg", "flower", "star", "heart", "clover", "skull"],
    got_ribbon: ["bold", "bees", "shsh"],
    got_glasses: ["round", "rectangle", "half", "square", "circle_l", "circle_s"],
    got_eri: ["Y_eri", "frill", "acc_bold", "acc_juel", "acc_tie_s", "acc_thin", "hanako"],
    got_kata: ["epr", "muff", "muff_check", "peacock"],
    got_hat: ["kemo", "catu", "catu_stripe", "casquette", "silk", "race"],
    got_socks: ["simple_m", "simple_l", "stripe", "suke_l"],
    got_under: ["stripe", "marble", "race", "swim_m", "swim_m_smsm", "race_xs"],
    got_under_x: ["swim_s", "swim_xs", "swim_s_smsm", "race_xs"]
  };

  function unlockAll() {
    var f = F(); if (!f) return;
    for (var k in unlockTables) {
      if (!f[k]) f[k] = {};
      unlockTables[k].forEach(function (n) { f[k][n] = 1; });
    }
    toast("Đã mở khóa toàn bộ trang phục & phụ kiện.");
  }

  function unlockMemory() {
    var f = F(); if (!f) return;
    f.h_memory = { xxx1: 1, xxx2: 1, xxx3: 1, morning: 3, forest: 3, mouth: 3, nurse: 2, drunk: 2, missional: 1 };
    if (!f.x_count) f.x_count = {};
    f.x_count.self = Math.max(f.x_count.self || 0, 2);
    toast("Đã mở khóa toàn bộ hồi tưởng.");
  }

  function maxAll() {
    var f = F(); if (!f) return;
    if (!f.state) return;
    f.state.love = 3000;
    f.state.lust = 1000;
    f.state.step = 6;
    f.state.mood = "lust";
    f.state.sexless = 0;
    if (f.intro) f.intro.trust = 100;
    if (f.temp_flg) f.temp_flg.jealous = 0;
    toast("Đã đặt chỉ số lên mức tối đa.");
  }

  function applyGod() {
    var f = F();
    if (!f || !f.state) return;
    f.state.love = Math.max(f.state.love || 0, 2500);
    f.state.lust = Math.max(f.state.lust || 0, 700);
    f.state.step = 6;
    f.state.sexless = 0;
    if (f.temp_flg) f.temp_flg.jealous = 0;
    if (f.intro) f.intro.trust = Math.max(f.intro.trust || 0, 100);
  }

  /* ---------------- chế độ cực dâm (xuất thẳng lên thanh chat chính) ---------------- */
  var LEWD_LINES = [
    "Ưm… {name} ơi, dưới này của em lại ướt nhẹp hết rồi… anh đút vào ngay đi mà…♡",
    "Haa… chỉ cần nhìn mặt {name} thôi là âm vật của em đã giật liên hồi rồi…",
    "{name}… hôm nay đừng cho em mặc quần lót nữa nhé, để anh muốn chịch lúc nào cũng tiện…♡",
    "Nước dâm chảy ướt đẫm cả đùi em rồi… {name} mau liếm sạch hoặc đâm nát chỗ đó của em đi…",
    "Trong đầu em bây giờ chẳng nghĩ được gì ngoài con cặc nóng hổi của {name} cả…♡",
    "Ư… tử cung của em cứ thắt lại từng cơn, thèm được {name} bắn đầy tinh trùng vào trong…",
    "{name} à… dùng em như cái lỗ xả dục vọng của anh đi, em chịu được hết mà…♡",
    "Haa… đầu ti em cứng ngắc rồi này, {name} véo mạnh hay bú nó đi anh…",
    "Em muốn dạng rộng hai chân ra cho {name} ngắm nhìn cái lồn dâm đãng đang co bóp này…♡",
    "Nếu {name} không mau làm tình với em, chắc em phải tự móc ngay trước mặt anh mất…",
    "Mùi của {name} làm em nứng điên lên được… đè em xuống giường ngay bây giờ đi anh…♡",
    "Lỗ nhỏ của em lúc nào cũng mở sẵn chờ {name} đâm lút cán vào tận đáy…",
    "Ưm… em muốn ngậm trọn thứ to lớn của {name} trong miệng rồi nuốt hết không chừa giọt nào…♡",
    "Cơ thể dâm tiện này sinh ra chỉ để phục vụ cho {name} thôi… hãy làm em sướng đến ngất đi anh…",
    "Em xấu hổ lắm… nhưng mà cái lồn dâm của em lại ướt sũng đòi {name} mất rồi…♡",
    "{name}… mau biến em thành con điếm nhỏ của riêng anh đi… em thèm lắm rồi…♡"
  ];

  var whisperTimer = null, whisperTypeTimer = null;

  function writeToGameChat(line) {
    var k = window.TYRANO && window.TYRANO.kag;
    if (!k || !window.$) return false;
    if (k.stat && k.stat.is_adding_text) return false;

    var $inner = typeof k.getMessageInnerLayer === "function" ? k.getMessageInnerLayer() : null;
    if (!$inner || !$inner.length || !$inner.is(":visible")) {
      $inner = window.$(".message1_fore .message_inner:visible, .message0_fore .message_inner:visible").first();
    }
    if (!$inner || !$inner.length || !$inner.is(":visible")) return false;

    // Cập nhật tên người nói trên thanh chat gốc
    var $nameArea = window.$(".chara_name_area");
    if ($nameArea.length) $nameArea.text("Sylvie");

    var font = (k.stat && k.stat.font) || {};
    var color = font.color ? ("#" + String(font.color).replace(/^0x|^#/, "")) : "#ffffff";
    var shadowCol = font.shadow ? ("#" + String(font.shadow).replace(/^0x|^#/, "")) : "#8e9394";

    var $p = $inner.find("p").first();
    if (!$p.length) $p = window.$("<p></p>").appendTo($inner);

    var $span = window.$('<span class="current_span"></span>').css({
      color: color,
      fontSize: font.size ? (font.size + "px") : "",
      fontFamily: font.face || "",
      textShadow: "1px 1px 2px " + shadowCol
    });

    clearInterval(whisperTypeTimer);
    $p.empty().append($span);

    var idx = 0;
    whisperTypeTimer = setInterval(function () {
      if ((k.stat && k.stat.is_adding_text) || !$span.closest("body").length) {
        clearInterval(whisperTypeTimer);
        return;
      }
      idx++;
      $span.text(line.slice(0, idx));
      if (idx >= line.length) {
        clearInterval(whisperTypeTimer);
      }
    }, 24);
    return true;
  }

  function startWhisper() {
    if (whisperTimer) return;
    // Xóa hộp thoại nổi cũ nếu còn tồn tại
    var oldBox = document.getElementById("adm-whisper");
    if (oldBox && oldBox.parentNode) oldBox.parentNode.removeChild(oldBox);

    whisperTimer = setInterval(function () {
      var f = F();
      if (!f || !f.g_config || !f.g_config.lewd_mode || !f.count || !(f.count.day > 0)) return;
      var panel = document.getElementById("adm-panel");
      if (panel && panel.classList.contains("show")) return;

      var callName = (f.name && f.name.call) ? f.name.call : "Chủ nhân";
      var raw = LEWD_LINES[Math.floor(Math.random() * LEWD_LINES.length)];
      var line = raw.replace(/\{name\}/g, callName);
      writeToGameChat(line);
    }, 11000);
  }


  function lewdGate(cb) {
    var step = 1;
    var titles = ["", "CẢNH BÁO 18+ — BƯỚC 1/3", "XÁC NHẬN — BƯỚC 2/3", "XÁC NHẬN CUỐI — BƯỚC 3/3"];
    var bodies = ["",
      "Chế độ CỰC DÂM chứa nội dung người lớn ở mức cao nhất. Toàn bộ lời thoại của Sylvie sẽ mang màu sắc dâm dục.",
      "Độ dâm sẽ được đẩy lên tối đa và không tự giảm. Một số tình huống trong game sẽ trở nên rất quyết liệt.",
      "Đây là lần xác nhận cuối cùng. Khi bấm KÍCH HOẠT, bạn tự chịu trách nhiệm về nội dung mình sẽ xem."];
    var wrap = el("div", { id: "adm-gate" });
    var box = el("div", { class: "adm-gate-box" });
    wrap.appendChild(box);
    document.body.appendChild(wrap);

    function render() {
      box.innerHTML = "";
      box.appendChild(el("div", { class: "adm-gate-title" }, titles[step]));
      box.appendChild(el("div", { class: "adm-gate-body" }, bodies[step]));
      var dots = el("div", { class: "adm-gate-dots" }, "");
      for (var i = 1; i <= 3; i++) dots.textContent += (i <= step ? "●" : "○");
      box.appendChild(dots);
      var row = el("div", { class: "adm-gate-row" });
      var yes = el("span", { class: "adm-btn primary" }, step < 3 ? "Tiếp tục" : "KÍCH HOẠT");
      yes.addEventListener("click", function () {
        if (step < 3) { step++; render(); }
        else { wrap.remove(); if (cb) cb(); }
      });
      var no = el("span", { class: "adm-btn" }, "Hủy");
      no.addEventListener("click", function () { wrap.remove(); });
      row.appendChild(yes); row.appendChild(no);
      box.appendChild(row);
    }
    render();
  }

  function enableLewd(cb) {
    lewdGate(function () {
      var f = F();
      if (f && f.g_config) {
        f.g_config.lewd_mode = 1;
        f.g_config.H_setting = 5;
        f.g_config.x_speak = 1;
        if (f.state) { f.state.lust = Math.max(f.state.lust || 0, 300); f.state.mood = "lust"; }
      }
      startWhisper();
      toast("CHẾ ĐỘ CỰC DÂM: BẬT");
      refreshLive();
      if (cb) cb();
    });
  }

  function disableLewd() {
    var f = F();
    if (f && f.g_config) {
      f.g_config.lewd_mode = 0;
      if (f.g_config.H_setting >= 5) f.g_config.H_setting = 4;
    }
    toast("Đã tắt chế độ cực dâm.");
    refreshLive();
  }

  function playEnding(target) {
    var k = kag(); if (!k) return;
    var p = document.getElementById("adm-panel");
    if (p) p.classList.remove("show");
    try {
      k.ftag.startTag("jump", { storage: "TF/sys/ending.ks", target: target });
    } catch (e) { toast("Không thể mở kết thúc: " + e.message); }
  }

  var liveBox, toastBox;
  function refreshLive() {
    var f = F(); if (!liveBox) return;
    if (!f || !f.state) { liveBox.innerHTML = "<span>Chưa vào trò chơi…</span>"; return; }
    liveBox.innerHTML =
      "<span>Tình cảm: <b>" + (f.state.love | 0) + "</b></span>" +
      "<span>Dâm: <b>" + (f.state.lust | 0) + "</b></span>" +
      "<span>Bước: <b>" + (f.state.step | 0) + "</b></span>" +
      "<span>Tâm trạng: <b>" + (f.state.mood || "-") + "</b></span>" +
      "<span>Ngày: <b>" + (f.count ? f.count.day : "-") + "</b></span>";
  }

  function toast(msg) {
    if (!toastBox) return;
    toastBox.textContent = msg;
    toastBox.style.opacity = "1";
    clearTimeout(toastBox._t);
    toastBox._t = setTimeout(function () { toastBox.style.opacity = "0"; }, 1800);
  }

  /* ---------------- build panel ---------------- */
  function build() {
    if (document.getElementById("adm-panel")) return;

    var style = el("style"); style.textContent = CSS; document.head.appendChild(style);

    var floatBtn = el("div", { id: "adm-btn", title: "Bảng quản trị (F3)" }, "⚙");
    floatBtn.addEventListener("click", toggle);
    document.body.appendChild(floatBtn);

    var p = el("div", { id: "adm-panel" });
    var head = el("div", { id: "adm-head" });
    head.appendChild(el("b", null, "⚙ BẢNG QUẢN TRỊ"));
    var close = el("span", { id: "adm-close" }, "✕");
    close.addEventListener("click", toggle);
    head.appendChild(close);
    p.appendChild(head);

    var tabs = el("div", { id: "adm-tabs" });
    var body = el("div", { class: "adm-body" });
    p.appendChild(tabs); p.appendChild(body);

    var pages = {};
    ["Nhân vật", "Vật phẩm", "Trang phục", "Ký ức", "Chế độ", "Tùy chọn", "Lệnh"].forEach(function (name, i) {
      var t = el("div", { class: "adm-tab" + (i === 0 ? " on" : "") }, name);
      t.addEventListener("click", function () {
        Array.prototype.forEach.call(tabs.children, function (c) { c.classList.remove("on"); });
        t.classList.add("on");
        for (var k in pages) pages[k].style.display = "none";
        pages[name].style.display = "block";
        refreshLive();
      });
      tabs.appendChild(t);

      var pg = el("div");
      pg.style.display = i === 0 ? "block" : "none";
      body.appendChild(pg);
      pages[name] = pg;
    });

    liveBox = el("div", { class: "adm-live" }, "<span>Đang tải…</span>");
    body.insertBefore(liveBox, body.firstChild);

    toastBox = el("div", { class: "adm-hint", style: "color:#7ef0a2;min-height:16px" }, "");
    body.appendChild(toastBox);

    /* ---------- page: Nhân vật ---------- */
    var pg1 = pages["Nhân vật"];

    var godWrap = el("div", { class: "adm-god" });
    var godChk = el("input", { type: "checkbox" });
    godChk.addEventListener("change", function () {
      godMode = godChk.checked;
      godWrap.classList.toggle("on", godMode);
      if (godMode) {
        applyGod();
        GOD_TIMER = setInterval(applyGod, 1200);
        toast("GOD MODE: BẬT");
      } else {
        clearInterval(GOD_TIMER); GOD_TIMER = null;
        toast("GOD MODE: TẮT");
      }
    });
    godWrap.appendChild(godChk);
    godWrap.appendChild(el("b", null, "GOD MODE"));
    godWrap.appendChild(el("span", { class: "adm-hint", style: "margin:0" }, "— luôn giữ chỉ số ở mức cao"));
    pg1.appendChild(godWrap);

    var nameRow = el("div", { class: "adm-row" });
    nameRow.appendChild(el("label", null, "Tên nhân vật"));
    var nameInp = el("input", { type: "text" });
    var f0 = F();
    nameInp.value = f0 && f0.name ? (f0.name.name || "") : "";
    nameRow.appendChild(nameInp);
    var saveName = btn("Lưu", function () {
      var f = F(); if (!f || !f.name) return;
      f.name.name = nameInp.value;
      f.name.kana = nameInp.value;
      toast("Đã đổi tên.");
    });
    nameRow.appendChild(saveName);
    pg1.appendChild(nameRow);

    pg1.appendChild(slider("Tình cảm (love)", function () { var f = F(); return f && f.state ? f.state.love : 0; },
      function (v) { var f = F(); if (f && f.state) f.state.love = v; }, 0, 3000));
    pg1.appendChild(slider("Dâm dục (lust)", function () { var f = F(); return f && f.state ? f.state.lust : 0; },
      function (v) { var f = F(); if (f && f.state) f.state.lust = v; }, 0, 1000));
    pg1.appendChild(slider("Bước quan hệ (step)", function () { var f = F(); return f && f.state ? f.state.step : 1; },
      function (v) { var f = F(); if (f && f.state) f.state.step = v; }, 1, 6));
    pg1.appendChild(slider("Tin cậy (trust)", function () { var f = F(); return f && f.intro ? f.intro.trust : 0; },
      function (v) { var f = F(); if (f && f.intro) f.intro.trust = v; }, 0, 100));

    var moodRow = el("div", { class: "adm-row" });
    moodRow.appendChild(el("label", null, "Tâm trạng"));
    var moodSel = el("select");
    [["def", "Bình thường"], ["calm", "Điềm tĩnh"], ["lust", "Hưng phấn"]].forEach(function (o) {
      var op = el("option", { value: o[0] }, o[1]);
      moodSel.appendChild(op);
    });
    moodSel.addEventListener("change", function () {
      var f = F(); if (f && f.state) f.state.mood = moodSel.value;
    });
    moodRow.appendChild(moodSel);
    pg1.appendChild(moodRow);

    var r1 = el("div");
    r1.appendChild(btn("MAX TẤT CẢ", maxAll, "primary"));
    r1.appendChild(btn("Hồi phục tâm trạng", function () {
      var f = F(); if (!f || !f.state) return;
      f.state.mood = "def"; f.state.sexless = 0;
      if (f.temp_flg) f.temp_flg.jealous = 0;
      toast("Đã ổn định tâm trạng.");
    }));
    pg1.appendChild(r1);

    pg1.appendChild(el("div", { class: "adm-hint" }, "Mẹo: chỉ số chỉ được đọc khi màn hình trạng thái mở lại."));

    /* ---------- page: Vật phẩm ---------- */
    var pg2 = pages["Vật phẩm"];
    var items = [
      ["p_wine", "Rượu mơ"],
      ["book", "Sách thủ công"],
      ["flower_p", "Hoa hồng"],
      ["flower_b", "Hoa xanh"],
      ["aroma_p", "Nhang đỏ"],
      ["aroma_b", "Nhang xanh"],
      ["popuri_p", "Hoa thơm đỏ"],
      ["popuri_b", "Hoa thơm xanh"]
    ];
    items.forEach(function (it) {
      pg2.appendChild(num(it[1], function () { var f = F(); return f && f.item ? f.item[it[0]] : 0; },
        function (v) { var f = F(); if (f && f.item) f.item[it[0]] = v; }, 0, 999));
    });
    var miyageRow = el("div", { class: "adm-row" });
    miyageRow.appendChild(el("label", null, "Quà lưu niệm"));
    var miyageInp = el("input", { type: "text" });
    var f1 = F();
    miyageInp.value = f1 && f1.item ? (f1.item.miyage || "") : "";
    miyageInp.addEventListener("change", function () {
      var f = F(); if (f && f.item) f.item.miyage = miyageInp.value;
    });
    miyageRow.appendChild(miyageInp);
    pg2.appendChild(miyageRow);

    var r2 = el("div");
    r2.appendChild(btn("ĐẦY TÚI (99)", function () {
      var f = F(); if (!f || !f.item) return;
      items.forEach(function (it) { f.item[it[0]] = 99; });
      toast("Đã thêm đầy vật phẩm.");
    }, "primary"));
    r2.appendChild(btn("Xóa hết", function () {
      var f = F(); if (!f || !f.item) return;
      items.forEach(function (it) { f.item[it[0]] = 0; });
      toast("Đã xóa vật phẩm.");
    }, "danger"));
    pg2.appendChild(r2);

    /* ---------- page: Trang phục ---------- */
    var pg3 = pages["Trang phục"];
    pg3.appendChild(el("div", { class: "adm-hint" }, "Mở khóa vĩnh viễn cho mọi bộ đồ, phụ kiện, giày tất."));
    var r3 = el("div");
    r3.appendChild(btn("MỞ KHÓA TẤT CẢ", unlockAll, "primary"));
    pg3.appendChild(r3);
    pg3.appendChild(el("div", { class: "adm-hint" }, "Sau khi mở khóa, hãy vào lại menu thay đồ để danh sách được làm mới."));

    /* ---------- page: Ký ức ---------- */
    var pg4 = pages["Ký ức"];
    var r4 = el("div");
    r4.appendChild(btn("MỞ KHÓA HỒI TƯỞNG", unlockMemory, "primary"));
    pg4.appendChild(r4);

    pg4.appendChild(num("Số lần quan hệ", function () { var f = F(); return f && f.x_count ? f.x_count.sex : 0; },
      function (v) { var f = F(); if (f && f.x_count) f.x_count.sex = v; }, 0, 999));
    pg4.appendChild(num("Số lần lên đỉnh", function () { var f = F(); return f && f.h_count ? f.h_count.ext : 0; },
      function (v) { var f = F(); if (f && f.h_count) f.h_count.ext = v; }, 0, 999));
    pg4.appendChild(num("Số lần xuất trong", function () { var f = F(); return f && f.h_count ? f.h_count.cum : 0; },
      function (v) { var f = F(); if (f && f.h_count) f.h_count.cum = v; }, 0, 999));
    pg4.appendChild(num("Số lần hôn sâu", function () { var f = F(); return f && f.h_count ? f.h_count.d_kiss : 0; },
      function (v) { var f = F(); if (f && f.h_count) f.h_count.d_kiss = v; }, 0, 999));

    /* ---------- page: Tùy chọn ---------- */
    var pg5 = pages["Tùy chọn"];

    function toggleCfg(label, key, hint) {
      var row = el("div", { class: "adm-row" });
      row.appendChild(el("label", null, label));
      var c = el("input", { type: "checkbox" });
      var f = F();
      c.checked = !!(f && f.g_config && f.g_config[key]);
      c.addEventListener("change", function () {
        var f2 = F(); if (f2 && f2.g_config) f2.g_config[key] = c.checked ? 1 : 0;
      });
      row.appendChild(c);
      if (hint) row.appendChild(el("span", { class: "adm-hint", style: "margin:0" }, hint));
      pg5.appendChild(row);
    }
    toggleCfg("Nói tục khi H (x_speak)", "x_speak", "bật lời thoại thô");
    toggleCfg("Chế độ lặp lại", "repeat_mode");

    pg5.appendChild(num("Cấp độ H (1-4)", function () { var f = F(); return f && f.g_config ? f.g_config.H_setting : 1; },
      function (v) { var f = F(); if (f && f.g_config) f.g_config.H_setting = v; }, 1, 4));
    pg5.appendChild(num("Ngày trong game", function () { var f = F(); return f && f.count ? f.count.day : 0; },
      function (v) { var f = F(); if (f && f.count) f.count.day = v; }, 0, 100000));
    pg5.appendChild(num("Khung giờ (act.time)", function () { var f = F(); return f && f.act ? f.act.time : 0; },
      function (v) { var f = F(); if (f && f.act) f.act.time = v; }, 0, 24));

    var r5 = el("div");
    r5.appendChild(btn("Xem Credits", function () {
      if (typeof window.showCredits === "function") window.showCredits();
      else toast("Không tìm thấy màn hình credits.");
    }));
    pg5.appendChild(r5);

    /* ---------- page: Lệnh ---------- */
    var pg6 = pages["Lệnh"];
    pg6.appendChild(el("div", { class: "adm-hint" },
      "Gõ JavaScript để chạy trực tiếp. Biến có sẵn: f, sf, tf. Ví dụ: <code>f.state.love = 3000</code>"));
    var ta = el("textarea", { class: "adm-console", spellcheck: "false" }, "f.state.love = 3000;");
    pg6.appendChild(ta);
    var out = el("div", { class: "adm-out" }, "");
    var runBtn = btn("CHẠY", function () {
      try {
        var fn = new Function("f", "sf", "tf", "TYRANO", ta.value);
        var res = fn(F(), SF(), kag() ? kag().variable.tf : null, window.TYRANO);
        out.textContent = "OK" + (res !== undefined ? " → " + String(res) : "");
        out.style.color = "#7ef0a2";
      } catch (e) {
        out.textContent = "Lỗi: " + e.message;
        out.style.color = "#ff8a8a";
      }
      refreshLive();
    }, "primary");
    pg6.appendChild(runBtn);
    pg6.appendChild(out);

    /* ---------- page: Chế độ ---------- */
    var pg7 = pages["Chế độ"];

    var lewdWrap = el("div", { class: "adm-god" });
    var lewdChk = el("input", { type: "checkbox" });
    var fL = F();
    lewdChk.checked = !!(fL && fL.g_config && fL.g_config.lewd_mode);
    if (lewdChk.checked) lewdWrap.classList.add("on");
    lewdChk.addEventListener("change", function () {
      if (lewdChk.checked) {
        lewdChk.checked = false;
        enableLewd(function () { lewdChk.checked = true; lewdWrap.classList.add("on"); });
      } else {
        disableLewd();
        lewdWrap.classList.remove("on");
      }
    });
    lewdWrap.appendChild(lewdChk);
    lewdWrap.appendChild(el("b", null, "CHẾ ĐỘ CỰC DÂM (18+)"));
    lewdWrap.appendChild(el("span", { class: "adm-hint", style: "margin:0" }, "— cần xác nhận 3 lần"));
    pg7.appendChild(lewdWrap);
    pg7.appendChild(el("div", { class: "adm-hint" },
      "Mọi lời thoại của Sylvie sẽ mang màu sắc dâm dục; độ dâm luôn ở mức tối đa và không tự giảm."));

    var lr = el("div");
    lr.appendChild(btn("Bật (xác nhận 3 lần)", function () {
      lewdChk.checked = false;
      enableLewd(function () { lewdChk.checked = true; lewdWrap.classList.add("on"); });
    }, "danger"));
    lr.appendChild(btn("Tắt cực dâm", function () {
      disableLewd(); lewdChk.checked = false; lewdWrap.classList.remove("on");
    }));
    pg7.appendChild(lr);

    pg7.appendChild(el("div", { class: "adm-sep" }));
    pg7.appendChild(el("div", { class: "adm-hint" }, "Chế độ phụ trợ:"));
    var r7 = el("div");
    r7.appendChild(btn("Sylvie luôn hưng phấn", function () {
      var f = F(); if (!f || !f.state) return;
      f.state.lust = Math.max(f.state.lust || 0, 800);
      f.state.mood = "lust"; f.state.sexless = 0;
      if (f.temp_flg) f.temp_flg.jealous = 0;
      toast("Sylvie đang rất hưng phấn.");
    }, "primary"));
    r7.appendChild(btn("Đầy túi + mở khóa hết", function () {
      unlockAll(); unlockMemory();
      var f = F(); if (f && f.item) {
        ["p_wine", "book", "flower_p", "flower_b", "aroma_p", "aroma_b", "popuri_p", "popuri_b"].forEach(function (k) { f.item[k] = 99; });
      }
      toast("Đã đầy túi và mở khóa toàn bộ.");
    }));
    r7.appendChild(btn("Qua ngày mới", function () {
      var f = F(); if (!f) return;
      if (f.count) f.count.day = (f.count.day || 0) + 1;
      if (f.state) { f.state.sexless = 0; }
      toast("Đã tăng ngày.");
    }));
    pg7.appendChild(r7);

    pg7.appendChild(el("div", { class: "adm-sep" }));
    pg7.appendChild(el("div", { class: "adm-hint" }, "Chế độ chơi (áp dụng từ ngày kế tiếp):"));
    var MODES = [
      [0, "Tiêu chuẩn", "Cân bằng gốc của game."],
      [1, "Thư giãn", "Độ dâm không giảm, Sylvie không bao giờ thấy bị bỏ bê."],
      [2, "Cuồng nhiệt", "Độ dâm +25 và tình cảm +2 mỗi ngày."],
      [3, "Tự do", "Không bị bỏ bê, mở sẵn các lựa chọn H."]
    ];
    var modeRow = el("div");
    MODES.forEach(function (m) {
      modeRow.appendChild(btn(m[1], function () {
        var f = F(); if (!f) return;
        if (!f.g_config) f.g_config = {};
        f.g_config.mode = m[0];
        toast("Chế độ chơi: " + m[1] + " — " + m[2]);
        refreshLive();
      }, F() && F().g_config && F().g_config.mode === m[0] ? "primary" : ""));
    });
    pg7.appendChild(modeRow);
    pg7.appendChild(el("div", { class: "adm-hint" },
      "Chế độ đang bật sẽ có viền sáng. Thay đổi được áp dụng khi bước sang ngày mới."));

    pg7.appendChild(el("div", { class: "adm-sep" }));
    pg7.appendChild(el("div", { class: "adm-hint" }, "Xem kết thúc mới (sẽ rời màn hình hiện tại):"));
    var er = el("div");
    er.appendChild(btn("Kết thúc: Tổ ấm", function () { playEnding("*ending_home"); }));
    er.appendChild(btn("Kết thúc: Tự do", function () { playEnding("*ending_free"); }));
    er.appendChild(btn("Kết thúc: Buông thả", function () { playEnding("*ending_lewd"); }, "danger"));
    pg7.appendChild(er);

    document.body.appendChild(p);
    refreshLive();
    (function () {
      var f0b = F();
      if (f0b && f0b.g_config && f0b.g_config.lewd_mode) startWhisper();
    })();
    setInterval(refreshLive, 1500);
    setInterval(function () {
      var f = F();
      if (f && f.g_config && f.g_config.lewd_mode) startWhisper();
    }, 2000);

    /* drag */
    (function () {
      var drag = false, sx = 0, sy = 0, ox = 0, oy = 0;
      head.addEventListener("mousedown", function (e) {
        drag = true; sx = e.clientX; sy = e.clientY;
        var r = p.getBoundingClientRect(); ox = r.left; oy = r.top;
        p.style.left = ox + "px"; p.style.top = oy + "px"; p.style.right = "auto";
        e.preventDefault();
      });
      document.addEventListener("mousemove", function (e) {
        if (!drag) return;
        p.style.left = (ox + e.clientX - sx) + "px";
        p.style.top = (oy + e.clientY - sy) + "px";
      });
      document.addEventListener("mouseup", function () { drag = false; });
    })();
  }

  function toggle() {
    var p = document.getElementById("adm-panel");
    if (!p) return;
    p.classList.toggle("show");
    refreshLive();
  }

  /* ---------------- init ---------------- */
  function init() {
    if (!window.TYRANO || !window.TYRANO.kag || !window.TYRANO.kag.stat || !window.TYRANO.kag.stat.f) {
      setTimeout(init, 500);
      return;
    }
    build();
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }

  document.addEventListener("keydown", function (e) {
    if (e.key === "F3" || (e.ctrlKey && e.shiftKey && (e.key === "A" || e.key === "a"))) {
      e.preventDefault();
      e.stopPropagation();
      toggle();
    }
  }, true);
})();
