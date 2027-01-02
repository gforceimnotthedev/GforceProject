script_name("G-FORCE PROJECT")
script_author("me")
script_version("4.0-mobile")
script_description("please, dont edit or change anything in there")
script_properties("work-in-pause")

-- ===================== nap thu vien an toan =====================
local function tryRequire(name)
    local ok, mod = pcall(require, name)
    if ok then return mod end
    print("[G-FORCE] khong nap duoc " .. name .. ": " .. tostring(mod))
    return nil
end
local imgui = tryRequire("mimgui")

-- ===================== config =====================
local DEFAULT = {
    enabled   = true,
    hud       = true,
    fpv       = false,  -- goc nhin thu nhat
    fpv_x = 80, fpv_y = 3,
    fp_x      = -0.38,  -- trai (-) / phai (+) tinh tu tam xe
    fp_y      = 0.05,   -- lui (-) / toi (+)
    fp_z      = 0.62,   -- do cao mat
    fp_pitch  = 0.0,    -- nhin xuong (-) / len (+)
    fp_drift  = 0.0,    -- quay dau theo goc drift (0 = nhin thang)
    dist      = 6.2,    -- khoang cach cam phia sau xe
    height    = 2.0,    -- do cao cam so voi xe
    speeddist = 1.2,    -- cam lui them bao nhieu khi chay nhanh
    offx      = 0.0,    -- lech ngang so voi xe (m): am = trai, duong = phai
    yaw       = 0.0,    -- xoay camera quanh xe (do): 0 = phia sau, 180 = phia truoc
    roll      = 0.0,    -- nghieng camera co dinh (do)
    driftroll = 0.0,    -- nghieng them theo goc drift (do cho moi do truot)
    tvehicle  = false,  -- true = nhin vao tam xe, false = nhin vao nguoi lai
    pitchgain = 0.5,    -- cam theo do doc cua xe bao nhieu (0 = luon ngang, 1 = cung nhu xe)
    pitchrate = 3.0,    -- toc do cam theo doc (thap = tre/mem hon) - loc 2 tang
    rollgain  = 0.3,    -- cam theo do nghieng ngang cua xe
    rollrate  = 3.0,
    zrate     = 5.0,    -- loc chieu cao (chong nhun khi xe nay/len xuong doc)
    zmax      = 1.0,    -- cam duoc tre toi da bao nhieu met theo chieu cao
    lag       = 1.0,    -- do tre tong the: tang = tre & muot hon (nhan chia cho moi toc do loc)
    debug     = false,  -- hien dong thong tin debug duoi HUD
    hudscale  = 1.0,    -- kich thuoc HUD
    react_dx = 0.0,
    react_dy = 0.0,
    react_scale = 1.0,
    wheel_dx = 0.0,
    wheel_dy = 0.0,
    wheel_scale = 1.0,
    bar_dx = 0.0,
    bar_dy = 0.0,
    bar_wscale = 1.0,
    bar_hscale = 1.0,
    angletext = false,  -- hien chu "angle N" tren thanh goc
    reactshow = true,   -- hien anh phan ung theo goc drift
    hudalpha  = 0.85,   -- do dac cua nen HUD
    hudlock   = false,  -- khoa vi tri HUD (khong keo duoc)
    hudx      = -1,     -- vi tri HUD (tu luu khi keo), -1 = mac dinh
    hudy      = -1,
    steersrc  = 2,      -- nguon goc vo lang: 2 uoc luong tu xe (an toan), 1 doc analog/nut, 0 tu dong
    wheellock = 540,    -- tong goc quay vo lang tu trai sang phai (do)
    wheelrate = 14.0,   -- toc do vo lang bam theo (thap = quay cham hon)
    reversecam= true,   -- khi di lui, cam quay ra truoc xe nhin ve huong xe di
    revrate   = 4.0,    -- toc do cam xoay khi doi sang/het di lui
    revdelay  = 0.25,   -- giay xe phai di lui lien tuc moi doi cam
    follow    = 3.2,    -- cam xoay theo dau xe nhanh hay cham (cao = bam chat)
    drift     = 0.55,   -- 0 = bam dau xe, 1 = bam huong di chuyen
    slipfilter= 10.0,   -- do nhay cua goc truot
    minspeed  = 12.0,   -- toc do toi thieu de tinh drift (km/h)
    collision = false,  -- chong cam xuyen tuong (thu nghiem)
    lang      = 3,      -- ngon ngu: 1 = Indonesia, 2 = English, 3 = Tieng Viet, 4 = Filipino
    fabsize   = 1.0,    -- kich thuoc nut menu noi
    fabalpha  = 0.35,   -- do dac nut menu noi khi khong cham (thap = gan nhu trong suot)
    fabhidecar= false,  -- an nut noi khi dang ngoi xe (dung nut tren HUD)
    emox      = -1,     -- vi tri nut emote (tu luu khi keo)
    emoy      = -1,
    fabx      = -1,     -- vi tri nut noi (tu luu khi keo), -1 = mac dinh
    faby      = -1,
    menu_x = 1, menu_y = 35, emo_x = 1, emo_y = 48, cam_x = 66, cam_y = 3,   -- vi tri nut noi, % man hinh
    emo_alpha = 0.6, cam_alpha = 0.6,
    camx2     = -1,     -- vi tri nut flycam noi, -1 = mac dinh
    camy2     = -1,
    music     = true,   -- phat nhac nen khi mo panel
    musicvol  = 0.6,    -- am luong nhac
    musicfade = 1.5,    -- thoi gian fade in/out (giay)
    accr = 0.79, accg = 0.65, accb = 0.40,      -- mau nhan cua bang cai dat
    -- intro
    intro_on = true,       -- hien intro khi vao server
    intro_music = true,
    intro_musicvol = 0.7,
    intro_sfx = true,      -- am thanh WELCOME BACK
    intro_slide = 5.0,     -- giay moi anh
    intro_dim = 0.35,
    -- ambient / AFK
    amb_on = true,
    amb_city = 0.55, amb_effects = 0.45, amb_music = 0.60,
    amb_afk = 60,          -- giay khong thao tac truoc khi vao AFK (0 = tat)
    amb_gapmin = 12, amb_gapmax = 35,
    amb_delay = 60,        -- giay cho sau khi vao game moi bat am thanh / AFK
    amb_fade = 2.0,
    -- PostFX
    fx_on = true, fx_bloom = 0.50, fx_warm = 0.25, fx_vignette = 0.45, fx_bars = 0.0,
    cc_filter = 0,   -- filter dang chon (0 = khong); moi filter nho do sang (b) va do dam mau (c) rieng
    cc_b0 = 0.0, cc_c0 = 0.5,
    cc_b1 = 0.0, cc_c1 = 0.5,
    cc_b2 = 0.0, cc_c2 = 0.5,
    cc_b3 = 0.0, cc_c3 = 0.5,
    cc_b4 = 0.0, cc_c4 = 0.5,
    cc_b5 = 0.0, cc_c5 = 0.5,
    cc_b6 = 0.0, cc_c6 = 0.5,
    cc_b7 = 0.0, cc_c7 = 0.5,
    cc_b8 = 0.0, cc_c8 = 0.5,
    -- duong dua D1
    bot_xe = true, bot_fx = true, bot_scale = 1.0, race_width = 9.0, race_speed = 90, race_angle = 45, race_line = true, race_prox = true, race_music = true, race_musicvol = 0.6,
    race_me = true, race_mex = 0, race_mey = 33, race_opp = true, race_foex = 100, race_foey = 33, race_mesize = 0.75, race_fosize = 0.75, race_tag = false, race_tagh = 0.4, race_tagx = 0, race_others = false, sr_laps = 1, sr_max = 4, sr_public = false, sr_ghost = true, race_share = true, hudv = 0, hud_alpha = 0.75, hud_fga = 1.0, hud_tr = 1.0, hud_tg = 1.0, hud_tb = 1.0, bd_r = 0.79, bd_g = 0.65, bd_b = 0.40, reactbox = false, reactlock = false, react_size = 1.4, reactx = -1, reacty = -1, hg_x = 0, hg_y = 0, hs_x = 0, hs_y = 0, ha_x = 0, ha_y = 0, ht_x = 0, ht_y = 0, hb_x = 0, hb_y = 0, hm_x = 0, hm_y = 0,   -- the nguoi choi (x, y: 0-100)
    -- fly cam
    fly_speed = 15.0,      -- toc do bay (m/s)
    fly_smooth = 0.6,      -- do muot di chuyen (0 = tuc thi, 1 = rat troi)
    fly_looksmooth = 0.5,  -- do muot khi xoay
    fly_sens = 1.0,        -- do nhay vuot de xoay
    fly_fov = 70.0,        -- goc nhin (FOV)
    fly_roll = 0.0,        -- nghieng khung hinh (do)
    fly_fovsmooth = 0.5,   -- do muot khi keo thanh FOV
    fly_gyro = false,      -- xoay cam bang con quay hoi chuyen
    fly_gyrosens = 1.0, fly_gyroinvx = false, fly_gyroinvy = false,
    fly_gyromove = false, fly_stride = 0.75, fly_walkspeed = 3.0,   -- di bo that: moi buoc chan = cam tien bay nhieu met
    fly_gyrosmooth_v = 0.35,  -- do muot gyro nhin len / xuong
    fly_updownsmooth = 0.5,   -- do muot nut LEN / XUONG
    fly_stab = 0.25,   -- chong rung khi cam may (0 = tho, 1 = muot nhu gimbal)
    fly_gyrotilt = true, fly_gyroinvz = false,   -- nghieng may = nghieng khung hinh
    fly_freeze = true,     -- khoa dieu khien nhan vat / xe
    fly_hidehud = true,    -- an HUD va ban do cua game
    fly_lock = false,      -- khoa cam vao nhan vat / xe
    fly_lockrot = true,    -- cam xoay theo huong nhan vat
    fly_ox = 0.0, fly_oy = -5.0, fly_oz = 1.8,   -- vi tri cam: phai, truoc, cao (m)
    fly_tx = 0.0, fly_ty = 0.0,  fly_tz = 0.6,   -- diem nhin: phai, truoc, cao (m)
    -- vuot de nhin quanh khi ngoi xe
    look_on = true,
    look_sens = 1.0,
    look_back = 3.0,       -- toc do quay ve goc khi xe chay
    -- tune
    tune_on = true,
    tune_race_lock = false, -- true = tat tune khi dang dua
    -- lai bang nghieng may
    tilt_on = false,
    tilt_range = 60.0,     -- nghieng bao nhieu do thi het lai
    tilt_curve = 1.5,      -- 1 = tuyen tinh, cao hon = em o giua
    tilt_power = 1.0,      -- luc lai toi da (1 = 100%)
    tilt_dead = 2.0,       -- vung chet o giua (do)
    tilt_zero = 0.0,       -- goc giua (nut CAN GIUA de dat lai)
    tilt_inv = false,

}
local cfg = {}
for k, v in pairs(DEFAULT) do cfg[k] = v end

-- ===================== da ngon ngu (Indonesia / English / Tieng Viet / Filipino) =====================
local I18N = { vn = false, langs = { "Indonesia", "English", "Tiếng Việt", "Filipino" } }
local I18N_ACC = {}
do
    local fam = {
        a = "àáảãạăằắẳẵặâầấẩẫậ", A = "ÀÁẢÃẠĂẰẮẲẴẶÂẦẤẨẪẬ",
        e = "èéẻẽẹêềếểễệ",       E = "ÈÉẺẼẸÊỀẾỂỄỆ",
        i = "ìíỉĩị",             I = "ÌÍỈĨỊ",
        o = "òóỏõọôồốổỗộơờớởỡợ", O = "ÒÓỎÕỌÔỒỐỔỖỘƠỜỚỞỠỢ",
        u = "ùúủũụưừứửữự",       U = "ÙÚỦŨỤƯỪỨỬỮỰ",
        y = "ỳýỷỹỵ",             Y = "ỲÝỶỸỴ",
        d = "đ", D = "Đ",
    }
    for base, chars in pairs(fam) do
        for c in chars:gmatch("[\194-\244][\128-\191]*") do I18N_ACC[c] = base end
    end
end
local I18N_T = {
    cc_title = { "Koreksi warna", "Color correction", "Chỉnh màu (color correction)", "Pagwawasto ng kulay" },
    cc_none = { "Tanpa filter", "No filter", "Không lọc", "Walang filter" },
    cc_bright = { "Kecerahan", "Brightness", "Độ sáng", "Liwanag" },
    cc_color = { "Kekuatan warna", "Color strength", "Độ đậm màu", "Tindi ng kulay" },
    cc_f1 = { "Hangat", "Warm", "Ấm", "Mainit" },
    cc_f2 = { "Dingin", "Cool", "Lạnh", "Malamig" },
    cc_f3 = { "Sinematik", "Teal & Orange", "Điện ảnh (xanh - cam)", "Sinematiko" },
    cc_f4 = { "Sepia", "Sepia", "Hoài cổ (sepia)", "Sepia" },
    cc_f5 = { "Pudar", "Faded", "Bạc màu", "Kupas" },
    cc_f6 = { "Malam", "Night", "Đêm", "Gabi" },
    cc_f7 = { "Senja", "Sunset", "Hoàng hôn", "Takipsilim" },
    cc_f8 = { "Matrix", "Matrix", "Xanh lá (Matrix)", "Matrix" },
    fly_lock = { "Kunci kamera ke pemain", "Lock camera to player", "Khóa camera vào nhân vật", "I-lock ang camera sa player" },
    fly_lockrot = { "Ikut arah pemain", "Rotate with player", "Xoay theo hướng nhân vật", "Sumabay sa direksyon ng player" },
    fly_ox = { "Kamera: kiri - kanan", "Camera: left - right", "Camera: trái - phải", "Camera: kaliwa - kanan" },
    fly_oy = { "Kamera: belakang - depan", "Camera: back - front", "Camera: sau - trước", "Camera: likod - harap" },
    fly_oz = { "Kamera: tinggi", "Camera: height", "Camera: cao - thấp", "Camera: taas" },
    fly_tx = { "Titik pandang: kiri - kanan", "Look point: left - right", "Điểm nhìn: trái - phải", "Tinitingnan: kaliwa - kanan" },
    fly_ty = { "Titik pandang: belakang - depan", "Look point: back - front", "Điểm nhìn: sau - trước", "Tinitingnan: likod - harap" },
    fly_tz = { "Titik pandang: tinggi", "Look point: height", "Điểm nhìn: cao - thấp", "Tinitingnan: taas" },
    fly_locked = { "LEPAS", "UNLOCK", "MỞ KHÓA", "I-UNLOCK" },
    fly_unlocked = { "KUNCI", "LOCK", "KHÓA", "I-LOCK" },
    fly_edit = { "GESER", "EDIT", "CHỈNH", "AYUSIN" },
    fly_done = { "SELESAI", "DONE", "XONG", "TAPOS" },
    fly_smoothbar = { "halus %d%%", "smooth %d%%", "mượt %d%%", "kinis %d%%" },
    fly_speed = { "Kecepatan terbang (m/d)", "Fly speed (m/s)", "Tốc độ bay (m/s)", "Bilis ng lipad (m/s)" },
    fly_smooth = { "Kehalusan gerak", "Movement smoothness", "Độ mượt di chuyển", "Kinis ng galaw" },
    fly_looksmooth = { "Kehalusan putar", "Look smoothness", "Độ mượt khi xoay", "Kinis ng pag-ikot" },
    fly_sens = { "Sensitivitas putar", "Look sensitivity", "Độ nhạy xoay", "Sensitivity ng pag-ikot" },
    fly_fov = { "Sudut pandang (FOV)", "Field of view (FOV)", "Góc cam (FOV)", "Lawak ng tanaw (FOV)" },
    fly_roll = { "Kemiringan (roll)", "Tilt (roll)", "Nghiêng cam (roll)", "Tagilid (roll)" },
    fly_fovsmooth = { "Kehalusan FOV", "FOV smoothness", "Độ mượt FOV", "Kinis ng FOV" },
    fly_gyro = { "Gyro (miringkan HP untuk melihat)", "Gyro (tilt phone to look)", "Gyro (nghiêng máy để xoay cam)", "Gyro (igalaw ang phone)" },
    fly_gyrosens = { "Sensitivitas gyro", "Gyro sensitivity", "Độ nhạy gyro", "Sensitivity ng gyro" },
    fly_gyroinvx = { "Balik gyro kiri-kanan", "Invert gyro left-right", "Đảo gyro trái-phải", "Baliktarin kaliwa-kanan" },
    fly_gyroinvy = { "Balik gyro atas-bawah", "Invert gyro up-down", "Đảo gyro lên-xuống", "Baliktarin taas-baba" },
    fly_gyrotilt = { "Gyro tilt (miringkan layar)", "Gyro tilt (roll the view)", "Gyro tilt (nghiêng khung hình theo máy)", "Gyro tilt (itagilid ang tanaw)" },
    fly_gyroinvz = { "Balik gyro tilt", "Invert gyro tilt", "Đảo chiều gyro tilt", "Baliktarin ang gyro tilt" },
    fly_gyromove = { "Mode jalan kaki (deteksi langkah)", "Walk mode (step detection)", "Đi bộ quay phim (đếm bước chân)", "Lakad mode (bilang ng hakbang)" },
    fly_stride = { "Panjang langkah (m)", "Step length (m)", "Độ dài mỗi bước (m)", "Haba ng hakbang (m)" },
    fly_gyrosmooth_v = { "Kehalusan gyro atas-bawah", "Gyro up-down smoothness", "Độ mượt gyro lên-xuống", "Kinis ng gyro taas-baba" },
    fly_updownsmooth = { "Kehalusan tombol naik/turun", "Up/down button smoothness", "Độ mượt nút lên/xuống", "Kinis ng taas/baba button" },
    fly_stab = { "Stabilizer", "Stabilizer", "Chống rung", "Stabilizer" },
    fly_gyroon = { "GYRO: ON", "GYRO: ON", "GYRO: BẬT", "GYRO: ON" },
    fly_gyrooff = { "GYRO: OFF", "GYRO: OFF", "GYRO: TẮT", "GYRO: OFF" },
    fly_gyrowarn = { "HP tanpa giroskop: gyro kiri-kanan mungkin tidak jalan", "No gyroscope: left-right gyro may not work", "Máy không có con quay hồi chuyển: gyro trái-phải có thể không hoạt động", "Walang gyroscope: baka hindi gumana ang kaliwa-kanan" },
    fly_nogyro = { "HP ini tidak punya gyro", "No gyroscope on this device", "Máy không có cảm biến gyro", "Walang gyro ang phone" },
    fly_freeze = { "Kunci karakter saat terbang", "Lock player while flying", "Khóa nhân vật khi đang bay", "I-lock ang player habang lumilipad" },
    fly_hidehud = { "Sembunyikan HUD game", "Hide game HUD", "Ẩn HUD và bản đồ game", "Itago ang HUD ng laro" },
    fly_start = { "MULAI FLY CAM", "START FLY CAM", "BẬT FLY CAM", "SIMULAN ANG FLY CAM" },
    fly_stop = { "MATIKAN FLY CAM", "STOP FLY CAM", "TẮT FLY CAM", "ITIGIL ANG FLY CAM" },
    fly_hint = { "Joystick kiri: terbang. Joystick kanan: putar. Perintah: /flycam", "Left joystick: fly. Right joystick: look. Command: /flycam", "Joystick trái: bay. Joystick phải: xoay. Lệnh: /flycam", "Joystick kaliwa: lipad. Joystick kanan: tingin. Command: /flycam" },
    fly_exit = { "KELUAR", "EXIT", "THOÁT", "LABAS" },
    fly_menu = { "ATUR", "SETTINGS", "CÀI ĐẶT", "SETTINGS" },
    fly_hide = { "SEMBUNYI", "HIDE UI", "ẨN NÚT", "ITAGO" },
    fly_up = { "NAIK", "UP", "LÊN", "TAAS" },
    fly_down = { "TURUN", "DOWN", "XUỐNG", "BABA" },
    fly_hidden = { "Tombol disembunyikan. Ketuk pojok kanan atas untuk menampilkan.", "UI hidden. Tap the top-right corner to show it.", "Đã ẩn nút. Chạm góc trên bên phải để hiện lại.", "Nakatago. I-tap ang kanang itaas para ipakita." },
    fpv = { "Sudut pandang orang pertama", "First-person view", "Góc nhìn thứ nhất", "Unang-taong pananaw" },
    fp_x = { "FPV: kiri - kanan", "FPV: left - right", "Góc nhất: trái - phải", "FPV: kaliwa - kanan" },
    fp_y = { "FPV: mundur - maju", "FPV: back - forward", "Góc nhất: lùi - tới", "FPV: atras - abante" },
    fp_z = { "FPV: tinggi", "FPV: height", "Góc nhất: cao - thấp", "FPV: taas" },
    fp_pitch = { "FPV: lihat bawah - atas", "FPV: look down - up", "Góc nhất: nhìn xuống - lên", "FPV: tingin baba - taas" },
    fp_drift = { "FPV: menoleh saat drift", "FPV: look into drift", "Góc nhất: quay đầu theo drift", "FPV: lingon sa drift" },
    race_width = { "Lebar lintasan (m)", "Track width (m)", "Bề rộng đường (m)", "Lapad ng track (m)" },
    race_speed = { "Kecepatan target (km/j)", "Target speed (km/h)", "Tốc độ chuẩn (km/h)", "Target na bilis (km/h)" },
    race_angle = { "Sudut target", "Target angle", "Góc chuẩn (độ)", "Target na anggulo" },
    race_line = { "Tampilkan line", "Show the track line", "Hiện line đường đua", "Ipakita ang line" },
    race_music = { "Musik balapan", "Match music", "Nhạc trận đấu", "Music sa laban" },
    race_musicvol = { "Volume musik balapan", "Match music volume", "Âm lượng nhạc trận", "Lakas ng music sa laban" },
    race_prox = { "Bar jarak lawan", "Opponent closeness bar", "Thanh độ sát đối thủ", "Bar ng lapit sa kalaban" },
    race_me = { "Tampilkan kartu saya", "Show my card (always)", "Luôn hiện thẻ của tôi", "Ipakita ang card ko" },
    race_mex = { "Kartu saya: kiri - kanan", "My card: left - right", "Thẻ của tôi: trái - phải", "Card ko: kaliwa - kanan" },
    race_mey = { "Kartu saya: atas - bawah", "My card: top - bottom", "Thẻ của tôi: trên - dưới", "Card ko: taas - baba" },
    race_opp = { "Tampilkan kartu lawan", "Show the opponent card (in a match)", "Hiện thẻ đối thủ (khi vào trận)", "Ipakita ang card ng kalaban" },
    race_foex = { "Kartu lawan: kiri - kanan", "Opponent card: left - right", "Thẻ đối thủ: trái - phải", "Kalaban: kaliwa - kanan" },
    race_foey = { "Kartu lawan: atas - bawah", "Opponent card: top - bottom", "Thẻ đối thủ: trên - dưới", "Kalaban: taas - baba" },
    race_tag = { "Kartu jadi nametag (di atas kepala)", "Use cards as nametags (above head)", "Dùng thẻ làm nametag (trên đầu)", "Gawing nametag ang card (sa ulo)" },
    sr_ghost = { "Mobil ghost (rekor)", "Ghost car (best run)", "Xe ghost (lượt tốt nhất)", "Ghost na kotse (pinakamabilis)" },
    sr_max = { "Maks pemain", "Max players", "Số người tối đa", "Max na player" },
    sr_public = { "Izinkan pemain acak masuk", "Let random players join", "Cho người lạ vào phòng", "Payagan ang random na player" },
    sr_laps = { "Jumlah lap", "Laps", "Số vòng", "Bilang ng lap" },
    race_others = { "Nametag pemain lain (dekat)", "Show nametags of nearby players", "Hiện nametag người khác (ở gần)", "Nametag ng ibang player (malapit)" },
    race_share = { "Balas otomatis kartu saya", "Send my card back when someone shares", "Tự gửi lại thẻ khi người khác chia sẻ", "Ibalik ang card ko kusa" },
    race_tagh = { "Tinggi nametag (m)", "Nametag height (m)", "Độ cao nametag (m)", "Taas ng nametag (m)" },
    race_tagx = { "Nametag: kiri - kanan", "Nametag: left - right", "Nametag: trái - phải", "Nametag: kaliwa - kanan" },
    race_mesize = { "Ukuran kartu saya", "My card size", "Cỡ thẻ của tôi", "Laki ng card ko" },
    race_fosize = { "Ukuran kartu lawan", "Opponent card size", "Cỡ thẻ đối thủ", "Laki ng card ng kalaban" },
    intro_on = { "Tampilkan intro saat masuk server", "Show the intro when joining a server", "Hiện intro khi vào server", "Ipakita ang intro pagpasok sa server" },
    intro_music = { "Musik intro", "Intro music", "Nhạc intro", "Music ng intro" },
    intro_musicvol = { "Volume musik intro", "Intro music volume", "Âm lượng nhạc intro", "Lakas ng music ng intro" },
    intro_sfx = { "Suara WELCOME BACK", "WELCOME BACK sound", "Âm thanh WELCOME BACK", "Tunog ng WELCOME BACK" },
    intro_slide = { "Detik per gambar", "Seconds per image", "Số giây mỗi ảnh", "Segundo bawat larawan" },
    intro_dim = { "Kegelapan latar", "Background dimming", "Độ tối phủ ảnh nền", "Dilim ng background" },
    intro_replay = { "PUTAR INTRO", "PLAY INTRO", "XEM LẠI INTRO", "I-PLAY ANG INTRO" },
    intro_tip = { "File di folder intro_screen (logo, bg, musik).", "Files go in the intro_screen folder (logo, bg, music).", "File đặt trong thư mục intro_screen (logo, bg, nhạc).", "Nasa folder na intro_screen ang mga file (logo, bg, music)." },
    amb_on = { "Suara kota", "City sounds", "Bật âm thanh đường phố", "Tunog ng lungsod" },
    amb_city = { "Volume kota", "City volume", "Âm lượng thành phố", "Lakas ng lungsod" },
    amb_effects = { "Volume efek", "Effects volume", "Âm lượng hiệu ứng", "Lakas ng efekto" },
    amb_music = { "Volume musik AFK", "AFK music volume", "Âm lượng nhạc AFK", "Lakas ng music sa AFK" },
    amb_afk = { "AFK setelah (detik, 0 = mati)", "AFK after (seconds, 0 = off)", "Vào AFK sau (giây, 0 = tắt)", "AFK pagkalipas ng (segundo, 0 = off)" },
    amb_gapmin = { "Jeda efek minimum (s)", "Minimum effect gap (s)", "Khoảng cách hiệu ứng tối thiểu (s)", "Pinakamaikling pagitan ng efekto (s)" },
    amb_gapmax = { "Jeda efek maksimum (s)", "Maximum effect gap (s)", "Khoảng cách hiệu ứng tối đa (s)", "Pinakamahabang pagitan ng efekto (s)" },
    amb_delay = { "Mulai setelah (s)", "Start after (s)", "Bắt đầu sau khi vào game (s)", "Magsimula pagkalipas ng (s)" },
    amb_fade = { "Durasi fade suara (s)", "Sound fade time (s)", "Thời gian fade âm thanh (s)", "Tagal ng fade ng tunog (s)" },
    amb_test = { "COBA EFEK", "TEST EFFECT", "THỬ HIỆU ỨNG", "SUBUKAN ANG EFEKTO" },
    amb_now = { "AFK SEKARANG", "AFK NOW", "AFK NGAY", "AFK NGAYON" },
    amb_tip = { "File suara di folder StreetAmbient.", "Sound files go in the StreetAmbient folder.", "File âm thanh đặt trong thư mục StreetAmbient.", "Nasa folder na StreetAmbient ang mga tunog." },
    fx_on = { "Aktifkan efek layar", "Enable screen effects", "Bật hiệu ứng màn hình", "I-on ang mga screen effect" },
    fx_bloom = { "Bloom palsu (kabut terang)", "Fake bloom (bright haze)", "Bloom giả (sương sáng)", "Pekeng bloom (maliwanag na ulap)" },
    fx_warm = { "Warna hangat", "Warm tint", "Màu ấm", "Mainit na kulay" },
    fx_vignette = { "Gelap di sudut", "Vignette", "Tối góc", "Dilim sa mga sulok" },
    fx_bars = { "Bar sinema", "Cinema bars", "Viền phim", "Cinema bars" },
    reset_fx = { "RESET EFEK", "RESET EFFECTS", "ĐẶT LẠI HIỆU ỨNG", "I-RESET ANG EFEKTO" },
    accr = { "Aksen: merah", "Accent: red", "Màu nhấn: đỏ", "Accent: pula" },
    accg = { "Aksen: hijau", "Accent: green", "Màu nhấn: xanh lá", "Accent: berde" },
    accb = { "Aksen: biru", "Accent: blue", "Màu nhấn: xanh dương", "Accent: asul" },
    hdr_accent = { "Warna aksen", "Accent color", "Màu nhấn", "Kulay ng accent" },
    title = { "G-FORCE - Pengaturan", "G-FORCE - Settings", "G-FORCE - Cài đặt", "G-FORCE - Mga Setting" },
    lang_label = { "Bahasa", "Language", "Ngôn ngữ", "Wika" },
    enabled = { "Aktifkan kamera drift", "Enable drift camera", "Bật camera drift", "I-on ang drift camera" },
    hud = { "Tampilkan panel (HUD)", "Show panel (HUD)", "Hiện panel (HUD)", "Ipakita ang panel (HUD)" },
    collision = { "Cegah kamera menembus dinding (eksperimental)", "Prevent the camera from clipping through walls (experimental)", "Chống camera xuyên tường (thử nghiệm)", "Pigilan ang camera na tumagos sa pader (eksperimental)" },
    hdr_pos = { "Posisi kamera", "Camera position", "Vị trí camera", "Posisyon ng camera" },
    dist = { "Jarak", "Distance", "Khoảng cách", "Layo" },
    height = { "Tinggi kamera", "Camera height", "Độ cao camera", "Taas ng camera" },
    speeddist = { "Mundur saat melaju cepat", "Pull back at high speed", "Lùi ra khi chạy nhanh", "Umatras kapag mabilis" },
    offx = { "Geser ke samping (m)", "Side offset (m)", "Lệch ngang (m)", "Paglihis sa gilid (m)" },
    yaw = { "Putar mengelilingi mobil (derajat)", "Orbit around the car (degrees)", "Xoay quanh xe (độ)", "Pag-ikot sa paligid ng kotse (digri)" },
    roll = { "Kemiringan kamera (roll)", "Camera tilt (roll)", "Nghiêng camera (roll)", "Tagilid ng camera (roll)" },
    driftroll = { "Miring mengikuti drift", "Tilt with the drift", "Nghiêng theo drift", "Tumagilid ayon sa drift" },
    tvehicle = { "Lihat ke tengah mobil (bukan pengemudi)", "Look at the car center (not the driver)", "Nhìn vào tâm xe (thay vì người lái)", "Tumingin sa gitna ng kotse (hindi sa driver)" },
    hdr_slope = { "Naik/turun lereng (peredam guncangan)", "Slopes up/down (shake damping)", "Lên/xuống dốc (giảm chấn)", "Pataas/pababa ng dalisdis (pampahina ng yanig)" },
    pitchgain = { "Ikuti kemiringan lereng (0 = datar)", "Follow the slope (0 = level)", "Theo độ dốc (0 = ngang)", "Sundan ang dalisdis (0 = patag)" },
    pitchrate = { "Jeda lereng", "Slope delay", "Độ trễ dốc", "Antala sa dalisdis" },
    rollgain = { "Ikuti kemiringan samping", "Follow the side tilt", "Theo độ nghiêng", "Sundan ang pagkiling" },
    rollrate = { "Jeda kemiringan", "Tilt delay", "Độ trễ nghiêng", "Antala sa pagkiling" },
    zrate = { "Filter guncangan tinggi", "Height bounce filter", "Lọc nhún chiều cao", "Salaan ng talbog sa taas" },
    zmax = { "Jeda kamera maksimum (m)", "Max camera lag (m)", "Camera trễ tối đa (m)", "Pinakamataas na antala ng camera (m)" },
    lag = { "JEDA KESELURUHAN", "OVERALL DELAY", "ĐỘ TRỄ TỔNG THỂ", "KABUUANG ANTALA" },
    debug = { "Tampilkan info debug di HUD", "Show debug info on the HUD", "Hiện thông tin debug trên HUD", "Ipakita ang debug info sa HUD" },
    preset_shock = { "Preset peredam guncangan:", "Shake-damping presets:", "Preset giảm chấn:", "Mga preset ng pampahina ng yanig:" },
    soft = { "LEMBUT (banyak jeda)", "SOFT (more delay)", "MỀM (trễ nhiều)", "MALAMBOT (mas maraming antala)" },
    mid = { "SEDANG", "MEDIUM", "VỪA", "KATAMTAMAN" },
    hard = { "KERAS (sedikit jeda)", "HARD (less delay)", "CỨNG (ít trễ)", "MATIGAS (kaunting antala)" },
    hdr_rev = { "Mundur", "Reverse", "Đi lùi", "Pag-atras" },
    reversecam = { "Kamera mundur (berputar ke depan mobil)", "Reverse camera (swings to the front of the car)", "Camera lùi (quay ra trước xe)", "Camera sa pag-atras (umiikot sa harap ng kotse)" },
    revrate = { "Kecepatan pergantian kamera", "Camera switch speed", "Tốc độ đổi camera", "Bilis ng paglipat ng camera" },
    revdelay = { "Jeda deteksi mundur (s)", "Reverse detection delay (s)", "Độ trễ phát hiện lùi (s)", "Antala sa pag-detect ng atras (s)" },
    hdr_drift = { "Gerakan drift", "Drift movement", "Chuyển động drift", "Galaw ng drift" },
    follow = { "Kekuatan mengikuti (follow)", "Follow strength", "Độ bám (follow)", "Lakas ng pagsunod (follow)" },
    drift = { "Ikuti arah slip", "Follow the slip direction", "Theo hướng trượt", "Sundan ang direksyon ng slip" },
    slipfilter = { "Sensitivitas sudut slip", "Slip angle sensitivity", "Độ nhạy góc trượt", "Sensitibidad ng slip angle" },
    minspeed = { "Kecepatan minimum untuk drift", "Minimum drift speed", "Tốc độ tối thiểu để drift", "Pinakamababang bilis para sa drift" },
    hdr_hud = { "Ukuran HUD", "HUD size", "Kích thước HUD", "Laki ng HUD" },
    hudscale = { "Ukuran HUD", "HUD size", "Kích thước HUD", "Laki ng HUD" },
    smaller = { "KECIL -", "SMALLER -", "NHỎ -", "MAS MALIIT -" },
    bigger = { "BESAR +", "BIGGER +", "TO +", "MAS MALAKI +" },
    hud_tip = { "Tips: seret segitiga di sudut kanan bawah HUD untuk mengubah ukuran secara langsung.", "Tip: drag the triangle in the bottom-right corner of the HUD to resize it directly.", "Mẹo: kéo tam giác ở góc dưới bên phải HUD để đổi kích thước trực tiếp.", "Tip: i-drag ang tatsulok sa ibabang kanang sulok ng HUD para direktang baguhin ang laki." },
    hdr_sprite = { "Atur sprite + gambar reaksi", "Adjust sprites + reaction image", "Chỉnh sprite + ảnh phản ứng", "Ayusin ang mga sprite + larawan ng reaksyon" },
    hud_alpha = { "Transparansi latar", "Background opacity", "Độ đậm nền", "Opacity ng background" },
    hud_fga = { "Transparansi teks & bar", "Text and bar opacity", "Độ đậm chữ và vạch", "Opacity ng teksto at bar" },
    bd_r = { "Warna garis: Merah", "Border color: Red", "Màu viền: Đỏ", "Kulay ng border: Pula" },
    bd_g = { "Warna garis: Hijau", "Border color: Green", "Màu viền: Xanh lá", "Kulay ng border: Berde" },
    bd_b = { "Warna garis: Biru", "Border color: Blue", "Màu viền: Xanh dương", "Kulay ng border: Asul" },
    hud_tr = { "Warna teks: Merah", "Text color: Red", "Màu chữ: Đỏ", "Kulay ng teksto: Pula" },
    hud_tg = { "Warna teks: Hijau", "Text color: Green", "Màu chữ: Xanh lá", "Kulay ng teksto: Berde" },
    hud_tb = { "Warna teks: Biru", "Text color: Blue", "Màu chữ: Xanh dương", "Kulay ng teksto: Asul" },
    reactbox = { "Bingkai kotak gambar reaksi", "Square frame around reaction image", "Khung vuông cho ảnh react", "Parisukat na frame ng reaksyon" },
    react_move = { "PINDAHKAN GAMBAR REAKSI", "MOVE REACTION IMAGE", "DI CHUYỂN ẢNH REACT", "ILIPAT ANG REAKSYON" },
    react_done = { "SELESAI", "DONE", "XONG", "TAPOS" },
    reactlock = { "Kunci posisi gambar reaksi", "Lock reaction image position", "Khoá vị trí ảnh react", "I-lock ang posisyon ng reaksyon" },
    react_size = { "Ukuran gambar reaksi", "Reaction image size", "Cỡ ảnh react", "Laki ng reaksyon" },
    hg_x = { "Gigi: kiri - kanan", "Gear: left - right", "Số (gear): trái - phải", "Kambyo: kaliwa - kanan" },
    hg_y = { "Gigi: atas - bawah", "Gear: up - down", "Số (gear): lên - xuống", "Kambyo: taas - baba" },
    hs_x = { "Kecepatan: kiri - kanan", "Speed: left - right", "Tốc độ: trái - phải", "Bilis: kaliwa - kanan" },
    hs_y = { "Kecepatan: atas - bawah", "Speed: up - down", "Tốc độ: lên - xuống", "Bilis: taas - baba" },
    ha_x = { "Sudut: kiri - kanan", "Angle: left - right", "Góc drift: trái - phải", "Anggulo: kaliwa - kanan" },
    ha_y = { "Sudut: atas - bawah", "Angle: up - down", "Góc drift: lên - xuống", "Anggulo: taas - baba" },
    ht_x = { "Bar kecepatan: kiri - kanan", "Speed strip: left - right", "Vạch tốc độ: trái - phải", "Guhit ng bilis: kaliwa - kanan" },
    ht_y = { "Bar kecepatan: atas - bawah", "Speed strip: up - down", "Vạch tốc độ: lên - xuống", "Guhit ng bilis: taas - baba" },
    hb_x = { "Bar sudut: kiri - kanan", "Angle bar: left - right", "Thanh góc: trái - phải", "Bar ng anggulo: kaliwa - kanan" },
    hb_y = { "Bar sudut: atas - bawah", "Angle bar: up - down", "Thanh góc: lên - xuống", "Bar ng anggulo: taas - baba" },
    hm_x = { "Tombol menu: kiri - kanan", "Menu button: left - right", "Nút menu: trái - phải", "Menu button: kaliwa - kanan" },
    hm_y = { "Tombol menu: atas - bawah", "Menu button: up - down", "Nút menu: lên - xuống", "Menu button: taas - baba" },
    react_dx = { "Gambar reaksi: geser ke kanan", "Reaction image: move right", "Ảnh phản ứng: sang phải", "Larawan ng reaksyon: ilipat pakanan" },
    react_dy = { "Gambar reaksi: geser ke bawah", "Reaction image: move down", "Ảnh phản ứng: xuống", "Larawan ng reaksyon: ilipat pababa" },
    react_scale = { "Gambar reaksi: skala", "Reaction image: scale", "Ảnh phản ứng: tỷ lệ", "Larawan ng reaksyon: sukat" },
    wheel_dx = { "Setir: geser ke kanan", "Steering wheel: move right", "Vô lăng: sang phải", "Manibela: ilipat pakanan" },
    wheel_dy = { "Setir: geser ke bawah", "Steering wheel: move down", "Vô lăng: xuống", "Manibela: ilipat pababa" },
    wheel_scale = { "Setir: skala", "Steering wheel: scale", "Vô lăng: tỷ lệ", "Manibela: sukat" },
    bar_dx = { "Bar angle: geser ke kanan", "Angle bar: move right", "Thanh angle: sang phải", "Angle bar: ilipat pakanan" },
    bar_dy = { "Bar angle: geser ke bawah", "Angle bar: move down", "Thanh angle: xuống", "Angle bar: ilipat pababa" },
    bar_wscale = { "Bar angle: panjang", "Angle bar: length", "Thanh angle: độ dài", "Angle bar: haba" },
    bar_hscale = { "Bar angle: ketebalan", "Angle bar: thickness", "Thanh angle: độ dày", "Angle bar: kapal" },
    reset_sprite = { "RESET SPRITE", "RESET SPRITES", "ĐẶT LẠI SPRITE", "I-RESET ANG MGA SPRITE" },
    reactshow = { "Tampilkan gambar reaksi sesuai sudut drift", "Show the reaction image based on the drift angle", "Hiện ảnh phản ứng theo góc drift", "Ipakita ang larawan ng reaksyon ayon sa anggulo ng drift" },
    angletext = { "Tampilkan teks 'angle' di bar sudut", "Show the 'angle' text on the angle bar", "Hiện chữ 'angle' trên thanh góc", "Ipakita ang tekstong 'angle' sa angle bar" },
    skin_using = { "Sedang dipakai: %s (%s gambar)", "In use: %s (%s images)", "Đang dùng: %s (%s ảnh)", "Ginagamit: %s (%s larawan)" },
    skin_hint = { "Ganti skin: ketik /gf skin <nama> (default = bawaan)", "Change skin: type /gf skin <name> (default = built-in)", "Đổi skin: gõ /gf skin <tên> (default = mặc định)", "Palitan ang skin: i-type ang /gf skin <pangalan> (default = orihinal)" },
    skin_dir = { "Folder: %s", "Folder: %s", "Thư mục: %s", "Folder: %s" },
    skin_reload = { "MUAT ULANG SKIN", "RELOAD SKIN", "TẢI LẠI SKIN", "I-RELOAD ANG SKIN" },
    hdr_hudpos = { "HUD: tampilan / posisi", "HUD: look / position", "HUD: giao diện / vị trí", "HUD: itsura / posisyon" },
    hudlock = { "Kunci posisi HUD", "Lock the HUD position", "Khóa vị trí HUD", "I-lock ang posisyon ng HUD" },
    steersrc = { "Sumber setir (0 otomatis, 1 tombol, 2 perkiraan)", "Steering source (0 auto, 1 buttons, 2 estimate)", "Nguồn vô lăng (0 tự động, 1 nút, 2 ước lượng)", "Pinagmulan ng manibela (0 auto, 1 button, 2 tantiya)" },
    wheellock = { "Total sudut setir (derajat)", "Total wheel angle (degrees)", "Tổng góc vô lăng (độ)", "Kabuuang anggulo ng manibela (digri)" },
    wheelrate = { "Kecepatan setir", "Wheel speed", "Tốc độ vô lăng", "Bilis ng manibela" },
    reset_hudpos = { "RESET POSISI HUD", "RESET HUD POSITION", "ĐẶT LẠI VỊ TRÍ HUD", "I-RESET ANG POSISYON NG HUD" },
    hdr_preset = { "Preset", "Presets", "Preset", "Mga Preset" },
    p_gta4 = { "GTA IV (bawaan)", "GTA IV (default)", "GTA IV (mặc định)", "GTA IV (default)" },
    p_center = { "Tengah mobil (mobil di tengah layar)", "Car center (car in the middle)", "Giữa xe (xe nằm chính giữa)", "Gitna ng kotse (nasa gitna ang kotse)" },
    p_high = { "Tinggi (melihat ke bawah)", "High (looking down)", "Cao (nhìn xuống)", "Mataas (nakatingin pababa)" },
    p_low = { "Rendah (sinematik)", "Low (cinematic)", "Thấp (điện ảnh)", "Mababa (sinematiko)" },
    reset_all = { "RESET KE BAWAAN", "RESET TO DEFAULT", "ĐẶT LẠI MẶC ĐỊNH", "I-RESET SA DEFAULT" },
    save_close = { "SIMPAN & TUTUP", "SAVE & CLOSE", "LƯU & ĐÓNG", "I-SAVE AT ISARA" },
    on = { "AKTIF", "ON", "BẬT", "NAKA-ON" },
    off = { "NONAKTIF", "OFF", "TẮT", "NAKA-OFF" },
    msg_nomimgui = { "mimgui tidak ditemukan. Gunakan: /gf toggle | /gf <nama> <angka>", "mimgui was not found. Use: /gf toggle | /gf <name> <number>", "Không có mimgui. Dùng: /gf toggle | /gf <tên> <số>", "Walang nahanap na mimgui. Gamitin: /gf toggle | /gf <pangalan> <numero>" },
    msg_cam = { "Kamera drift: %s", "Drift camera: %s", "Camera drift: %s", "Drift camera: %s" },
    msg_panel = { "Panel: %s", "Panel: %s", "Panel: %s", "Panel: %s" },
    msg_size = { "Ukuran HUD = %s", "HUD size = %s", "Kích thước HUD = %s", "Laki ng HUD = %s" },
    msg_reset = { "Sudah direset ke bawaan", "Reset to default", "Đã đặt lại mặc định", "Na-reset na sa default" },
    msg_skin_cur = { "Skin: %s | folder: %s", "Skin: %s | folder: %s", "Skin: %s | thư mục: %s", "Skin: %s | folder: %s" },
    msg_skin_list = { "Skin yang tersedia: %s", "Available skins: %s", "Skin có sẵn: %s", "Mga available na skin: %s" },
    msg_skin_nolist = { "Tidak bisa menampilkan daftar. Folder: %s", "Cannot list the skins. Folder: %s", "Không liệt kê được. Thư mục: %s", "Hindi maipakita ang listahan. Folder: %s" },
    msg_skin_loading = { "Memuat skin: %s ... (hasilnya akan muncul sebentar lagi)", "Loading skin: %s ... (the result will appear shortly)", "Đang nạp skin: %s ... (kết quả sẽ hiện ngay sau đó)", "Nilo-load ang skin: %s ... (lalabas agad ang resulta)" },
    msg_skin_badname = { "Nama skin hanya boleh berisi huruf, angka, _ dan -", "Skin names may only contain letters, numbers, _ and -", "Tên skin chỉ gồm chữ, số, _ và -", "Ang pangalan ng skin ay maaari lamang maglaman ng letra, numero, _ at -" },
    msg_help = { "/gf (buka menu) | toggle | hud | size <angka> | skin <nama> | lang <id/en/vi/fil> | reset | mode engine/fixed | <nama> <angka>", "/gf (open menu) | toggle | hud | size <number> | skin <name> | lang <id/en/vi/fil> | reset | mode engine/fixed | <name> <number>", "/gf (mở bảng) | toggle | hud | size <số> | skin <tên> | lang <id/en/vi/fil> | reset | mode engine/fixed | <tên> <số>", "/gf (buksan ang menu) | toggle | hud | size <numero> | skin <pangalan> | lang <id/en/vi/fil> | reset | mode engine/fixed | <pangalan> <numero>" },
    msg_loaded = { "Sudah dimuat. Ketik /gf untuk membuka menu pengaturan.", "Loaded. Type /gf to open the settings menu.", "Đã tải. Gõ /gf để mở bảng cài đặt.", "Na-load na. I-type ang /gf para buksan ang settings menu." },
    msg_ui_err = { "ERROR UI: %s", "UI ERROR: %s", "LỖI UI: %s", "ERROR SA UI: %s" },
    msg_lang = { "Bahasa: Indonesia", "Language: English", "Ngôn ngữ: Tiếng Việt", "Wika: Filipino" },
    msg_lang_help = { "Gunakan: /dcam lang id | en | vi | fil", "Use: /dcam lang id | en | vi | fil", "Dùng: /dcam lang id | en | vi | fil", "Gamitin: /dcam lang id | en | vi | fil" },
    sk_loaded = { "Skin '%s': %s/%s gambar dimuat", "Skin '%s': loaded %s/%s images", "Skin '%s': đã nạp %s/%s ảnh", "Skin '%s': na-load ang %s/%s larawan" },
    sk_nodir = { "FOLDER KOSONG ATAU TIDAK ADA: %s", "FOLDER IS EMPTY OR DOES NOT EXIST: %s", "THƯ MỤC TRỐNG HOẶC KHÔNG TỒN TẠI: %s", "WALANG LAMAN O WALA ANG FOLDER: %s" },
    sk_files = { "File ditemukan: %s", "Files found: %s", "File tìm thấy: %s", "Mga file na nakita: %s" },
    sk_err = { "ERROR: %s", "ERROR: %s", "LỖI: %s", "ERROR: %s" },
    sk_missing = { "Kurang (memakai gambar bawaan): %s", "Missing (using the default drawing): %s", "Thiếu (dùng bản vẽ mặc định): %s", "Kulang (gagamitin ang default na drawing): %s" },
    sk_names = { "Nama file: wheel, indicator, angle_bg, angle_fill, boring, nice, great, awesome, insane, hud_bg (.png)", "File names: wheel, indicator, angle_bg, angle_fill, boring, nice, great, awesome, insane, hud_bg (.png)", "Tên file: wheel, indicator, angle_bg, angle_fill, boring, nice, great, awesome, insane, hud_bg (.png)", "Mga pangalan ng file: wheel, indicator, angle_bg, angle_fill, boring, nice, great, awesome, insane, hud_bg (.png)" },
    hdr_skin = { "Skin & sprite", "Skin & sprites", "Skin & sprite", "Skin at sprite" },
    skin_tap = { "Ketuk skin untuk memakainya.", "Tap a skin to use it.", "Chạm vào skin để dùng.", "I-tap ang skin para gamitin." },
    skin_empty = { "Belum ada skin lain. Taruh folder skin di:", "No other skins yet. Put skin folders in:", "Chưa có skin nào khác. Đặt thư mục skin vào:", "Wala pang ibang skin. Ilagay ang mga folder ng skin sa:" },
    hdr_fab = { "Tombol menu mengambang", "Floating menu button", "Nút menu nổi", "Lumulutang na menu button" },
    fab_tip = { "Ketuk tombol untuk membuka. Atur posisi dengan slider.", "Tap a button to use it. Move it with the sliders.", "Chạm nút để dùng. Chỉnh vị trí bằng các thanh trượt.", "I-tap ang button. Ilipat gamit ang slider." },
    fabsize = { "Ukuran tombol", "Button size", "Kích thước nút", "Laki ng button" },
    menu_x = { "Menu button: left-right (%)", "Menu button: left-right (%)", "Nút menu: trái - phải (%)", "Menu button: left-right (%)" },
    menu_y = { "Menu button: up-down (%)", "Menu button: up-down (%)", "Nút menu: lên - xuống (%)", "Menu button: up-down (%)" },
    emo_x = { "Emote button: left-right (%)", "Emote button: left-right (%)", "Nút emote: trái - phải (%)", "Emote button: left-right (%)" },
    emo_y = { "Emote button: up-down (%)", "Emote button: up-down (%)", "Nút emote: lên - xuống (%)", "Emote button: up-down (%)" },
    emo_alpha = { "Emote button opacity", "Emote button opacity", "Độ đậm nút emote", "Emote button opacity" },
    cam_x = { "Flycam button: left-right (%)", "Flycam button: left-right (%)", "Nút flycam: trái - phải (%)", "Flycam button: left-right (%)" },
    cam_y = { "Flycam button: up-down (%)", "Flycam button: up-down (%)", "Nút flycam: lên - xuống (%)", "Flycam button: up-down (%)" },
    cam_alpha = { "Flycam button opacity", "Flycam button opacity", "Độ đậm nút flycam", "Flycam button opacity" },
    fabalpha = { "Kepekatan tombol (rendah = hampir tak terlihat)", "Button opacity (low = almost invisible)", "Độ đậm của nút (thấp = gần như trong suốt)", "Opacity ng button (mababa = halos hindi makita)" },
    fabhidecar = { "Sembunyikan tombol saat di mobil (pakai tombol HUD)", "Hide the button while in a car (use the HUD button)", "Ẩn nút khi đang ngồi xe (dùng nút trên HUD)", "Itago ang button habang nasa kotse (gamitin ang button sa HUD)" },
    reset_fab = { "RESET POSISI TOMBOL", "RESET BUTTON POSITION", "ĐẶT LẠI VỊ TRÍ NÚT", "I-RESET ANG POSISYON NG BUTTON" },
    hdr_music = { "Musik latar", "Background music", "Nhạc nền", "Background music" },
    music = { "Putar musik saat panel terbuka", "Play music while the panel is open", "Phát nhạc khi mở panel", "I-play ang music habang bukas ang panel" },
    musicvol = { "Volume musik", "Music volume", "Âm lượng nhạc", "Lakas ng music" },
    musicfade = { "Durasi fade in/out (detik)", "Fade in/out time (seconds)", "Thời gian fade in/out (giây)", "Tagal ng fade in/out (segundo)" },
    music_tip = { "Taruh file mp3 di folder driftcam_music (di samping skrip). Saat panel ditutup musik dijeda, saat dibuka lagi dilanjutkan dari detik terakhir.", "Put an mp3 file in the driftcam_music folder (next to the script). Closing the panel pauses the music; reopening resumes from where it stopped.", "Đặt file mp3 vào thư mục driftcam_music (cạnh script). Đóng panel thì nhạc tạm dừng, mở lại sẽ chạy tiếp từ giây đang dừng.", "Maglagay ng mp3 file sa folder na driftcam_music (katabi ng script). Kapag isinara ang panel, naka-pause ang music; kapag binuksan ulit, magpapatuloy ito kung saan huminto." },
    msg_music_none = { "Musik tidak ditemukan. Taruh file mp3 di: %s", "No music found. Put an mp3 file in: %s", "Không thấy nhạc. Đặt file mp3 vào: %s", "Walang nahanap na music. Maglagay ng mp3 file sa: %s" },
    update_version = { "Versi dipakai: %d   |   Terbaru: %d", "Current version: %d   |   Latest: %d", "Bản đang dùng: %d   |   Mới nhất: %d", "Bersyon na ginagamit: %d   |   Pinakabago: %d" },
    update_locked = { "Versi terlalu lama: battle dikunci", "Too outdated: battle is locked", "Bản quá cũ: đã khoá battle", "Sobrang luma na: naka-lock ang battle" },
    update_busy = { "SEDANG PROSES...", "PROCESSING...", "ĐANG XỬ LÝ...", "PINOPROSESO..." },
    update_check = { "PERIKSA PEMBARUAN", "CHECK FOR UPDATE", "KIỂM TRA CẬP NHẬT", "SURIIN ANG UPDATE" },
    update_upgrade = { "PERBARUI KE VERSI %d", "UPDATE TO VERSION %d", "CẬP NHẬT LÊN BẢN %d", "I-UPDATE SA BERSYON %d" },
    update_news = { "APA YANG BARU", "WHAT'S NEW", "CÓ GÌ MỚI", "ANO ANG BAGO" },
    tilt_on = { "Kemudi dengan memiringkan HP (tombol belok disembunyikan)", "Tilt to steer (hides the turn buttons)", "Lái bằng cách nghiêng máy (ẩn nút quẹo)", "Ikiling ang phone para lumiko (tago ang mga pindutan)" },
    tilt_range = { "Sudut setir penuh (besar = kurang peka)", "Angle for full lock (higher = less sensitive)", "Góc nghiêng để hết lái (cao = bớt nhạy)", "Anggulo para sa full na liko (mataas = hindi sensitibo)" },
    tilt_curve = { "Kelembutan di tengah", "Softness near center", "Độ êm ở giữa (cao = êm)", "Lambot sa gitna" },
    tilt_power = { "Tenaga setir maksimum", "Maximum steering", "Lực lái tối đa", "Pinakamalakas na liko" },
    tilt_dead = { "Zona mati di tengah", "Center dead zone", "Vùng chết ở giữa", "Dead zone sa gitna" },
    tilt_inv = { "Balik arah", "Invert direction", "Đảo chiều lái", "Baliktarin ang direksyon" },
    tilt_center = { "KALIBRASI TENGAH", "RECENTER", "CÂN GIỮA", "I-CENTER" },
    look_on = { "Geser untuk melihat sekitar", "Swipe to look around", "Vuốt để nhìn xung quanh", "Mag-swipe para tumingin sa paligid" },
    look_sens = { "Sensitivitas geser", "Swipe sensitivity", "Độ nhạy vuốt", "Sensitivity ng swipe" },
    look_back = { "Kecepatan kembali saat jalan", "Return speed while driving", "Tốc độ quay về khi chạy", "Bilis ng pagbalik habang umaandar" },
}
function I18N.strip(s)
    return (s:gsub("[\194-\244][\128-\191]*", function(c) return I18N_ACC[c] or "?" end))
end
function I18N.cur()
    local n = math.floor((cfg.lang or 3) + 0.5)
    if n < 1 or n > 4 then n = 3 end
    return n
end
local function i18nRaw(k)
    local e = I18N_T[k]
    if not e then return tostring(k) end
    return e[I18N.cur()] or e[2] or tostring(k)
end
-- ImGui: co dau neu font ho tro tieng Viet, nguoc lai bo dau
function I18N.ui(k, ...)
    local s = i18nRaw(k)
    if not I18N.vn then s = I18N.strip(s) end
    if select("#", ...) > 0 then s = s:format(...) end
    return s
end
-- nhan widget co ID co dinh (###) de doi ngon ngu khong lam mat trang thai (dong/mo muc)
function I18N.lbl(k) return I18N.ui(k) .. "###" .. k end
function I18N.langName(i)
    local s = I18N.langs[i]
    if not I18N.vn then s = I18N.strip(s) end
    return s
end
-- chat SA-MP / log: luon bo dau (font chat khong ho tro UTF-8)
function I18N.chat(k, ...)
    local s = I18N.strip(i18nRaw(k))
    if select("#", ...) > 0 then s = s:format(...) end
    return s
end


-- ===================== skin =====================
-- Bo cuc mac dinh (toa do thiet ke 400 x 308). Skin co the ghi de bat ky khoa nao trong skin.cfg.
local LAYOUT_DEFAULT = {
    w = 400, h = 308, rounding = 30,
    speed_x = 18, speed_y = 28, speed_px = 100,
    unit_x = 20, unit_y = 150, unit_px = 33,
    gearlabel_x = 121, gearlabel_y = 130, gearlabel_px = 25,
    gear_x = 121, gear_y = 158, gear_px = 32,
    drift_x = 20, drift_y = 4, drift_px = 20,
    -- khung anh phan ung (khoang trong ben trai): anh duoc keo vua khung
    react_x = 8, react_y = 22, react_w = 178, react_h = 232,
    react_fit = 1,           -- 1 = giu ti le anh (vua khung, can giua), 0 = keo day khung
    -- nguong goc (do) giua cac muc phan ung: <t1 boring | <t2 nice | <t3 great | <t4 awesome | con lai insane
    t1 = 10, t2 = 30, t3 = 45, t4 = 60,
    wheel_cx = 286, wheel_cy = 135, wheel_r = 92,
    wheel_img_scale = 1.0,   -- nua canh anh vo lang = wheel_r * he so nay
    wheel_rotate = 1,        -- 1 = anh vo lang xoay theo goc lai, 0 = dung yen
    ind_vector = 1,          -- 1 = ve thanh do mac dinh (khi co wheel.png thi dat 0 de an)
    ind_w = 20, ind_len = 115,
    wheel_label_y = 157, wheel_label_px = 27,   -- px = 0 de an chu VO LANG
    bar_x0 = 47, bar_x1 = 362, bar_y0 = 270, bar_y1 = 288, bar_px = 20,
    btn_x = 350, btn_y = 8, btn_w = 40, btn_h = 36,
    text_r = 1, text_g = 1, text_b = 1,          -- mau chu chinh
    dark_r = 0.15, dark_g = 0.15, dark_b = 0.17, -- mau chu tren nen sang (VO LANG, angle)
}
local skin = { name = "default", L = nil, tex = {}, reload = true, count = 0, msg = nil }

-- ---------- tim thu muc asset: lua co the nam trong scripts/ con asset o ngoai ----------
local Asset = { found = {} }
function Asset.roots()
    local list, seen = {}, {}
    local function add(d)
        if not d or d == "" then return end
        d = d:gsub("[/\\]+$", "") .. "/"
        if not seen[d] then seen[d] = true; list[#list + 1] = d end
    end
    local wd, sd
    pcall(function() wd = getWorkingDirectory() end)
    pcall(function() sd = thisScript().path:match("^(.*)[/\\][^/\\]*$") end)
    add(wd)                                                  -- updater tai asset vao day
    add(sd)                                                  -- canh file lua
    add(sd and sd:match("^(.*)[/\\][^/\\]*$"))              -- thu muc cha cua scripts/
    if #list == 0 then list[1] = "./" end
    return list
end
-- tra ve thu muc CHUA folder (uu tien folder co file ben trong)
function Asset.root(folder)
    if Asset.found[folder] then return Asset.found[folder] end
    local roots, exists = Asset.roots(), nil
    local ok, lfs = pcall(require, "lfs")
    for _, r in ipairs(roots) do
        if os.rename(r .. folder, r .. folder) then
            exists = exists or r
            local full = false
            if ok and lfs then
                pcall(function()
                    for e in lfs.dir(r .. folder) do
                        if e ~= "." and e ~= ".." then full = true; break end
                    end
                end)
            end
            if full then Asset.found[folder] = r; return r end
        end
    end
    return exists or roots[1]
end

local function skinBase()
    return Asset.root("driftcam_skins") .. "driftcam_skins/"
end
local function skinDir(name) return skinBase() .. name .. "/" end

-- doc name= / author= trong skin.cfg (de hien tren banner trong danh sach skin)
local function readMeta(name)
    local meta = {}
    pcall(function()
        local f = io.open(skinDir(name) .. "skin.cfg", "r")
        if not f then return end
        for raw in f:lines() do
            local line = raw:gsub("^\239\187\191", "")
            local k, v = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
            if k then
                k = k:lower()
                if k == "name" or k == "author" then
                    v = v:gsub('^"(.*)"$', "%1")
                    if v ~= "" then meta[k] = v end
                end
            end
        end
        f:close()
    end)
    return meta
end

local function loadLayout(name)
    local L = {}
    for k, v in pairs(LAYOUT_DEFAULT) do L[k] = v end
    if name ~= "default" then
        pcall(function()
            local f = io.open(skinDir(name) .. "skin.cfg", "r")
            if not f then return end
            for line in f:lines() do
                local k, v = line:match("^%s*([%w_]+)%s*=%s*([%-%d%.]+)")
                if k and L[k] ~= nil and tonumber(v) then L[k] = tonumber(v) end
            end
            f:close()
        end)
    end
    return L
end

local function cfgPath()
    local base = ""
    if type(getWorkingDirectory) == "function" then
        local ok, d = pcall(getWorkingDirectory)
        if ok and d then base = d .. "/" end
    end
    return base .. "gforce.cfg"
end

local function loadCfg()
    pcall(function()
        local f = io.open(cfgPath(), "r") or io.open((cfgPath():gsub("gforce%.cfg$", "driftcam.cfg")), "r")
        if not f then return end
        for line in f:lines() do
            local k, v = line:match("^([%w_]+)=(.+)$")
            if k == "skin" and v:match("^[%w_%-]+$") then skin.name = v end
            if k and DEFAULT[k] ~= nil then   -- bo qua key cu khong con dung
                if type(DEFAULT[k]) == "boolean" then cfg[k] = (v == "true")
                else cfg[k] = tonumber(v) or DEFAULT[k] end
            end
        end
        f:close()
    end)
end

local function saveCfg()
    pcall(function()
        local f = io.open(cfgPath(), "w")
        if not f then return end
        for k, v in pairs(cfg) do f:write(k .. "=" .. tostring(v) .. "\n") end
        f:write("skin=" .. skin.name .. "\n")
        f:close()
    end)
end

-- ===================== helpers =====================
local function clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
local function normAngle(a) return (a + 180) % 360 - 180 end
local function lerpAngle(a, b, t) return a + normAngle(b - a) * t end
local function smooth(rate, dt) return 1 - math.exp(-rate * dt) end

local clockNow
do
    local ok = pcall(function()
        local ffi = require("ffi")
        ffi.cdef[[
            typedef struct { long tv_sec; long tv_nsec; } dc_timespec;
            int clock_gettime(int clk, dc_timespec *ts);
        ]]
        local ts = ffi.new("dc_timespec")
        local f = function()
            ffi.C.clock_gettime(1, ts)  -- CLOCK_MONOTONIC
            return tonumber(ts.tv_sec) + tonumber(ts.tv_nsec) * 1e-9
        end
        f()
        clockNow = f
    end)
    if not ok or not clockNow then
        clockNow = function()
            if type(getGameTimer) == "function" then return getGameTimer() / 1000 end
            return os.clock()
        end
    end
end

local function sampReady()
    if type(isSampAvailable) == "function" then return isSampAvailable() end
    if type(isSampLoaded) == "function" then return isSampLoaded() end
    return true
end

local function say(s)
    if type(sampAddChatMessage) == "function" and (type(isSampLoaded) ~= "function" or isSampLoaded()) then
        sampAddChatMessage("{D4B06A}[G-FORCE]{FFFFFF} " .. s, -1)
    end
end

-- ===================== state =====================
local st = {
    active = false, inCar = false,
    ch = 0, slip = 0, dist = 6.2, collf = 1.0, kmhS = 0,
    useAttach = false,    -- true: camera gan vao xe bang engine
    ps = 0, rs = 0, p1 = 0, r1 = 0, z1 = 0, zs = 0, psInit = false,   -- pitch/roll/z da loc (2 tang)
    dbg = "-", dpc = 0, drc = 0, ddz = 0, cosA = 0,
    steer = 0, lastH = nil, stickT = -10, src = "-",
    revMode = false, rev = 0, revT = 0, stopT = 0,
    revV = 0, revSide = 1, sinceSlow = 0, yawRate = 0,
    look = { yaw = 0, id = nil, drag = false, x = 0, y = 0 },
}
local drift = { cur = 0, total = 0, best = 0, timer = 0 }
local hud = { visible = false, kmh = 0, wheelDeg = 0, gear = "N", resetPos = false, dirty = false, err = nil, errShown = nil }

-- ================================================================================
--  CAC MODULE GOP: PostFX + Street Ambient / AFK + Intro
--  Moi module nam trong 1 ham rieng (tranh vuot gioi han 200 bien local cua LuaJIT).
--  Cai dat nam chung trong bang cfg cua G-FORCE (gforce.cfg).
-- ================================================================================
local function col32(r, g, b, a)
    return imgui.ColorConvertFloat4ToU32(imgui.ImVec4(r, g, b, (a or 1) * (gfAlpha or 1)))
end

local function sampOn()
    if type(isSampLoaded) == "function" then return isSampLoaded() end
    return type(sampAddChatMessage) == "function"
end

local function gamePaused()
    return type(isGamePaused) == "function" and isGamePaused()
end

local function fileExists(path)
    local f = io.open(path, "rb")
    if f then f:close(); return true end
    return false
end

local function scriptFolder()
    return (skinBase():gsub("driftcam_skins/$", ""))
end

-- ===================== TimeCyc editor (mau troi / anh sang) =====================
-- gan vao hud.timecyc de khong ton them local / upvalue cua LuaJIT
hud.timecyc = (function()
    local M = {}
    local N = 8 * 23                       -- 8 moc gio x 23 thoi tiet (timecyc goc)
    local function T(id, en, vi, tl)
        local n = I18N.cur()
        local s = n == 1 and id or n == 2 and en or n == 4 and tl or vi
        if not I18N.vn then s = I18N.strip(s) end
        return s
    end
    -- vung mau: khoa, ten {id, en, vi, tl}, tien to symbol
    local ZONES = {
        { "skytop", { "Langit atas", "Sky top", "Trời (trên)", "Langit taas" }, "m_nSkyTop" },
        { "skybot", { "Horizon / kabut", "Horizon / fog", "Chân trời / sương", "Horizon / fog" }, "m_nSkyBottom" },
        { "amb", { "Cahaya map", "Map light", "Ánh sáng map", "Ilaw ng mapa" }, "m_nAmbientRed", obj = "" },
        { "ambobj", { "Cahaya mobil", "Car / ped light", "Ánh sáng xe, người", "Ilaw ng kotse" }, "m_nAmbientRed", obj = "_Obj" },
        { "lowcloud", { "Awan rendah", "Low clouds", "Mây thấp", "Mababang ulap" }, "m_nLowClouds" },
        { "cloud", { "Awan tebal", "Fluffy clouds", "Mây khối", "Ulap" }, "m_nFluffyCloudsBottom" },
        { "suncore", { "Inti matahari", "Sun core", "Lõi mặt trời", "Gitna ng araw" }, "m_nSunCore" },
        { "suncorona", { "Halo matahari", "Sun glow", "Quầng mặt trời", "Sinag ng araw" }, "m_nSunCorona" },
        { "water", { "Air", "Water", "Nước", "Tubig" }, "m_fWater" },
        { "fx1", { "Filter 1", "Filter 1", "Lọc màu 1", "Filter 1" }, "m_fPostFx1" },
        { "fx2", { "Filter 2", "Filter 2", "Lọc màu 2", "Filter 2" }, "m_fPostFx2" },
        { "grade", { "Warna layar", "Screen grade", "Màu toàn màn hình", "Kulay ng screen" }, grade = true },
    }
    -- thong so anh sang (nhan voi gia tri goc)
    local SCALARS = {
        { "dir", { "Cahaya matahari", "Sunlight power", "Cường độ nắng", "Lakas ng araw" }, "m_nDirectionalMult", 3 },
        { "ground", { "Lampu jalan", "Ground lights", "Đèn hắt mặt đất", "Ilaw sa lupa" }, "m_fLightsOnGroundBrightness", 3 },
        { "sprite", { "Silau lampu", "Light glare", "Độ chói đèn", "Silaw ng ilaw" }, "m_fSpriteBrightness", 3 },
        { "sunsize", { "Ukuran matahari", "Sun size", "Cỡ mặt trời", "Laki ng araw" }, "m_fSunSize", 3 },
        { "shadow", { "Bayangan", "Shadow", "Độ đậm bóng", "Anino" }, "m_nShadowStrength", 3 },
        { "wateralpha", { "Kepekatan air", "Water opacity", "Độ đục của nước", "Labo ng tubig" }, "m_fWaterAlpha", 2 },
        { "far", { "Jarak pandang", "Draw distance", "Tầm nhìn xa", "Layo ng tanaw" }, "m_fFarClip", 3, i16 = true },
        { "fog", { "Jarak kabut", "Fog distance", "Khoảng cách sương", "Layo ng fog" }, "m_fFogStart", 3, i16 = true },
    }

    local path = (type(getWorkingDirectory) == "function" and getWorkingDirectory() .. "/" or "") .. "gforce_timecyc.cfg"
    local on, hour, weather = true, -1, -1
    local vals, muls = {}, {}
    local ffi, lib, ptrs, back = nil, nil, {}, {}
    local dirty, saveAt, forced = true, nil, false
    local sel, pick, pickFor = 1, nil, nil

    local function zone(key)
        local v = vals[key]
        if not v then v = { on = false, r = 1, g = 1, b = 1, mix = 0.7, br = 1 }; vals[key] = v end
        return v
    end
    local function cl(v, a, b) if v < a then return a elseif v > b then return b end return v end

    local function load()
        local f = io.open(path, "r")
        if not f then return end
        for line in f:lines() do
            local k, v = line:match("^([%w_%.]+)=(.+)$")
            if k then
                v = v:gsub("%s+$", "")
                if k == "on" then on = v == "true"
                elseif k == "hour" then hour = tonumber(v) or -1
                elseif k == "weather" then weather = tonumber(v) or -1
                elseif k:match("^mul%.") then muls[k:sub(5)] = tonumber(v)
                else
                    local n = {}
                    for x in v:gmatch("[^,]+") do n[#n + 1] = tonumber(x) end
                    if #n == 6 then
                        vals[k] = { on = n[1] == 1, r = n[2], g = n[3], b = n[4], mix = n[5], br = n[6] }
                    end
                end
            end
        end
        f:close()
    end
    local function save()
        local f = io.open(path, "w")
        if not f then return end
        f:write("on=", tostring(on), "\nhour=", hour, "\nweather=", weather, "\n")
        for k, v in pairs(vals) do
            f:write(string.format("%s=%d,%.3f,%.3f,%.3f,%.3f,%.3f\n", k, v.on and 1 or 0, v.r, v.g, v.b, v.mix, v.br))
        end
        for k, v in pairs(muls) do f:write("mul.", k, "=", v, "\n") end
        f:close()
    end

    local function open()
        if lib ~= nil then return true end
        local ok = pcall(function()
            ffi = require("ffi")
            pcall(ffi.cdef, "void* dlopen(const char* name, int flags);")
            pcall(ffi.cdef, "void* dlsym(void* handle, const char* symbol);")
            local h = ffi.C.dlopen("libGTASA.so", 1)
            assert(h ~= nil)
            lib = h
        end)
        return ok and lib ~= nil
    end

    -- lay mang cua game + luu ban goc 1 lan (chi luu truoc khi ghi)
    local function table_(name, ctype, count)
        if ptrs[name] ~= nil then return ptrs[name], back[name] end
        local p = ffi.C.dlsym(lib, "_ZN10CTimeCycle" .. #name .. name .. "E")
        if p == nil then ptrs[name] = false; print("[timecyc] thieu " .. name); return false end
        p = ffi.cast(ctype .. "*", p)
        local copy = ffi.new(ctype .. "[?]", count)
        ffi.copy(copy, p, count * ffi.sizeof(ctype))
        ptrs[name], back[name] = p, copy
        return p, copy
    end

    local function names(z)
        if z.obj then return { "m_nAmbientRed" .. z.obj, "m_nAmbientGreen" .. z.obj, "m_nAmbientBlue" .. z.obj } end
        return { z[3] .. "Red", z[3] .. "Green", z[3] .. "Blue" }
    end

    local function applyZone(z)
        local v = vals[z[1]]
        local act = on and v and v.on
        local col = v and { v.r, v.g, v.b }
        if z.grade then
            for c, name in ipairs({ "m_vRedGrade", "m_vGreenGrade", "m_vBlueGrade" }) do
                if act or back[name] then
                    local p, o = table_(name, "float", N * 4)
                    if p then
                        local k = act and (1 + v.mix * (col[c] - 0.5) * 1.2) * v.br or 1
                        for i = 0, N * 4 - 1 do p[i] = o[i] * k end
                    end
                end
            end
            return
        end
        for c, name in ipairs(names(z)) do
            if act or back[name] then
                local p, o = table_(name, "uint8_t", N)
                if p then
                    for i = 0, N - 1 do
                        local x = o[i]
                        if act then x = cl((x + (col[c] * 255 - x) * v.mix) * v.br + 0.5, 0, 255) end
                        p[i] = x
                    end
                end
            end
        end
    end

    local function applyScalar(s)
        local name = s[3]
        local m = on and muls[s[1]] or 1
        if m == 1 and not back[name] then return end
        local p, o = table_(name, s.i16 and "int16_t" or "uint8_t", N)
        if not p then return end
        local lo, hi = s.i16 and -32768 or 0, s.i16 and 32767 or 255
        for i = 0, N - 1 do p[i] = m == 1 and o[i] or cl(math.floor(o[i] * m + 0.5), lo, hi) end
    end

    local function apply()
        if not open() then return end
        for _, z in ipairs(ZONES) do applyZone(z) end
        for _, s in ipairs(SCALARS) do applyScalar(s) end
    end

    local function changed() dirty = true; saveAt = os.clock() + 1.5 end

    local function release()
        if forced and type(releaseWeather) == "function" then pcall(releaseWeather) end
        forced = false
    end

    function M.update()
        if dirty then dirty = false; apply() end
        if on and hour >= 0 and setTimeOfDay then setTimeOfDay(hour, 0) end    -- server gui lai gio nen ep moi frame
        if on and weather >= 0 and forceWeatherNow then forceWeatherNow(weather); forced = true else release() end
        if saveAt and os.clock() >= saveAt then saveAt = nil; save() end
    end

    function M.shutdown()
        if saveAt then saveAt = nil; save() end
        on = false
        if lib then apply() end      -- tra lai mau goc
        release()
    end

    -- trang menu: o mau truc quan + bang mau nho; tra ve true khi dang keo
    local SWATCH = { { 1, .45, .2 }, { 1, .72, .35 }, { 1, .4, .65 }, { .65, .35, 1 }, { .25, .35, .9 },
        { .2, .7, 1 }, { .25, .9, .75 }, { .55, .9, .35 }, { .95, .95, .95 }, { .08, .08, .16 } }
    function M.page()
        local held = false
        local V, V4 = imgui.ImVec2, imgui.ImVec4
        local gap = imgui.GetStyle().ItemSpacing.x
        local function slide(label, id, value, lo, hi, fmt)
            local buf = imgui.new.float(value)
            imgui.Text(label)
            imgui.PushItemWidth(-1)
            local c = imgui.SliderFloat("##tc_" .. id, buf, lo, hi, fmt)
            if imgui.IsItemActive() then held = true end
            imgui.PopItemWidth()
            if c then changed() end
            return c and buf[0] or value
        end
        local function colorButton(label, r, g, b, w, h)
            local col = V4(r, g, b, 1)
            imgui.PushStyleColor(imgui.Col.Button, col)
            imgui.PushStyleColor(imgui.Col.ButtonHovered, col)
            imgui.PushStyleColor(imgui.Col.ButtonActive, col)
            local lum = r * 0.3 + g * 0.6 + b * 0.1
            imgui.PushStyleColor(imgui.Col.Text, lum > 0.55 and V4(0, 0, 0, 1) or V4(1, 1, 1, 1))
            local hit = imgui.Button(label, V(w, h))
            imgui.PopStyleColor(4)
            return hit
        end

        if imgui.Button((on and T("NYALA", "ON", "ĐANG BẬT", "BUKAS") or T("MATI", "OFF", "ĐANG TẮT", "SARADO")) .. "###tc_on", V(-1, 44)) then
            on = not on; changed()
        end

        -- cac vung mau: moi nut la 1 o mau
        local third = (imgui.GetContentRegionAvail().x - gap * 2) / 3
        for i, z in ipairs(ZONES) do
            if (i - 1) % 3 ~= 0 then imgui.SameLine() end
            local v = vals[z[1]]
            local r, g, b = 0.18, 0.18, 0.2
            if v and v.on then r, g, b = v.r, v.g, v.b end
            local mark = sel == i and "> " or ""
            if colorButton(mark .. T(unpack(z[2])) .. "###tcz" .. i, r, g, b, third, 42) then sel = i end
        end
        imgui.Separator()

        local z = ZONES[sel]
        local v = zone(z[1])
        if pickFor ~= z[1] then pick, pickFor = imgui.new.float[3](v.r, v.g, v.b), z[1] end
        imgui.Text(T(unpack(z[2])))
        -- bang mau nho ben trai, mau nhanh ben phai
        local avail = imgui.GetContentRegionAvail().x
        local side = math.min(avail * 0.52, 190)
        local F = imgui.ColorEditFlags
        imgui.BeginGroup()
        imgui.PushItemWidth(side)
        local c = imgui.ColorPicker3("##tc_wheel_" .. z[1], pick,
            F.PickerHueWheel + F.NoSidePreview + F.NoInputs + F.NoLabel)
        if imgui.IsItemActive() then held = true end
        imgui.PopItemWidth()
        imgui.EndGroup()
        imgui.SameLine()
        imgui.BeginGroup()
        local cell = math.max(24, math.min((avail - side - gap * 2) / 2, (side - gap * 4) / 5))
        for i, s in ipairs(SWATCH) do
            if i % 2 == 0 then imgui.SameLine() end
            if colorButton("##tcs" .. i, s[1], s[2], s[3], cell, cell) then
                pick[0], pick[1], pick[2] = s[1], s[2], s[3]
                c = true
            end
        end
        imgui.EndGroup()
        if c then v.r, v.g, v.b, v.on = pick[0], pick[1], pick[2], true; changed() end

        local mix = slide(T("Kekuatan warna", "Color strength", "Độ đậm màu", "Lakas ng kulay"), "mix", v.mix, 0, 1, "%.2f")
        local br = slide(T("Kecerahan", "Brightness", "Độ sáng", "Liwanag"), "br", v.br, 0, 2, "%.2f")
        if mix ~= v.mix or br ~= v.br then v.mix, v.br, v.on = mix, br, true end
        if imgui.Button(T("Kembalikan bagian ini", "Reset this zone", "Trả vùng này về gốc", "I-reset ito") .. "###tc_rz", V(-1, 40)) then
            vals[z[1]] = nil; pickFor = nil; changed()
        end

        if imgui.CollapsingHeader(T("Waktu & cuaca", "Time & weather", "Giờ & thời tiết", "Oras at panahon") .. "###tc_time") then
            local times = { { "Server", -1 }, { "06:00", 6 }, { "12:00", 12 }, { "19:00", 19 }, { "00:00", 0 } }
            local w = (imgui.GetContentRegionAvail().x - gap * 4) / 5
            for i, t in ipairs(times) do
                if i > 1 then imgui.SameLine() end
                if imgui.Button(t[1] .. "###tct" .. i, V(w, 40)) then hour = t[2]; changed() end
            end
            hour = math.floor(slide(T("Kunci jam (-1 = server)", "Lock hour (-1 = server)", "Khóa giờ (-1 = theo server)", "Oras (-1 = server)"), "hour", hour, -1, 23, "%.0f") + 0.5)
            weather = math.floor(slide(T("Kunci cuaca (-1 = server)", "Lock weather (-1 = server)", "Khóa thời tiết (-1 = theo server)", "Panahon (-1 = server)"), "weather", weather, -1, 22, "%.0f") + 0.5)
        end
        if imgui.CollapsingHeader(T("Pencahayaan", "Lighting", "Ánh sáng", "Ilaw") .. "###tc_light") then
            for _, s in ipairs(SCALARS) do
                local cur = muls[s[1]] or 1
                local new = slide(T(unpack(s[2])), s[1], cur, 0, s[4], "x%.2f")
                if new ~= cur then muls[s[1]] = new end
            end
        end

        imgui.Separator()
        if imgui.Button(T("Reset semua", "Reset all", "Trả tất cả về gốc", "I-reset lahat") .. "###tc_ra", V(-1, 40)) then
            vals, muls, hour, weather, pickFor = {}, {}, -1, -1, nil; changed()
        end
        return held
    end

    pcall(load)
    return M
end)()

-- ===================== PostFX (hieu ung ve de) =====================
local Fx = (function()
    local M = {}
    local function grad(dl, x1, y1, x2, y2, tl, tr, br, bl)
        dl:AddRectFilledMultiColor(imgui.ImVec2(x1, y1), imgui.ImVec2(x2, y2), tl, tr, br, bl)
    end
    -- color correction: lop mau phu len man hinh { mau tren, mau duoi, do dam toi da }
    M.filters = {
        { { 1, 0.55, 0.15 }, { 1, 0.55, 0.15 }, 0.30 },
        { { 0.15, 0.45, 1 }, { 0.15, 0.45, 1 }, 0.30 },
        { { 0, 0.55, 0.65 }, { 1, 0.5, 0.1 }, 0.30 },
        { { 0.55, 0.36, 0.16 }, { 0.55, 0.36, 0.16 }, 0.45 },
        { { 0.55, 0.55, 0.55 }, { 0.55, 0.55, 0.55 }, 0.45 },
        { { 0.02, 0.05, 0.22 }, { 0.02, 0.08, 0.28 }, 0.60 },
        { { 0.6, 0.15, 0.55 }, { 1, 0.45, 0.1 }, 0.32 },
        { { 0.05, 0.8, 0.25 }, { 0.05, 0.8, 0.25 }, 0.28 },
    }
    local function correct(dl, w, h)
        local i = math.floor(cfg.cc_filter + 0.5)
        local f = M.filters[i]
        if not f then i = 0 end
        local strength = cfg["cc_c" .. i]
        if f and strength > 0 then
            local a = f[3] * strength
            local top = col32(f[1][1], f[1][2], f[1][3], a)
            local bottom = col32(f[2][1], f[2][2], f[2][3], a)
            grad(dl, 0, 0, w, h, top, top, bottom, bottom)
        end
        local v = cfg["cc_b" .. i]             -- sang: phu trang; toi: phu den
        if v ~= 0 then
            local c = v > 0 and 1 or 0
            local a = v > 0 and 0.35 * math.min(v, 1) or 0.75 * math.min(-v, 1)
            dl:AddRectFilled(imgui.ImVec2(0, 0), imgui.ImVec2(w, h), col32(c, c, c, a))
        end
    end
    local function draw()
        local dl = imgui.GetBackgroundDrawList()
        local io = imgui.GetIO()
        local w, h = io.DisplaySize.x, io.DisplaySize.y

        local b = cfg.fx_bloom                 -- bloom gia: lop suong sang, dam nhat o vung troi
        if b > 0 then
            local top, mid = col32(1, 0.97, 0.90, math.min(1, 0.28 * b)), col32(1, 0.97, 0.90, math.min(1, 0.10 * b))
            local none = col32(1, 0.97, 0.90, 0)
            grad(dl, 0, 0, w, h * 0.45, top, top, mid, mid)
            grad(dl, 0, h * 0.45, w, h * 0.75, mid, mid, none, none)
        end

        local t = cfg.fx_warm
        if t > 0 then
            dl:AddRectFilled(imgui.ImVec2(0, 0), imgui.ImVec2(w, h), col32(1, 0.55, 0.15, 0.18 * t))
        end

        correct(dl, w, h)

        local k = cfg.fx_vignette
        if k > 0 then
            local d, n = col32(0, 0, 0, 0.85 * k), col32(0, 0, 0, 0)
            local ex, ey = w * 0.22, h * 0.28
            grad(dl, 0, 0, w, ey, d, d, n, n)
            grad(dl, 0, h - ey, w, h, n, n, d, d)
            grad(dl, 0, 0, ex, h, d, n, n, d)
            grad(dl, w - ex, 0, w, h, n, d, d, n)
        end

        local bar = h * 0.12 * cfg.fx_bars
        if bar > 0 then
            local black = col32(0, 0, 0, 1)
            dl:AddRectFilled(imgui.ImVec2(0, 0), imgui.ImVec2(w, bar), black)
            dl:AddRectFilled(imgui.ImVec2(0, h - bar), imgui.ImVec2(w, h), black)
        end
    end

    function M.register()
        local overlay = imgui.OnFrame(function()
            return cfg.fx_on and not (type(isPauseMenuActive) == "function" and isPauseMenuActive())
        end, draw)
        overlay.HideCursor = true
    end
    return M
end)()

-- ===================== Street Ambient + man hinh AFK =====================
-- Am thanh van dat trong <thu muc moonloader/monetloader>/StreetAmbient/ nhu cu.
local Street = (function()
    local M = {}
    local PUSH, POP = 2, 1
    pcall(function()
        local touch = require("monetloader").touch_events
        PUSH = touch.PUSH or touch.TOUCH_PUSH or PUSH
        POP = touch.POP or touch.TOUCH_POP or POP
    end)

    local DIR = Asset.root("StreetAmbient") .. "StreetAmbient/"
    local fonts
    local bed, music, single
    local playlist, lastTrack, sfx = {}, 0, {}
    -- ten file, trong so ban ngay, ban dem
    local SFX = {
        { "rev_pass", 3, 3 }, { "rev_idle", 3, 2 }, { "drift", 2, 3 },
        { "turbo", 2, 2 }, { "radio", 1, 2 }, { "siren", 1, 3 },
    }
    local afk, afkStart, afkHealth = false, 0, 0
    local lastActivity, nextSfx = 0, 0
    local lastPos, swallow = nil, {}
    local musicVol, bedVol = 0, 0
    local readyAt, loaded = nil, false
    local info = { place = "", hour = 0, minute = 0, hp = 0 }
    M.wantAfk, M.wantSfx = false, false

    local function now() return getGameTimer() / 1000 end
    function M.isAfk() return afk end

    local function find(name)
        for _, ext in ipairs({ ".mp3", ".wav", ".ogg" }) do
            if fileExists(DIR .. name .. ext) then return DIR .. name .. ext end
        end
    end
    local function load(name, loop)
        local path = find(name)
        if not path then print("[G-FORCE] thieu file: " .. DIR .. name); return nil end
        local s = loadAudioStream(path)
        if s and loop then setAudioStreamLooped(s, true) end
        return s
    end
    local function play(s, vol)
        if not s then return end
        setAudioStreamVolume(s, vol)
        setAudioStreamState(s, 1)
    end
    local function pickTrack()
        local n = #playlist
        if n == 0 then return nil end
        local i = math.random(n)
        if n > 1 and i == lastTrack then i = i % n + 1 end
        lastTrack = i
        return playlist[i]
    end
    local function scheduleSfx()
        local lo, hi = cfg.amb_gapmin, math.max(cfg.amb_gapmin, cfg.amb_gapmax)
        nextSfx = now() + lo + math.random() * (hi - lo)
    end
    local function playRandomSfx(scale)
        local h = getTimeOfDay()
        local c = (h >= 20 or h < 6) and 3 or 2
        local total = 0
        for _, e in ipairs(SFX) do total = total + e[c] end
        local r = math.random() * total
        for _, e in ipairs(SFX) do
            r = r - e[c]
            if r <= 0 then
                play(sfx[e[1]], cfg.amb_effects * scale * (0.5 + math.random() * 0.5))
                return
            end
        end
    end
    local function approach(cur, target, full, dt)
        local step = cfg.amb_fade > 0 and dt / cfg.amb_fade * math.max(full, 0.05) or 1
        if cur < target then return math.min(cur + step, target) end
        return math.max(cur - step, target)
    end
    local function loadAll()
        loaded = true
        if type(loadAudioStream) ~= "function" then return end
        -- co StreetAmbient/nhac.(mp3|wav|ogg) thi chi dung dung file nay
        single = find("nhac") ~= nil
        if single then
            bed = load("nhac", true)
        else
            bed = load("city_loop", true)
            for _, e in ipairs(SFX) do sfx[e[1]] = load(e[1]) end
        end
        for i = 1, 3 do
            if find("afk" .. i) then playlist[#playlist + 1] = load("afk" .. i, true) end
        end
        if #playlist == 0 then
            if find("afk") then playlist[1] = load("afk", true)
            elseif not single then playlist[1] = load("afk_beat", true) end
        end
        scheduleSfx()
    end

    -- khong goi lenh game doc ten khu vuc de tranh crash
    local CITIES = {
        { "Los Santos", 44.6, -2892.9, 2997.0, -768.0 },
        { "San Fierro", -2997.4, -1115.5, -1213.9, 1659.6 },
        { "Las Venturas", 869.4, 596.3, 2997.0, 2993.8 },
    }
    local function T4(t) return t[I18N.cur()] end
    local function locationName()
        if getActiveInterior() ~= 0 then return T4({ "Di dalam gedung", "Indoors", "Trong nhà", "Nasa loob" }) end
        local x, y = getCharCoordinates(PLAYER_PED)
        for _, z in ipairs(CITIES) do
            if x >= z[2] and y >= z[3] and x <= z[4] and y <= z[5] then return z[1] end
        end
        return T4({ "Pinggiran kota", "Countryside", "Vùng ngoại ô", "Labas ng lungsod" })
    end
    local function refreshInfo()
        info.place = locationName()
        info.hour, info.minute = getTimeOfDay()
        info.hp = math.max(0, math.min(getCharHealth(PLAYER_PED), 100))
    end

    local function enterAfk()
        if afk or not doesCharExist(PLAYER_PED) or isCharDead(PLAYER_PED) then return false end
        afk, afkStart = true, now()
        afkHealth = getCharHealth(PLAYER_PED)
        refreshInfo()
        displayHud(false)
        displayRadar(false)
        if music == nil or getAudioStreamState(music) ~= 1 then
            music = pickTrack()
            musicVol = 0
            play(music, 0)
        end
        return true
    end
    local function exitAfk()
        if not afk then return end
        afk = false
        lastActivity = now()
        displayHud(true)
        displayRadar(true)
    end
    M.exitAfk = exitAfk

    -- ---------- ve man hinh AFK ----------
    local V
    local function text(dl, font, size, x, y, color, str, align)
        if not I18N.vn then str = I18N.strip(str) end
        if not font then font = imgui.GetFont() end
        imgui.PushFont(font)
        local w = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
        imgui.PopFont()
        x = x - w * (align or 0)
        dl:AddTextFontPtr(font, size, V(x + 2, y + 2), col32(0, 0, 0, 0.7), str)
        dl:AddTextFontPtr(font, size, V(x, y), color, str)
    end
    local TIPS = {
        { "Jalanan tidak pernah tidur.", "The streets never sleep.", "Đường phố không bao giờ ngủ.", "Hindi natutulog ang kalye." },
        { "Rem tangan tepat waktu, tikungan lebih mulus.", "Time the handbrake for a cleaner corner.", "Phanh tay đúng lúc, ôm cua đẹp hơn.", "Tamang handbrake, mas magandang liko." },
        { "Dengar sirene? Saatnya ganti rute.", "Hear sirens? Time to change route.", "Nghe tiếng còi hụ? Đến lúc đổi đường rồi.", "May sirena? Lumipat na ng daan." },
        { "Modifikasi saja tak cukup, skill yang menentukan.", "Mods are not enough, the driver decides.", "Xe độ chưa đủ, tay lái mới quyết định.", "Hindi sapat ang mods, nasa driver iyan." },
        { "Istirahat sebentar, minum dulu.", "Take a break and have some water.", "Nghỉ tay một chút, uống ngụm nước nào.", "Pahinga muna, uminom ng tubig." },
    }
    local function drawAfk()
        V = imgui.ImVec2
        local dl = imgui.GetBackgroundDrawList()
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local dpi = MONET_DPI_SCALE or 1
        local big, mid, small = fonts.hud, fonts.menu, fonts.menu
        local sBig, sMid, sSmall = sh * 0.11, sh * 0.045, 16 * dpi
        local t = now() - afkStart
        local intro = math.min(t / 0.8, 1)
        local bar = sh * 0.065 * (1 - (1 - intro) ^ 3)
        local clear, dark = col32(0, 0, 0, 0), col32(0, 0, 0, 0.55 * intro)
        local orange, cyan, white = col32(1, 0.55, 0.05, intro), col32(0.1, 0.9, 1, intro), col32(1, 1, 1, intro)

        dl:AddRectFilled(V(0, 0), V(sw, sh), col32(0.02, 0.01, 0.08, 0.08 * intro))
        dl:AddRectFilledMultiColor(V(0, 0), V(sw * 0.34, sh), dark, clear, clear, dark)
        dl:AddRectFilledMultiColor(V(sw * 0.84, 0), V(sw, sh), clear, dark, dark, clear)
        dl:AddRectFilled(V(0, 0), V(sw, bar), col32(0, 0, 0, 1))
        dl:AddRectFilled(V(0, sh - bar), V(sw, sh), col32(0, 0, 0, 1))

        local run = (t * 0.35) % 1.4 - 0.2
        dl:AddRectFilled(V(0, bar), V(sw, bar + 3), col32(1, 0.55, 0.05, 0.35 * intro))
        dl:AddRectFilled(V(sw * run, bar), V(sw * run + sw * 0.18, bar + 3), orange)
        dl:AddRectFilled(V(0, sh - bar - 3), V(sw, sh - bar), col32(0.1, 0.9, 1, 0.35 * intro))
        dl:AddRectFilled(V(sw * (1 - run) - sw * 0.18, sh - bar - 3), V(sw * (1 - run), sh - bar), cyan)

        local left = sw * 0.06
        text(dl, big, sBig, left, sh * 0.19, white, os.date("%H:%M"))
        text(dl, mid, sMid, left, sh * 0.32, orange, "G-FORCE  //  AFK")
        local s = math.floor(t)
        text(dl, mid, sMid, left, sh * 0.39, cyan, string.format(T4({ "Istirahat %02d:%02d", "Away %02d:%02d", "Đã nghỉ %02d:%02d", "Nagpahinga %02d:%02d" }), math.floor(s / 60), s % 60))
        text(dl, small, sSmall, left, sh * 0.47, white, string.format(T4({ "Jam dalam game %02d:%02d", "In-game time %02d:%02d", "Giờ trong game %02d:%02d", "Oras sa laro %02d:%02d" }), info.hour, info.minute))
        text(dl, mid, sMid, left, sh * 0.52, orange, info.place)
        dl:AddRectFilled(V(left, sh * 0.60), V(left + sw * 0.2, sh * 0.615), col32(1, 1, 1, 0.2 * intro))
        dl:AddRectFilled(V(left, sh * 0.60), V(left + sw * 0.2 * info.hp / 100, sh * 0.615), orange)

        local bw = sw * 0.009
        local base = sh - bar - sh * 0.04
        for i = 0, 19 do
            local beat = math.exp(-((t * 128 / 60) % 1) * 3)
            local v = 0.25 + 0.45 * math.abs(math.sin(t * (2.1 + (i % 5) * 0.7) + i)) + 0.3 * beat
            local x = sw * 0.94 - (20 - i) * bw * 1.4
            dl:AddRectFilled(V(x, base - sh * 0.16 * v), V(x + bw, base), i % 2 == 0 and orange or cyan)
        end

        text(dl, small, sSmall, sw * 0.5, bar * 0.15, white, T4(TIPS[math.floor(t / 8) % #TIPS + 1]), 0.5)
        local pulse = 0.45 + 0.55 * math.abs(math.sin(t * 2))
        text(dl, mid, sMid, sw * 0.5, sh - bar * 0.88, col32(1, 1, 1, pulse * intro), T4({ "KETUK UNTUK LANJUT", "TAP TO CONTINUE", "CHẠM ĐỂ TIẾP TỤC", "I-TAP PARA MAGPATULOY" }), 0.5)
    end

    function M.register(f)
        fonts = f
        local frame = imgui.OnFrame(function() return afk and not gamePaused() end, drawAfk)
        frame.HideCursor = true
    end

    -- tra ve false = chan cam ung (cham de thoat AFK khong lot vao game)
    function M.onTouch(kind, id)
        lastActivity = now()
        if afk and kind == PUSH then
            swallow[id] = true
            exitAfk()
            return false
        end
        if swallow[id] then
            if kind == POP then swallow[id] = nil end
            return false
        end
    end

    -- goi moi frame o vong lap chinh; busy = dang chay intro
    function M.update(dt, busy, panelOpen)
        local t = now()
        if not readyAt then readyAt = t + cfg.amb_delay; lastActivity = t end
        if not loaded and t >= readyAt then loadAll(); lastActivity = t end

        local ready = isPlayerPlaying(PLAYER_HANDLE) and doesCharExist(PLAYER_PED)
        local paused = gamePaused()

        -- yeu cau tu bang cai dat / lenh chat (xu ly o luong main)
        if M.wantAfk then
            M.wantAfk = false
            if ready and not paused and not busy then
                if not loaded then loadAll() end
                lastActivity = t
                enterAfk()
            end
        end
        if M.wantSfx then
            M.wantSfx = false
            if ready then
                if not loaded then loadAll() end
                playRandomSfx(1)
            end
        end

        if music and getAudioStreamState(music) == 1 then
            musicVol = approach(musicVol, afk and cfg.amb_music or 0, cfg.amb_music, dt)
            setAudioStreamVolume(music, musicVol)
            if not afk and musicVol <= 0 then setAudioStreamState(music, 0) end
        end

        if bed then
            local state = getAudioStreamState(bed)
            if cfg.amb_on and ready and not paused and not busy then
                if state ~= 1 and state ~= 2 then bedVol = 0 end
                if state == 2 then setAudioStreamState(bed, 3)
                elseif state ~= 1 then setAudioStreamState(bed, 1) end
                local k = 1
                if getActiveInterior() ~= 0 then k = 0.25
                elseif afk then k = 0.5
                elseif isCharInAnyCar(PLAYER_PED) then k = 0.7 end
                local vol = cfg.amb_city * k
                if single and afk then vol = #playlist > 0 and 0 or cfg.amb_music end
                bedVol = approach(bedVol, vol, math.max(cfg.amb_city, single and cfg.amb_music or 0), dt)
                setAudioStreamVolume(bed, bedVol)
            elseif state == 1 then
                setAudioStreamState(bed, 2)
            end
        end

        if paused or not ready or busy then
            for _, s in pairs(sfx) do
                if getAudioStreamState(s) == 1 then setAudioStreamState(s, 0) end
            end
            exitAfk()
            lastActivity = t
            return
        end

        if loaded and cfg.amb_on and t >= nextSfx then
            if getActiveInterior() == 0 then playRandomSfx(afk and 0.6 or 1) end
            scheduleSfx()
        end

        -- di chuyen cung tinh la dang choi (vi du dang giu ga)
        local x, y, z = getCharCoordinates(PLAYER_PED)
        if lastPos and getDistanceBetweenCoords3d(x, y, z, lastPos[1], lastPos[2], lastPos[3]) > 0.6 then
            lastActivity = t
            if afk and not isCharInAnyCar(PLAYER_PED) then exitAfk() end
            lastPos = { x, y, z }
        elseif not lastPos then
            lastPos = { x, y, z }
        end

        if afk then
            refreshInfo()
            if isCharDead(PLAYER_PED) or getCharHealth(PLAYER_PED) < afkHealth then exitAfk() end
        elseif loaded and cfg.amb_afk > 0 and not panelOpen and t - lastActivity >= cfg.amb_afk then
            enterAfk()
        end
    end

    function M.shutdown()
        exitAfk()
        if bed then setAudioStreamState(bed, 0) end
        if music then setAudioStreamState(music, 0) end
        for _, s in pairs(sfx) do setAudioStreamState(s, 0) end
    end
    return M
end)()

-- ===================== Intro (logo + slideshow + nhac) =====================
-- Tai nguyen van nam trong thu muc intro_screen/ canh script; intro.cfg van dung duoc.
local Intro = (function()
    local M = {}
    local fonts, fontText
    local texCache = {}
    local CFG = {
        slide_time   = 5.0,    -- cu moi bao nhieu giay thi bat dau fade sang anh tiep theo
        fade_time    = 1.2,    -- thoi gian fade giua 2 anh
        fade_io      = 0.8,    -- thoi gian fade vao / fade ra cua ca man hinh
        logo_w       = 0.42,   -- chieu rong logo = bao nhieu phan man hinh (0..1)
        logo_y       = 0.40,   -- vi tri tam logo theo chieu doc (0 = tren cung, 1 = duoi cung)
        text_y       = 0.72,   -- vi tri dong chu
        text_size    = 0.04,   -- co chu = bao nhieu phan chieu cao man hinh
        dim          = 0.35,   -- do toi phu len anh nen (0 = khong phu)
        wait_connect = 1,      -- 1 = doi vao server roi moi hien, 0 = hien ngay khi game nap script
        connect_wait_max = 30, -- doi toi da bao nhieu giay (qua thi hien luon)
        max_images   = 12,     -- so anh nen toi da duoc nap
        overscan     = 8,      -- pixel: phu rong ra ngoai man hinh moi canh (het ho 1-2px o mep)
        bg_zoom      = 1.0,    -- phong to anh nen them (1.0 = vua khung, 1.05 = to hon 5%)
        text         = "PRESS ANY KEY TO CONTINUE",
        -- hieu ung khi cham: noi dung toi dan -> den kin -> den mo dan de lo game
        out_black    = 1.0,    -- giay: anh/logo/chu toi dan thanh den
        out_hold     = 0.3,    -- giay: giu man den
        out_reveal   = 1.4,    -- giay: man den mo dan de lo game
        -- chu chao hien tren man den sau khi cham
        welcome_text = "WELCOME BACK", -- de trong = tat
        welcome_size = 0.15,   -- co chu = bao nhieu phan chieu cao man hinh
        welcome_time = 2.0,    -- giay: giu chu ro truoc khi fade out
        wall_time    = 7.0,    -- giay: giu bang chao (cham man hinh de bo qua)
        welcome_fade_in  = 1.2, -- giay: chu fade vao tu tu (muot, smoothstep)
        welcome_fade_out = 0.6, -- giay: chu fade out
        welcome_rise = 0.02,   -- chu truot nhe tu duoi len khi fade vao (phan chieu cao man hinh, 0 = tat)
        welcome_sfx  = 1,      -- 1 = phat am thanh khi WELCOME BACK hien, 0 = tat
        welcome_vol  = 1.0,    -- am luong am thanh welcome
        welcome_sfx_delay = 0.0, -- giay: tre bao lau sau khi chu bat dau hien thi moi phat am thanh
        -- am thanh
        music        = 1,      -- 1 = phat nhac nen, 0 = tat
        music_vol    = 0.7,
        music_fade_in= 2.0,    -- giay: nhac nho dan len khi intro hien
        confirm_vol  = 1.0,    -- am luong tieng xac nhan
    }

    local function baseDir()
        return Asset.root("intro_screen") .. "intro_screen/"
    end

    local function loadCfg()
        pcall(function()
            local f = io.open(baseDir() .. "intro.cfg", "r")
            if not f then return end
            for raw in f:lines() do
                local line = raw:gsub("^\239\187\191", "")
                local k, v = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
                if k and CFG[k] ~= nil then
                    if type(CFG[k]) == "number" then
                        CFG[k] = tonumber(v) or CFG[k]
                    else
                        CFG[k] = v
                    end
                end
            end
            f:close()
        end)
    end

    -- ===================== trang thai =====================
    -- phase: "off" (khong hien) | "in" (fade vao) | "idle" (cho cham) | "out" (fade ra)
    local S = {
        phase = "off", master = 0, t = 0,
        queue = {}, qi = 1,        -- hang doi nap texture (1 file / frame)
        loaded = {},               -- cac anh nen da nap: { tex, sz, shown }
        logo = nil, logoSz = nil,
        cur = nil, nxt = nil, fade = 0, timer = 0,
        errCount = 0,
        outT = 0, confirmReq = false,
        welcomeReq = false, welcomePlayed = false,
        name = nil,                -- ten nguoi choi (lay o luong main)
    }
    local startIntro                -- khai bao truoc, dinh nghia ben duoi

    local function listDir(dir)
        local names = {}
        local ok, lfs = pcall(require, "lfs")
        if ok and lfs then
            pcall(function()
                for e in lfs.dir(dir) do
                    if e ~= "." and e ~= ".." then names[#names + 1] = e end
                end
            end)
        end
        return names
    end

    local function pngSize(path)
        local f = io.open(path, "rb")
        if not f then return nil end
        local d = f:read(24); f:close()
        if not d or #d < 24 or d:sub(2, 4) ~= "PNG" then return nil end
        local b = { d:byte(17, 24) }
        return b[1] * 16777216 + b[2] * 65536 + b[3] * 256 + b[4],
               b[5] * 16777216 + b[6] * 65536 + b[7] * 256 + b[8]
    end

    -- doc kich thuoc JPEG tu header (SOFn marker)
    local function jpgSize(path)
        local f = io.open(path, "rb")
        if not f then return nil end
        local ok, w, h = pcall(function()
            if f:read(2) ~= "\255\216" then return nil end
            while true do
                local b = f:read(1)
                if not b then return nil end
                if b == "\255" then
                    local m = f:read(1)
                    if not m then return nil end
                    local mb = m:byte()
                    while mb == 255 do
                        m = f:read(1)
                        if not m then return nil end
                        mb = m:byte()
                    end
                    if mb >= 0xC0 and mb <= 0xCF and mb ~= 0xC4 and mb ~= 0xC8 and mb ~= 0xCC then
                        f:read(3)
                        local d = f:read(4)
                        if not d or #d < 4 then return nil end
                        return d:byte(3) * 256 + d:byte(4), d:byte(1) * 256 + d:byte(2)
                    elseif mb ~= 0 and mb ~= 1 and not (mb >= 0xD0 and mb <= 0xD9) then
                        local l = f:read(2)
                        if not l or #l < 2 then return nil end
                        f:seek("cur", l:byte(1) * 256 + l:byte(2) - 2)
                    end
                end
            end
        end)
        f:close()
        if ok and w and h then return w, h end
        return nil
    end

    local function imgSize(path)
        local ext = path:lower():match("%.(%w+)$")
        if ext == "png" then return pngSize(path) end
        if ext == "jpg" or ext == "jpeg" then return jpgSize(path) end
        return nil
    end

    local function createTex(path)
        if imgui.CreateTextureFromFile then
            return pcall(imgui.CreateTextureFromFile, path)
        elseif imgui.CreateTextureFromFileInMemory then
            local f = io.open(path, "rb")
            if not f then return false, "khong mo duoc file" end
            local data = f:read("*a"); f:close()
            return pcall(imgui.CreateTextureFromFileInMemory, data, #data)
        end
        return false, "mimgui khong co CreateTextureFromFile"
    end

    -- crop kieu "cover": lap day khung ti le `target` ma khong meo anh
    local function coverUV(sz, target)
        if not sz or target <= 0 then return 0, 0, 1, 1 end
        local ar = sz[1] / sz[2]
        if ar > target then
            local k = target / ar
            return (1 - k) / 2, 0, (1 + k) / 2, 1
        end
        local k = ar / target
        return 0, (1 - k) / 2, 1, (1 + k) / 2
    end

    -- ===================== danh sach file =====================
    local function collectBg()
        local dir = baseDir() .. "bg/"
        -- chi nhan anh ten 1..12 (1.jpg, 2.png...), moi so 1 anh; file ten khac bi bo qua
        local byNum = {}
        local names = listDir(dir)
        table.sort(names)
        for _, e in ipairs(names) do
            local num, ext = e:lower():match("^([1-9]%d?)%.(%a+)$")
            num = tonumber(num)
            if num and num <= 12 and (ext == "png" or ext == "jpg" or ext == "jpeg") then
                byNum[num] = byNum[num] or dir .. e
            end
        end
        local files = {}
        for n = 1, 12 do
            if not byNum[n] and #names == 0 then      -- khong co lfs: thu doan ten file
                for _, ext in ipairs({ ".png", ".jpg", ".jpeg", ".PNG", ".JPG", ".JPEG" }) do
                    if fileExists(dir .. n .. ext) then byNum[n] = dir .. n .. ext; break end
                end
            end
            files[#files + 1] = byNum[n]
        end
        -- tron ngau nhien de anh dau tien cung khac nhau moi lan
        for i = #files, 2, -1 do
            local j = math.random(i)
            files[i], files[j] = files[j], files[i]
        end
        while #files > math.max(1, math.floor(CFG.max_images)) do table.remove(files) end
        return files
    end

    local function findLogo()
        local dir = baseDir()
        for _, nm in ipairs({ "logo.png", "logo.PNG", "logo.jpg", "logo.jpeg" }) do
            if fileExists(dir .. nm) then return dir .. nm end
        end
    end

    local function releaseAll()
        S.loaded, S.logo, S.logoSz = {}, nil, nil
        S.cur, S.nxt, S.queue, S.qi = nil, nil, {}, 1
    end

    -- nap 1 file moi frame (tranh dung hinh khi nap nhieu anh lon cung luc)
    local function loadStep()
        local q = S.queue[S.qi]
        if not q then return end
        S.qi = S.qi + 1
        local tex, ok = texCache[q.path], true
        if not tex then ok, tex = createTex(q.path); if ok and tex then texCache[q.path] = tex end end
        if not (ok and tex) then
            print("[G-FORCE] khong nap duoc " .. q.path .. ": " .. tostring(tex))
            return
        end
        local w, h = imgSize(q.path)
        local sz = (w and h and w > 0 and h > 0) and { w, h } or nil
        if q.kind == "logo" then
            S.logo, S.logoSz = tex, sz
        else
            S.loaded[#S.loaded + 1] = { tex = tex, sz = sz, shown = false }
        end
    end

    local function pickNext(exclude)
        local cand = {}
        for _, e in ipairs(S.loaded) do
            if not e.shown and e ~= exclude then cand[#cand + 1] = e end
        end
        if #cand == 0 then
            for _, e in ipairs(S.loaded) do e.shown = false end
            for _, e in ipairs(S.loaded) do
                if e ~= exclude then cand[#cand + 1] = e end
            end
        end
        if #cand == 0 then return exclude end
        local e = cand[math.random(#cand)]
        e.shown = true
        return e
    end

    -- ===== bang chao kieu "tuong thanh tich": ten nguoi choi, hang, doi thu nen vuot =====
    -- du lieu lay tu M.wall (gan o cuoi file, sau khi co Race + bang xep hang)
    local function drawWall(dl, sw, sh, t, alpha)
        local C = col32
        local function tx(id, en, vi, tl)
            local n = I18N.cur()
            local v = n == 1 and id or n == 2 and en or n == 4 and tl or vi
            if not I18N.vn then v = I18N.strip(v) end
            return v
        end
        local data = {}
        if M.wall then
            local ok, d = pcall(M.wall.data)
            if ok and d then data = d end
        end
        local name = S.name or "Racer"
        local ar, ag, ab = cfg.accr, cfg.accg, cfg.accb
        imgui.SetWindowFontScale(1.0)
        local base = imgui.GetFontSize()
        if base <= 0 then base = 24 end
        local function text(str, x, y, size, maxw, r, g, b, a)
            imgui.SetWindowFontScale(size / base)
            local w = imgui.CalcTextSize(str).x
            if w > maxw then imgui.SetWindowFontScale(size / base * maxw / w) end
            dl:AddText(imgui.ImVec2(x + 2, y + 2), C(0, 0, 0, 0.6 * a), str)
            dl:AddText(imgui.ImVec2(x, y), C(r, g, b, a), str)
        end
        local function slide(delay)          -- truot vao tu ben trai, lan luot
            local f = clamp((t - delay) / 0.45, 0, 1)
            f = 1 - (1 - f) ^ 3
            return -(1 - f) * sw * 0.12, f * alpha
        end

        local x, w = sw * 0.1, sw * 0.8
        local ox, a = slide(0)
        text("WELCOME BACK", x + ox, sh * 0.09, sh * 0.055, w, ar, ag, ab, a)
        ox, a = slide(0.1)
        text(name, x + ox, sh * 0.155, sh * 0.13, w, 1, 1, 1, a)
        dl:AddRectFilled(imgui.ImVec2(x + ox, sh * 0.31), imgui.ImVec2(x + ox + w, sh * 0.316), C(ar, ag, ab, a))

        local function card(i, title, main, sub)
            local cx, ca = slide(0.25 + i * 0.18)
            local y, h = sh * (0.35 + (i - 1) * 0.175), sh * 0.155
            dl:AddRectFilled(imgui.ImVec2(x + cx, y), imgui.ImVec2(x + cx + w, y + h), C(0.09, 0.11, 0.16, 0.95 * ca))
            dl:AddRectFilled(imgui.ImVec2(x + cx, y), imgui.ImVec2(x + cx + sw * 0.008, y + h), C(ar, ag, ab, ca))
            local ix, iw = x + cx + sw * 0.03, w - sw * 0.05
            text(title, ix, y + h * 0.08, h * 0.2, iw, 0.65, 0.7, 0.8, ca)
            text(main, ix, y + h * 0.33, h * 0.34, iw, 1, 1, 1, ca)
            text(sub, ix, y + h * 0.72, h * 0.2, iw, 0.65, 0.7, 0.8, ca)
        end

        local modes = { drift = "drift battle", race = tx("balapan", "race", "đua", "karera"), highway = "highway" }

        -- the 1: doi thu gan nhat nen vuot
        local r = data.rival
        if r then
            card(1, tx("REKOMENDASI", "RECOMMENDED FOR YOU", "ĐỀ XUẤT CHO BẠN", "MUNGKAHI PARA SA IYO"),
                string.format(tx("%s unggul %d menang %s", "%s is %d %s wins ahead", "%s hơn bạn %d trận %s", "Lamang si %s ng %d panalo sa %s"),
                    r.name, r.gap, modes[r.mode]),
                string.format(tx("%s, kejar dia!", "%s, go take that spot!", "%s, vượt qua họ đi!", "%s, habulin mo!"), name))
        else
            local msg = data.guest and tx("Masuk dengan Discord untuk dapat rival", "Log in with Discord to get rivals",
                    "Đăng nhập Discord để có đối thủ", "Mag-login sa Discord para sa karibal")
                or data.loading and tx("Memuat...", "Loading...", "Đang tải...", "Naglo-load...")
                or data.first and tx("Kamu di puncak!", "You are on top!", "Bạn đang đứng đầu!", "Nasa tuktok ka!")
                or tx("Belum ada rival", "No rival yet", "Chưa có đối thủ", "Wala pang karibal")
            card(1, tx("REKOMENDASI", "RECOMMENDED FOR YOU", "ĐỀ XUẤT CHO BẠN", "MUNGKAHI PARA SA IYO"), msg,
                string.format(tx("Jalan sudah menunggu, %s", "The road is waiting, %s", "Đường đua đang chờ, %s", "Naghihintay ang daan, %s"), name))
        end

        -- the 2: hang tren bang xep hang
        card(2, tx("PERINGKAT", "LEADERBOARD", "BẢNG XẾP HẠNG", "RANGGO"),
            data.rank and string.format("#%d / %d", data.rank, data.count) or "--",
            tx("Total menang", "Total wins", "Tổng số trận thắng", "Kabuuang panalo") .. ": " .. (data.wins or 0))

        -- the 3: thanh tich cua minh
        local sec = math.floor(data.playtime or 0)
        card(3, tx("CATATANMU", "YOUR RECORD", "THÀNH TÍCH CỦA BẠN", "IYONG REKORD"),
            string.format("Drift %d  |  %s %d  |  Highway %d", data.dw or 0, tx("Balap", "Race", "Đua", "Karera"), data.rw or 0, data.hw or 0),
            string.format(tx("Waktu main: %d jam %d menit", "Play time: %dh %dm", "Thời gian chơi: %d giờ %d phút", "Oras ng laro: %dh %dm"),
                math.floor(sec / 3600), math.floor(sec / 60) % 60))

        ox, a = slide(1.0)
        text(tx("Ketuk untuk lanjut", "Tap to continue", "Chạm để vào game", "Pindutin para magpatuloy"),
            x, sh * 0.9, sh * 0.04, w, 1, 1, 1, a * (0.5 + 0.5 * math.abs(math.sin(t * 3))))
        imgui.SetWindowFontScale(1.0)
    end

    startIntro = function()
        if M.wall then pcall(M.wall.load) end      -- tai BXH som de kip hien
        releaseAll()
        local q = {}
        local lg = findLogo()
        if lg then q[#q + 1] = { kind = "logo", path = lg } end
        for _, p in ipairs(collectBg()) do q[#q + 1] = { kind = "bg", path = p } end
        S.queue, S.qi = q, 1
        S.master, S.t, S.fade, S.timer = 0, 0, 0, 0
        S.errCount = 0
        S.outT, S.confirmReq = 0, false
        S.welcomeReq, S.welcomePlayed = false, false
        S.name = nil
        S.phase = "in"
    end

    function M.loadFont(io)        -- cung thu tu font nhu intro_screen.lua goc
        for _, path in ipairs({
            baseDir() .. "font.ttf", baseDir() .. "font.otf",
            "/system/fonts/Roboto-Light.ttf", "/system/fonts/Roboto-Regular.ttf",
            "/system/fonts/NotoSans-Regular.ttf", "/system/fonts/DroidSans.ttf",
        }) do
            if fileExists(path) then
                pcall(function()
                    local ffi = require("ffi")
                    M.rng = ffi.new("ImWchar[17]", { 0x20, 0xFF, 0x102, 0x103, 0x110, 0x111, 0x128, 0x129,
                        0x168, 0x169, 0x1A0, 0x1B0, 0x1EA0, 0x1EF9, 0x2000, 0x206F, 0 })   -- co tieng Viet
                    fontText = io.Fonts:AddFontFromFileTTF(path, 64, nil, M.rng)
                end)
                return
            end
        end
    end

    function M.register(f)
        fonts = f
        -- ===================== ve man hinh =====================
        local function guard(body)
            return function(self)
                local dp = { win = false, font = false }
                local ok, err = pcall(body, self, dp)
                if ok then
                    S.errCount = 0
                else
                    if dp.clip then pcall(dp.clip.PopClipRect, dp.clip) end
                if dp.win then pcall(imgui.End) end
                    if dp.font then pcall(imgui.PopFont) end
                    S.errCount = S.errCount + 1
                    if S.errCount == 1 then print("[G-FORCE] loi intro: " .. tostring(err)) end
                    if S.errCount >= 30 then      -- loi lien tuc: tu tat de khong ket man hinh
                        S.phase = "off"
                        pcall(releaseAll)
                    end
                end
            end
        end

        imgui.OnFrame(function() return S.phase ~= "off" end, guard(function(self, dp)
            self.HideCursor = true
            local C = col32
            local io = imgui.GetIO()
            local sw, sh = io.DisplaySize.x, io.DisplaySize.y
            local dt = clamp(io.DeltaTime, 0.001, 0.1)
            S.t = S.t + dt

            loadStep()

            -- blackA: do dac lop den | contentA: do dac anh nen + logo + chu
            -- vao: ca hai tang 0 -> 1. Ra: noi dung toi dan (den giu nguyen) -> giu den -> den mo dan
            local blackA, contentA, welcomeA, welcomeRise = 1, 1, 0, 0
            if S.phase == "in" then
                S.master = S.master + dt / math.max(CFG.fade_io, 0.05)
                if S.master >= 1 then S.master = 1; S.phase = "idle" end
                blackA, contentA = S.master, S.master
            elseif S.phase == "out" then
                S.outT = S.outT + dt
                local tb = math.max(CFG.out_black, 0.05)
                local th = math.max(CFG.out_hold, 0)
                local tr = math.max(CFG.out_reveal, 0.05)
                if S.outT < tb then
                    local f = S.outT / tb
                    contentA = 1 - f * f * (3 - 2 * f)
                else
                    contentA = 0
                end
                local wfi = math.max(CFG.welcome_fade_in, 0.05)
                local wfo = math.max(CFG.welcome_fade_out, 0.05)
                local wt = math.max(CFG.welcome_time, CFG.wall_time, 0)
                local wdur = (CFG.welcome_text ~= "") and (wfi + wt + wfo) or 0
                local t1 = S.outT - tb - th        -- thoi gian tinh tu luc chu chao bat dau
                if t1 > 0 and t1 < wdur then       -- fade vao -> giu -> fade out (smoothstep)
                    local a
                    if t1 < wfi then
                        local f = t1 / wfi
                        a = f * f * (3 - 2 * f)
                        welcomeRise = 1 - f                        -- 1 -> 0: chu truot len dan
                    elseif t1 > wdur - wfo then
                        local f = (wdur - t1) / wfo
                        a = f * f * (3 - 2 * f)
                    else
                        a = 1
                    end
                    welcomeA = clamp(a, 0, 1)
                    -- bao luong main phat am thanh welcome (1 lan duy nhat)
                    if not S.welcomePlayed and t1 >= math.max(CFG.welcome_sfx_delay, 0) then
                        S.welcomePlayed, S.welcomeReq = true, true
                    end
                end
                local t2 = t1 - wdur               -- chu tat han roi moi lo game
                if t2 > 0 then
                    local f = clamp(t2 / tr, 0, 1)
                    blackA = 1 - f * f * (3 - 2 * f)
                    if t2 >= tr then
                        S.phase = "off"
                        releaseAll()
                        return
                    end
                end
            end

            -- slideshow: cu moi slide_time giay thi fade sang anh ngau nhien khac
            if #S.loaded > 0 then
                if not S.cur then S.cur = pickNext(nil); S.timer = 0 end
                if S.nxt then
                    S.fade = S.fade + dt / math.max(CFG.fade_time, 0.05)
                    if S.fade >= 1 then S.cur, S.nxt, S.fade = S.nxt, nil, 0 end
                end
                S.timer = S.timer + dt
                if S.timer >= CFG.slide_time and not S.nxt and #S.loaded > 1 then
                    S.nxt = pickNext(S.cur)
                    S.fade, S.timer = 0, 0
                end
            end

            local useFont = fontText or fonts.menu
            if tostring(CFG.text):find("[\128-\255]") then useFont = fonts.menu end
            if useFont then imgui.PushFont(useFont); dp.font = true end
            -- cua so + hinh ve to hon man hinh `ov` pixel moi canh de khong bi ho o mep
            local ov = clamp(CFG.overscan, 0, 40)
            imgui.SetNextWindowPos(imgui.ImVec2(-ov, -ov), imgui.Cond.Always)
            imgui.SetNextWindowSize(imgui.ImVec2(sw + 2 * ov, sh + 2 * ov), imgui.Cond.Always)
            local flags = imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoMove
                + imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoBackground
                + (imgui.WindowFlags.NoScrollWithMouse or 0)
            imgui.Begin("##introscreen", nil, flags)
            dp.win = true

            local dl = imgui.GetWindowDrawList()
            local m = contentA
            if pcall(dl.PushClipRectFullScreen, dl) then dp.clip = dl end   -- ve tran man hinh, khong bi cat theo padding
            local P0, P1 = imgui.ImVec2(-ov, -ov), imgui.ImVec2(sw + ov, sh + ov)

            dl:AddRectFilled(P0, P1, C(0, 0, 0, blackA))

            local function drawBg(e, a)
                local u0, v0, u1, v1 = coverUV(e.sz, (sw + 2 * ov) / (sh + 2 * ov))
                local z = clamp(CFG.bg_zoom, 1, 3)
                if z > 1 then                                  -- phong to quanh tam
                    local cu, cv = (u0 + u1) / 2, (v0 + v1) / 2
                    local hu, hv = (u1 - u0) / (2 * z), (v1 - v0) / (2 * z)
                    u0, u1, v0, v1 = cu - hu, cu + hu, cv - hv, cv + hv
                end
                pcall(dl.AddImage, dl, e.tex, P0, P1, imgui.ImVec2(u0, v0), imgui.ImVec2(u1, v1), C(1, 1, 1, a))
            end
            if S.cur then drawBg(S.cur, m) end
            if S.nxt then
                local f = clamp(S.fade, 0, 1)
                drawBg(S.nxt, m * f * f * (3 - 2 * f))       -- smoothstep
            end
            if CFG.dim > 0 then dl:AddRectFilled(P0, P1, C(0, 0, 0, clamp(CFG.dim, 0, 1) * m)) end

            -- logo
            if S.logo then
                local ar = S.logoSz and (S.logoSz[2] / S.logoSz[1]) or 0.5
                local lw = sw * CFG.logo_w
                local lh = lw * ar
                local maxh = sh * 0.5
                if lh > maxh then lh = maxh; lw = lh / ar end
                local cx, cy = sw / 2, sh * CFG.logo_y
                pcall(dl.AddImage, dl, S.logo, imgui.ImVec2(cx - lw / 2, cy - lh / 2), imgui.ImVec2(cx + lw / 2, cy + lh / 2),
                    imgui.ImVec2(0, 0), imgui.ImVec2(1, 1), C(1, 1, 1, m))
            end

            -- dong chu nhap nhay
            local txt = tostring(CFG.text or "")
            if not I18N.vn then txt = I18N.strip(txt) end
            if txt ~= "" then
                local pulse = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(S.t * 3.2))
                imgui.SetWindowFontScale(1.0)
                local base = imgui.GetFontSize()
                if base <= 0 then base = 24 end
                imgui.SetWindowFontScale((sh * CFG.text_size) / base)
                local tw = imgui.CalcTextSize(txt).x
                local x, y = sw / 2 - tw / 2, sh * CFG.text_y
                dl:AddText(imgui.ImVec2(x + 2, y + 2), C(0, 0, 0, 0.6 * pulse * m), txt)
                dl:AddText(imgui.ImVec2(x, y), C(1, 1, 1, pulse * m), txt)
                imgui.SetWindowFontScale(1.0)
            end

            -- bang chao co ten nguoi choi (cung font voi dong chu tren)
            if welcomeA > 0 then
                local t1 = S.outT - math.max(CFG.out_black, 0.05) - math.max(CFG.out_hold, 0)
                drawWall(dl, sw, sh, t1, welcomeA)
            end

            -- cham bat ky dau de tiep tuc (chi nhan sau khi da fade vao xong)
            imgui.SetCursorPos(imgui.ImVec2(0, 0))
            local clicked = imgui.InvisibleButton("##introtap", imgui.ImVec2(sw + 2 * ov, sh + 2 * ov))
            if clicked and S.phase == "out" and CFG.welcome_text ~= "" then
                local head = math.max(CFG.out_black, 0.05) + math.max(CFG.out_hold, 0)
                local hold = head + math.max(CFG.welcome_fade_in, 0.05) + math.max(CFG.welcome_time, CFG.wall_time, 0)
                if S.outT > head + 1.0 and S.outT < hold then S.outT = hold end
            end
            if clicked and S.phase == "idle" then
                S.phase = "out"
                S.outT = 0
                S.confirmReq = true          -- main thread se phat tieng xac nhan
            end

            if dp.clip then dp.clip = nil; dl:PopClipRect() end
            dp.win = false
            imgui.End()
            if dp.font then imgui.PopFont(); dp.font = false end
        end))
    end

    -- ===================== am thanh (xu ly o luong main) =====================
    local A = { music = nil, confirm = nil, welcome = nil, mv = 0, active = false }

    local function findAudio(bases)
        local dir = baseDir()
        for _, b in ipairs(bases) do
            for _, ext in ipairs({ ".mp3", ".ogg", ".wav", ".MP3", ".OGG", ".WAV" }) do
                local p = dir .. b .. ext
                local f = io.open(p, "rb")
                if f then f:close(); return p end
            end
        end
    end

    local function loadStream(path, loop)
        if not path or type(loadAudioStream) ~= "function" then return nil end
        local ok, h = pcall(loadAudioStream, path)
        if ok and h then
            if loop then pcall(function() if setAudioStreamLooped then setAudioStreamLooped(h, true) end end) end
            return h
        end
        print("[G-FORCE] khong nap duoc am thanh: " .. tostring(path))
        return nil
    end

    local function audioStop()
        for _, k in ipairs({ "music", "confirm", "welcome" }) do
            if A[k] then
                pcall(setAudioStreamState, A[k], 0)
                pcall(releaseAudioStream, A[k])
                A[k] = nil
            end
        end
        A.active, A.mv = false, 0
    end

    local function audioUpdate(dt)
        if S.phase == "off" then
            if A.active then audioStop() end
            return
        end
        if not A.active then
            A.active, A.mv = true, 0
            if CFG.music ~= 0 then
                A.music = loadStream(findAudio({ "music", "intro", "bgm" }), true)
                if A.music then
                    pcall(setAudioStreamVolume, A.music, 0)
                    pcall(setAudioStreamState, A.music, 1)
                end
            end
            A.confirm = loadStream(findAudio({ "confirm", "click", "select" }), false)
            if CFG.welcome_sfx ~= 0 then
                A.welcome = loadStream(findAudio({ "welcome", "welcome_back", "welcomeback" }), false)
            end
        end

        -- nhac fade in khi intro hien; khi cham thi nho dan ve 0 cung luc man hinh toi dan
        local target = (S.phase == "out") and 0 or 1
        local secs = (target == 1) and math.max(CFG.music_fade_in, 0.1) or math.max(CFG.out_black + CFG.out_hold, 0.1)
        local step = dt / secs
        if A.mv < target then A.mv = math.min(target, A.mv + step)
        elseif A.mv > target then A.mv = math.max(target, A.mv - step) end
        if A.music then
            pcall(setAudioStreamVolume, A.music, A.mv * A.mv * clamp(CFG.music_vol, 0, 1))
            if target == 1 and type(getAudioStreamState) == "function" then       -- het bai -> lap lai
                local ok, st = pcall(getAudioStreamState, A.music)
                if ok and st == 0 then pcall(setAudioStreamState, A.music, 1) end
            end
        end

        if S.confirmReq then
            S.confirmReq = false
            if A.confirm then
                pcall(setAudioStreamVolume, A.confirm, clamp(CFG.confirm_vol, 0, 1))
                pcall(setAudioStreamState, A.confirm, 1)
            end
        end

        -- am thanh WELCOME BACK: phat dung luc chu bat dau fade vao
        if S.welcomeReq then
            S.welcomeReq = false
            if A.welcome then
                pcall(setAudioStreamVolume, A.welcome, clamp(CFG.welcome_vol, 0, 1))
                pcall(setAudioStreamState, A.welcome, 1)
            end
        end
    end

    local function playerName()
        local name
        pcall(function()
            local found, id = sampGetPlayerIdByCharHandle(PLAYER_PED)
            if found then name = sampGetPlayerNickname(id) end
        end)
        return name
    end

    -- doc intro.cfg lam gia tri mac dinh cho bang cai dat (gforce.cfg se ghi de)
    function M.seed()
        loadCfg()
        cfg.intro_slide, cfg.intro_dim = CFG.slide_time, CFG.dim
        cfg.intro_musicvol = CFG.music_vol
        cfg.intro_music = CFG.music ~= 0
        cfg.intro_sfx = CFG.welcome_sfx ~= 0
    end

    function M.active() return S.phase ~= "off" or (M.login ~= nil and M.login.open) end

    function M.start()
        if not startIntro or S.phase ~= "off" then return end
        loadCfg()
        CFG.slide_time, CFG.dim = cfg.intro_slide, cfg.intro_dim
        CFG.music_vol = cfg.intro_musicvol
        CFG.music = cfg.intro_music and 1 or 0
        CFG.welcome_sfx = cfg.intro_sfx and 1 or 0
        startIntro()
    end

    function M.update(dt)
        if S.phase == "out" and not S.name then S.name = playerName() end
        audioUpdate(dt)
    end

    function M.shutdown()
        S.phase = "off"
        audioStop()
    end

    -- hien tu dong khi vao server (goi moi frame cho den khi da hien)
    local waitStart, showAt
    function M.autoStart(t)
        if M.done then return end
        waitStart = waitStart or t
        if not showAt then
            loadCfg()
            local ready = true
            if CFG.wait_connect ~= 0 and sampOn() and type(sampGetGamestate) == "function" then
                local ok, gs = pcall(sampGetGamestate)
                ready = not ok or gs == 3 or (t - waitStart) >= CFG.connect_wait_max
            end
            if ready then showAt = t + 0.5 end
        elseif t >= showAt then
            if M.login and not M.login.done then M.login.show(); return end
            M.done = true
            if cfg.intro_on then M.start() end
        end
    end
    return M
end)()

-- ===================== Man hinh dang nhap (hien truoc intro) =====================
-- gan vao Intro.login de khong ton them local / upvalue
Intro.login = (function()
    local L = { open = false, done = false }
    local buf, t, leaving, okT, errs = nil, 0, nil, nil, 0
    -- thu tu: Indonesia, English, Tieng Viet, Filipino
    local TX = {
        sub     = { "Masuk untuk melanjutkan", "Sign in to continue", "Đăng nhập để tiếp tục", "Mag-sign in para magpatuloy" },
        login   = { "Masuk dengan Discord", "Sign in with Discord", "Đăng nhập bằng Discord", "Mag-sign in gamit ang Discord" },
        code    = { "Kode 8 karakter dari web", "8-character code from the web", "Mã 8 ký tự lấy từ web", "8 na character na code mula sa web" },
        paste   = { "Tempel", "Paste", "Dán", "I-paste" },
        ok      = { "Kirim", "Confirm", "Xác nhận", "Kumpirmahin" },
        guest   = { "Main sebagai tamu", "Play as guest", "Chơi với tư cách khách", "Maglaro bilang bisita" },
        as      = { "Masuk sebagai", "Signing in as", "Đang đăng nhập acc", "Magsa-sign in bilang" },
        loading = { "Memuat profil...", "Loading profile...", "Đang tải hồ sơ...", "Nilo-load ang profile..." },
        auto    = { "Masuk otomatis dalam %d...", "Signing in in %d...", "Tự đăng nhập sau %d...", "Awtomatikong papasok sa %d..." },
        go      = { "Lanjutkan", "Continue", "Tiếp tục", "Magpatuloy" },
        other   = { "Ganti akun", "Use another account", "Đổi tài khoản", "Ibang account" },
        copied  = { "Tautan disalin. Buka di browser, lalu masukkan kode.", "Link copied. Open it in your browser, then enter the code.", "Đã copy link. Mở bằng trình duyệt rồi nhập mã.", "Nakopya ang link. Buksan sa browser, saka ilagay ang code." },
        busy    = { "Memeriksa kode...", "Checking code...", "Đang kiểm tra mã...", "Sinusuri ang code..." },
        success = { "Berhasil masuk", "Signed in", "Đăng nhập thành công", "Naka-sign in na" },
        format  = { "Kode harus 8 karakter", "The code has 8 characters", "Mã phải đủ 8 ký tự", "8 character ang code" },
        bad     = { "Kode salah atau kedaluwarsa", "Wrong or expired code", "Mã sai hoặc đã hết hạn", "Mali o expired ang code" },
        net     = { "Web tidak bisa dihubungi. Coba lagi.", "Could not reach the web. Try again.", "Không kết nối được web. Thử lại.", "Hindi maabot ang web. Subukan ulit." },
        up_title = { "Versi baru tersedia!", "A new version is out!", "Đã có bản mới!", "May bagong bersyon!" },
        up_ask   = { "Perbarui sekarang?", "Update now?", "Bạn muốn cập nhật ngay không?", "Mag-update na ngayon?" },
        up_ver   = { "Versi %d", "Version %d", "Bản %d", "Bersyon %d" },
        up_now   = { "Perbarui sekarang", "Update now", "Cập nhật ngay", "I-update ngayon" },
        up_later = { "Nanti saja", "Later", "Để sau", "Mamaya na" },
        up_wait  = { "Jangan tutup game", "Don't close the game", "Đừng thoát game nhé", "Huwag isara ang laro" },
        up_lock  = { "Versi terlalu lama: battle dikunci", "Too outdated: battle is locked", "Bản quá cũ: battle đang bị khoá", "Sobrang luma: naka-lock ang battle" },
        up_priv  = { "Versi pribadi akan ditimpa (cadangan .bak)", "Your private build will be overwritten (.bak kept)", "Bản riêng sẽ bị ghi đè (có lưu file .bak)", "Mapapalitan ang private build (may .bak)" },
    }
    local function tr(k)
        local s = TX[k][I18N.cur()] or TX[k][2]
        if not I18N.vn then s = I18N.strip(s) end
        return s
    end

    function L.show()
        if L.open or L.done then return end
        L.open, t, leaving, okT, L.autoAt = true, 0, nil, nil, nil
    end

    function L.register(fonts, race, setLang)
        if not imgui then L.done = true; return end
        buf = imgui.new.char[16]()
        local status
        local function body(self, dp)
            self.HideCursor = true
            local io = imgui.GetIO()
            local sw, sh = io.DisplaySize.x, io.DisplaySize.y
            local dt = clamp(io.DeltaTime, 0.001, 0.1)
            t = t + dt
            local a = clamp(t / 0.5, 0, 1)
            if leaving then
                leaving = leaving + dt
                a = 1 - clamp(leaving / 0.4, 0, 1)
                if leaving >= 0.4 then L.open, L.done = false, true; return end
            end
            -- ti le theo CHIEU CAO; chi thu nho them khi man hinh qua hep
            local u = sh / 720
            if 960 * u > sw then u = sw / 960 end
            if not L.logged then
                L.logged = true
                print(string.format("[G-FORCE] login v2: %dx%d u=%.2f", sw, sh, u))
            end
            local V = imgui.ImVec2
            local function C(r, g, b, al) return col32(r / 255, g / 255, b / 255, (al or 1) * a) end

            if fonts.menu then imgui.PushFont(fonts.menu); dp.font = true end
            imgui.SetNextWindowPos(V(-40, -40), imgui.Cond.Always)
            imgui.SetNextWindowSize(V(sw + 80, sh + 80), imgui.Cond.Always)
            local W = imgui.WindowFlags
            imgui.Begin("##gflogin", nil, W.NoTitleBar + W.NoResize + W.NoMove + W.NoScrollbar + W.NoSavedSettings + W.NoBackground)
            dp.win = true
            local dl = imgui.GetWindowDrawList()
            local base = imgui.GetFontSize() / math.max(io.FontGlobalScale, 0.01)
            local function scale(px) imgui.SetWindowFontScale(px * u / base / io.FontGlobalScale) end

            -- nen toi + vet toc do, the dang nhap o giua
            local clipped = pcall(dl.PushClipRectFullScreen, dl)   -- khong bi cat theo le cua so
            dl:AddRectFilled(V(-40, -40), V(sw + 40, sh + 40), col32(0.02, 0.028, 0.05, leaving and 1 or a))
            for i = 0, 13 do
                local y = (i * 61 * u) % sh
                local len = (90 + (i * 47) % 210) * u
                local x = (t * (260 + (i % 5) * 110) * u + i * 317 * u) % (sw + len) - len
                dl:AddLine(V(x, y), V(x + len, y), C(0, 190, 255, 0.10 + (i % 3) * 0.05), (2 + i % 3) * u)
            end

            local U = race.up
            local modal = U ~= nil and U.latest > U.BUILD and not L.upSkip and (not U.busy or U.installing == true)
            local function text(s, x, y, px, color)
                scale(px); dl:AddText(V(x, y), color, s)
            end
            local function fitText(str, x, y, px, color, room, center)
                scale(px)
                local sz = imgui.CalcTextSize(str)
                if sz.x > room then scale(px * room / sz.x); sz = imgui.CalcTextSize(str) end
                dl:AddText(V(center and x + (room - sz.x) / 2 or x, y), color, str)
            end
            local function button(id, label, x, y, w, h, fill, txt, border)
                local hit, held = false, false
                if not modal or id:sub(1, 4) == "##up" then   -- dang hoi cap nhat: khoa nut phia sau
                    imgui.SetCursorScreenPos(V(x, y))
                    hit = imgui.InvisibleButton(id, V(w, h))
                    held = imgui.IsItemActive()
                end
                dl:AddRectFilled(V(x, y), V(x + w, y + h), fill, 14 * u)
                if border then dl:AddRect(V(x, y), V(x + w, y + h), border, 14 * u, 15, 2 * u) end
                if held then dl:AddRectFilled(V(x, y), V(x + w, y + h), C(255, 255, 255, 0.14), 14 * u) end
                fitText(label, x + 8 * u, y + (h - 24 * u) / 2, 24, txt, w - 16 * u, true)
                return hit and not leaving and t > 0.5
            end

            local cw, ch = 900 * u, 540 * u
            local cx, cy = (sw - cw) / 2, (sh - ch) / 2 - 30 * u + (1 - a) * 30 * u
            local lw = 360 * u
            local white, grey = C(255, 255, 255), C(150, 165, 195)
            local cyan, blurple, clear = C(0, 190, 255), C(88, 101, 242), C(255, 255, 255, 0.04)
            dl:AddRectFilled(V(cx, cy), V(cx + cw, cy + ch), C(13, 18, 32, 0.97), 26 * u)
            dl:AddRectFilled(V(cx, cy), V(cx + lw, cy + ch), C(18, 27, 48), 26 * u)
            dl:AddRect(V(cx, cy), V(cx + cw, cy + ch), C(0, 190, 255, 0.35), 26 * u, 15, 2 * u)
            -- cot trai: logo
            for i = 0, 2 do
                local x = cx + (46 + i * 34) * u
                dl:AddQuadFilled(V(x + 24 * u, cy + 60 * u), V(x + 42 * u, cy + 60 * u), V(x + 18 * u, cy + 120 * u), V(x, cy + 120 * u),
                    C(0, 190, 255, 1 - i * 0.3))
            end
            if fonts.hud then
                imgui.PushFont(fonts.hud)
                local hb = imgui.GetFontSize() / math.max(io.FontGlobalScale, 0.01)
                imgui.SetWindowFontScale(70 * u / hb / io.FontGlobalScale)
                dl:AddText(V(cx + 44 * u, cy + 160 * u), white, "G-FORCE")
                imgui.SetWindowFontScale(1)
                imgui.PopFont()
            else
                text("G-FORCE", cx + 44 * u, cy + 160 * u, 60, white)
            end
            dl:AddRectFilled(V(cx + 46 * u, cy + 244 * u), V(cx + 130 * u, cy + 250 * u), cyan, 3 * u)
            fitText(tr("sub"), cx + 46 * u, cy + 268 * u, 22, grey, lw - 70 * u)
            fitText("v" .. tostring(U and U.BUILD or ""), cx + 46 * u, cy + ch - 46 * u, 18, grey, lw - 70 * u)

            -- cot phai: tai khoan
            local X, BW = cx + lw + 40 * u, cw - lw - 80 * u
            if race.discordId() and race.dcState ~= "ok" then
                local id = race.discordId()
                local name, pic = race.dcUser()
                local side = 132 * u
                local px, py = X + (BW - side) / 2, cy + 40 * u
                local p, q = V(px, py), V(px + side, py + side)
                if pic then
                    local ok = pcall(dl.AddImageRounded, dl, pic, p, q, V(0, 0), V(1, 1), white, side / 2)
                    if not ok then dl:AddImage(pic, p, q) end
                else
                    dl:AddRectFilled(p, q, blurple, side / 2)
                    fitText((name and name:match("%w") or "?"):upper(), px, py + 38 * u, 56, white, side, true)
                end
                dl:AddRect(V(px - 5 * u, py - 5 * u), V(px + side + 5 * u, py + side + 5 * u), cyan, side / 2 + 5 * u, 15, 3 * u)
                fitText(tr("as"), X, cy + 190 * u, 19, grey, BW, true)
                fitText(name or tr("loading"), X, cy + 216 * u, 34, white, BW, true)
                fitText("ID " .. id, X, cy + 258 * u, 17, grey, BW, true)
                -- tu dang nhap: dem 3 giay, bam "doi tai khoan" de huy
                if modal then L.autoAt = nil
                elseif not leaving then
                    L.autoAt = L.autoAt or t
                    local k = clamp((t - L.autoAt) / 3, 0, 1)
                    if k >= 1 then leaving = 0 end
                    dl:AddRectFilled(V(X, cy + 296 * u), V(X + BW, cy + 304 * u), C(255, 255, 255, 0.1), 4 * u)
                    dl:AddRectFilled(V(X, cy + 296 * u), V(X + BW * k, cy + 304 * u), cyan, 4 * u)
                    fitText(string.format(tr("auto"), math.max(1, math.ceil(3 - k * 3))), X, cy + 312 * u, 18, grey, BW, true)
                end
                if button("##go", tr("go"), X, cy + 356 * u, BW, 70 * u, cyan, C(5, 16, 28)) then leaving = 0 end
                if button("##other", tr("other"), X, cy + 440 * u, BW, 60 * u, clear, white, C(255, 255, 255, 0.22)) then
                    race.dcLogout(); status, L.autoAt = nil, nil
                end
            else
                L.autoAt = nil
                if button("##login", tr("login"), X, cy + 44 * u, BW, 76 * u, blurple, white) then
                    race.dcLogin(); race.dcState = nil; status = "copied"
                end
                fitText(tr("code"), X, cy + 150 * u, 20, grey, BW)
                scale(30)
                imgui.PushStyleVarVec2(imgui.StyleVar.FramePadding, V(16 * u, 15 * u))
                imgui.PushStyleVarFloat(imgui.StyleVar.FrameRounding, 14 * u)
                imgui.PushStyleColor(imgui.Col.FrameBg, imgui.ImVec4(0.09, 0.12, 0.21, a))
                imgui.PushStyleColor(imgui.Col.Text, imgui.ImVec4(1, 1, 1, a))
                imgui.SetCursorScreenPos(V(X, cy + 184 * u))
                imgui.PushItemWidth(BW - 132 * u)
                if not modal then imgui.InputText("##gfcode", buf, 16) end
                imgui.PopItemWidth()
                imgui.PopStyleColor(2)
                imgui.PopStyleVar(2)
                if button("##paste", tr("paste"), X + BW - 120 * u, cy + 184 * u, 120 * u, 60 * u, C(34, 45, 72), white) and getClipboardText then
                    local ok, s = pcall(getClipboardText)
                    if ok and s then imgui.StrCopy(buf, tostring(s):match("^%s*(.-)%s*$"):sub(1, 15)) end
                end
                if button("##ok", tr("ok"), X, cy + 260 * u, BW, 68 * u, cyan, C(5, 16, 28)) and race.dcState ~= "busy" then
                    status = nil
                    race.dcCode(require("ffi").string(buf))
                end
                if button("##guest", tr("guest"), X, cy + 420 * u, BW, 66 * u, clear, white, C(255, 255, 255, 0.22))
                    and race.dcState ~= "busy" then
                    race.guest = true; leaving = 0
                end
            end

            local msg = race.dcState or status
            if msg == "ok" then
                msg = "success"
                okT = okT or t
                if t - okT > 1.2 and not leaving and not modal then leaving = 0 end
            end
            if msg and TX[msg] then
                local color = (msg == "bad" or msg == "net" or msg == "format") and C(255, 110, 110) or C(130, 220, 170)
                fitText(tr(msg), X, cy + 360 * u, 20, color, BW, true)
            end

            -- phim doi ngon ngu duoi the
            local gw, gap = 132 * u, 10 * u
            local lx = (sw - 4 * gw - 3 * gap) / 2
            for i = 1, #I18N.langs do
                local on = i == I18N.cur()
                local name = I18N.vn and I18N.langs[i] or I18N.strip(I18N.langs[i])
                if button("##lg" .. i, name, lx + (i - 1) * (gw + gap), sh - 62 * u, gw, 44 * u,
                    on and cyan or C(26, 34, 56), on and C(5, 16, 28) or white) then
                    setLang(i)
                end
            end

            -- ---------- hop hoi cap nhat (ve sau cung de nam tren) ----------
            if modal and not leaving then
                L.upT = (L.upT or 0) + dt
                local k = clamp(L.upT / 0.25, 0, 1)
                local orange, grey, dark = C(255, 122, 26), C(160, 172, 198), C(20, 14, 8)
                dl:AddRectFilled(V(-40, -40), V(sw + 40, sh + 40), col32(0, 0, 0, 0.72 * k * a))
                local w, h = 720 * u, 560 * u
                local x, y = (sw - w) / 2, (sh - h) / 2 + (1 - k) * 30 * u
                local ix, iw = x + 36 * u, w - 72 * u
                dl:AddRectFilled(V(x, y), V(x + w, y + h), C(19, 25, 43), 18 * u)
                dl:AddRectFilled(V(x + 36 * u, y), V(x + 176 * u, y + 6 * u), orange)
                dl:AddRect(V(x, y), V(x + w, y + h), C(255, 122, 26, 0.45), 18 * u, 15, 2 * u)
                local function fit(str, fx, fy, px, color, room)
                    scale(px)
                    local tw = imgui.CalcTextSize(str).x
                    if tw > room then scale(px * room / tw) end
                    dl:AddText(V(fx, fy), color, str)
                end
                fit(tr("up_title"), ix, y + 30 * u, 38, white, iw)
                fit(tr("up_ask"), ix, y + 78 * u, 21, grey, iw)
                -- ban cu -> ban moi
                local py, pw = y + 120 * u, 170 * u
                local function pill(px, label, fill, color)
                    dl:AddRectFilled(V(px, py), V(px + pw, py + 46 * u), fill, 23 * u)
                    scale(23)
                    local sz = imgui.CalcTextSize(label)
                    dl:AddText(V(px + (pw - sz.x) / 2, py + (46 * u - sz.y) / 2), color, label)
                end
                pill(ix, string.format(tr("up_ver"), U.BUILD), C(40, 50, 76), grey)
                local ax, ay = ix + pw + 22 * u, py + 23 * u
                dl:AddTriangleFilled(V(ax, ay - 11 * u), V(ax, ay + 11 * u), V(ax + 18 * u, ay), orange)
                pill(ix + pw + 62 * u, string.format(tr("up_ver"), U.latest), orange, dark)
                -- co gi moi
                local by, bh = y + 182 * u, 236 * u
                dl:AddRectFilled(V(ix, by), V(ix + iw, by + bh), C(9, 13, 24, 0.85), 10 * u)
                local n = 0
                for line in (U.log or ""):gmatch("[^\r\n]+") do
                    if n >= 7 then break end
                    if not I18N.vn then line = I18N.strip(line) end
                    fit(line, ix + 18 * u, by + (14 + n * 30) * u, 20, n == 0 and orange or C(215, 222, 238), iw - 36 * u)
                    n = n + 1
                end
                local warn = U.locked() and "up_lock" or (U.PRIVATE and "up_priv")
                if warn then fit(tr(warn), ix, y + 428 * u, 18, C(255, 180, 90), iw) end
                local btnY, btnH = y + 464 * u, 64 * u
                if U.busy then
                    fit(U.status, ix, btnY, 22, C(130, 220, 170), iw)
                    fit(tr("up_wait"), ix, btnY + 58 * u, 17, grey, iw)
                    dl:AddRectFilled(V(ix, btnY + 40 * u), V(ix + iw, btnY + 48 * u), C(255, 255, 255, 0.12), 4 * u)
                    local sx = ix + (t * 0.7 % 1) * iw * 0.75
                    dl:AddRectFilled(V(sx, btnY + 40 * u), V(sx + iw * 0.25, btnY + 48 * u), orange, 4 * u)
                else
                    if U.installing and U.status ~= "" then fit(U.status, ix, btnY + 68 * u, 17, C(255, 110, 110), iw) end
                    local lw = iw * 0.34
                    if button("##uplater", tr("up_later"), ix, btnY, lw, btnH, C(255, 255, 255, 0.05), white, C(255, 255, 255, 0.3))
                        and L.upT > 0.4 then
                        L.upSkip = true
                    end
                    if button("##upnow", tr("up_now"), ix + lw + 16 * u, btnY, iw - lw - 16 * u, btnH, orange, dark) and L.upT > 0.4 then
                        U.check(true)
                    end
                end
            end

            imgui.SetWindowFontScale(1)
            if clipped then dl:PopClipRect() end
            dp.win = false; imgui.End()
            if dp.font then dp.font = false; imgui.PopFont() end
        end

        imgui.OnFrame(function() return L.open end, function(self)
            local dp = {}
            local ok, err = pcall(body, self, dp)
            if ok then errs = 0; return end
            if dp.win then pcall(imgui.End) end
            if dp.font then pcall(imgui.PopFont) end
            errs = errs + 1
            if errs == 1 then print("[G-FORCE] loi login: " .. tostring(err)); say("login: " .. tostring(err):sub(-120)) end
            if errs >= 30 then L.open, L.done = false, true end   -- khong de ket man hinh
        end)
    end
    return L
end)()

-- ===================== Duong dua + cham diem kieu D1GP =====================
-- Mo phong theo tieu chi D1GP (khong phai may DOSS that):
--   Don : toc do (0-10) x goc (0-10) + lac (0-3) - loi
--   Doi : 2 luot doi vai dan / duoi, moi luot xep hang 0-10, cong lai
-- Moi tinh toan chi chay tren may ban; track chia se bang file gforce_tracks/<ten>.trk
local Race = (function()
    local M = { req = {} }
    local fonts
    local track = { name = "track1", pts = {}, clips = {} }
    local run = nil          -- luot dang chay
    local result = nil       -- ket qua luot gan nhat
    local battle = { total = 0, runs = 0 }
    local partner = nil
    local prox = nil         -- khoang cach toi doi thu (m)
    local cp, cpIndex = nil, nil
    local CLIP_R = 3.0
    -- ban dich: khoa la tieng Viet; gia tri = Indonesia, English, Filipino
    local TR = {
        ["Discord: ID này chưa đăng nhập trên web"] = { "Discord: ID ini belum login di web", "Discord: this ID hasn't logged in on the web yet", "Discord: hindi pa naka-login ang ID na ito sa web" },
        ["Đã tạo phòng Highway. Mở menu để mời người chơi"] = { "Room Highway dibuat. Buka menu untuk mengundang", "Highway room created. Open the menu to invite", "Nagawa ang Highway room. Buksan ang menu para mag-imbita" },
        ["Hết máu! Bạn đã thua"] = { "Darah habis! Kamu kalah", "Out of health! You lost", "Ubos ang buhay! Talo ka" },
        ["CÁCH XE DẪN"] = { "JARAK KE PEMIMPIN", "GAP TO LEADER", "LAYO SA NANGUNGUNA" },
        ["TẠO PHÒNG HIGHWAY (2-6)"] = { "BUAT ROOM HIGHWAY (2-6)", "CREATE HIGHWAY ROOM (2-6)", "GUMAWA NG HIGHWAY ROOM (2-6)" },
        ["Về đích nhanh nhất, 2-4 người"] = { "Balapan, 2-4 pemain", "Fastest to finish, 2-4 players", "Karera, 2-4 players" },
        ["1 vs 1: dẫn và đuổi"] = { "1 vs 1: lead dan chase", "1 vs 1: lead and chase", "1 vs 1: lead at chase" },
        ["Đấu thanh máu, 2-6 người"] = { "Adu health bar, 2-6 pemain", "Health bar battle, 2-6 players", "Labanang buhay, 2-6 players" },
        ["Drift, đua, highway"] = { "Drift, balap, highway", "Drift, race, highway", "Drift, karera, highway" },
        ["CHỌN CHẾ ĐỘ"] = { "PILIH MODE", "SELECT MODE", "PUMILI NG MODE" },
        ["ĐỔI CHẾ ĐỘ"] = { "GANTI MODE", "CHANGE MODE", "PALITAN ANG MODE" },
        ["Chưa thấy ai trong server"] = { "Tidak ada pemain", "No one in the server", "Walang tao sa server" },
        ["ĐÃ VÀO"] = { "MASUK", "JOINED", "SUMALI" },
        ["ĐÃ MỜI"] = { "DIUNDANG", "INVITED", "INIMBITA" },
        ["MỜI"] = { "UNDANG", "INVITE", "IMBITA" },
        ["MỞ TRÌNH TẠO TRACK"] = { "BUKA EDITOR TRACK", "OPEN TRACK EDITOR", "BUKSAN ANG EDITOR" },
        ["BẮT ĐẦU (%d)"] = { "MULAI (%d)", "START (%d)", "SIMULA (%d)" },
        ["HUỶ TÌM  %d s"] = { "BATAL  %d s", "CANCEL  %d s", "KANSELAHIN  %d s" },
        ["CHƠI ĐƠN"] = { "SOLO", "SOLO", "SOLO" },
        ["XƯỞNG"] = { "BENGKEL", "GARAGE", "GARAHE" },
        ["NHIỀU NGƯỜI"] = { "MULTIPLAYER", "MULTIPLAYER", "MULTIPLAYER" },
        ["TẠO"] = { "BUAT", "CREATE", "GAWA" },
        ["BXH"] = { "PERINGKAT", "RANKS", "RANGGO" },
        ["CÀI ĐẶT"] = { "SETELAN", "SETTINGS", "SETTINGS" },
        ["TẬP DRIFT"] = { "LATIHAN DRIFT", "DRIFT PRACTICE", "ENSAYO DRIFT" },
        ["ĐUA MỘT MÌNH"] = { "BALAP SOLO", "SOLO RACE", "SOLO KARERA" },
        ["TRACK DRIFT"] = { "TRACK DRIFT", "DRIFT TRACK", "DRIFT TRACK" },
        ["TRACK ĐUA"] = { "TRACK BALAP", "RACE TRACK", "RACE TRACK" },
        ["TÌM TRẬN"] = { "CARI LAWAN", "FIND MATCH", "HANAP LABAN" },
        ["CHẠY MỘT MÌNH"] = { "MAIN SENDIRI", "SOLO RUN", "MAG-ISA" },
        ["LOẠI: HIGHWAY RACING"] = { "TIPE: HIGHWAY RACING", "TYPE: HIGHWAY RACING", "URI: HIGHWAY RACING" },
        ["Phòng đang mở khác chế độ, hãy rời phòng trước"] = { "Keluar dari room dulu", "Leave the current room first", "Umalis muna sa room" },
        ["MỞ PANEL D1"] = { "BUKA PANEL D1", "OPEN D1 PANEL", "BUKSAN ANG D1 PANEL" },
        ["CÀI ĐẶT / TRACK"] = { "SETELAN / TRACK", "SETTINGS / TRACK", "SETTINGS / TRACK" },
        ["Cần ít nhất 2 điểm (xuất phát và đích)"] = { "Perlu minimal 2 titik (start dan finis)", "Need at least 2 points (start and finish)", "Kailangan ng 2 punto (simula at dulo)" },
        ["Không ghi được file. Hãy tạo thư mục gforce_tracks"] = { "Gagal menulis file. Buat folder gforce_tracks", "Cannot write file. Create the gforce_tracks folder", "Hindi maisulat ang file. Gumawa ng gforce_tracks folder" },
        ["Đã lưu track "] = { "Track disimpan ", "Saved track ", "Na-save ang track " },
        ["Không thấy track "] = { "Track tidak ada ", "Track not found ", "Walang track " },
        ["Đã nạp track %s: %d điểm, %d clipping"] = { "Track %s dimuat: %d titik, %d clipping", "Loaded track %s: %d points, %d clipping", "Na-load ang %s: %d punto, %d clipping" },
        ["Chưa có track. Tạo hoặc nạp track trước"] = { "Belum ada track", "No track. Create or load one first", "Walang track. Gumawa o mag-load muna" },
        ["CHỌN KHE PROJECT"] = { "PILIH SLOT PROYEK", "SELECT PROJECT SLOT", "PUMILI NG PROJECT SLOT" },
        ["(trống)"] = { "(kosong)", "(empty)", "(bakante)" },
        ["TÊN PROJECT ĐANG MỞ"] = { "NAMA PROYEK", "CURRENT PROJECT NAME", "PANGALAN NG PROJECT" },
        ["LƯU TÊN"] = { "SIMPAN NAMA", "SAVE NAME", "I-SAVE ANG PANGALAN" },
        ["XOÁ PROJECT"] = { "HAPUS PROYEK", "DELETE PROJECT", "BURAHIN ANG PROJECT" },
        ["QUAY LẠI TIMELINE"] = { "KEMBALI KE TIMELINE", "BACK TO TIMELINE", "BUMALIK SA TIMELINE" },
        ["LÀM MỚI BẢNG XẾP HẠNG"] = { "SEGARKAN PERINGKAT", "REFRESH LEADERBOARD", "I-REFRESH ANG RANKING" },
        ["ĐANG GHI"] = { "MEREKAM", "RECORDING", "NAGRE-RECORD" },
        ["Đăng nhập Discord để thành tích được tính vào bảng xếp hạng chung"] = { "Login Discord agar hasilmu masuk peringkat bersama", "Sign in with Discord so your results count on the shared leaderboard", "Mag-login sa Discord para mabilang ang resulta mo sa ranking" },
        ["Bot xe thật"] = { "Bot mobil fisik", "Physics car bot", "Totoong pisika ng bot" },
        ["BẬT"] = { "NYALA", "ON", "BUKAS" },
        ["TẮT"] = { "MATI", "OFF", "PATAY" },
        ["BẬT - lái xe vài giây cho mượt"] = { "NYALA - nyetir beberapa detik agar mulus", "ON - drive a few seconds to smooth it", "BUKAS - magmaneho ng ilang segundo para kuminis" },
        ["Khói + vệt drift"] = { "Asap + jejak drift", "Smoke + drift marks", "Usok + bakas ng drift" },
        ["Movie maker: không lưu được bot, chỉ ghi được %d mẫu"] = { "Movie maker: bot tidak tersimpan, hanya %d sampel", "Movie maker: bot not saved, only %d samples recorded", "Movie maker: hindi na-save ang bot, %d sample lang" },
        ["tắt"] = { "mati", "off", "patay" },
        ["Chưa có bot. Bấm GHI BOT MỚI"] = { "Belum ada bot. Naik mobil lalu tekan REKAM BOT", "No bots yet. Get in a car and tap RECORD BOT", "Wala pang bot. Sumakay at pindutin ang I-RECORD" },
        ["TẠM DỪNG"] = { "JEDA", "PAUSE", "I-PAUSE" },
        ["PHÁT"] = { "PUTAR", "PLAY", "I-PLAY" },
        ["VỀ ĐẦU"] = { "KE AWAL", "TO START", "SA SIMULA" },
        ["DỪNG GHI"] = { "STOP REKAM", "STOP REC", "ITIGIL" },
        ["GHI BOT MỚI"] = { "REKAM BOT", "RECORD BOT", "I-RECORD" },
        ["LẶP LẠI"] = { "ULANG", "LOOP", "ULITIN" },
        ["FREE CAM"] = { "KAMERA BEBAS", "FREE CAM", "FREE CAM" },
        ["ĐÊM CINEMATIC"] = { "MALAM SINEMATIK", "CINEMATIC NIGHT", "CINEMATIC NA GABI" },
        ["ẨN UI (QUAY)"] = { "SEMBUNYIKAN UI", "HIDE UI (FILM)", "ITAGO ANG UI" },
        ["ĐẶT TẠI VẠCH"] = { "MULAI DI GARIS", "START AT MARKER", "SIMULA SA GUHIT" },
        ["TẮT BOT"] = { "MATIKAN BOT", "DISABLE BOT", "PATAYIN ANG BOT" },
        ["BẬT BOT"] = { "AKTIFKAN BOT", "ENABLE BOT", "BUKSAN ANG BOT" },
        ["XOÁ BOT"] = { "HAPUS BOT", "DELETE BOT", "BURAHIN ANG BOT" },
        ["PROJECT"] = { "PROYEK", "PROJECTS", "MGA PROJECT" },
        ["Không lưu được project"] = { "Gagal menyimpan proyek", "Could not save the project", "Hindi ma-save ang project" },
        ["Không tạo được xe bot"] = { "Gagal membuat mobil bot", "Could not create the bot car", "Hindi magawa ang bot car" },
        ["Tối đa 8 bot mỗi project"] = { "Maksimal 8 bot per proyek", "Up to 8 bots per project", "Hanggang 8 bot bawat project" },
        ["Đã đóng Movie maker vì đang chạy / có trận"] = { "Movie maker ditutup: sedang balapan", "Movie maker closed: a run or match started", "Sinara ang Movie maker: may laban" },
        ["Bạn phải ngồi trong xe"] = { "Kamu harus di dalam mobil", "You must be in a car", "Dapat nasa kotse ka" },
        ["Chọn đối thủ: /d1 vs <id>"] = { "Pilih lawan: /d1 vs <id>", "Pick a rival: /d1 vs <id>", "Pumili ng kalaban: /d1 vs <id>" },
        ["Lái vào checkpoint xuất phát để bắt đầu"] = { "Masuk checkpoint start", "Drive into the start checkpoint", "Pumasok sa start checkpoint" },
        ["Huỷ lượt: "] = { "Run batal: ", "Run cancelled: ", "Kanselado: " },
        ["Xe dẫn không drift, lượt đuổi tính 5.0"] = { "Lead tidak drift, chase dapat 5.0", "Lead did not drift, chase gets 5.0", "Hindi nag-drift ang lead, 5.0 ang chase" },
        ["đã rời xe"] = { "keluar mobil", "left the car", "bumaba ng kotse" },
        ["đi quá xa đường đua"] = { "terlalu jauh dari track", "went too far off the track", "masyadong malayo sa track" },
        ["mất xe dẫn"] = { "mobil lead hilang", "lost the lead car", "nawala ang lead" },
        ["Discord: ID chưa có trên Lanyard. Vào server Lanyard rồi bấm LƯU ID lại"] = { "Discord: ID belum ada di Lanyard. Gabung lalu simpan ID lagi", "Discord: ID not on Lanyard. Join it, then save the ID again", "Discord: wala sa Lanyard ang ID. Sumali at i-save muli" },
        ["Discord: đã tải hồ sơ "] = { "Discord: profil dimuat ", "Discord: profile loaded ", "Discord: na-load ang profile " },
        ["Discord: không tải được hồ sơ"] = { "Discord: gagal memuat profil", "Discord: could not load profile", "Discord: hindi ma-load ang profile" },
        ["Discord User ID gồm 17-20 chữ số"] = { "Discord User ID 17-20 digit", "Discord User ID is 17-20 digits", "17-20 digit ang Discord User ID" },
        ["Đã lưu Discord ID, đang tải hồ sơ..."] = { "ID disimpan, memuat profil...", "ID saved, loading profile...", "Na-save ang ID, naglo-load..." },
        ["Huỷ ghép trận: "] = { "Match batal: ", "Match cancelled: ", "Kanselado ang laban: " },
        ["Lượt %d/2: bạn %s"] = { "Ronde %d/2: kamu %s", "Run %d/2: you %s", "Round %d/2: ikaw ay %s" },
        ["DẪN (LEAD)"] = { "LEAD", "LEAD", "LEAD" },
        ["ĐUỔI (CHASE)"] = { "CHASE", "CHASE", "CHASE" },
        ["không có track nào hai bên cùng có"] = { "tidak ada track yang sama", "no shared track", "walang parehong track" },
        ["Thiếu thư viện samp.events, không ghép trận được"] = { "Library samp.events tidak ada", "samp.events library is missing", "Walang samp.events library" },
        ["Đang có trận / đang chạy"] = { "Sedang bertanding", "A match or run is active", "May laban pa" },
        ["Không có người chơi ID đó"] = { "ID pemain tidak ada", "No player with that ID", "Walang player sa ID na iyon" },
        ["Bạn chưa có file track nào (bấm LƯU TRACK)"] = { "Belum ada file track (SIMPAN TRACK)", "No track file yet (SAVE TRACK)", "Wala pang track file (I-SAVE)" },
        ["file track đã thay đổi"] = { "file track berubah", "track file changed", "nagbago ang track file" },
        ["Không tìm thấy đối thủ, thử lại sau"] = { "Lawan tidak ditemukan", "No rival found, try later", "Walang nahanap na kalaban" },
        ["Lượt %d: bạn %.1f - %.1f đối thủ"] = { "Ronde %d: kamu %.1f - %.1f lawan", "Run %d: you %.1f - %.1f rival", "Round %d: ikaw %.1f - %.1f kalaban" },
        ["HOÀ (One More Time)"] = { "SERI (One More Time)", "DRAW (One More Time)", "TABLA (One More Time)" },
        ["BẠN THẮNG"] = { "KAMU MENANG", "YOU WIN", "PANALO KA" },
        ["BẠN THUA"] = { "KAMU KALAH", "YOU LOSE", "TALO KA" },
        ["KẾT THÚC: %.1f - %.1f  %s"] = { "SELESAI: %.1f - %.1f  %s", "FINAL: %.1f - %.1f  %s", "TAPOS: %.1f - %.1f  %s" },
        ["Xong tập: lượt dẫn %.1f, lượt đuổi %.1f"] = { "Latihan selesai: lead %.1f, chase %.1f", "Practice done: lead %.1f, chase %.1f", "Tapos ang ensayo: lead %.1f, chase %.1f" },
        ["lượt không hợp lệ"] = { "run tidak sah", "invalid run", "di-wastong run" },
        ["đối thủ không có file track"] = { "lawan tidak punya file track", "rival has no track file", "walang track file ang kalaban" },
        ["file track hai bên khác nhau"] = { "file track berbeda", "track files differ", "magkaiba ang track file" },
        ["đối thủ đang bận"] = { "lawan sibuk", "rival is busy", "abala ang kalaban" },
        ["đối thủ từ chối"] = { "lawan menolak", "rival declined", "tumanggi ang kalaban" },
        ["đối thủ đã huỷ / phạm luật"] = { "lawan batal / melanggar", "rival cancelled or broke the rules", "umatras ang kalaban" },
        ["Đang chạy / đang trong trận"] = { "Sedang jalan", "Already running", "Tumatakbo na" },
        ["Cần đặt ít nhất 2 điểm trước"] = { "Pasang 2 titik dulu", "Place 2 points first", "Maglagay muna ng 2 punto" },
        ["Đã về vị trí CHASE"] = { "Di posisi CHASE", "Moved to CHASE spot", "Nasa CHASE na" },
        ["Đã về vị trí LEAD"] = { "Di posisi LEAD", "Moved to LEAD spot", "Nasa LEAD na" },
        ["Ngồi vào ghế lái để được đưa về vạch xuất phát"] = { "Duduk di kursi sopir", "Take the driver seat to be moved to the start", "Umupo sa driver seat" },
        ["đối thủ đã thoát"] = { "lawan keluar", "rival left", "umalis ang kalaban" },
        ["quá thời gian chờ"] = { "waktu habis", "timed out", "naubos ang oras" },
        ["bạn đã rời xe"] = { "kamu keluar mobil", "you left the car", "bumaba ka" },
        ["không xuất phát"] = { "tidak start", "did not start", "hindi umandar" },
        ["%s đang tìm đối thủ"] = { "%s mencari lawan", "%s is looking for a rival", "Naghahanap ng kalaban si %s" },
        ["VÀO TRẬN"] = { "IKUT", "JOIN", "SUMALI" },
        ["BỎ QUA"] = { "ABAIKAN", "IGNORE", "HUWAG" },
        ["Đang tìm đối thủ"] = { "Mencari lawan", "Looking for an opponent", "Naghahanap ng kalaban" },
        ["Có lời thách đấu"] = { "Ada tantangan", "Challenge received", "May hamon" },
        ["Đã tìm thấy đối thủ"] = { "Lawan ditemukan", "Opponent found", "May kalaban na" },
        ["đối thủ"] = { "lawan", "rival", "kalaban" },
        ["%s  -  bạn %s"] = { "%s  -  kamu %s", "%s  -  you are %s", "%s  -  ikaw ay %s" },
        ["HUỶ"] = { "BATAL", "CANCEL", "KANSELA" },
        ["CHẤP NHẬN"] = { "TERIMA", "ACCEPT", "TANGGAPIN" },
        ["TỪ CHỐI"] = { "TOLAK", "DECLINE", "TANGGIHAN" },
        ["Đang chạy, không sửa track"] = { "Sedang jalan, tidak bisa ubah", "Running, track is locked", "Tumatakbo, naka-lock ang track" },
        ["Điểm line "] = { "Titik line ", "Line point ", "Punto ng line " },
        [" đã đặt"] = { " dipasang", " placed", " nailagay" },
        ["Đang trong trận, gõ /d1 stop để huỷ"] = { "Sedang bertanding, /d1 stop", "In a match, /d1 stop to cancel", "May laban, /d1 stop" },
        ["tạo track mới"] = { "track baru", "new track", "bagong track" },
        ["Track mới: "] = { "Track baru: ", "New track: ", "Bagong track: " },
        ["Đã xoá điểm vừa đặt"] = { "Titik terakhir dihapus", "Last point removed", "Tinanggal ang huling punto" },
        ["Dùng /d1 bend <độ>: số dương cong phải, số âm cong trái"] = { "/d1 bend <derajat>: + kanan, - kiri", "/d1 bend <deg>: + right, - left", "/d1 bend <deg>: + kanan, - kaliwa" },
        ["Đoạn %d-%d cong %.0f độ (nhớ LƯU TRACK)"] = { "Segmen %d-%d lengkung %.0f (SIMPAN)", "Segment %d-%d bend %.0f deg (SAVE TRACK)", "Segment %d-%d kurba %.0f (I-SAVE)" },
        ["đổi track"] = { "ganti track", "track changed", "ibang track" },
        ["Chưa có track nào. Dùng /d1 load <tên>"] = { "Belum ada track", "No tracks yet", "Wala pang track" },
        ["bạn từ chối"] = { "kamu menolak", "you declined", "tumanggi ka" },
        ["bạn đã dừng"] = { "kamu berhenti", "you stopped", "huminto ka" },
        ["Chưa có kết quả"] = { "Belum ada hasil", "No result yet", "Wala pang resulta" },
        ["ĐỘ SÁT  %.1f m"] = { "JARAK  %.1f m", "GAP  %.1f m", "AGWAT  %.1f m" },
        ["BẠN DẪN (LEAD)"] = { "KAMU LEAD", "YOU LEAD", "IKAW ANG LEAD" },
        ["BẠN ĐUỔI (CHASE)"] = { "KAMU CHASE", "YOU CHASE", "IKAW ANG CHASE" },
        ["CÓ LỜI MỜI ĐẤU: /d1 ok  hoặc  /d1 no"] = { "ADA TANTANGAN", "CHALLENGE RECEIVED", "MAY HAMON" },
        ["VÀO VẠCH XUẤT PHÁT"] = { "MASUK GARIS START", "GO TO THE START", "PUMUNTA SA START" },
        ["  RA NGOÀI LINE!"] = { "  KELUAR LINE!", "  OFF LINE!", "  LUMABAS SA LINE!" },
        ["XOAY VÒNG - 0 ĐIỂM"] = { "SPIN - 0 POIN", "SPIN - 0 POINTS", "SPIN - 0 PUNTOS" },
        ["Sát %d%%  Góc %d%%  Lỗi -%d"] = { "Rapat %d%%  Sudut %d%%  Penalti -%d", "Close %d%%  Angle %d%%  Penalty -%d", "Lapit %d%%  Anggulo %d%%  Multa -%d" },
        ["%.1f ĐIỂM"] = { "%.1f POIN", "%.1f POINTS", "%.1f PUNTOS" },
        ["Tốc %.1f x Góc %.1f + Lắc %d - Lỗi %d"] = { "Speed %.1f x Sudut %.1f + Ayun %d - %d", "Speed %.1f x Angle %.1f + Swing %d - %d", "Bilis %.1f x Anggulo %.1f + Swing %d - %d" },
        ["Tổng battle: %.1f (%d lượt)"] = { "Total battle: %.1f (%d ronde)", "Battle total: %.1f (%d runs)", "Kabuuan: %.1f (%d run)" },
        ["%s: %d điểm, %d clipping"] = { "%s: %d titik, %d clipping", "%s: %d points, %d clipping", "%s: %d punto, %d clipping" },
        ["BẤM LẦN NỮA"] = { "TEKAN LAGI", "TAP AGAIN", "PINDUTIN ULIT" },
        ["TRACK MỚI"] = { "TRACK BARU", "NEW TRACK", "BAGONG TRACK" },
        ["NẠP TRACK KẾ"] = { "TRACK BERIKUT", "NEXT TRACK", "SUSUNOD" },
        ["TẠO LINE"] = { "BUAT LINE", "ADD LINE", "GUMAWA NG LINE" },
        ["TẠO CLIPPING"] = { "BUAT CLIPPING", "ADD CLIP", "MAG-CLIPPING" },
        ["XOÁ ĐIỂM VỪA ĐẶT"] = { "HAPUS TITIK TERAKHIR", "UNDO LAST POINT", "BURAHIN ANG HULI" },
        ["Đoạn %d-%d: cong %.0f độ"] = { "Segmen %d-%d: lengkung %.0f", "Segment %d-%d: bend %.0f deg", "Segment %d-%d: kurba %.0f" },
        ["Đặt 2 điểm để chỉnh độ cong"] = { "Pasang 2 titik dulu", "Place 2 points to bend", "Maglagay ng 2 punto" },
        ["< TRÁI 10"] = { "< KIRI 10", "< LEFT 10", "< KALIWA 10" },
        ["PHẢI 10 >"] = { "KANAN 10 >", "RIGHT 10 >", "KANAN 10 >" },
        ["TRÁI 90"] = { "KIRI 90", "LEFT 90", "KALIWA 90" },
        ["PHẢI 90"] = { "KANAN 90", "RIGHT 90", "KANAN 90" },
        ["LÀM THẲNG"] = { "LURUSKAN", "STRAIGHTEN", "ITUWID" },
        ["Bề rộng đường: %.0f m"] = { "Lebar lintasan: %.0f m", "Track width: %.0f m", "Lapad: %.0f m" },
        ["HẸP HƠN"] = { "LEBIH SEMPIT", "NARROWER", "MAS MAKITID" },
        ["RỘNG HƠN"] = { "LEBIH LEBAR", "WIDER", "MAS MALAPAD" },
        ["CHẠY THỬ"] = { "COBA", "TEST RUN", "SUBUKAN" },
        ["DỪNG"] = { "STOP", "STOP", "HINTO" },
        ["LƯU TRACK"] = { "SIMPAN TRACK", "SAVE TRACK", "I-SAVE ANG TRACK" },
        ["ĐÓNG"] = { "TUTUP", "CLOSE", "ISARA" },
        ["Trận với %s - track %s"] = { "Lawan %s - track %s", "Match vs %s - track %s", "Laban kay %s - track %s" },
        ["HUỶ TRẬN"] = { "BATALKAN MATCH", "CANCEL MATCH", "KANSELAHIN" },
        ["HUỶ TÌM"] = { "BATAL CARI", "STOP SEARCH", "ITIGIL" },
        ["SAI HƯỚNG"] = { "SALAH ARAH", "WRONG WAY", "MALING DAAN" },
        ["Về checkpoint: bị trừ điểm"] = { "Kembali ke checkpoint: poin dikurangi", "Back to checkpoint: points deducted", "Balik sa checkpoint: bawas puntos" },
        ["Về checkpoint: mất 10 máu"] = { "Kembali ke checkpoint: -10 HP", "Back to checkpoint: -10 HP", "Balik sa checkpoint: -10 HP" },
        ["Về checkpoint: cộng 5 giây"] = { "Kembali ke checkpoint: +5 detik", "Back to checkpoint: +5 seconds", "Balik sa checkpoint: +5 segundo" },
        ["CHẮC?"] = { "YAKIN?", "SURE?", "SIGURADO?" },
        ["bạn đã thoát trận"] = { "kamu keluar", "you left the match", "umalis ka" },
        ["%d CP, %d clipping, 2 lượt"] = { "%d CP, %d clipping, 2 ronde", "%d CP, %d clipping, 2 runs", "%d CP, %d clipping, 2 rounds" },
        ["%d CP, %d clipping, %d vòng, %d người"] = { "%d CP, %d clipping, %d lap, %d pemain", "%d CP, %d clipping, %d laps, %d players", "%d CP, %d clipping, %d lap, %d manlalaro" },
        ["TÌM ĐỐI THỦ"] = { "CARI LAWAN", "FIND OPPONENT", "HANAP KALABAN" },
        ["BẠN"] = { "KAMU", "YOU", "IKAW" },
        ["XEM THỬ"] = { "PRATINJAU", "PREVIEW", "PREVIEW" },
        ["ĐỐI THỦ"] = { "LAWAN", "OPPONENT", "KALABAN" },
        ["TẬP MỘT MÌNH"] = { "LATIHAN", "PRACTICE", "ENSAYO" },
        ["Đang chờ đối thủ trả lời"] = { "Menunggu jawaban lawan", "Waiting for the rival to answer", "Hinihintay ang sagot" },
        ["Đang về vạch xuất phát"] = { "Menuju garis start", "Moving to the start", "Papunta sa start" },
        ["Bấm nút SẴN SÀNG"] = { "Tekan SIAP", "Press READY", "Pindutin ang HANDA" },
        ["Xe đã rời vạch, đang đưa về. Hãy bấm SẴN SÀNG lại"] = { "Mobil keluar garis, dikembalikan. Tekan SIAP lagi", "You left the line, moving you back. Press READY again", "Umalis sa linya, ibinabalik. Pindutin ulit ang HANDA" },
        ["Xuất phát sớm %.1f giây: trừ %.1f điểm lượt này"] = { "Start terlalu cepat %.1f dtk: -%.1f poin ronde ini", "False start %.1fs early: -%.1f points this run", "Maagang umalis ng %.1fs: -%.1f puntos" },
        ["Chờ đối thủ sẵn sàng"] = { "Menunggu lawan siap", "Waiting for rival to be ready", "Hinihintay na maging handa" },
        ["Sắp xuất phát"] = { "Segera mulai", "Starting soon", "Magsisimula na" },
        ["Đang đấu"] = { "Bertanding", "Racing", "Naglalaban" },
        ["Chờ kết quả đối thủ"] = { "Menunggu hasil lawan", "Waiting for rival result", "Hinihintay ang resulta" },
        ["Lượt %d/2"] = { "Ronde %d/2", "Run %d/2", "Round %d/2" },
        ["Đã chờ %d giây"] = { "Menunggu %d dtk", "Waited %d s", "%d seg na naghintay" },
        ["Còn %d giây"] = { "Sisa %d dtk", "%d s left", "%d seg na lang" },
        ["TẬP BATTLE MỘT MÌNH"] = { "LATIHAN BATTLE SENDIRI", "SOLO BATTLE PRACTICE", "ENSAYO NG BATTLE" },
        ["TẠO TRACK"] = { "BUAT TRACK", "TRACK EDITOR", "GUMAWA NG TRACK" },
        ["CHẠY ĐƠN"] = { "SOLO RUN", "SOLO RUN", "SOLO RUN" },
        ["BÁO KẾT QUẢ LÊN CHAT"] = { "KIRIM HASIL KE CHAT", "REPORT RESULT TO CHAT", "I-CHAT ANG RESULTA" },
        ["DỪNG / XOÁ KẾT QUẢ"] = { "STOP / HAPUS HASIL", "STOP / CLEAR RESULT", "HINTO / BURAHIN" },
        ["MỜI NGƯỜI CHƠI"] = { "UNDANG PEMAIN", "INVITE PLAYER", "MAG-IMBITA" },
        ["ẨN DANH SÁCH"] = { "TUTUP DAFTAR", "HIDE LIST", "ITAGO" },
        ["Gần đây"] = { "Terbaru", "Recent", "Kamakailan" },
        ["Trong server (gõ tên hoặc ID)"] = { "Di server (nama/ID)", "In server (name or ID)", "Sa server (pangalan/ID)" },
        ["ngoại tuyến"] = { "offline", "offline", "offline" },
        ["GỠ KẸT XE"] = { "LEPASKAN MOBIL", "UNSTUCK CAR", "ALISIN ANG STUCK" },
        ["KÉO THẢ VỊ TRÍ THẺ"] = { "GESER KARTU", "DRAG CARDS", "I-DRAG ANG CARD" },
        ["XONG"] = { "SELESAI", "DONE", "TAPOS" },
        ["CHIA SẺ THẺ"] = { "BAGIKAN KARTU", "SHARE MY CARD", "I-SHARE ANG CARD" },
        ["Đang gửi thẻ cho %d người"] = { "Mengirim kartu ke %d pemain", "Sending card to %d players", "Ipinapadala ang card sa %d" },
        ["NGƯỜI CHƠI"] = { "PEMAIN", "PLAYER", "PLAYER" },
        ["Đua nhiều vòng cần ít nhất 3 điểm"] = { "Balapan multi-lap butuh minimal 3 titik", "Multi-lap needs at least 3 points", "Kailangan ng 3 punto para sa maraming lap" },
        ["Đã rời cuộc đua"] = { "Keluar dari balapan", "Left the race", "Umalis sa karera" },
        ["Chủ phòng đã huỷ cuộc đua"] = { "Host membatalkan balapan", "Host cancelled the race", "Kinansela ng host ang karera" },
        ["Đã tạo phòng đua. Mở menu để mời người chơi"] = { "Room dibuat. Buka menu untuk mengundang", "Room created. Open the menu to invite", "Nagawa ang room. Buksan ang menu para mag-imbita" },
        ["Phòng đã đủ 4 người"] = { "Room penuh (4)", "Room is full (4)", "Puno na ang room (4)" },
        ["Đã gửi lời mời tới "] = { "Undangan terkirim ke ", "Invite sent to ", "Naipadala ang imbitasyon kay " },
        ["Chưa có ai trong phòng"] = { "Belum ada orang lain di room", "Nobody else in the room", "Wala pang ibang tao sa room" },
        ["Đang đua, hãy rời cuộc đua trước"] = { "Keluar dari balapan dulu", "Leave the race first", "Umalis muna sa karera" },
        ["PHÒNG ĐUA - %s - %d vòng"] = { "ROOM - %s - %d putaran", "ROOM - %s - %d laps", "ROOM - %s - %d lap" },
        ["KỶ LỤC MỚI!"] = { "REKOR BARU!", "NEW RECORD!", "BAGONG REKORD!" },
        ["%s mời bạn đua - track %s, %d vòng"] = { "%s mengundangmu - track %s, %d putaran", "%s invites you - track %s, %d laps", "Iniimbita ka ni %s - track %s, %d lap" },
        ["TIME ATTACK (SOLO)"] = { "TIME ATTACK (SENDIRI)", "TIME ATTACK (SOLO)", "TIME ATTACK (MAG-ISA)" },
        ["TẠO PHÒNG ĐUA"] = { "BUAT ROOM", "CREATE ROOM", "GUMAWA NG ROOM" },
        ["Phòng đã đủ người"] = { "Room penuh", "Room is full", "Puno na ang room" },
        ["BẮT ĐẦU ĐUA"] = { "MULAI BALAPAN", "START RACE", "SIMULAN ANG KARERA" },
        ["Mời bằng nút MỜI NGƯỜI CHƠI bên dưới"] = { "Pakai UNDANG PEMAIN di bawah", "Use INVITE PLAYER below", "Gamitin ang MAG-IMBITA sa ibaba" },
        ["RỜI CUỘC ĐUA"] = { "KELUAR BALAPAN", "LEAVE RACE", "UMALIS SA KARERA" },
        ["Đã đổi loại track (nhớ LƯU TRACK)"] = { "Jenis track diubah (SIMPAN TRACK)", "Track type changed (SAVE TRACK)", "Binago ang uri ng track (I-SAVE)" },
        ["LOẠI: ĐUA TỐC ĐỘ"] = { "JENIS: BALAP KECEPATAN", "TYPE: SPEED RACE", "URI: KARERA NG BILIS" },
        ["LOẠI: DRIFT BATTLE"] = { "JENIS: DUEL DRIFT", "TYPE: DRIFT BATTLE", "URI: LABANANG DRIFT" },
        ["Chưa có track đua. Trong TẠO TRACK chọn LOẠI: ĐUA rồi LƯU"] = { "Belum ada track balap. Pilih jenis BALAP lalu simpan", "No race track. In TRACK EDITOR set TYPE: RACE and save", "Walang track pangkarera. Piliin ang uri KARERA at i-save" },
        ["Đang tìm phòng đua... %d giây"] = { "Mencari balapan... %d dtk", "Searching for a race... %d s", "Naghahanap ng karera... %d seg" },
        ["HUỶ TÌM PHÒNG"] = { "BERHENTI CARI", "STOP SEARCH", "ITIGIL ANG PAGHANAP" },
        ["TÌM PHÒNG ĐUA"] = { "CARI BALAPAN", "FIND RACE", "HUMANAP NG KARERA" },
        ["Drift 1 vs 1: dẫn và đuổi, chấm điểm"] = { "Drift 1v1: lead dan chase, dinilai", "1v1 drift: lead and chase, scored", "Drift 1v1: lead at chase, may puntos" },
        ["Về đích nhanh nhất: solo hoặc 2-4 người"] = { "Tercepat ke finis: sendiri atau 2-4 pemain", "Fastest to finish: solo or 2-4 players", "Pinakamabilis sa finish: mag-isa o 2-4 manlalaro" },
        ["TRACK"] = { "TRACK", "TRACK", "TRACK" },
        ["TẠO / SỬA TRACK"] = { "BUAT / UBAH TRACK", "CREATE / EDIT TRACK", "GUMAWA / BAGUHIN ANG TRACK" },
        ["ĐỔI TRACK"] = { "GANTI TRACK", "SWITCH TRACK", "PALITAN ANG TRACK" },
        ["Track đang mở khác loại với chế độ này"] = { "Track yang dibuka untuk mode lain", "Open track is for the other mode", "Para sa ibang mode ang bukas na track" },
        ["TRẬN ĐANG DIỄN RA"] = { "PERTANDINGAN BERLANGSUNG", "MATCH IN PROGRESS", "MAY NAGAGANAP NA LABAN" },
        ["ĐẤU VỚI NGƯỜI KHÁC"] = { "DUEL", "VERSUS", "LABANAN" },
        ["CHƠI MỘT MÌNH"] = { "SENDIRI", "SOLO", "MAG-ISA" },
        ["TẬP BATTLE"] = { "LATIHAN DUEL", "PRACTICE BATTLE", "ENSAYO NG LABAN" },
        ["BÁO KẾT QUẢ"] = { "KIRIM HASIL", "REPORT RESULT", "I-REPORT ANG RESULTA" },
        ["DỪNG / XOÁ"] = { "STOP / HAPUS", "STOP / CLEAR", "HINTO / BURAHIN" },
        ["CÀI ĐẶT CHẤM ĐIỂM"] = { "PENGATURAN NILAI", "SCORING SETTINGS", "SETTING NG PUNTOS" },
        ["PHÒNG ĐUA"] = { "ROOM BALAP", "RACE ROOM", "ROOM NG KARERA" },
        ["Track %s - %d vòng - %d người"] = { "Track %s - %d putaran - %d pemain", "Track %s - %d laps - %d players", "Track %s - %d lap - %d manlalaro" },
        ["chủ phòng"] = { "host", "host", "host" },
        ["Chờ chủ phòng bắt đầu"] = { "Menunggu host", "Waiting for host", "Hinihintay ang host" },
        ["TIME ATTACK"] = { "TIME ATTACK", "TIME ATTACK", "TIME ATTACK" },
        ["ĐUA VỚI NGƯỜI KHÁC"] = { "BANYAK PEMAIN", "MULTIPLAYER", "MARAMIHAN" },
        ["TUỲ CHỌN PHÒNG"] = { "OPSI ROOM", "ROOM OPTIONS", "MGA OPSYON NG ROOM" },
        ["THẺ VÀ NAMETAG"] = { "KARTU DAN NAMETAG", "CARDS AND NAMETAGS", "MGA CARD AT NAMETAG" },
        ["AVATAR DISCORD"] = { "AVATAR DISCORD", "DISCORD AVATAR", "AVATAR NG DISCORD" },
        ["HẠNG %d/%d"] = { "POS %d/%d", "POS %d/%d", "POS %d/%d" },
        ["Track đang sửa chưa lưu, hãy LƯU TRACK trước"] = { "Simpan dulu track yang sedang diubah", "Save the track you are editing first", "I-save muna ang ine-edit na track" },
        ["Chưa có track drift. Trong TẠO TRACK chọn LOẠI: DRIFT rồi LƯU"] = { "Belum ada track drift. Pilih jenis DRIFT lalu simpan", "No drift track. Set TYPE: DRIFT and save", "Walang track pang-drift. Piliin ang DRIFT at i-save" },
        ["Mời bạn đua"] = { "Undangan balapan", "Race invite", "Imbitasyon sa karera" },
        ["%s - %d vòng"] = { "%s - %d putaran", "%s - %d laps", "%s - %d lap" },
        ["Phòng đua"] = { "Room balap", "Race room", "Room ng karera" },
        ["Chỗ trống"] = { "Slot kosong", "Empty slot", "Bakanteng slot" },
        ["NHẠC TRẬN ĐẤU"] = { "MUSIK PERTANDINGAN", "MATCH MUSIC", "MUSIKA SA LABAN" },
        ["Bỏ qua nhạc quá nặng (trên %d MB): "] = { "Musik terlalu besar dilewati (di atas %d MB): ", "Skipped large music file (over %d MB): ", "Nilaktawan ang malaking music (higit %d MB): " },
        ["Chép nhạc vào: gforce_music/wait (chờ trận) và gforce_music/race (đang đấu)"] = { "Taruh musik di: gforce_music/wait dan gforce_music/race", "Put music in: gforce_music/wait and gforce_music/race", "Ilagay ang music sa: gforce_music/wait at gforce_music/race" },
        ["Xe dẫn không drift"] = { "Lead tidak drift", "Lead did not drift", "Hindi nag-drift ang lead" },
        ["lead rời xe: lead 0 điểm"] = { "lead keluar mobil: lead 0 poin", "lead left the car: lead gets 0", "bumaba ang lead: 0 ang lead" },
        ["Lead phanh / rùa bò: lượt dẫn 0 điểm"] = { "Lead ngerem / terlalu pelan: 0 poin", "Lead braked / crawled: lead run scores 0", "Nagpreno / gumapang ang lead: 0 puntos" },
        ["Lead biến mất: người đuổi thắng lượt"] = { "Lead hilang: chaser menang ronde", "Lead vanished: chaser wins the run", "Nawala ang lead: panalo ang chaser" },
        ["Lead chơi bẩn: bạn được vượt, không bị phạt"] = { "Lead curang: boleh menyalip tanpa penalti", "Lead played dirty: pass without penalty", "Madaya ang lead: puwedeng lumampas, walang multa" },
        ["Chưa đặt spawn"] = { "Spawn belum dipasang", "Spawn is not set", "Wala pang spawn" },
        ["Đang ghi track: hãy lái từ xuất phát tới đích"] = { "Merekam track: berkendara dari start ke finis", "Recording: drive from start to finish", "Nire-record: magmaneho mula start hanggang finish" },
        ["Đã dừng ghi (nhớ LƯU TRACK)"] = { "Rekaman berhenti (SIMPAN TRACK)", "Recording stopped (SAVE TRACK)", "Huminto ang record (I-SAVE ANG TRACK)" },
        ["Đã đặt spawn %s (nhớ LƯU TRACK)"] = { "Spawn %s dipasang (SIMPAN TRACK)", "Spawn %s set (SAVE TRACK)", "Nailagay ang spawn %s (I-SAVE)" },
        ["Đã xoá spawn (nhớ LƯU TRACK)"] = { "Spawn dihapus (SIMPAN TRACK)", "Spawn removed (SAVE TRACK)", "Tinanggal ang spawn (I-SAVE)" },
        ["Dừng ghi: ở quá xa điểm trước"] = { "Rekaman berhenti: terlalu jauh", "Recording stopped: too far from last point", "Huminto: masyadong malayo" },
        ["ĐẶT SPAWN LEAD"] = { "SET SPAWN LEAD", "SET LEAD SPAWN", "ILAGAY SPAWN LEAD" },
        ["ĐẶT SPAWN CHASE"] = { "SET SPAWN CHASE", "SET CHASE SPAWN", "ILAGAY SPAWN CHASE" },
        ["VỀ LEAD"] = { "KE LEAD", "GO TO LEAD", "SA LEAD" },
        ["VỀ CHASE"] = { "KE CHASE", "GO TO CHASE", "SA CHASE" },
        ["ĐẶT SPAWN XUẤT PHÁT"] = { "SET SPAWN START", "SET START SPAWN", "ILAGAY SPAWN START" },
        ["XOÁ SPAWN"] = { "HAPUS SPAWN", "CLEAR SPAWN", "BURAHIN SPAWN" },
        ["DỪNG GHI TRACK"] = { "STOP REKAM", "STOP RECORDING", "ITIGIL ANG RECORD" },
        ["TỰ GHI TRACK KHI LÁI"] = { "REKAM SAAT BERKENDARA", "RECORD WHILE DRIVING", "I-RECORD HABANG NAGMAMANEHO" },
        ["SẴN SÀNG"] = { "SIAP", "GET READY", "HUMANDA" },
        ["XUẤT PHÁT!"] = { "MULAI!", "GO GO GO!", "ARANGKADA!" },
        ["KHOẢNG CÁCH"] = { "JARAK", "GAP", "AGWAT" },
        ["ĐẤU LẠI"] = { "TANDING ULANG", "REMATCH", "ULITIN" },
        ["THOÁT"] = { "KELUAR", "EXIT", "LUMABAS" },
        ["CHIẾN THẮNG"] = { "MENANG", "VICTORY", "PANALO" },
        ["THẤT BẠI"] = { "KALAH", "DEFEAT", "TALO" },
        ["HOÀ"] = { "SERI", "DRAW", "TABLA" },
        ["HOÀN THÀNH"] = { "SELESAI", "FINISHED", "TAPOS NA" },
        ["CHƯA VỀ ĐÍCH"] = { "TIDAK FINIS", "DID NOT FINISH", "HINDI NAKATAPOS" },
        ["TẬP XONG"] = { "LATIHAN SELESAI", "PRACTICE COMPLETE", "TAPOS ANG ENSAYO" },
        ["KẾT QUẢ"] = { "HASIL", "RESULTS", "RESULTA" },
        ["ĐIỂM"] = { "POIN", "POINTS", "PUNTOS" },
        ["THỜI GIAN"] = { "WAKTU", "TIME", "ORAS" },
        ["KỶ LỤC"] = { "REKOR", "BEST", "REKORD" },
        ["GÓC"] = { "SUDUT", "ANGLE", "ANGGULO" },
        ["LẮC"] = { "AYUNAN", "SWING", "SWING" },
        ["LỖI"] = { "PENALTI", "PENALTY", "MULTA" },
        ["LƯỢT DẪN"] = { "RONDE LEAD", "LEAD RUN", "LEAD RUN" },
        ["LƯỢT ĐUỔI"] = { "RONDE CHASE", "CHASE RUN", "CHASE RUN" },
        ["[D1] %s: %.1f điểm"] = { "[D1] %s: %.1f poin", "[D1] %s: %.1f points", "[D1] %s: %.1f puntos" },
        ["[D1] %s %s: %.1f/10 | tổng %.1f (%d lượt)"] = { "[D1] %s %s: %.1f/10 | total %.1f (%d ronde)", "[D1] %s %s: %.1f/10 | total %.1f (%d runs)", "[D1] %s %s: %.1f/10 | kabuuan %.1f (%d run)" },
        ["LƯU ID"] = { "SIMPAN ID", "SAVE ID", "I-SAVE ANG ID" },
        ["Đang trong trận, cập nhật sau"] = { "Sedang bertanding, update nanti saja", "In a match right now, update later", "Kasalukuyang nasa laban, mag-update na lang mamaya" },
        ["Đang kiểm tra..."] = { "Memeriksa...", "Checking...", "Sinusuri..." },
        ["Không kết nối được GitHub"] = { "Tidak bisa terhubung ke GitHub", "Could not reach GitHub", "Hindi maabot ang GitHub" },
        ["Đang là bản mới nhất"] = { "Sudah versi terbaru", "Already the latest version", "Pinakabago na ang bersyon" },
        ["Có bản mới: %d"] = { "Ada versi baru: %d", "New version available: %d", "May bagong bersyon: %d" },
        ["Đang tải..."] = { "Mengunduh...", "Downloading...", "Dina-download..." },
        ["Cập nhật lỗi: %s"] = { "Update gagal: %s", "Update failed: %s", "Nabigo ang update: %s" },
        ["chưa tải được / đang trong trận"] = { "gagal diunduh / sedang bertanding", "failed to download / in a match", "hindi na-download / nasa laban" },
        ["Cập nhật xong, đang nạp lại..."] = { "Update selesai, memuat ulang...", "Update complete, reloading...", "Tapos na ang update, nilo-load ulit..." },
        ["BẢNG XẾP HẠNG"] = { "PAPAN PERINGKAT", "LEADERBOARD", "LEADERBOARD" },
        ["TÊN"] = { "NAMA", "NAME", "PANGALAN" },
        ["GIỜ CHƠI"] = { "WAKTU MAIN", "PLAYTIME", "ORAS NG LARO" },
        ["THẮNG"] = { "MENANG", "WINS", "PANALO" },
        ["D / R / H"] = { "D / R / H", "D / R / H", "D / R / H" },
        ["CHỌN MAP"] = { "PILIH MAP", "SELECT MAP", "PUMILI NG MAP" },
        ["QUAY LẠI"] = { "KEMBALI", "BACK", "BUMALIK" },
        ["Chưa có map nào"] = { "Belum ada map", "No maps yet", "Wala pang map" },
        ["Chưa có ảnh xem trước"] = { "Belum ada pratinjau", "No preview yet", "Wala pang preview" },
        ["ĐANG ĐẶT TRONG GAME"] = { "TERPASANG DI GAME", "PLACED IN GAME", "NAKALAGAY SA GAME" },
        ["CHƯA TẢI"] = { "BELUM DIUNDUH", "NOT DOWNLOADED", "HINDI PA NA-DOWNLOAD" },
        ["TP TỚI ĐƯỜNG ĐUA"] = { "TP KE LINTASAN", "TELEPORT TO TRACK", "TELEPORT SA TRACK" },
        ["TP TỚI THÀNH PHỐ"] = { "TP KE KOTA", "TELEPORT TO CITY", "TELEPORT SA LUNGSOD" },
        ["ĐẶT MAP"] = { "PASANG MAP", "PLACE MAP", "ILAGAY ANG MAP" },
        ["TỚI MAP"] = { "KE MAP", "GO TO MAP", "PUMUNTA SA MAP" },
        ["ĐẶT TẠI ĐÂY"] = { "PASANG DI SINI", "PLACE HERE", "ILAGAY DITO" },
        ["XOÁ MAP KHỎI GAME"] = { "HAPUS MAP DARI GAME", "REMOVE MAP FROM GAME", "ALISIN ANG MAP SA GAME" },
        ["ĐANG TẢI..."] = { "MENGUNDUH...", "DOWNLOADING...", "DINA-DOWNLOAD..." },
        ["TẢI MAP  %.1f MB"] = { "UNDUH MAP  %.1f MB", "DOWNLOAD MAP  %.1f MB", "I-DOWNLOAD ANG MAP  %.1f MB" },
        ["LÀM MỚI"] = { "MUAT ULANG", "REFRESH", "I-REFRESH" },
        ["Chưa có dữ liệu"] = { "Belum ada data", "No data yet", "Wala pang data" },
        ["Không tải được BXH"] = { "Gagal memuat peringkat", "Couldn't load the leaderboard", "Hindi na-load ang leaderboard" },
        ["NGẪU NHIÊN"] = { "ACAK", "RANDOM", "RANDOM" },
        ["Chưa có track đua"] = { "Belum ada track balap", "No race track yet", "Wala pang race track" },
        ["Chưa có track drift"] = { "Belum ada track drift", "No drift track yet", "Wala pang drift track" },
        ["TRANG KẾ "] = { "BERIKUT ", "NEXT ", "SUSUNOD " },
        ["CHỌN TRACK"] = { "PILIH TRACK", "SELECT TRACK", "PUMILI NG TRACK" },
        ["Discord: chưa đăng nhập"] = { "Discord: belum masuk", "Discord: not signed in", "Discord: hindi naka-login" },
        ["Discord: đã đăng nhập"] = { "Discord: sudah masuk", "Discord: signed in", "Discord: naka-login" },
        ["ĐĂNG NHẬP DISCORD"] = { "MASUK DISCORD", "SIGN IN TO DISCORD", "MAG-LOGIN SA DISCORD" },
        ["UPHILL  (LÊN ĐÈO)"] = { "UPHILL  (NAIK)", "UPHILL", "UPHILL  (PAAKYAT)" },
        ["DOWNHILL  (XUỐNG ĐÈO)"] = { "DOWNHILL  (TURUN)", "DOWNHILL", "DOWNHILL  (PABABA)" },
        ["Mở trình duyệt: "] = { "Buka browser: ", "Open your browser: ", "Buksan ang browser: " },
        ["Cách dùng: /gfcode <mã 8 ký tự>"] = { "Cara: /gfcode <kode 8 karakter>", "Usage: /gfcode <8-character code>", "Gamit: /gfcode <8 character code>" },
        ["Mã sai hoặc đã hết hạn"] = { "Kode salah atau kedaluwarsa", "Wrong or expired code", "Mali o expired na code" },
        ["Không kết nối được web"] = { "Tidak bisa terhubung ke web", "Couldn't reach the website", "Hindi makakonekta sa web" },
        ["Bản quá cũ, hãy CẬP NHẬT để chơi battle"] = { "Versi lama, PERBARUI untuk battle", "Too outdated, UPDATE to battle", "Luma na, mag-UPDATE para makalaban" },
        ["thiếu gforce.lua trên GitHub"] = { "gforce.lua tidak ada di GitHub", "gforce.lua missing on GitHub", "walang gforce.lua sa GitHub" },
        ["file lua trong zip bị lỗi"] = { "file lua di zip rusak", "broken lua file in zip", "sira ang lua file sa zip" },
        ["không ghi được "] = { "gagal menulis ", "cannot write ", "hindi maisulat ang " },
        ["gforce.lua trên GitHub cũ hơn version.json"] = { "gforce.lua di GitHub lebih lama dari version.json", "gforce.lua on GitHub is older than version.json", "mas luma ang gforce.lua sa GitHub kaysa version.json" },
        ["Của bạn  -  Drift %d/%d   Đua %d/%d   Highway %d/%d   |   Giờ chơi: %s"] = { "Kamu  -  Drift %d/%d   Balap %d/%d   Highway %d/%d   |   Waktu main: %s", "You  -  Drift %d/%d   Race %d/%d   Highway %d/%d   |   Playtime: %s", "Ikaw  -  Drift %d/%d   Karera %d/%d   Highway %d/%d   |   Oras: %s" },
        ["%d. %s  -  %d thắng  (%s)"] = { "%d. %s  -  %d menang  (%s)", "%d. %s  -  %d wins  (%s)", "%d. %s  -  %d panalo  (%s)" },
    }
    do
        local add = {
            ["MỚI"] = { "BARU", "NEW", "BAGO" },
            ["TUNE XE"] = { "TUNE MOBIL", "CAR TUNE", "TUNE NG KOTSE" },
            ["Chỉnh handling xe đang lái"] = { "Atur handling mobilmu", "Adjust your car's handling", "Ayusin ang handling ng kotse" },
            ["Quay phim tự do"] = { "Kamera bebas", "Free filming", "Malayang pagkuha ng video" },
            ["CHỈNH FLY CAM"] = { "ATUR FLY CAM", "FLY CAM SETTINGS", "AYUSIN ANG FLY CAM" },
            ["TRẬN ĐẤU"] = { "PERTANDINGAN", "MATCH", "LABAN" },
            ["CẬP NHẬT"] = { "PERBARUI", "UPDATE", "I-UPDATE" },
            ["CẬP NHẬT !"] = { "PERBARUI !", "UPDATE !", "I-UPDATE !" },
            ["TRACK HIỆN TẠI"] = { "TRACK SEKARANG", "CURRENT TRACK", "KASALUKUYANG TRACK" },
            ["%d điểm, %d clipping"] = { "%d titik, %d clipping", "%d points, %d clipping", "%d punto, %d clipping" },
            ["TRỢ GIÚP"] = { "BANTUAN", "HELP", "TULONG" },
            ["NGÔN NGỮ"] = { "BAHASA", "LANGUAGE", "WIKA" },
        }
        for k, v in pairs({
            ["Chạm vùng cấm: bị trừ điểm"] = { "Kena zona terlarang: poin dikurangi", "Forbidden zone: points deducted", "Bawal na zona: bawas puntos" },
            ["VÙNG CẤM"] = { "ZONA TERLARANG", "NO-GO ZONE", "BAWAL NA ZONA" },
            ["CHỌN GẦN NHẤT"] = { "PILIH TERDEKAT", "SELECT NEAREST", "PINAKAMALAPIT" },
            ["CHỌN KẾ"] = { "PILIH BERIKUT", "SELECT NEXT", "SUSUNOD" },
            ["DÀI -"] = { "PANJANG -", "LENGTH -", "HABA -" }, ["DÀI +"] = { "PANJANG +", "LENGTH +", "HABA +" },
            ["RỘNG -"] = { "LEBAR -", "WIDTH -", "LAPAD -" }, ["RỘNG +"] = { "LEBAR +", "WIDTH +", "LAPAD +" },
            ["XOAY TRÁI"] = { "PUTAR KIRI", "ROTATE LEFT", "IKOT KALIWA" },
            ["XOAY PHẢI"] = { "PUTAR KANAN", "ROTATE RIGHT", "IKOT KANAN" },
            ["DỜI TỚI XE"] = { "PINDAH KE MOBIL", "MOVE TO CAR", "ILIPAT SA KOTSE" },
            ["XOÁ ZONE"] = { "HAPUS ZONA", "DELETE ZONE", "BURAHIN ANG ZONA" },
            ["CHỌN MAP CUSTOM"] = { "PILIH MAP CUSTOM", "PICK CUSTOM MAP", "PUMILI NG CUSTOM MAP" },
            ["VẼ ZONE: TỰ ĐỘNG"] = { "GAMBAR ZONA: OTOMATIS", "ZONE DRAW: AUTO", "GUHIT NG ZONA: AUTO" },
            ["VẼ ZONE: KIỂU ĐÈN XE"] = { "GAMBAR ZONA: SOROT LAMPU", "ZONE DRAW: HEADLIGHT", "GUHIT NG ZONA: HEADLIGHT" },
            ["VẼ ZONE: LỚP PHỦ"] = { "GAMBAR ZONA: OVERLAY", "ZONE DRAW: OVERLAY", "GUHIT NG ZONA: OVERLAY" },
            ["HIỂN THỊ"] = { "TAMPILAN", "DISPLAY", "DISPLAY" },
            ["LÁI XE"] = { "KEMUDI", "DRIVING", "PAGMAMANEHO" },
            ["KHÁC"] = { "LAINNYA", "OTHER", "IBA PA" },
            ["NHẠC MENU"] = { "MUSIK MENU", "MENU MUSIC", "MUSIC NG MENU" },
            ["NHẠC INTRO"] = { "MUSIK INTRO", "INTRO MUSIC", "MUSIC NG INTRO" },
            ["ÂM THANH PHỐ / AFK"] = { "SUARA JALANAN / AFK", "STREET / AFK SOUND", "TUNOG NG KALYE / AFK" },
        }) do add[k] = v end
        for k, v in pairs(add) do TR[k] = TR[k] or v end
    end
    local function L(s)
        local e, n = TR[s], I18N.cur()
        if not e or n == 3 then return s end
        return e[n == 4 and 3 or n]
    end
    M.L = L

    -- ---------- ghep tran (sua 2 dong duoi theo lenh cua server) ----------
    local PM_FMT  = "/pm %d %s"     -- lenh nhan tin rieng: %d = ID, %s = noi dung
    local CAR_CMD = "/c elegy"      -- lenh goi xe khi chua ngoi trong xe
    local MT = { s = nil, out = {}, lastSend = 0, hooked = false, skip = {} }

    local function dir() return Asset.root("gforce_tracks") .. "gforce_tracks/" end
    local function trk(name)                     -- file track co san o dau thi dung o do
        for _, r in ipairs(Asset.roots()) do
            local p = r .. "gforce_tracks/" .. name .. ".trk"
            local f = io.open(p, "r")
            if f then f:close(); return p end
        end
        return dir() .. name .. ".trk"
    end
    local function note(s)
        M.msg = s
        print("[G-FORCE] " .. I18N.strip(s))
        say(I18N.strip(s))
        if M.onLog then M.onLog(I18N.vn and s or I18N.strip(s)) end
    end
    local function dist(x1, y1, x2, y2) return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) end
    local function segDist(px, py, a, b)
        local dx, dy = b.x - a.x, b.y - a.y
        local l = dx * dx + dy * dy
        local t = l > 0 and clamp(((px - a.x) * dx + (py - a.y) * dy) / l, 0, 1) or 0
        return dist(px, py, a.x + dx * t, a.y + dy * t)
    end

    -- doan line ket thuc o diem i, cong theo pts[i].a do (duong = cong phai, am = cong trai)
    local function curve(i)
        local a, b = track.pts[i - 1], track.pts[i]
        if b.path and b.from == a then return b.path end
        local th = math.rad(b.a or 0)
        local path = { a }
        if math.abs(th) > 0.01 then
            local dx, dy = b.x - a.x, b.y - a.y
            local L = math.max(math.sqrt(dx * dx + dy * dy), 0.01)
            local ux, uy, h = dx / L, dy / L, th / 2
            local R = L / (2 * math.sin(h))
            for k = 1, 23 do
                local t = k / 24
                local f = -h + th * t
                local along, side = L / 2 + R * math.sin(f), R * (math.cos(f) - math.cos(h))
                path[#path + 1] = { x = a.x + ux * along - uy * side, y = a.y + uy * along + ux * side,
                                    z = a.z + (b.z - a.z) * t }
            end
        end
        path[#path + 1] = b
        b.path, b.from = path, a
        return path
    end
    -- ref = do cao mat dat cua mau ngay truoc (bam theo doc); tra ve z, da_cham_dat
    local function groundZ(q, ref)
        if q.gz then return q.gz, true end
        if getGroundZFor3dCoord then
            local x, y = getCharCoordinates(PLAYER_PED)
            if dist(x, y, q.x, q.y) < 120 then
                local base = ref or q.z - 0.9
                local ok, z = pcall(getGroundZFor3dCoord, q.x, q.y, base + (ref and 4 or 8))
                if ok and z and z ~= 0 and math.abs(z - base) < (ref and 6 or 15) then
                    q.gz = z + 0.05
                    return q.gz, true
                end
            end
        end
        return q.z - 0.9, false
    end
    -- chia nho moi 3 m de line om theo doc / go
    local function dense(i)
        local b, path = track.pts[i], curve(i)
        if b.dsrc ~= path then
            local d = { { x = path[1].x, y = path[1].y, z = path[1].z } }
            for k = 2, #path do
                local a, c = path[k - 1], path[k]
                local n = math.max(1, math.ceil(dist(a.x, a.y, c.x, c.y) / 3))
                for j = 1, n do
                    local t = j / n
                    d[#d + 1] = { x = a.x + (c.x - a.x) * t, y = a.y + (c.y - a.y) * t, z = a.z + (c.z - a.z) * t }
                end
            end
            b.dense, b.dsrc = d, path
        end
        return b.dense
    end
    local function segOff(i, x, y)
        local path, best = curve(i), math.huge
        for k = 2, #path do best = math.min(best, segDist(x, y, path[k - 1], path[k])) end
        return best
    end

    function M.running() return run ~= nil or (M.srRunning ~= nil and M.srRunning()) end
    -- do cong cua doan gan nhan vat nhat
    function M.nearest()
        if #track.pts < 2 then return nil end
        local x, y = getCharCoordinates(PLAYER_PED)
        local best, bi = math.huge, 2
        for i = 2, #track.pts do
            local d = segOff(i, x, y)
            if d <= best then best, bi = d, i end
        end
        return bi, track.pts[bi].a or 0
    end
    function M.trackMap(name)
        local f = io.open(trk(name), "r")
        if not f then return nil end
        local s = f:read("*a") or ""
        f:close()
        return ("\n" .. s):match("\nM ([^\r\n]+)")
    end
    function M.customMap()
        if not M.mapSel then return nil end
        local _, _, cur = M.mapSel.state()
        return cur and not cur.city and cur.id or nil
    end
    function M.resetGround()       -- map vua nap: do lai mat duong
        for _, p in ipairs(track.pts) do p.path, p.dense, p.gz = nil, nil, nil end
        for _, z in ipairs(track.zones or {}) do z.mesh = nil end
        MT.shapes = nil
    end
    function M.info() return track.name, #track.pts, #track.clips, partner end
    function M.isRaceTrack() return track.type == "race" end

    -- ---------- luu / nap track ----------
    local function save()
        if #track.pts < 2 then note(L("Cần ít nhất 2 điểm (xuất phát và đích)")); return end
        pcall(function()
            local ok, lfs = pcall(require, "lfs")
            if ok and lfs then lfs.mkdir(dir()) elseif createDirectory then createDirectory(dir()) end
        end)
        local f = io.open(trk(track.name), "w")
        if not f then note(L("Không ghi được file. Hãy tạo thư mục gforce_tracks")); return end
        if track.type == "race" then f:write(track.hw and "T race highway\n" or "T race\n") end
        track.map = M.customMap() or track.map
        if track.map then f:write("M " .. track.map .. "\n") end
        for _, p in ipairs(track.pts) do
            local bend = (p.a and p.a ~= 0) and string.format(" %.0f", p.a) or ""
            f:write(string.format("P %.2f %.2f %.2f%s\n", p.x, p.y, p.z, bend))
        end
        for _, role in ipairs(track.type == "race" and { "start" } or { "lead", "chase" }) do
            local q = track.sp and track.sp[role]
            if q then f:write(string.format("S %s %.2f %.2f %.2f %.1f\n", role, q.x, q.y, q.z, q.h)) end
        end
        for _, p in ipairs(track.clips) do f:write(string.format("C %.2f %.2f %.2f\n", p.x, p.y, p.z)) end
        for _, z in ipairs(track.zones or {}) do
            f:write(string.format("Z %s %.2f %.2f %.2f %.1f %.1f %.1f\n", z.k, z.x, z.y, z.z, z.h, z.l, z.w))
        end
        f:close()
        track.dirty, MT.shapes = nil, nil
        note(L("Đã lưu track ") .. track.name)
    end
    local function load(name)
        local f = io.open(trk(name), "r")
        if not f then note(L("Không thấy track ") .. name); return end
        local t = { name = name, pts = {}, clips = {}, sp = {}, zones = {} }
        for line in f:lines() do
            t.map = line:match("^M ([^\r\n]+)") or t.map
            local zk, a, b, c, d, e, g = line:match("^Z%s+(%a+)%s+(%S+)%s+(%S+)%s+(%S+)%s+(%S+)%s+(%S+)%s+(%S+)")
            a, b, c, d, e, g = tonumber(a), tonumber(b), tonumber(c), tonumber(d), tonumber(e), tonumber(g)
            if (zk == "cpz" or zk == "ban" or zk == "line") and a and b and c and d and e and g then
                t.zones[#t.zones + 1] = { k = zk, x = a, y = b, z = c, h = d, l = clamp(e, 1, 100), w = clamp(g, 0.2, 40) }
            end
            if line:match("^T%s+race") then t.type = "race"; t.hw = line:match("highway") ~= nil or nil end
            local role, sx, sy, sz, sh = line:match("^S%s+(%a+)%s+([%-%d%.]+)%s+([%-%d%.]+)%s+([%-%d%.]+)%s+([%-%d%.]+)")
            if role == "lead" or role == "chase" or role == "start" then
                t.sp[role] = { x = tonumber(sx), y = tonumber(sy), z = tonumber(sz), h = tonumber(sh) }
            end
            local k, x, y, z = line:match("^([PC])%s+([%-%d%.]+)%s+([%-%d%.]+)%s+([%-%d%.]+)")
            x, y, z = tonumber(x), tonumber(y), tonumber(z)
            if k and x and y and z then
                local l = (k == "P") and t.pts or t.clips
                local bend = k == "P" and tonumber(line:match("^P%s+%S+%s+%S+%s+%S+%s+(%S+)"))
                l[#l + 1] = { x = x, y = y, z = z, a = bend and clamp(bend, -170, 170) or nil }
            end
        end
        f:close()
        track = t
        note(string.format(L("Đã nạp track %s: %d điểm, %d clipping"), name, #t.pts, #t.clips))
    end
    local function listTracks()
        local names, seen = {}, {}
        local ok, lfs = pcall(require, "lfs")
        if ok and lfs then
            for _, r in ipairs(Asset.roots()) do
                pcall(function()
                    for e in lfs.dir(r .. "gforce_tracks/") do
                        local n = e:match("^([%w_%-]+)%.trk$")
                        if n and not seen[n] then seen[n] = true; names[#names + 1] = n end
                    end
                end)
            end
        end
        table.sort(names)
        return names
    end

    local function trackType(name)
        local f = io.open(trk(name), "r")
        if not f then return nil end
        local first = f:read("*l") or ""
        f:close()
        return first:match("^T%s+race") and "race" or "drift"
    end

    -- moi che do chi chay map cua no; khong tu doi neu dang sua do (chua LUU)
    local function isHwTrack(name)
        local f = io.open(trk(name), "r")
        if not f then return false end
        local first = f:read("*l") or ""
        f:close()
        return first:match("^T%s+race%s+highway") ~= nil
    end

    function M.driftTracks()
        local out = {}
        for _, n in ipairs(listTracks()) do
            if trackType(n) ~= "race" then out[#out + 1] = n end
        end
        table.sort(out)
        return out
    end

    function M.raceTracks()
        local out = {}
        for _, n in ipairs(listTracks()) do
            if trackType(n) == "race" and not isHwTrack(n) then out[#out + 1] = n end
        end
        return out
    end

    -- track dang mo co dung cho che do nay khong
    function M.trackFits(kind)
        local race = kind == "race"
        return (track.type == "race") == race and not (race and track.hw) and #track.pts >= 2
    end

    -- hinh dang track (doc 1 lan roi nho lai) de ve ban do nho
    function M.ensureTrack(kind)
        local want = kind == "race"
        if (track.type == "race") == want and not (want and track.hw) and #track.pts >= 2 then return true end
        if track.dirty then note(L("Track đang sửa chưa lưu, hãy LƯU TRACK trước")); return false end
        local list = {}
        for _, n in ipairs(listTracks()) do
            if (trackType(n) == "race") == want and not (want and isHwTrack(n)) then list[#list + 1] = n end
        end
        if #list > 0 then
            load(list[math.random(#list)])
            if #track.pts >= 2 then return true end
        end
        note(want and L("Chưa có track đua. Trong TẠO TRACK chọn LOẠI: ĐUA rồi LƯU")
            or L("Chưa có track drift. Trong TẠO TRACK chọn LOẠI: DRIFT rồi LƯU"))
        return false
    end

    -- ---------- checkpoint dua cua GTA SA ----------
    local function removeCp()
        if cp and deleteCheckpoint then pcall(deleteCheckpoint, cp) end
        cp, cpIndex = nil, nil
    end
    -- chi an checkpoint khi xe da chay QUA vach ngang cua diem (khong an tu xa theo ban kinh)
    function MT.passed(i, x, y, reach, loop)
        local pts = track.pts
        local p = pts[i]
        if not p or dist(x, y, p.x, p.y) > reach then return false end
        local a, b
        if i > 1 then local path = curve(i); a, b = path[#path - 1], path[#path]
        elseif loop then a, b = pts[#pts], p
        else local path = curve(2); a, b = path[1], path[2] end
        local dx, dy = b.x - a.x, b.y - a.y
        local len = math.sqrt(dx * dx + dy * dy)
        if len < 0.01 then return dist(x, y, p.x, p.y) <= 4 end
        return ((x - p.x) * dx + (y - p.y) * dy) / len >= -1.0
    end
    local function showCp(i)
        if cpIndex == i then return end
        removeCp()
        local p = track.pts[i]
        if not p then return end
        cpIndex = i
        if createCheckpoint then
            local n = track.pts[i + 1] or p
            local ok, h = pcall(createCheckpoint, i == #track.pts and 1 or 0, p.x, p.y, p.z, n.x, n.y, n.z, 4.0)
            if ok then cp = h end
        end
    end

    -- moc chi checkpoint tiep theo: thay duoc thi ghim hinh thoi, ngoai man hinh thi mui ten o ria
    function MT.cpMarker(dl, sw, sh)
        local p = cpIndex and track.pts[cpIndex]
        if not p then return end
        local V = imgui.ImVec2
        local gold, dark, white = col32(1, 0.8, 0.1, 1), col32(0, 0, 0, 0.8), col32(1, 1, 1, 1)
        local x, y = getCharCoordinates(PLAYER_PED)
        local far = string.format("%d m", math.floor(dist(x, y, p.x, p.y) + 0.5))
        local font = fonts.menu or imgui.GetFont()
        local function meters(cx, cy)
            local size = sh * 0.034
            local tx = cx - #far * size * 0.25
            dl:AddTextFontPtr(font, size, V(tx + 2, cy + 2), dark, far)
            dl:AddTextFontPtr(font, size, V(tx, cy), white, far)
        end
        if isPointOnScreen and convert3DCoordsToScreen and isPointOnScreen(p.x, p.y, p.z + 2, 1.0) then
            local sx, sy = convert3DCoordsToScreen(p.x, p.y, p.z + 2)
            local k = sh * 0.028
            sy = sy - k * 1.5
            local a, b, c, d = V(sx, sy - k), V(sx + k, sy), V(sx, sy + k), V(sx - k, sy)
            dl:AddTriangleFilled(a, b, c, gold); dl:AddTriangleFilled(a, c, d, gold)
            dl:AddLine(a, b, dark, 3); dl:AddLine(b, c, dark, 3); dl:AddLine(c, d, dark, 3); dl:AddLine(d, a, dark, 3)
            meters(sx, sy - k - sh * 0.042)
            return
        end
        -- huong nhin cua camera (khong co thi lay huong xe)
        local fx, fy
        if getActiveCameraCoordinates and getActiveCameraPointAt then
            local cx, cy = getActiveCameraCoordinates()
            local ax, ay = getActiveCameraPointAt()
            fx, fy = ax - cx, ay - cy
        else
            local hr = math.rad(getCharHeading(PLAYER_PED))
            fx, fy = -math.sin(hr), math.cos(hr)
        end
        local dx, dy = p.x - x, p.y - y
        local right, front = dx * fy - dy * fx, dx * fx + dy * fy
        local len = math.sqrt(right * right + front * front)
        if len < 0.001 then return end
        local ux, uy = right / len, -front / len       -- phia sau = mui ten chi xuong
        local px, py = sw / 2 + ux * sw * 0.34, sh / 2 + uy * sh * 0.32
        local k = sh * 0.055
        local tip = V(px + ux * k, py + uy * k)
        local l = V(px - ux * k * 0.6 - uy * k * 0.75, py - uy * k * 0.6 + ux * k * 0.75)
        local r = V(px - ux * k * 0.6 + uy * k * 0.75, py - uy * k * 0.6 - ux * k * 0.75)
        dl:AddTriangleFilled(tip, l, r, gold)
        dl:AddLine(tip, l, dark, 3); dl:AddLine(l, r, dark, 3); dl:AddLine(r, tip, dark, 3)
        meters(px, py + k * 1.1)
    end

    local function myCar()
        if not isCharInAnyCar(PLAYER_PED) then return nil end
        return storeCarCharIsInNoSave(PLAYER_PED)
    end
    local function carState(car)
        local x, y, z = getCarCoordinates(car)
        local h = getCarHeading(car)
        local vx, vy = getCarSpeedVector(car)
        local kmh = getCarSpeed(car) * 3.6
        local slip = 0
        if kmh > 15 and (vx * vx + vy * vy) > 0.01 then slip = normAngle(math.deg(math.atan2(-vx, vy)) - h) end
        return { x = x, y = y, z = z, h = h, kmh = kmh, slip = slip }
    end
    -- chi doc xe cua DUNG doi thu da chon, va chi khi game da stream xe do
    local function partnerState()
        if MT.s and MT.s.practice then
            local g = MT.s.ghost
            if MT.s.role ~= "chase" or not run or #g == 0 then return nil end
            local i = run.gi or 1
            while g[i + 1] and g[i + 1].c <= (run.clock or 0) do i = i + 1 end
            run.gi = i
            return g[i]
        end
        if not partner or type(sampGetCharHandleBySampPlayerId) ~= "function" then return nil end
        local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, partner)
        if not ok or not found or not doesCharExist(ped) or not isCharInAnyCar(ped) then return nil end
        return carState(storeCarCharIsInNoSave(ped))
    end

    -- ---------- luot chay ----------
    local function start(mode)
        if #track.pts < 2 then note(L("Chưa có track. Tạo hoặc nạp track trước")); return end
        if not myCar() then note(L("Bạn phải ngồi trong xe")); return end
        if mode ~= "solo" and not partner then note(L("Chọn đối thủ: /d1 vs <id>")); return end
        removeCp()
        result = nil
        local hits = {}
        run = { mode = mode, armed = true, next = 1, t = 0, kmhSum = 0, angSum = 0, driftT = 0,
                swings = 0, side = 0, sideT = 0, cpHit = 0, hits = hits,
                peak = 0, slow = 0, close = 0, match = 0, over = 0, leadT = 0, lost = 0,
                myStart = nil, leadStart = nil, cut = false }
        if mode == "solo" then note(L("Lái vào checkpoint xuất phát để bắt đầu"))
        else run.armed, run.next = false, 2 end
    end
    local function forceStart(mode) start(mode) end
    local function abort(why)
        if MT.s then MT.cancel(why); return end
        if run then note(L("Huỷ lượt: ") .. why) end
        run = nil
        removeCp()
    end

    local function finish(spin)
        local r = run
        run = nil
        removeCp()
        local t = math.max(r.t, 0.1)
        local missed = 0
        for i = 1, #track.clips do if not r.hits[i] then missed = missed + 1 end end
        local clipTotal, banned = #track.clips, 0
        for i, z in ipairs(track.zones or {}) do
            if z.k == "cpz" then
                clipTotal = clipTotal + 1
                if not (r.zhit and r.zhit[i]) then missed = missed + 1 end
            elseif r.zban and r.zban[i] then banned = banned + 1 end
        end
        local cpRate = clamp(r.cpHit / math.max(#track.pts - 1, 1), 0, 1)
        local clipRate = clipTotal > 0 and (clipTotal - missed) / clipTotal or nil
        local real = MT.s and not MT.s.practice
        -- bao ly do cham diem: hien trong chat va ghi vao moonloader.log
        local why = string.format("[%s] xoay=%s goc=%.0f drift=%.1f/%.1fs cp=%d/%d phanh=%d leaddrift=%.1fs phat_som=%.1f",
            r.mode, spin and "CO" or "khong", math.abs(r.spinAng or 0), r.driftT, t,
            r.cpHit, math.max(#track.pts - 1, 1), r.slow, r.leadT, MT.s and MT.s.penalty or 0)
        print("[G-FORCE] diem " .. why)
        MT.angSum = r.angSum
        note(why)
        if r.mode == "chase" then
            if r.leadT < 1 then
                note(L("Xe dẫn không drift"))
                result = { mode = "chase", rank = spin and 0 or (real and 7 or 5), spin = spin, pen = 0, close = 0, match = 0 }
                battle.total, battle.runs = battle.total + result.rank, battle.runs + 1
                MT.finished(); return
            end
            local n = r.leadT
            -- tandem 50%, goc 30%, checkpoint 10%, clipping 10%
            local rank = 10 * (0.5 * r.close / n + 0.2 * r.match / n + 0.1 * r.over / n
                + 0.1 * cpRate + 0.1 * (clipRate or cpRate))
            local pen = ((r.cut and not r.leadFoul) and 3 or 0) + (r.resets or 0) + banned
            if r.leadStart and (not r.myStart or r.myStart - r.leadStart > 0.5) then pen = pen + 1 end
            rank = spin and 0 or clamp(rank - pen, 0, 10)
            -- lead pha hoac drift duoi 30%: nguoi duoi it nhat 7 diem
            if real and not spin and (r.leadFoul or r.leadT / t < 0.3) then rank = math.max(rank, 7) end
            result = { mode = "chase", rank = rank, spin = spin, pen = pen,
                       close = 100 * r.close / n, match = 100 * r.match / n }
        else
            local angle = 0
            if r.driftT > 0.5 then
                angle = clamp(r.angSum / r.driftT / cfg.race_angle * 10, 0, 10) * clamp(r.driftT / t / 0.6, 0, 1)
            end
            local swing = math.min(r.swings, 3)
            local pen = r.slow * 3 + (r.resets or 0) * 5 + banned * 10
            -- goc 60, checkpoint 20, clipping 20 (khong co clipping: goc 80)
            local base = angle * (clipRate and 6 or 8) + cpRate * 20 + (clipRate or 0) * 20
            local score = spin and 0 or clamp(base + swing - pen, 0, 103)
            if real and r.mode == "lead" and (r.foul or r.driftT / t < 0.3) then score = 0 end
            result = { mode = r.mode, score = score, angle = angle, swing = swing, cp = cpRate * 100,
                       clip = clipRate and clipRate * 100, pen = pen, spin = spin, rank = score / 10 }
        end
        if r.mode == "solo" then
            MT.rs = { title = "HOÀN THÀNH", tone = "win", sub = track.name, again = { "solo" },
                big = string.format("%.1f", result.score), unit = "ĐIỂM", at = clockNow(),
                stats = { { "GÓC", string.format("%.1f", result.angle) }, { "CP", string.format("%d%%", result.cp) },
                    { "CLIP", result.clip and string.format("%d%%", result.clip) or "-" },
                    { "LẮC", "+" .. result.swing }, { "LỖI", "-" .. result.pen } } }
        else
            battle.total = battle.total + clamp(result.rank, 0, 10)
            battle.runs = battle.runs + 1
            MT.finished()
        end
    end

    -- loi trong luot: trong battle chi tinh 0 diem luot do, khong huy ca tran
    local function fail(why)
        if not MT.s then abort(why); return end
        local mode = run.mode
        run = nil
        removeCp()
        note(L("Huỷ lượt: ") .. why)
        result = { mode = mode, rank = 0, score = 0, speed = 0, angle = 0, swing = 0, pen = 10, close = 0, match = 0 }
        battle.runs = battle.runs + 1
        MT.finished()
    end

    local function step(dt)
        local car = myCar()
        if not car then
            if MT.s and not MT.s.practice and run.mode == "lead" and run.t > 0 then fail(L("lead rời xe: lead 0 điểm"))
            else abort(L("đã rời xe")) end
            return
        end
        local me = carState(car)
        local r = run
        local pts = track.pts
        r.clock = (r.clock or 0) + dt
        if MT.s and MT.s.practice and MT.s.role == "lead" then
            local smp = MT.sample(car, r.clock)
            MT.s.ghost[#MT.s.ghost + 1] = { c = r.clock, x = me.x, y = me.y, z = me.z, h = me.h, kmh = me.kmh, slip = me.slip,
                q = smp.q, st = smp.st }
        end
        showCp(r.next)
        local p = pts[r.next]
        if me.kmh > 10 then r.moved = true end
        local reach = math.max(cfg.race_width * 1.5, 6) -- vung an checkpoint
        if r.armed then
            if MT.passed(1, me.x, me.y, reach) then r.armed = false; r.next = 2 end
            return
        end
        if r.t == 0 and me.kmh < 10 and r.mode ~= "chase" then return end     -- dung cho o vach thi chua tinh gio
        r.t = r.t + dt
        local ang = math.abs(me.slip)
        if ang > 110 then r.spinAng = ang; finish(true); return end       -- xoay vong
        r.kmhSum = r.kmhSum + me.kmh * dt
        r.peak = math.max(r.peak, me.kmh)
        if r.peak > 50 and me.kmh < r.peak * 0.4 then r.slow = r.slow + 1; r.peak = me.kmh end
        if ang > 12 and me.kmh > 30 then
            r.driftT = r.driftT + dt
            r.angSum = r.angSum + math.min(ang, 90) * dt
            r.myStart = r.myStart or r.t
        end
        if ang > 20 then                                  -- lac: doi ben nhanh
            local side = me.slip > 0 and 1 or -1
            if r.side ~= 0 and side ~= r.side and r.t - r.sideT < 1.0 then r.swings = r.swings + 1 end
            r.side, r.sideT = side, r.t
        end

        for i, c in ipairs(track.clips) do
            if dist(me.x, me.y, c.x, c.y) <= CLIP_R then r.hits[i] = true end
        end
        MT.zoneStep(r, me, ang)

        -- chong lead choi ban: duoi 30 km/h qua 2 giay giua track (sau khi da chay tren 50)
        local real = MT.s and not MT.s.practice
        local function stalled(x, y, kmh)
            r.top = math.max(r.top or 0, kmh)
            local last = pts[#pts]
            if r.top > 50 and kmh < 30 and dist(x, y, last.x, last.y) > 40 then r.stallT = (r.stallT or 0) + dt
            else r.stallT = 0 end
            return r.stallT > 2
        end
        if real and r.mode == "lead" and not r.foul and stalled(me.x, me.y, me.kmh) then
            r.foul = true
            note(L("Lead phanh / rùa bò: lượt dẫn 0 điểm"))
        end
        if r.mode == "chase" then
            local lead = partnerState()
            if not lead then
                r.lost = r.lost + dt
                if r.lost > 3 then
                    -- chi xu thang khi luc mat xe dan ban dang bam gan (< 40 m)
                    if real and r.lastD and r.lastD < 40 then
                        run = nil
                        removeCp()
                        note(L("Lead biến mất: người đuổi thắng lượt"))
                        result = { mode = "chase", rank = 10, spin = false, pen = 0, close = 100, match = 100 }
                        battle.total, battle.runs = battle.total + 10, battle.runs + 1
                        MT.finished()
                    else fail(L("mất xe dẫn")) end
                    return
                end
            else
                r.lost = 0
                r.lastD = dist(me.x, me.y, lead.x, lead.y)
                if real and not r.leadFoul and stalled(lead.x, lead.y, lead.kmh) then
                    r.leadFoul = true
                    note(L("Lead chơi bẩn: bạn được vượt, không bị phạt"))
                end
                local la = math.abs(lead.slip)
                if not r.leadStart and la > 12 and lead.kmh > 30 then r.leadStart = r.t end
                if not r.leadStart then
                    local hr = math.rad(lead.h)
                    if (me.x - lead.x) * -math.sin(hr) + (me.y - lead.y) * math.cos(hr) > 2 then r.cut = true end
                elseif la > 12 then
                    local d = dist(me.x, me.y, lead.x, lead.y)
                    r.leadT = r.leadT + dt
                    r.close = r.close + clamp((20 - d) / 16, 0, 1) * dt
                    r.match = r.match + clamp(ang / la, 0, 1) * dt
                    if ang >= la - 3 then r.over = r.over + dt end
                end
            end
        end

        -- checkpoint: lo truot 1-2 cai thi chi mat diem, van chay tiep
        for j = r.next, math.min(#pts, r.next + 2) do
            local g = pts[j]
            if MT.passed(j, me.x, me.y, reach) and (j == r.next
                or (dist(g.x, g.y, pts[r.next].x, pts[r.next].y) > reach * 2
                    and dist(g.x, g.y, pts[1].x, pts[1].y) > reach * 2)) then
                r.cpHit = r.cpHit + 1
                if j >= #pts then finish(false) else r.next = j + 1 end
                return
            end
        end
    end

    -- ---------- ho so Discord (qua Lanyard, chi can User ID, khong can mat khau) ----------
    local DC = { id = nil, users = {}, loaded = false }
    local function mdir() return scriptFolder() .. "gforce_match/" end
    local function makeDir()
        pcall(function()
            local ok, lfs = pcall(require, "lfs")
            if ok and lfs then lfs.mkdir(mdir()) elseif createDirectory then createDirectory(mdir()) end
        end)
    end
    local function validId(s) return type(s) == "string" and s:match("^%d+$") and #s >= 15 and #s <= 21 end
    local function fetch(url, path, useReq)
        if downloadUrlToFile and not useReq then pcall(downloadUrlToFile, url, path); return end
        local ok, err = pcall(function()
            local res = require("requests").get(url)
            if res.status_code == 200 or res.status_code == 404 then
                local f = io.open(path, "wb"); f:write(res.text); f:close()
            end
        end)
        if not ok then print("[G-FORCE] requests: " .. tostring(err)) end
    end
    local function readAll(path)
        local f = io.open(path, "rb")
        if not f then return nil end
        local s = f:read("*a"); f:close()
        return s
    end
    local function complete(path)          -- anh da tai tron ven chua
        local s = readAll(path)
        if not s then return false end
        if s:sub(2, 4) == "PNG" then return s:sub(-12):find("IEND", 1, true) ~= nil end
        return s:sub(1, 2) == "\255\216" and s:sub(-2) == "\255\217"
    end
    -- chi goi o vong lap chinh (khong goi trong luc ve)
    local function profile(id)
        if not validId(id) then return end
        local now = clockNow()
        local u = DC.users[id]
        if not u then
            u = { png = mdir() .. id .. ".png", json = mdir() .. id .. ".json", t = now, check = now + 0.5 }
            DC.users[id] = u
            makeDir()
            os.remove(u.json)
            u.url = M.DC_API .. "?a=user&id=" .. id
            u.file = u.json
            fetch(u.url, u.file)
            return
        end
        if u.done or now < u.check then return end
        u.check = now + 0.5
        if u.file == u.json then
            local s = readAll(u.json)
            if s and s:find('"success"%s*:%s*false') then
                u.done = true
                note(L("Discord: ID này chưa đăng nhập trên web"))
                return
            elseif s and s:find('"success"%s*:%s*true') and s:match("}%s*$") then
                local gn = s:match('"global_name"%s*:%s*"([^"\\]+)"')
                local un = s:match('"username"%s*:%s*"([^"\\]+)"')
                local n = gn or un     -- uu tien ten hien thi Discord that, du co ky tu cach dieu
                u.name, u.gname, u.uname = n, gn, un
                local hash = s:match('"avatar"%s*:%s*"([%w_]+)"')
                if not hash or complete(u.png) then u.done = true; note(L("Discord: đã tải hồ sơ ") .. (n or "")); return end
                u.url = "https://cdn.discordapp.com/avatars/" .. id .. "/" .. hash .. ".png?size=256"
                u.file, u.t, u.retried = u.png, now, false
                fetch(u.url, u.file)
                return
            end
        elseif complete(u.png) then
            u.done = true
            note(L("Discord: đã tải hồ sơ ") .. (u.name or ""))
            return
        end
        if now - u.t > 8 then
            if not u.retried then
                u.retried, u.t = true, now
                fetch(u.url, u.file, true)          -- thu cach tai thu hai
            else
                u.done = true
                note(L("Discord: không tải được hồ sơ"))
            end
        end
    end
    function M.discordId()
        if M.guest then return nil end
        if not DC.loaded then
            DC.loaded = true
            local f = io.open(mdir() .. "discord_id.txt", "r")
            if f then local s = f:read("*l"); f:close(); if validId(s) then DC.id = s end end
        end
        return DC.id
    end
    function M.setDiscordId(s)
        if not validId(s) then note(L("Discord User ID gồm 17-20 chữ số")); return end
        makeDir()
        local f = io.open(mdir() .. "discord_id.txt", "w")
        if f then f:write(s); f:close() end
        DC.id, DC.loaded, DC.users[s] = s, true, nil
        M.guest = false
        note(L("Đã lưu Discord ID, đang tải hồ sơ..."))
    end

    -- ---------- dang nhap Discord qua web cua ban ----------
    M.DC_API = "https://gforceproject.springfiledjeremy.workers.dev/"
    function M.dcLogout()
        os.remove(mdir() .. "discord_id.txt")
        DC.id, DC.loaded, M.dcState = nil, true, nil
    end
    function M.dcLogin()
        local url = M.DC_API .. "?a=login"
        if setClipboardText then pcall(setClipboardText, url) end
        note(L("Mở trình duyệt: ") .. url)
    end
    function M.dcCode(code)
        code = tostring(code or ""):match("^%s*(%x%x%x%x%x%x%x%x)%s*$")
        if not code then M.dcState = "format"; note(L("Cách dùng: /gfcode <mã 8 ký tự>")); return end
        M.dcState = "busy"
        makeDir()
        local path = mdir() .. "dc_claim.json"
        local url = M.DC_API .. "?a=claim&c=" .. code
        lua_thread.create(function()
            os.remove(path)
            fetch(url, path)
            for i = 1, 24 do
                wait(500)
                local r = readAll(path)
                if r and r:match("}%s*$") then
                    local id = r:match('"id"%s*:%s*"(%d+)"')
                    os.remove(path)
                    M.dcState = id and "ok" or "bad"
                    if id then M.setDiscordId(id) else note(L("Mã sai hoặc đã hết hạn")) end
                    return
                end
                if i == 10 then fetch(url, path, true) end   -- thu cach tai thu hai
            end
            M.dcState = "net"
            note(L("Không kết nối được web"))
        end)
    end

    -- ---------- ghep tran lead / chase ----------
    local function myId()
        local ok, id = sampGetPlayerIdByCharHandle(PLAYER_PED)
        return ok and id or nil
    end
    local function nick(id)
        if id == myId() or sampIsPlayerConnected(id) then
            local ok, n = pcall(sampGetPlayerNickname, id)
            if ok and n and n ~= "" then return n end
        end
        return "ID " .. id
    end
    -- danh sach nguoi choi gan day (luu theo ten, ID doi moi lan vao server)
    local function recentList()
        if not MT.recent then
            MT.recent = {}
            local f = io.open(mdir() .. "recent.txt", "r")
            if f then
                for line in f:lines() do
                    line = line:gsub("\r", "")
                    if line ~= "" and #MT.recent < 10 then MT.recent[#MT.recent + 1] = line end
                end
                f:close()
            end
        end
        return MT.recent
    end
    local function addRecent(id)
        if id == myId() or not sampIsPlayerConnected(id) then return end
        local name, list = nick(id), recentList()
        for i = #list, 1, -1 do if list[i] == name then table.remove(list, i) end end
        table.insert(list, 1, name)
        list[11] = nil
        makeDir()
        local f = io.open(mdir() .. "recent.txt", "w")
        if f then f:write(table.concat(list, "\n")); f:close() end
    end
    local function onlinePlayers()
        if MT.players and clockNow() - MT.playersAt < 2 then return MT.players end
        local list, me, max = {}, myId(), 999
        if sampGetMaxPlayerId then
            local ok, n = pcall(sampGetMaxPlayerId, false)
            if ok and n and n > 0 then max = n end
        end
        for id = 0, max do
            if id ~= me and sampIsPlayerConnected(id) then list[#list + 1] = { id = id, name = nick(id) } end
        end
        MT.players, MT.playersAt = list, clockNow()
        return list
    end
    function M.players()
        if not sampOn() then return {}, {} end
        local all, byName, recent = onlinePlayers(), {}, {}
        for _, p in ipairs(all) do byName[p.name] = p.id end
        for _, n in ipairs(recentList()) do recent[#recent + 1] = { name = n, id = byName[n] } end
        return all, recent
    end

    local function knownList()
        if not MT.known then
            MT.known = {}
            local f = io.open(mdir() .. "known.txt", "r")
            if f then
                for line in f:lines() do
                    local n, d = line:match("^(%S+) (%d+)")
                    if n and validId(d) then MT.known[n] = d end
                end
                f:close()
            end
        end
        return MT.known
    end
    local function remember(id, did)
        if not validId(did) or not sampIsPlayerConnected(id) then return end
        local list, name = knownList(), nick(id)
        if list[name] == did then return end
        list[name] = did
        makeDir()
        local f = io.open(mdir() .. "known.txt", "w")
        if not f then return end
        for n, d in pairs(list) do f:write(n .. " " .. d .. "\n") end
        f:close()
    end

    local function send(id, kind, data, onSent)
        if MT.s and MT.s.practice and id == MT.s.peer then return end
        local msg = string.format("#GF1 %d %s %s#", myId() or -1, kind, data or "")
        MT.seq = (MT.seq or os.time() % 1000) + 1
        MT.out[#MT.out + 1] = { string.format(PM_FMT, id, msg .. " " .. MT.seq), onSent }
    end
    -- ---------- dong bo dem nguoc: do do tre tin nhan roi bu lai ----------
    MT.tx, MT.tagN, MT.LEAD = {}, 0, 6
    function MT.ask(id, kind, head)          -- hoi: ghi lai luc tin THAT SU duoc gui
        MT.tagN = MT.tagN + 1
        local tag = MT.tagN
        send(id, kind, head .. tag, function() MT.tx[tag] = clockNow() end)
    end
    -- tra loi: tinh "con lai" va "giu bao lau" dung luc gui
    function MT.reply(id, kind, head, getGoAt, tag, at, onSent)
        MT.seq = (MT.seq or os.time() % 1000) + 1
        local seq = MT.seq
        MT.out[#MT.out + 1] = { function()
            local now = clockNow()
            return string.format(PM_FMT, id, string.format("#GF1 %d %s %s%d %d %d# %d", myId() or -1, kind, head,
                math.floor((getGoAt() - now) * 1000), math.floor((now - at) * 1000), tag, seq))
        end, onSent }
    end
    function MT.arrive(remain, hold, tag)    -- moc xuat phat theo dong ho may nay
        local now, sent = clockNow(), MT.tx[tonumber(tag)]
        local lag = sent and clamp((now - sent - tonumber(hold) / 1000) / 2, 0, 4) or 0.3
        return now + tonumber(remain) / 1000 - lag
    end
    -- hash noi dung file .trk: nil = khong co file / file hong
    local function trackHash(name)
        if not name:match("^[%w_%-]+$") then return nil end
        local f = io.open(trk(name), "rb")
        if not f then return nil end
        local s = f:read("*a"):gsub("\r", "")
        f:close()
        local h, n = 5381, 0
        for i = 1, #s do h = (h * 33 + s:byte(i)) % 4294967296 end
        for _ in s:gmatch("P ") do n = n + 1 end
        if n < 2 then return nil end
        return string.format("%.0f", h)
    end
    local function freeze(on)
        if MT.frozen then              -- luon tha xe cu truoc
            local car = MT.frozen
            MT.frozen = nil
            if doesVehicleExist(car) then
                pcall(freezeCarPosition, car, false)
                pcall(setCarForwardSpeed, car, 0.1)      -- danh thuc vat ly, tranh ket
            end
        end
        if on then
            local car = myCar()
            if car then freezeCarPosition(car, true); MT.frozen = car end
        end
    end
    function MT.cancel(why, silent)
        local m = MT.s
        if not m then return end
        MT.s = nil
        freeze(false)
        if run then run = nil; removeCp() end
        partner, MT.offer = nil, nil
        if not silent and sampIsPlayerConnected(m.peer) then send(m.peer, "CXL", "") end
        note(L("Huỷ ghép trận: ") .. why)
    end
    local function newMatch(peer, phase, name, inviter, timeout)
        MT.s = { peer = peer, phase = phase, track = name, inviter = inviter, round = 1,
                 mine = 0, theirs = 0, limit = clockNow() + timeout }
    end
    local function prepare(delay)
        local m = MT.s
        -- luot 1: nguoi moi dan truoc; luot 2: doi vai
        m.role = ((m.round == 1) == m.first) and "lead" or "chase"
        m.phase, m.limit = "prep", clockNow() + 90
        m.tpAt, m.sent, m.ready, m.asked, m.myRes = clockNow() + delay, false, false, false, nil
        m.placedAt, m.home, m.goSent = nil, nil, nil
        m.moveAt, m.penalty, m.cpNext = nil, nil, 2
        partner = m.peer
        note(string.format(L("Lượt %d/2: bạn %s"), m.round, m.role == "lead" and L("DẪN (LEAD)") or L("ĐUỔI (CHASE)")))
    end

    local function idle() return not MT.s and not run and not MT.sr end
    local function tracksToOffer()
        local list, names = {}, listTracks()
        if #names == 0 then names = { track.name } end
        for _, n in ipairs(names) do
            local h = trackType(n) ~= "race" and trackHash(n)
            if h then list[#list + 1] = { n, h } end
        end
        for i = #list, 2, -1 do
            local j = math.random(i)
            list[i], list[j] = list[j], list[i]
        end
        return list
    end
    local function offerNext()
        local m = MT.s
        local t = table.remove(m.queue, 1)
        if not t then
            MT.skip[m.peer] = true
            MT.cancel(L("không có track nào hai bên cùng có"), true)
            return
        end
        m.track, m.limit = t[1], clockNow() + 20
        send(m.peer, "INV", string.format("%s %s %s %s", t[1], t[2], m.first and "L" or "C", M.discordId() or "0"))
        m.limit = clockNow() + 30
    end
    local function invite(id)
        if not MT.hooked then note(L("Thiếu thư viện samp.events, không ghép trận được")); return end
        if not idle() then note(L("Đang có trận / đang chạy")); return end
        if not id or id == myId() or not sampIsPlayerConnected(id) then note(L("Không có người chơi ID đó")); return end
        local list = tracksToOffer()
        if #list == 0 then note(L("Bạn chưa có file track nào (bấm LƯU TRACK)")); return end
        addRecent(id)
        newMatch(id, "invited", list[1][1], true, 30)
        MT.s.queue, MT.s.first = list, math.random(2) == 1     -- boc tham lead / chase
        offerNext()
    end
    MT.invite = invite
    local function matched()
        MT.searching, MT.offer = nil, nil
        battle, result = { total = 0, runs = 0 }, nil
        load(MT.s.track)
        remember(MT.s.peer, MT.s.discord)
        MT.s.showUntil = clockNow() + 4
        prepare(4)
    end
    local function accept()
        local m = MT.s
        if not m or m.phase ~= "incoming" then return end
        if trackHash(m.track) ~= m.hash then
            send(m.peer, "NO", "DIFF"); MT.cancel(L("file track đã thay đổi"), true); return
        end
        send(m.peer, "ACC", M.discordId() or "0")
        matched()
    end
    function M.search()
        if not MT.hooked then note(L("Thiếu thư viện samp.events, không ghép trận được")); return end
        if not idle() then return end
        if #tracksToOffer() == 0 then note(L("Bạn chưa có file track nào (bấm LƯU TRACK)")); return end
        MT.searching = { shout = 0, since = clockNow(), limit = clockNow() + 180, replied = {} }
        MT.skip, MT.rq = {}, nil
        -- doi thu da goi truoc khi minh bam: moi luon, khong cho dot goi sau
        local o = MT.offer
        if o then MT.offer = nil; MT.invite(o.id) end
    end
    local function practice()
        if not idle() then note(L("Đang có trận / đang chạy")); return end
        if #track.pts < 2 then note(L("Cần đặt ít nhất 2 điểm trước")); return end
        if not myCar() then note(L("Bạn phải ngồi trong xe")); return end
        MT.searching, MT.offer = nil, nil
        battle, result = { total = 0, runs = 0 }, nil
        newMatch(myId(), "prep", track.name, true, 45)
        MT.s.practice, MT.s.first, MT.s.ghost = true, true, {}
        prepare(1)
    end
    local function join()
        local o = MT.offer
        if not o then return end
        MT.offer = nil
        M.search()
        if MT.searching and not MT.s then invite(o.id) end
    end

    local function compare()
        local m = MT.s
        if not m or not m.myRes or not m.peerRes then return end
        m.mine, m.theirs = m.mine + m.myRes, m.theirs + m.peerRes
        note(string.format(L("Lượt %d: bạn %.1f - %.1f đối thủ"), m.round, m.myRes, m.peerRes))
        m.peerRes, m.myRes = nil, nil
        if m.round == 1 then
            m.round = 2
            prepare(5)
        else
            local d = m.mine - m.theirs
            local verdict = math.abs(d) < 0.5 and L("HOÀ (One More Time)") or (d > 0 and L("BẠN THẮNG") or L("BẠN THUA"))
            note(string.format(L("KẾT THÚC: %.1f - %.1f  %s"), m.mine, m.theirs, verdict))
            local rows = { { name = sampOn() and nick(myId()) or "Player", did = M.discordId(), me = true, v = m.mine },
                           { name = nick(m.peer), did = m.discord, v = m.theirs } }
            if d < -0.05 then rows[1], rows[2] = rows[2], rows[1] end
            for _, e in ipairs(rows) do e.value = string.format("%.1f", e.v) end
            local tie = math.abs(d) < 0.5
            MT.rs = { title = tie and "HOÀ" or (d > 0 and "CHIẾN THẮNG" or "THẤT BẠI"),
                tone = tie and "draw" or (d > 0 and "win" or "lose"), sub = "TANDEM BATTLE  -  " .. m.track,
                rows = rows, again = { "vs", m.peer }, at = clockNow() }
            M.lbReport("drift", MT.rs.tone)
            if M.onResult then M.onResult(MT.rs) end
            MT.s, partner = nil, nil
        end
    end
    function MT.finished()
        local m = MT.s
        if not m then return end
        if not result then MT.cancel(L("lượt không hợp lệ")); return end
        local raw = clamp(result.rank, 0, 10)
        -- ghi gia tri tho (tostring de thay ca nan)
        note(string.format("[diem] hiep=%s rank=%s score=%s angle=%s angSum=%s clips=%d chuan=%s s1=%s",
            tostring(m.round), tostring(result.rank), tostring(result.score), tostring(result.angle),
            tostring(MT.angSum), #track.clips, tostring(cfg.race_angle), tostring(m.s1)))
        m.myRes = clamp(raw - (m.penalty or 0), 0, 10)     -- tru diem xuat phat som
        note("[diem] raw=" .. tostring(raw) .. " tinh=" .. tostring(m.myRes) .. " phat=" .. tostring(m.penalty))
        if m.penalty then
            battle.total = battle.total - (raw - m.myRes)
            result.rank = m.myRes
        end
        if m.practice then
            if m.round == 1 then m.s1, m.round = m.myRes, 2; prepare(6)
            else
                note(string.format(L("Xong tập: lượt dẫn %.1f, lượt đuổi %.1f"), m.s1, m.myRes))
                MT.rs = { title = "TẬP XONG", tone = "win", sub = m.track, again = { "practice" }, at = clockNow(),
                    big = string.format("%.1f", m.s1 + m.myRes), unit = "ĐIỂM",
                    stats = { { "LƯỢT DẪN", string.format("%.1f", m.s1) }, { "LƯỢT ĐUỔI", string.format("%.1f", m.myRes) } } }
                MT.s, partner = nil, nil
            end
            return
        end
        m.phase, m.limit = "wait", clockNow() + 180
        m.lastRes = string.format("%d:%.1f", m.round, m.myRes)
        m.resAt = clockNow()
        send(m.peer, "RES", m.lastRes)
        compare()
    end

    -- chi gui khi nguoi choi bam: nguoi o gan + muc Gan day, toi da 10, moi nguoi 1 lan / phut
    local function shareCard()
        if not MT.hooked then note(L("Thiếu thư viện samp.events, không ghép trận được")); return end
        local targets = {}
        for _, p in ipairs(MT.near or {}) do targets[#targets + 1] = p.id end
        local _, recent = M.players()
        for _, p in ipairs(recent) do if p.id then targets[#targets + 1] = p.id end end
        MT.shared = MT.shared or {}
        local n, now = 0, clockNow()
        for _, id in ipairs(targets) do
            if n < 10 and now - (MT.shared[id] or -100) > 60 then
                MT.shared[id], n = now, n + 1
                send(id, "DID", M.discordId() or "0")
            end
        end
        note(string.format(L("Đang gửi thẻ cho %d người"), n))
    end

    function MT.receive(id, kind, data)
        local m = MT.s
        if kind:sub(1, 2) == "SR" or kind == "HRQ" then MT.srRecv(id, kind, data); return end
        if kind == "DID" or kind == "DIDR" then
            if not sampIsPlayerConnected(id) then return end
            remember(id, data)
            if kind == "DID" and cfg.race_share then
                MT.replied = MT.replied or {}
                if clockNow() - (MT.replied[id] or -100) > 30 then
                    MT.replied[id] = clockNow()
                    send(id, "DIDR", M.discordId() or "0")
                end
            end
            return
        end
        if kind == "SEEK" then
            if not idle() or not sampIsPlayerConnected(id) then return end
            if MT.searching then
                if not MT.skip[id] then
                    if myId() < id then invite(id)               -- chi mot ben moi
                    else
                        -- ID lon hon: goi rieng (PM) de ben kia moi, khong phu thuoc chat cong khai
                        local t = MT.searching.replied
                        if clockNow() - (t[id] or 0) > 10 then t[id] = clockNow(); send(id, "SEEK", "") end
                    end
                end
            else
                MT.offer = { id = id, limit = clockNow() + 15 }
            end
            return
        end
        if kind == "INV" then
            local name, h, role, did = data:match("^([%w_%-]+) (%d+) ([LC]) (%d+)$")
            if not name or not sampIsPlayerConnected(id) then return end
            if m and m.phase == "invited" and id == m.peer then
                if id > myId() then return end       -- loi moi cua ID nho hon duoc uu tien
                MT.s, m = nil, nil
            elseif m and m.phase == "incoming" and id == m.peer then
                MT.s, m = nil, nil                    -- ho thu track khac
            end
            if m or run or MT.sr or M.up.locked() then send(id, "NO", "BUSY"); return end
            local mine = trackHash(name)
            if trackType(name) == "race" then send(id, "NO", "DIFF"); return end
            if mine ~= h then send(id, "NO", mine and "DIFF" or "NOFILE"); return end
            addRecent(id)
            newMatch(id, "incoming", name, false, 28)
            MT.s.hash, MT.s.first, MT.s.discord = h, role == "C", did
            if MT.searching then accept() end
            return
        end
        if not m or id ~= m.peer then return end     -- chi nghe doi thu cua tran
        if kind == "ACC" and m.phase == "invited" then m.discord = data; matched()
        elseif kind == "NO" and m.phase == "invited" then
            if data == "NOFILE" or data == "DIFF" then offerNext(); return end
            MT.cancel(({ NOFILE = L("đối thủ không có file track"), DIFF = L("file track hai bên khác nhau"),
                         BUSY = L("đối thủ đang bận") })[data] or L("đối thủ từ chối"), true)
        elseif kind == "RDY" and tonumber(data:match("^(%d+)")) == m.round then
            m.peerReady = m.round
            m.peerTag, m.peerAt = tonumber(data:match(" (%d+)$")) or 0, clockNow()
            -- ben kia van cho: tin GO bi mat thi gui lai
            if m.inviter and (m.phase == "count" or m.phase == "run") then MT.reply(m.peer, "GO", m.round .. " ", function() return m.goAt end, m.peerTag, m.peerAt) end
        elseif kind == "GO" and m.phase == "prep" and m.ready then
            local round, remain, hold, tag = data:match("^(%d+) (%-?%d+) (%d+) (%d+)$")
            if tonumber(round) == m.round then m.phase, m.goAt = "count", MT.arrive(remain, hold, tag) end
        elseif kind == "RES" then
            local r, v = data:match("^(%d):([%d%.]+)")
            r, v = tonumber(r), tonumber(v)
            if r == m.round then m.peerRes = clamp(v or 0, 0, 10); compare()
            elseif r and r < m.round and m.lastRes and clockNow() - (m.resAt or 0) > 4 then
                m.resAt = clockNow()
                send(m.peer, "RES", m.lastRes)       -- ben kia chua nhan duoc diem cua minh
            end
        elseif kind == "CXL" then MT.cancel(L("đối thủ đã huỷ / phạm luật"), true)
        end
    end

    -- dua xe ve vach: lead o diem 1, chase ngay phia sau
    -- vi tri spawn: diem tu dat; chua dat thi suy ra tu line (nil = chua co)
    local function spawnPos(role)
        local sp = track.type ~= "race" and track.sp or {}
        if sp[role] then return sp[role] end
        local gap = (role == "chase") and math.min(7, cfg.race_width * 0.8) or 0
        if role == "chase" and sp.lead then
            local hr = math.rad(sp.lead.h)
            return { x = sp.lead.x + math.sin(hr) * gap, y = sp.lead.y - math.cos(hr) * gap, z = sp.lead.z, h = sp.lead.h }
        end
        if #track.pts < 2 then return nil end
        local a, b = track.pts[1], curve(2)[2]
        local dx, dy = b.x - a.x, b.y - a.y
        local len = math.max(math.sqrt(dx * dx + dy * dy), 0.01)
        return { x = a.x - dx / len * gap, y = a.y - dy / len * gap, z = a.z, h = math.deg(math.atan2(-dx, dy)) }
    end

    local function place(car, role)
        local q = spawnPos(role)
        if not q then return end
        local x, y, z = q.x, q.y, q.z
        if requestCollision then pcall(requestCollision, x, y) end
        if getGroundZFor3dCoord then     -- tranh dat xe lun duoi mat duong
            local ok, gz = pcall(getGroundZFor3dCoord, x, y, q.z + 3)
            if ok and gz and gz ~= 0 and math.abs(gz - q.z) < 4 then z = gz + 0.3 end
        end
        setCarCoordinates(car, x, y, z)
        setCarHeading(car, q.h)
        setCarForwardSpeed(car, 0.0)
    end

    local function spawnAt(role)
        if run or MT.s or MT.sr then note(L("Đang chạy / đang trong trận")); return end
        if not spawnPos(role) then note(L("Chưa đặt spawn")); return end
        if not myCar() then MT.out[#MT.out + 1] = { CAR_CMD } end
        MT.spawn = { role = role, limit = clockNow() + 20 }
    end
    local function spawnStep()
        local w = MT.spawn
        if not w then return end
        local car = myCar()
        if car and getDriverOfCar(car) == PLAYER_PED then
            MT.spawn = nil
            place(car, w.role)
            note(w.role == "chase" and L("Đã về vị trí CHASE") or L("Đã về vị trí LEAD"))
        elseif clockNow() > w.limit or MT.s then
            MT.spawn = nil
        end
    end

    -- ---------- speed race / time attack (toi da 4 nguoi) ----------
    do
        local function me() if sampOn() then return myId() or 0 end return 0 end
        local function online(id) return sampOn() and sampIsPlayerConnected(id) end
        local function count(r) local n = 0; for _ in pairs(r.members) do n = n + 1 end return n end
        local function addMember(r, id)
            r.members[id] = r.members[id] or { name = id == me() and L("BẠN") or nick(id), nick = sampOn() and nick(id) or nil, next = 2, lap = 1 }
            MT.sentDid = MT.sentDid or {}
            if id ~= me() and online(id) and M.discordId() and not MT.sentDid[id] then
                MT.sentDid[id] = true
                send(id, "DIDR", M.discordId())
            end
        end
        local function toOthers(r, kind, data)
            for id in pairs(r.members) do if id ~= me() and online(id) then send(id, kind, data) end end
        end
        local function ids(r)
            local t = {}
            for id in pairs(r.members) do t[#t + 1] = id end
            table.sort(t)
            return table.concat(t, ",")
        end
        local function stop(why)
            MT.sr = nil
            freeze(false)
            removeCp()
            if why then note(why) end
        end
        local function leave(why)
            local r = MT.sr
            if not r then return end
            if r.phase == "invited" then
                if online(r.hostId) then send(r.hostId, "SRJ", "DENY") end
            elseif r.host then
                toOthers(r, "SRX", "")
                for id in pairs(r.pending or {}) do if online(id) then send(id, "SRX", "") end end
            elseif r.phase ~= "lobby" then toOthers(r, "SRX", "")
            elseif online(r.hostId) then send(r.hostId, "SRX", "") end
            stop(why or L("Đã rời cuộc đua"))
        end
        local function maxn() if MT.sr and MT.sr.hw then return 6 end return math.floor(clamp(cfg.sr_max, 2, 4) + 0.5) end
        local function laps()
            local a, b = track.pts[1], track.pts[#track.pts]
            if a and b and dist(a.x, a.y, b.x, b.y) > 60 then return 1 end   -- khong khep kin = 1 luot
            return math.floor(clamp(cfg.sr_laps, 1, 10) + 0.5)
        end
        local function ready(solo)
            if not idle() then note(L("Đang có trận / đang chạy")); return false end
            if #track.pts < 2 then note(L("Chưa có track. Tạo hoặc nạp track trước")); return false end
            if laps() > 1 and #track.pts < 3 then note(L("Đua nhiều vòng cần ít nhất 3 điểm")); return false end
            if not solo then
                if not MT.hooked then note(L("Thiếu thư viện samp.events, không ghép trận được")); return false end
                if not trackHash(track.name) then note(L("Bạn chưa có file track nào (bấm LƯU TRACK)")); return false end
            end
            return true
        end

        -- ky luc
        local function bestKey() return track.name .. ":" .. laps() .. ":" .. (trackHash(track.name) or "0") end
        local function readBest()
            local t = {}
            local f = io.open(mdir() .. "best.txt", "r")
            if f then
                for line in f:lines() do
                    local k, v = line:match("^(%S+) ([%d%.]+)")
                    if k then t[k] = tonumber(v) end
                end
                f:close()
            end
            return t
        end
        local function saveBest(key, time)
            local t = readBest()
            if t[key] and t[key] <= time then return false, t[key] end
            t[key] = time
            makeDir()
            local f = io.open(mdir() .. "best.txt", "w")
            if f then
                for k, v in pairs(t) do f:write(string.format("%s %.3f\n", k, v)) end
                f:close()
            end
            return true, time
        end

        local function prep(r, slot)
            r.phase, r.slot, r.limit = "prep", slot, clockNow() + 45
            r.showUntil = not r.solo and clockNow() + 4 or nil
            if r.solo then r.rec, r.ghost, r.gi = {}, MT.ghostLoad(r.key), 1 end
            r.placed, r.froze, r.asked, r.sentAt, r.again, r.t, r.t0 = nil, nil, nil, nil, nil, nil, nil
            r.splits = nil                                -- cuoc moi thi ghi moc thoi gian lai
            r.hwAt, r.carHp, r.gap = nil, nil, nil
            for _, m in pairs(r.members) do m.hp, m.lostAt, m.lost = 100, nil, nil end
            for _, m in pairs(r.members) do m.next, m.lap, m.time, m.dnf, m.ready = 2, 1, nil, nil, nil end
        end
        local function sendGo(r, id)
            local m = r.members[id]
            if m and m.tag then MT.reply(id, "SRG", "", function() return r.goAt end, m.tag, m.tagAt) end
        end
        local function result(r, id, time)
            local m = r.members[id]
            if not m or m.time or m.dnf then return end
            if time and time > 0 then m.time = time else m.dnf = true end
            r.endAt = r.endAt or (time and time > 0 and clockNow() + 120) or nil
        end
        local function myResult(r, time)
            result(r, me(), time)
            removeCp()
            freeze(false)
            if r.solo then
                if time then
                    local new, best = saveBest(r.key, time)
                    r.best, r.newBest = best, new
                    if new or not r.ghost then MT.ghostSave(r.key, r.rec) end
                end
                return
            end
            r.mine = string.format("%.3f", time or 0)
            r.again = clockNow() + 8
            toOthers(r, "SRF", r.mine)
        end

        -- chi lay track loai "dua": track dang mo, neu khong phai thi chon ngau nhien
        local function raceTrack(hw)
            local function ok(n) return trackType(n) == "race" and trackHash(n) end
            local function pick(match)
                if ok(track.name) and match(track.name) then return track.name end
                local list = {}
                for _, n in ipairs(listTracks()) do if ok(n) and match(n) then list[#list + 1] = n end end
                if #list > 0 then return list[math.random(#list)] end
            end
            if hw then return pick(isHwTrack) or pick(function() return true end) end     -- chua co track highway thi muon track dua
            return pick(function(n) return not isHwTrack(n) end)
        end
        local function openRoom(auto, hw)
            local name = raceTrack(hw)
            if not name then note(L("Chưa có track đua. Trong TẠO TRACK chọn LOẠI: ĐUA rồi LƯU")); return false end
            load(name)
            if not ready(false) then return false end
            MT.sr = { phase = "lobby", host = true, hostId = me(), track = name, laps = laps(), members = {}, pending = {}, skip = {}, auto = auto, hw = hw or nil }
            addMember(MT.sr, me())
            MT.searching, MT.offer, MT.rq = nil, nil, nil
            return true
        end

        function MT.srRecv(id, kind, data)
            local r = MT.sr
            if kind == "SRQ" or kind == "HRQ" then            -- co nguoi dang tim phong
                local hw = kind == "HRQ"
                if not online(id) then return end
                if r then
                    if r.host and not r.solo and (r.hw or false) == hw and r.phase == "lobby" and not r.skip[id] and (r.auto or cfg.sr_public)
                        and count(r) < maxn() then MT.srCmd("srinv", id) end
                elseif MT.rq and (MT.rq.hw or false) == hw then
                    if me() < id then
                        if openRoom(true, hw) then MT.srCmd("srinv", id) end
                    elseif clockNow() - (MT.rq.replied[id] or -100) > 10 then
                        MT.rq.replied[id] = clockNow()
                        send(id, kind, "")
                    end
                end
                return
            end
            if kind == "SRI" then
                local name, h, n = data:match("^([%w_%-]+) (%d+) (%d+)$")
                if not name or not online(id) then return end
                if not idle() or M.up.locked() then
                    if not (r and r.hostId == id) then send(id, "SRJ", "BUSY") end
                    return
                end
                if trackHash(name) ~= h then send(id, "SRJ", "NOFILE"); note(L("file track hai bên khác nhau")); return end
                MT.sr = { phase = "invited", hostId = id, track = name, hash = h, laps = tonumber(n) % 100, hw = tonumber(n) > 100 or nil, members = {}, limit = clockNow() + 30 }
                MT.searching, MT.offer = nil, nil
                if MT.rq then MT.rq = nil; MT.srCmd("sraccept") end     -- dang tim phong thi tu vao
                return
            end
            if kind == "SRJ" and data == "1" and not (r and r.host and r.pending and r.pending[id]) then
                if online(id) then send(id, "SRX", "") end       -- phong khong con
                return
            end
            if not r or r.solo then return end
            if kind == "SRJ" and r.host and r.pending[id] then
                r.pending[id] = nil
                if data == "1" and r.phase == "lobby" and count(r) < maxn() then
                    addMember(r, id)
                    toOthers(r, "SRL", ids(r))
                else
                    note(nick(id) .. ": " .. ((data == "NOFILE" and L("file track hai bên khác nhau"))
                        or (data == "BUSY" and L("đối thủ đang bận")) or L("đối thủ từ chối")))
                    if data == "1" then send(id, "SRX", "") else r.skip[id] = true end
                end
            elseif kind == "SRL" and id == r.hostId and r.phase == "lobby" then
                r.members = {}
                for n in data:gmatch("%d+") do addMember(r, tonumber(n)) end
            elseif kind == "SRS" and id == r.hostId and r.phase ~= "invited" then
                local slot, list = data:match("^(%d) ([%d,]+)$")
                if not slot then return end
                r.members = {}
                for n in list:gmatch("%d+") do addMember(r, tonumber(n)) end
                r.endAt, r.mine = nil, nil
                load(r.track)
                prep(r, tonumber(slot))
            elseif kind == "SRR" and r.host and r.members[id] then
                r.members[id].ready = true
                r.members[id].tag, r.members[id].tagAt = tonumber(data) or 0, clockNow()
                if r.phase == "count" or r.phase == "run" then sendGo(r, id) end
            elseif kind == "SRG" and id == r.hostId and r.phase == "prep" then
                local remain, hold, tag = data:match("^(%-?%d+) (%d+) (%d+)$")
                if remain then r.phase, r.goAt = "count", MT.arrive(remain, hold, tag) end
            elseif kind == "SRF" and r.members[id] then result(r, id, tonumber(data))
            elseif kind == "SRX" then
                if id == r.hostId and r.phase ~= "run" and r.phase ~= "count" then stop(L("Chủ phòng đã huỷ cuộc đua"))
                elseif r.members[id] then
                    if r.phase == "run" or r.phase == "count" then result(r, id, nil)
                    else r.members[id] = nil; if r.host then toOthers(r, "SRL", ids(r)) end end
                end
            end
        end

        function MT.srCmd(a, v)
            local r = MT.sr
            if a == "srsolo" then
                if not idle() or not M.ensureTrack("race") or not ready(true) then return end
                if not myCar() then note(L("Bạn phải ngồi trong xe")); return end
                MT.sr = { solo = true, host = true, hostId = me(), members = {}, laps = laps(), key = bestKey() }
                MT.sr.best = readBest()[MT.sr.key]
                addMember(MT.sr, me())
                prep(MT.sr, 1)
            elseif a == "srroom" then
                if openRoom(false) then note(L("Đã tạo phòng đua. Mở menu để mời người chơi")) end
            elseif a == "srhw" then
                if openRoom(false, true) then note(L("Đã tạo phòng Highway. Mở menu để mời người chơi")) end
            elseif a == "srfind" then
                if not idle() then note(L("Đang có trận / đang chạy")); return end
                if not MT.hooked then note(L("Thiếu thư viện samp.events, không ghép trận được")); return end
                if not raceTrack(v == "hw") then note(L("Chưa có track đua. Trong TẠO TRACK chọn LOẠI: ĐUA rồi LƯU")); return end
                MT.searching, MT.offer = nil, nil
                MT.rq = { since = clockNow(), shout = 0, limit = clockNow() + 180, replied = {}, hw = v == "hw" or nil }
            elseif a == "srfindstop" then MT.rq = nil
            elseif not r then return
            elseif a == "srinv" then
                local id = tonumber(v)
                if not r.host or r.solo or r.phase ~= "lobby" or not id or id == me() or not online(id) or r.members[id] or (r.pending[id] or 0) > clockNow() then return end
                local n = count(r)
                for _, t in pairs(r.pending) do if t > clockNow() then n = n + 1 end end
                if n >= maxn() then note(L("Phòng đã đủ người")); return end
                r.pending[id] = clockNow() + 35
                send(id, "SRI", string.format("%s %s %d", r.track, trackHash(r.track) or "0", r.laps + (r.hw and 100 or 0)))
                note(L("Đã gửi lời mời tới ") .. nick(id))
            elseif a == "sraccept" and r.phase == "invited" then
                if trackHash(r.track) ~= r.hash then leave(L("file track đã thay đổi")); return end
                r.phase = "lobby"
                load(r.track)
                addMember(r, r.hostId); addMember(r, me())
                send(r.hostId, "SRJ", "1")
            elseif a == "srstart" and r.host and not r.solo and r.phase == "lobby" then
                if count(r) < 2 then note(L("Chưa có ai trong phòng")); return end
                if #MT.out > 0 then return end
                local list, slot = ids(r), 1
                r.endAt, r.mine = nil, nil
                for id in pairs(r.members) do
                    if id ~= me() then slot = slot + 1; send(id, "SRS", slot .. " " .. list) end
                end
                prep(r, 1)
            elseif a == "srleave" then leave() end
        end

        -- o xuat phat: 2 cot x 2 hang
        local function gridPos(slot)
            local p = track.sp and track.sp.start
            local dx, dy
            if p then
                local hr = math.rad(p.h)
                dx, dy = -math.sin(hr), math.cos(hr)
            else
                if #track.pts < 2 then return nil end
                local q = curve(2)[2]
                p = track.pts[1]
                dx, dy = q.x - p.x, q.y - p.y
            end
            local len = math.max(math.sqrt(dx * dx + dy * dy), 0.01)
            local ux, uy = dx / len, dy / len
            local side = (slot % 2 == 1) and -2.2 or 2.2
            local back = math.floor((slot - 1) / 2) * 7
            return { x = p.x - ux * back + uy * side, y = p.y - uy * back - ux * side, z = p.z,
                     h = math.deg(math.atan2(-dx, dy)) }
        end
        MT.gridPos = gridPos
        local function grid(car, slot)
            local p = gridPos(slot)
            if not p then return end
            local x, y, z = p.x, p.y, p.z
            if requestCollision then pcall(requestCollision, x, y) end
            if getGroundZFor3dCoord then
                local ok, gz = pcall(getGroundZFor3dCoord, x, y, p.z + 3)
                if ok and gz and gz ~= 0 and math.abs(gz - p.z) < 4 then z = gz + 0.3 end
            end
            setCarCoordinates(car, x, y, z)
            setCarHeading(car, p.h)
            setCarForwardSpeed(car, 0.0)
        end

        -- tien do cua 1 nguoi theo vi tri (tinh tren may minh, khong ton tin nhan)
        local function advance(r, m, x, y)
            m.x, m.y = x, y
            local g = track.pts[m.next]
            if not g or not MT.passed(m.next, x, y, math.max(cfg.race_width, 6), r.laps > 1) then return false end
            local n = #track.pts
            if r.laps > 1 then
                if m.next == 1 then
                    if m.lap >= r.laps then return true end
                    m.lap, m.next = m.lap + 1, 2
                else m.next = m.next % n + 1 end
            else
                if m.next >= n then return true end
                m.next = m.next + 1
            end
            return false
        end

        -- ---------- canh bao nguoi bam duoi ----------
        local function fxStep()
            local r, behind = MT.sr, {}
            if r and not r.solo and r.phase == "run" and type(sampGetCharHandleBySampPlayerId) == "function" then
                local mx, my = getCharCoordinates(PLAYER_PED)
                local mycar = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED) or nil
                local hr = math.rad(mycar and getCarHeading(mycar) or getCharHeading(PLAYER_PED))
                for id, m in pairs(r.members) do
                    local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, id)
                    if id ~= me() and ok and found and doesCharExist(ped) then
                        local x, y = getCharCoordinates(ped)
                        local d = dist(mx, my, x, y)
                        local dx, dy = x - mx, y - my
                        local fwd = -math.sin(hr) * dx + math.cos(hr) * dy
                        local right = math.cos(hr) * dx + math.sin(hr) * dy
                        if fwd < -4 and d < 150 and not m.time and not m.dnf then
                            behind[#behind + 1] = { d = d, side = clamp(math.atan2(right, -fwd) / (math.pi / 2), -1, 1),
                                                    id = id, nick = m.nick, name = m.nick or m.name }
                        end
                    end
                end
            end
            table.sort(behind, function(a, b) return a.d > b.d end)      -- nguoi gan nhat ve sau cung (de len tren)
            MT.behind = behind
        end

        -- ---------- khong va cham voi xe doi thu khi dang dau / dua ----------
        local ghosted = {}                                   -- xe doi thu dang bi tat va cham
        local function noCollideStep()
            if not setCarCollision or type(sampGetCharHandleBySampPlayerId) ~= "function" then return end
            local ids, m, r = {}, MT.s, MT.sr
            if m and not m.practice and (m.phase == "prep" or m.phase == "count" or m.phase == "run" or m.phase == "wait") then
                ids[m.peer] = true
            end
            if r and not r.solo and (r.phase == "prep" or r.phase == "count" or r.phase == "run") then
                for id in pairs(r.members) do ids[id] = true end
            end
            local mycar = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED) or nil
            local now = {}
            for id in pairs(ids) do
                local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, id)
                if id ~= me() and ok and found and doesCharExist(ped) and isCharInAnyCar(ped) then
                    local car = storeCarCharIsInNoSave(ped)
                    if car ~= mycar then
                        pcall(setCarCollision, car, false)
                        now[car] = true
                    end
                end
            end
            for car in pairs(ghosted) do                     -- het tran thi bat lai
                if not now[car] and doesVehicleExist(car) then pcall(setCarCollision, car, true) end
            end
            ghosted = now
        end

        -- ---------- gioi han toc do khi dua ----------
        local SPEED_CAP = 180          -- km/h, doi so nay neu muon (ca phong nen giong nhau)
        local function capStep()
            local r = MT.sr
            if not r or r.hw or r.phase ~= "run" or gamePaused() or not isCharInAnyCar(PLAYER_PED) then return end
            local mine = r.members[me()]
            if not mine or mine.time or mine.dnf then return end
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            if isCarInAirProper and isCarInAirProper(car) then return end
            local c = carState(car)
            -- dang truot ngang thi khong ghim, tranh lam giat xe
            if c.kmh > SPEED_CAP and math.abs(c.slip) < 10 then setCarForwardSpeed(car, SPEED_CAP / 3.6) end
        end

        function MT.srStep()
            capStep()
            noCollideStep()
            fxStep()
            local r = MT.sr
            local now = clockNow()
            local q = MT.rq
            if q and sampOn() then
                if now > q.limit then MT.rq = nil; note(L("Không tìm thấy đối thủ, thử lại sau"))
                elseif not idle() then MT.rq = nil
                elseif now >= q.shout then
                    q.shout = now + 12
                    MT.seq = (MT.seq or os.time() % 1000) + 1
                    MT.out[#MT.out + 1] = { string.format("#GF1 %d %s# %d", me(), q.hw and "HRQ" or "SRQ", MT.seq) }
                end
            end
            if not r then return end
            if sampOn() and not r.solo then          -- tai anh dai dien cua nguoi trong phong
                for id, mb in pairs(r.members) do
                    local did = id ~= me() and knownList()[mb.nick or ""]
                    if did then profile(did) end
                end
                if r.hostId and r.phase == "invited" and online(r.hostId) then
                    local did = knownList()[nick(r.hostId)]
                    if did then profile(did) end
                end
            end
            -- phong ghep tu dong: du 4 nguoi, hoac 30 giay sau khi co 2 nguoi thi xuat phat
            if r.auto and r.phase == "lobby" then
                if count(r) < 2 then r.startAt = nil
                else
                    r.startAt = r.startAt or now + 30
                    if count(r) >= maxn() or now >= r.startAt then
                        MT.srCmd("srstart")
                        if r.phase ~= "lobby" then r.auto = false end
                    end
                end
            end
            if not r.solo then
                if not r.host and not online(r.hostId) and (r.phase == "lobby" or r.phase == "invited" or r.phase == "prep") then
                    stop(L("đối thủ đã thoát")); return
                end
                for id in pairs(r.members) do
                    if id ~= me() and not online(id) then
                        if r.phase == "lobby" or r.phase == "prep" then r.members[id] = nil else result(r, id, nil) end
                    end
                end
            end
            if r.phase == "invited" then
                if now > r.limit then leave(L("quá thời gian chờ")) end
            elseif r.phase == "prep" then
                if now > r.limit then leave(L("quá thời gian chờ")); return end
                local car = myCar()
                if not car or getDriverOfCar(car) ~= PLAYER_PED then
                    if not r.asked then
                        r.asked = true
                        MT.out[#MT.out + 1] = { CAR_CMD }
                        note(L("Ngồi vào ghế lái để được đưa về vạch xuất phát"))
                    end
                    return
                end
                if not r.placed then freeze(false); grid(car, r.slot); r.placed = now; return end
                if now - r.placed < 0.8 then return end
                if not r.froze then r.froze = true; freeze(true) end
                if r.solo then r.phase, r.goAt = "count", now + 3
                elseif not r.host then
                    if not r.sentAt or now - r.sentAt > 4 then r.sentAt = now; MT.ask(r.hostId, "SRR", "") end
                else
                    r.members[me()].ready = true
                    local all = true
                    for _, m in pairs(r.members) do all = all and m.ready end
                    if not all and now > r.limit - 20 then       -- ai chua san sang sau 25 giay thi bo
                        for id, m in pairs(r.members) do
                            if not m.ready then send(id, "SRX", ""); r.members[id] = nil end
                        end
                        all = true
                    end
                    if all then
                        if count(r) < 2 then leave(L("không xuất phát")); return end
                        r.phase, r.goAt = "count", now + MT.LEAD + 1.3 * (count(r) - 1) + 1.3 * #MT.out
                        for id in pairs(r.members) do if id ~= me() then sendGo(r, id) end end
                    end
                end
            elseif r.phase == "count" then
                local car = myCar()
                if not car then leave(L("bạn đã rời xe")); return end
                if now >= r.goAt then
                    freeze(false)
                    setCarForwardSpeed(car, 0.1)
                    r.phase, r.t0 = "run", r.goAt
                end
            elseif r.phase == "run" then
                r.t = now - r.t0
                local mine = r.members[me()]
                if not mine.time and not mine.dnf then
                    local car = myCar()
                    if not car then
                        note(L("bạn đã rời xe")); myResult(r, nil)
                    else
                        showCp(mine.next)
                        local x, y = getCarCoordinates(car)
                        if r.solo then
                            local last = r.rec[#r.rec]
                            if not last or r.t - last.c >= 0.05 then r.rec[#r.rec + 1] = MT.sample(car, r.t) end
                        end
                        if advance(r, mine, x, y) then myResult(r, r.t) end
                    end
                end
                if not r.solo and type(sampGetCharHandleBySampPlayerId) == "function" then
                    for id, m in pairs(r.members) do
                        if id ~= me() and not m.time and not m.dnf then
                            local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, id)
                            if ok and found and doesCharExist(ped) then
                                local x, y = getCharCoordinates(ped)
                                advance(r, m, x, y)
                            end
                        end
                    end
                end
                if r.hw then MT.hwStep(r, me(), myResult) end
                if r.again and now > r.again then r.again = nil; toOthers(r, "SRF", r.mine) end
                local all = true
                for _, m in pairs(r.members) do all = all and (m.time or m.dnf) end
                if (all and not r.again) or (r.endAt and now > r.endAt) or r.t > 900 then
                    r.phase, r.doneUntil = "done", now + 15
                    MT.raceResult(r, me())
                    removeCp()
                    if r.solo then MT.sr = nil end   -- ket qua da nam trong MT.rs: tra menu ngay
                end
            elseif r.phase == "done" and now > r.doneUntil then
                if r.solo then MT.sr = nil
                else                                   -- giu phong de dua tiep
                    r.phase = "lobby"
                    for _, m in pairs(r.members) do m.time, m.dnf, m.next, m.lap = nil, nil, 2, 1 end
                end
            end
        end

        local function clock(t) return string.format("%d:%06.3f", math.floor(t / 60), t % 60) end
        function MT.raceResult(r, myself)
            local mine = r.members[myself]
            local rs = { sub = "G-FORCE GRAND PRIX  -  " .. r.track, at = clockNow(), race = true,
                         title = mine.time and "HOÀN THÀNH" or "CHƯA VỀ ĐÍCH", tone = mine.time and "win" or "lose" }
            if r.solo then
                rs.big, rs.unit = mine.time and clock(mine.time) or "--:--", "THỜI GIAN"
                rs.stats = { { "KỶ LỤC", r.best and clock(r.best) or "-" } }
                if r.newBest then rs.title, rs.tone = "KỶ LỤC MỚI!", "win" end
            else
                rs.rows = {}
                for i, e in ipairs(M.srRanking()) do
                    rs.rows[i] = { name = e.m.name, did = MT.didOf(e.id, e.m.nick), me = e.id == myself,
                                   value = e.m.time and clock(e.m.time) or (r.hw and "KO") or "DNF" }
                    if e.id == myself and mine.time then
                        rs.title, rs.tone = i == 1 and "CHIẾN THẮNG" or "HOÀN THÀNH", i == 1 and "win" or "draw"
                    end
                    if r.hw and e.id == myself and not mine.time then rs.title, rs.tone = "THẤT BẠI", "lose" end
                end
            end
            if not r.solo then M.lbReport(r.hw and "highway" or "race", rs.tone) end
            MT.rs = rs
            if M.onResult then M.onResult(rs) end
        end

        -- bang xep hang
        local function progress(m)
            local n = #track.pts
            local passed = (m.lap - 1) * n + (m.next == 1 and n or m.next - 1)
            local g = track.pts[m.next]
            local d = (g and m.x) and dist(m.x, m.y, g.x, g.y) or 9999
            return passed * 100000 - d
        end
        function M.srRanking()
            local r, list = MT.sr, {}
            if not r then return list end
            for id, m in pairs(r.members) do list[#list + 1] = { id = id, m = m } end
            table.sort(list, function(a, b)
                local x, y = a.m, b.m
                if x.time or y.time then return (x.time or math.huge) < (y.time or math.huge) end
                if (x.dnf or false) ~= (y.dnf or false) then return not x.dnf end
                local px, py = progress(x), progress(y)
                if px ~= py then return px > py end
                return a.id < b.id
            end)
            return list
        end
        -- ---------- highway battle: thanh mau ----------
        -- moi may tu quyet mau cua MINH (het mau moi gui SRF 0); mau doi thu chi la uoc tinh de hien thi
        function MT.hwStep(r, myself, finishMe)
            local mine = r.members[myself]
            local now = clockNow()
            local dt = clamp(now - (r.hwAt or now), 0, 0.5)
            r.hwAt = now
            if not mine or mine.time or mine.dnf then return end
            local alive, won = 0, false
            for id, m in pairs(r.members) do
                if id ~= myself then
                    if m.time then won = true elseif not m.dnf then alive = alive + 1 end
                end
            end
            if won then finishMe(r, nil); return end
            if alive == 0 then finishMe(r, r.t); return end

            -- xe cua ai dang stream (nhin thay duoc)
            for id, m in pairs(r.members) do
                m.seen = id == myself
                if id ~= myself and type(sampGetCharHandleBySampPlayerId) == "function" then
                    local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, id)
                    m.seen = ok and found and doesCharExist(ped) or false
                end
            end
            local lead
            for _, m in pairs(r.members) do
                if not m.dnf and (not lead or progress(m) > progress(lead)) then lead = m end
            end
            if not lead then return end
            -- mat dau qua 3 giay moi tinh (xe co the chi chop tat do stream / lag)
            for _, m in pairs(r.members) do
                if m.seen then m.lostAt = nil else m.lostAt = m.lostAt or now end
                m.lost = m.lostAt ~= nil and now - m.lostAt > 3
            end
            local function measured(m) return lead.seen and m.seen and lead.x and m.x end
            local function gapOf(m)
                if m == lead then return 0 end
                if measured(m) then return dist(m.x, m.y, lead.x, lead.y) end
                if lead.lost or m.lost then return 150 end   -- mat dau lau: coi nhu bi bo xa
                return 0
            end
            local function rate(gap) return clamp((gap - 10) / 140, 0, 1) * 5 end   -- toi da 5 mau / giay
            r.gap = gapOf(mine)
            local car = myCar()
            local hp = car and getCarHealth and getCarHealth(car)
            if hp then
                if r.carHp and hp < r.carHp then mine.hp = mine.hp - (r.carHp - hp) * 0.1 end   -- va cham
                r.carHp = hp
            end
            if r.t > 5 then                                  -- 5 giay dau chua tru
                for id, m in pairs(r.members) do
                    if not m.dnf and not m.time then
                        if id == myself then
                            m.hp = m.hp - rate(gapOf(m)) * dt
                        elseif m == lead or measured(m) then
                            -- mau doi thu chi uoc tinh khi THAY ro ca 2 xe, khong doan mo
                            m.hp = math.max(m.hp - rate(gapOf(m)) * dt, 1)
                        end
                    end
                end
            end
            if mine.hp <= 0 then
                mine.hp = 0
                note(L("Hết máu! Bạn đã thua"))
                finishMe(r, nil)
            end
        end
        function M.srState() return MT.sr end
        function M.srSearch() return MT.rq end
        function M.srRunning() local r = MT.sr; return r ~= nil and (r.phase == "prep" or r.phase == "count" or r.phase == "run") end
    end

    -- ---------- xe ghost: mau xe dang lai, chi co tren may ban, khong va cham ----------
    do
        local function path(key) return mdir() .. "ghost_" .. key:gsub("[^%w_%-]", "_") .. ".txt" end
        function MT.ghostLoad(key)
            local t = {}
            local f = io.open(path(key), "r")
            if not f then return nil end
            for line in f:lines() do
                local v = {}
                for n in line:gmatch("%S+") do v[#v + 1] = tonumber(n) end
                if #v >= 5 then
                    t[#t + 1] = { c = v[1], x = v[2], y = v[3], z = v[4], h = v[5],
                                  st = (#v == 10 and v[10]) or (#v == 6 and v[6]) or nil,   -- goc lai (file cu khong co)
                                  q = #v >= 9 and { v[6], v[7], v[8], v[9] } or nil }
                end
            end
            f:close()
            return #t > 1 and t or nil
        end
        function MT.ghostSave(key, rec)
            if not rec or #rec < 2 then return end
            makeDir()
            local f = io.open(path(key), "w")
            if not f then return end
            for _, p in ipairs(rec) do
                f:write(string.format("%.3f %.3f %.3f %.3f %.2f", p.c, p.x, p.y, p.z, p.h))
                if p.q then f:write(string.format(" %.5f %.5f %.5f %.5f", p.q[1], p.q[2], p.q[3], p.q[4])) end
                if p.st then f:write(string.format(" %.4f", p.st)) end
                f:write("\n")
            end
            f:close()
        end

        -- ---------- banh xe ghost: lan banh + re banh ----------
        -- xe ghost bi dong bang roi dich chuyen nen game khong tu quay banh: tu ghi vao bo nho xe
        local ffiOk, ffi = pcall(require, "ffi")
        local samOk, sam = pcall(require, "SAMemory")
        if samOk then samOk = pcall(sam.require, "CVehicle") end
        local rot = { radius = 0.35, sign = 1 }              -- rot.off: vi tri m_wheelRotation[4]
        if samOk and pcall(sam.require, "CAutomobile") then
            for _, name in ipairs({ "fWheelRotation", "m_fWheelRotation", "fWheelsRotation" }) do
                local ok, off = pcall(ffi.offsetof, "CAutomobile", name)
                if ok and off then rot.off, rot.known = off, true; break end
            end
        end
        local steer = { msg = "chua tim thay" }
        function MT.wheelInfo()
            return string.format("SAMemory %s, banh %s, lai %s", samOk and "OK" or "KHONG CO", rot.off and string.format("0x%X", rot.off) or "chua tim thay",
                steer.msg or "?")
        end
        local function carPtr(car)
            if not ffiOk or not getCarPointer or not doesVehicleExist(car) then return nil end
            if isThisModelACar and not isThisModelACar(getCarModel(car)) then return nil end   -- bo qua xe may, thuyen...
            local p = getCarPointer(car)
            if not p or p == 0 then return nil end
            return ffi.cast("uintptr_t", p)
        end
        -- ---------- goc lai: lay offset tu SAMemory, khong co thi tu do tren xe dang lai ----------
        if samOk then
            for _, name in ipairs({ "fSteerAngle", "m_fSteerAngle", "fSteeringAngle" }) do
                local ok, off = pcall(ffi.offsetof, "CVehicle", name)
                if ok and off then steer.off = off; steer.msg = string.format("0x%X", off); break end
            end
        end
        local function getSteer(car)
            local p = steer.off and carPtr(car)
            if not p then return nil end
            local v = ffi.cast("float*", p + steer.off)[0]
            if v == v and math.abs(v) < 1.5 then return v end
        end
        -- re trai/phai vai lan (khong drift) trong luc ghi: o nho nao di theo tay lai thi la goc lai
        local function steerScan(car)
            if steer.off then return end
            local p = carPtr(car)
            if not p then return end
            local now, h = clockNow(), getCarHeading(car)
            local dt = now - (steer.at or 0)
            local dh = steer.h and math.rad(normAngle(h - steer.h)) or 0
            steer.at, steer.h = now, h
            if dt <= 0 or dt > 0.1 then return end
            local vx, vy = getCarSpeedVector(car)
            local r = math.rad(h)
            local speed, fwd = getCarSpeed(car), -vx * math.sin(r) + vy * math.cos(r)
            if speed < 4 or fwd < speed * 0.99 then return end   -- chi lay mau khi xe bam duong
            local yaw = dh / dt
            local turning, straight = math.abs(yaw) > 0.25, math.abs(yaw) < 0.02
            if not turning and not straight then return end
            if steer.car ~= car then steer.car, steer.c = car, {} end
            local f = ffi.cast("float*", p)
            for i = 0x380 / 4, 0x700 / 4 do
                local c = steer.c[i] or { l = 0, r = 0, bad = 0 }
                steer.c[i] = c
                local v = f[i]
                if not (v == v and math.abs(v) <= 1.0) then c.bad = c.bad + 100
                elseif turning then
                    if math.abs(v) > 0.03 and (v > 0) == (yaw > 0) then
                        if yaw > 0 then c.l = c.l + 1 else c.r = c.r + 1 end
                    else c.bad = c.bad + 1 end
                elseif math.abs(v) > 0.08 then c.bad = c.bad + 1 end
            end
            local best, score
            for i, c in pairs(steer.c) do
                if c.l >= 15 and c.r >= 15 and c.bad < (c.l + c.r) * 0.2 then
                    local q = c.l + c.r - c.bad * 3
                    if not score or q > score then best, score = i, q end
                end
            end
            if best then
                steer.off, steer.c = best * 4, nil
                steer.msg = string.format("0x%X (tu do)", steer.off)
                print("[G-FORCE] steer offset " .. steer.msg)
            end
        end
        -- ---------- khoi lop: hai banh sau khi xe truot ngang ----------
        local SMOKE_FX = "smoke30lit"       -- doi ten hieu ung o day neu khoi qua to / khong hien
        local smoke = {}
        local function smokeOff(car)
            local s = smoke[car]
            if not s then return end
            for _, fx in ipairs(s.fx) do pcall(killFxSystem, fx) end
            smoke[car] = nil
        end
        function MT.smokeSweep()
            local now = clockNow()
            for car, s in pairs(smoke) do
                if not doesVehicleExist(car) or now > s.stop then smokeOff(car) end
            end
        end
        local function smokeOn(car)
            local s = smoke[car]
            if not s then
                if not createFxSystemOnCar or not playFxSystem then return end
                s = { fx = {} }
                for _, x in ipairs({ -0.8, 0.8 }) do
                    local ok, fx = pcall(createFxSystemOnCar, SMOKE_FX, car, x, -1.4, -0.45, 1)
                    if ok and fx then pcall(playFxSystem, fx); s.fx[#s.fx + 1] = fx end
                end
                smoke[car] = s
            end
            s.stop = clockNow() + 0.25
        end
        -- tu do vi tri goc quay banh tren xe DANG LAI: 4 so float lien tiep cung tang deu theo toc do
        local saved = {}
        local function offsets()
            local path_ = mdir() .. "wheeloff.txt"
            if not saved.loaded then
                saved.loaded = true
                local f = io.open(path_, "r")
                if f then
                    local so, ro, sg, ra = (f:read("*l") or ""):match("^(%d+) (%d+) (%-?%d+) ([%d%.]+)")
                    f:close()
                    if so then
                        if not steer.off and tonumber(so) > 0 then steer.off = tonumber(so); steer.msg = string.format("0x%X (da luu)", steer.off) end
                        if not rot.off and tonumber(ro) > 0 then rot.off, rot.sign, rot.radius = tonumber(ro), tonumber(sg), tonumber(ra) end
                    end
                    saved.key = (steer.off or 0) .. ":" .. (rot.off or 0)
                end
            end
            local key = (steer.off or 0) .. ":" .. (rot.off or 0)
            if key ~= "0:0" and key ~= saved.key then
                saved.key = key
                makeDir()
                local f = io.open(path_, "w")
                if f then f:write(string.format("%d %d %d %.4f\n", steer.off or 0, rot.off or 0, rot.sign, rot.radius)); f:close() end
            end
        end
        function MT.wheelScan(car)
            offsets()
            steerScan(car)
            if rot.off and not rot.known then return end
            local p = carPtr(car)
            if not p then return end
            if rot.off then                          -- offset da biet: chi can xem chieu quay khi xe dang tien
                local vx, vy = getCarSpeedVector(car)
                local h = math.rad(getCarHeading(car))
                if -vx * math.sin(h) + vy * math.cos(h) > 4 then
                    local v = ffi.cast("float*", p + rot.off)[0]
                    local d = rot.was and v - rot.was
                    if d and math.abs(d) > 0.005 and math.abs(d) < 30 then rot.sign, rot.known = d > 0 and 1 or -1, false end
                    rot.was = v
                else rot.was = nil end
                return
            end
            local now = clockNow()
            local dt = now - (rot.at or 0)
            rot.at = now
            local speed = getCarSpeed(car)
            local vx, vy = getCarSpeedVector(car)
            local h = math.rad(getCarHeading(car))
            local fwd = -vx * math.sin(h) + vy * math.cos(h)
            if speed < 4 or fwd < speed * 0.95 or dt <= 0 or dt > 0.1 then rot.prev = nil; return end
            if not rot.last then
                local ok, size = pcall(ffi.sizeof, "CAutomobile")
                rot.last = math.floor(((ok and size) or 0xA00) / 4) - 1
            end
            local f = ffi.cast("float*", p)
            local first = 0x500 / 4
            local cur = {}
            for i = first, rot.last do cur[i] = f[i] end
            local prev = rot.prev
            rot.prev = cur
            if not prev or rot.car ~= car then rot.car, rot.hits, rot.sum = car, {}, {}; return end
            for i = first, rot.last - 3 do
                local lo, hi, total, sign = math.huge, 0, 0, nil
                for k = i, i + 3 do
                    local d = cur[k] - prev[k]
                    local a = math.abs(d)
                    if not (a > 0.005 and a < 30) or (sign and (d > 0) ~= sign) then lo = nil; break end
                    sign = d > 0
                    if a < lo then lo = a end
                    if a > hi then hi = a end
                    total = total + a
                end
                local radius = lo and speed * dt / (total / 4)
                if lo and hi < lo * 1.6 and radius > 0.1 and radius < 1.5 then
                    rot.hits[i] = (rot.hits[i] or 0) + 1
                    rot.sum[i] = (rot.sum[i] or 0) + radius
                    if rot.hits[i] >= 30 then
                        rot.off, rot.sign = i * 4, sign and 1 or -1
                        rot.radius = rot.sum[i] / rot.hits[i]
                        rot.prev, rot.hits, rot.sum = nil, nil, nil
                        print(string.format("[G-FORCE] wheel offset 0x%X, radius %.2f", rot.off, rot.radius))
                        return
                    end
                else rot.hits[i], rot.sum[i] = nil, nil end
            end
        end
        local anims = {}
        local function animate(car, p)
            local ptr = carPtr(car)
            if not ptr then return end
            local now = clockNow()
            local anim = anims[car] or { angle = 0, steer = 0 }
            anims[car] = anim
            local last = anim.last
            local dt = last and now - last.at or 0
            local angle = p.st
            local moved = 0                                  -- am = lui
            if last then
                local h = math.rad(p.h)
                moved = -(p.x - last.x) * math.sin(h) + (p.y - last.y) * math.cos(h)
                if math.abs(moved) >= 20 then moved = 0 end
            end
            if p.dist then anim.angle = p.dist / rot.radius * rot.sign
            else anim.angle = anim.angle + moved / rot.radius * rot.sign end
            if not angle and last and dt > 0 and math.abs(moved) > 0.005 then   -- khong co goc lai: uoc luong tu do doi huong
                local want = math.atan(2.7 * math.rad(normAngle(p.h - last.h)) / moved)
                if moved > 0 then                            -- drift: danh lai nguoc theo huong xe dang truot
                    local slip = normAngle(math.deg(math.atan2(-(p.x - last.x), p.y - last.y)) - p.h)
                    if math.abs(slip) < 90 then want = want + math.rad(slip) end
                end
                want = clamp(want, -0.7, 0.7)
                anim.steer = anim.steer + (want - anim.steer) * smooth(12, dt)
            end
            if not p.nofx and last and dt > 0 then           -- truot ngang thi nha khoi
                local dx, dy = p.x - last.x, p.y - last.y
                local speed = math.sqrt(dx * dx + dy * dy) / dt
                if speed > 5 and speed < 120 then
                    local slip = math.abs(normAngle(math.deg(math.atan2(-dx, dy)) - p.h))
                    if slip > 14 and slip < 120 then smokeOn(car) end
                end
            end
            anim.last = { x = p.x, y = p.y, h = p.h, at = now }
            if steer.off then ffi.cast("float*", ptr + steer.off)[0] = angle or anim.steer end
            if rot.off then
                local f = ffi.cast("float*", ptr + rot.off)
                local extra = (p.spin or 0) / rot.radius * rot.sign     -- banh sau (1, 3) quay tit khi drift
                for i = 0, 3 do f[i] = anim.angle + ((i == 1 or i == 3) and extra or 0) end
            end
        end

        -- ---------- bot vat ly: tim vector van toc (vector xoay nam ngay sau) ----------
        local phys = { hits = {} }
        function MT.physScan(car)
            if phys.off then return end
            local p = carPtr(car)
            if not p or getCarSpeed(car) < 5 then return end
            local vx, vy = getCarSpeedVector(car)
            local f = ffi.cast("float*", p)
            for i = 0x30 / 4, 0xC0 / 4 do
                if math.abs(f[i] * 50 - vx) < 0.3 and math.abs(f[i + 1] * 50 - vy) < 0.3 then
                    phys.hits[i] = (phys.hits[i] or 0) + 1
                    if phys.hits[i] >= 30 then
                        phys.off = i * 4
                        print(string.format("[G-FORCE] move speed offset 0x%X", phys.off))
                        return
                    end
                end
            end
        end
        function MT.physReady() return phys.off ~= nil end
        function MT.sample(car, t)
            local x, y, z = getCarCoordinates(car)
            local p = { c = t, x = x, y = y, z = z, h = getCarHeading(car), st = getSteer(car) }
            if getVehicleQuaternion then
                local ok, a, b, c, d = pcall(getVehicleQuaternion, car)
                if ok and d then p.q = { a, b, c, d } end
            end
            return p
        end

        function MT.ghostRemove()
            local car = MT.gcar
            MT.gcar, MT.gmodel = nil, nil
            if car and doesVehicleExist(car) then pcall(deleteCar, car) end
        end
        -- dat tam xe dung toa do da ghi: game tu cong them do cao khac nhau theo tung xe nen do roi bu lai
        local function putCar(car, x, y, z)
            setCarCoordinates(car, x, y, z)
            local _, _, got = getCarCoordinates(car)
            if math.abs(got - z) > 0.01 then setCarCoordinates(car, x, y, z - (got - z)) end
        end
        -- lai xe bang vat ly that: dat van toc theo duong da ghi + keo ve neu lech
        function MT.physDrive(car, p, vx, vy, yaw)
            local ptr = phys.off and carPtr(car)
            if not ptr then return false end
            local x, y, z = getCarCoordinates(car)
            local ex, ey = p.x - x, p.y - y
            if ex * ex + ey * ey > 16 or math.abs(p.z - z) > 2.5 then     -- lech qua xa / tua timeline
                putCar(car, p.x, p.y, p.z)
                setCarHeading(car, p.h)
                if p.q and setVehicleQuaternion then pcall(setVehicleQuaternion, car, p.q[1], p.q[2], p.q[3], p.q[4]) end
                ex, ey = 0, 0
            end
            local herr = math.rad(normAngle(p.h - getCarHeading(car)))
            local f = ffi.cast("float*", ptr + phys.off)
            f[0], f[1] = (vx + ex * 3) / 50, (vy + ey * 3) / 50           -- z de game tu tinh (trong luc)
            f[5] = (yaw + herr * 5) / 50
            p.phys = true
            animate(car, p)
            return true
        end

        -- chua do duoc o van toc: van chay bang vat ly (banh tu lan), keo ve khi lech
        function MT.easyDrive(car, p, vx, vy)
            if not setCarForwardSpeed then return false end
            local x, y, z = getCarCoordinates(car)
            if (p.x - x) ^ 2 + (p.y - y) ^ 2 > 0.12 or math.abs(p.z - z) > 1.0 then putCar(car, p.x, p.y, p.z) end
            if math.abs(normAngle(p.h - getCarHeading(car))) > 0.5 then setCarHeading(car, p.h) end
            local h = math.rad(p.h)
            setCarForwardSpeed(car, -vx * math.sin(h) + vy * math.cos(h))
            p.phys = true
            animate(car, p)
            return true
        end

        local function show(model, p)
            if MT.gcar and (MT.gmodel ~= model or not doesVehicleExist(MT.gcar)) then MT.ghostRemove() end
            if not MT.gcar then
                if MT.gfail == model then return end
                if not hasModelLoaded(model) then requestModel(model); return end      -- cho nap xong, khong lam dung game
                local ok, car = pcall(createCar, model, p.x, p.y, p.z)
                if not ok or not car or not doesVehicleExist(car) then
                    MT.gfail = model
                    print("[G-FORCE] khong tao duoc xe ghost: " .. tostring(car))
                    return
                end
                MT.gcar, MT.gmodel = car, model
                markModelAsNoLongerNeeded(model)
                if setCarCollision then pcall(setCarCollision, car, false) end
                if lockCarDoors then pcall(lockCarDoors, car, 4) end
                if changeCarColour then pcall(changeCarColour, car, 1, 1) end
                pcall(freezeCarPosition, car, true)
            end
            putCar(MT.gcar, p.x, p.y, p.z)
            setCarHeading(MT.gcar, p.h)
            if p.q and setVehicleQuaternion then pcall(setVehicleQuaternion, MT.gcar, p.q[1], p.q[2], p.q[3], p.q[4]) end
            animate(MT.gcar, p)
        end

        -- ---------- BOT EDITOR: timeline nhieu bot kieu video editor ----------
        do
        -- so sanh truc tiep: anh chup cho thay math.max / math.min tra sai tren may (clip 37s chi rong vai pixel, panel khong thu lai)
        function MT.big(a, b) if a > b then return a end return b end
        function MT.small(a, b) if a < b then return a end return b end
        local SLOTS, MAXBOTS = 8, 8
        local SPEEDS = { 0.1, 0.25, 0.5, 1, 2 }
        local P                                  -- project dang mo: { slot, name, bots }
        local ed = { t = 0, speed = 1, rects = {} }
        MT.ed = ed

        local function file(slot) return mdir() .. "botproj_" .. slot .. ".txt" end

        -- ---------- DIEN VIEN: di bo, len / xuong xe, ban sung ----------
        local A = { ENTER = 1.6, LEAVE = 1.2 }
        A.anims = { [0] = "IDLE_STANCE", "WALK_player", "run_player", "sprint_civi", "JUMP_glide", "WEAPON_crouch", "GunCrouchFwd" }
        function A.call(name, ...)
            local fn = _G[name]
            if not fn then return nil end
            local ok, a, b, c = pcall(fn, ...)
            if ok then return a, b, c end
        end
        -- goi moi frame luc ghi: phat sung chi bat trong 1 frame nen phai giu lai toi mau ke tiep
        function A.watch()
            if A.call("isCharShooting", PLAYER_PED) then A.shot = true end
        end
        function A.sample(t, last)
            local x, y, z = getCharCoordinates(PLAYER_PED)
            local p = { f = true, c = t, x = x, y = y, z = z, h = getCharHeading(PLAYER_PED), a = 0,
                        w = A.call("getCurrentCharWeapon", PLAYER_PED) or 0, s = A.shot and 1 or 0 }
            A.shot = nil
            local dt = last and t - last.c or 0
            local v, vz = 0, 0
            if dt > 0 and last.f then
                v = math.sqrt((x - last.x) ^ 2 + (y - last.y) ^ 2) / dt
                vz = (z - last.z) / dt
                v = (last.v or v) * 0.6 + v * 0.4            -- lam muot de hoat anh khong giat
            end
            p.v = v
            if A.call("isCharDucking", PLAYER_PED) then p.a = v > 0.4 and 6 or 5
            elseif vz > 2 then p.a = 4
            elseif v > 5.8 then p.a = 3
            elseif v > 2.6 then p.a = 2
            elseif v > 0.3 then p.a = 1 end
            if p.s == 1 then                                  -- diem ngam theo camera
                local cx, cy, cz = A.call("getActiveCameraCoordinates")
                local tx, ty, tz = A.call("getActiveCameraPointAt")
                if cx and tx then
                    local dx, dy, dz = tx - cx, ty - cy, tz - cz
                    local len = math.sqrt(dx * dx + dy * dy + dz * dz)
                    if len > 0.001 then p.tx, p.ty, p.tz = cx + dx / len * 40, cy + dy / len * 40, cz + dz / len * 40 end
                end
            end
            return p
        end
        function A.drop(b)
            if b.ped and doesCharExist(b.ped) then pcall(deleteChar, b.ped) end
            b.ped, b.anim, b.weapon, b.seat, b.busy, b.shotAt = nil, nil, nil, nil, nil, nil
        end
        function A.put(ped, x, y, z)
            local set = _G.setCharCoordinatesDontResetAnim or setCharCoordinates
            set(ped, x, y, z)
            local _, _, got = getCharCoordinates(ped)
            if math.abs(got - z) > 0.01 then set(ped, x, y, z - (got - z)) end
        end
        function A.ensure(b, p)
            if b.ped and doesCharExist(b.ped) then return b.ped end
            local ok, ped = pcall(createChar, 4, getCharModel(PLAYER_PED), p.x, p.y, p.z)
            if not ok or not ped then MT.botError(ped); return nil end
            b.ped, b.anim, b.weapon, b.seat = ped, nil, nil, nil
            A.call("setCharProofs", ped, true, true, true, true, true)
            return ped
        end
        -- mau xe gan nhat truoc thoi diem i (hoac mau xe dau tien neu chua len xe lan nao)
        function A.carAt(rec, i)
            for k = i, 1, -1 do if not rec[k].f then return rec[k] end end
            for k = i + 1, #rec do if not rec[k].f then return rec[k] end end
        end
        function A.index(rec, t)
            local lo, hi = 1, #rec
            while hi - lo > 1 do
                local mid = math.floor((lo + hi) / 2)
                if rec[mid].c <= t then lo = mid else hi = mid end
            end
            return rec[hi].c <= t and hi or lo
        end
        -- lan len xe ke tiep trong A.ENTER giay
        function A.nextCar(rec, i, t)
            for k = i + 1, #rec do
                if rec[k].c - t > A.ENTER then return nil end
                if not rec[k].f then return rec[k] end
            end
        end
        -- nguoi dang ngoi trong xe
        function A.sit(b)
            local ped = b.ped
            if ped and doesCharExist(ped) and isCharInAnyCar(ped) then b.seat, b.busy = "car", nil; return end
            if ped and doesCharExist(ped) and _G.warpCharIntoCar then
                A.call("warpCharIntoCar", ped, b.car)
            else
                A.drop(b)
                local ok, made = pcall(createCharInsideCar, b.car, 4, getCharModel(PLAYER_PED))
                b.ped = ok and made or nil
            end
            b.seat, b.anim, b.busy = "car", nil, nil
        end
        function A.foot(b, p, i, playing, t)
            local ped = A.ensure(b, p)
            if not ped then return end
            local now = clockNow()
            local inCar = isCharInAnyCar(ped)
            local nextc = playing and b.car and A.nextCar(b.rec, i, t)
            if nextc then                                     -- sap len xe: mo cua vao nhu that
                if b.seat ~= "enter" then
                    b.seat, b.anim = "enter", nil
                    A.call("taskEnterCarAsDriver", ped, b.car, math.floor(A.ENTER * 1000 / (MT.ed.speed or 1)))
                end
                return
            end
            if inCar then                                     -- vua xuong xe
                if playing and b.seat == "car" and _G.taskLeaveCar then
                    b.seat, b.busy = "leave", now + A.LEAVE / (MT.ed.speed or 1)
                    A.call("taskLeaveCar", ped, b.car)
                    return
                end
                if playing and b.busy and now < b.busy then return end
                A.drop(b)                                     -- tua timeline: tao lai nguoi ben ngoai
                ped = A.ensure(b, p)
                if not ped then return end
            end
            if playing and b.busy and now < b.busy then return end
            b.seat, b.busy = "foot", nil
            if p.w ~= b.weapon then
                b.weapon = p.w
                if p.w > 0 then
                    local model = A.call("getWeapontypeModel", p.w)
                    if model and model > 0 and not hasModelLoaded(model) then
                        requestModel(model); b.weapon = nil
                    else
                        A.call("giveWeaponToChar", ped, p.w, 500)
                        A.call("setCurrentCharWeapon", ped, p.w)
                    end
                else A.call("setCurrentCharWeapon", ped, 0) end
            end
            A.put(ped, p.x, p.y, p.z)
            setCharHeading(ped, p.h)
            if playing and p.s == 1 and p.tx then
                if not b.shotAt or now - b.shotAt > 0.25 then
                    b.shotAt, b.anim = now, nil
                    A.call("taskShootAtCoord", ped, p.tx, p.ty, p.tz, 300)
                end
                return
            end
            if b.shotAt and now - b.shotAt < 0.35 then return end
            local name = playing and A.anims[p.a] or "IDLE_STANCE"
            if b.anim ~= name then
                b.anim = name
                A.call("taskPlayAnim", ped, name, "ped", 4.0, true, false, false, false, -1)
            end
        end
        local function measure(rec)              -- quang duong cong don (am = lui), de banh quay dung khi tua
            local d, spin = 0, 0
            for i, p in ipairs(rec) do
                local a = rec[i - 1]
                p.sl = false
                if a and not a.f and not p.f then
                    local h = math.rad(p.h)
                    local step = -(p.x - a.x) * math.sin(h) + (p.y - a.y) * math.cos(h)
                    if math.abs(step) < 20 then d = d + step end
                    local dx, dy, dt = p.x - a.x, p.y - a.y, p.c - a.c
                    local len = math.sqrt(dx * dx + dy * dy)
                    if dt > 0 and len / dt > 5 and len / dt < 120 then
                        local slip = math.abs(normAngle(math.deg(math.atan2(-dx, dy)) - p.h))
                        if slip > 14 and slip < 120 then
                            p.sl = true
                            spin = spin + len * 0.8
                        end
                    end
                end
                p.dist, p.spin = d, spin
            end
            for _, p in ipairs(rec) do if p.st and math.abs(p.st) > 0.02 then return end end
            for _, p in ipairs(rec) do p.st = nil end      -- ca ban ghi khong co goc lai: uoc luong tu duong chay
        end
        local function save()
            ed.dirty = nil
            if not P then return end
            makeDir()
            local f = io.open(file(P.slot), "w")
            if not f then note(L("Không lưu được project")); return end
            f:write("N " .. P.name:gsub("[\r\n]", " ") .. "\n")
            for _, b in ipairs(P.bots) do
                if #b.rec > 1 then
                    f:write(string.format("B %d %.3f %d\n", b.model, b.start, b.on and 1 or 0))
                    local model = b.model
                    for _, p in ipairs(b.rec) do
                        if p.f then
                            f:write(string.format("F %.3f %.3f %.3f %.3f %.2f %d %d %d %s\n", p.c, p.x, p.y, p.z, p.h, p.a, p.w, p.s,
                                p.tx and string.format("%.2f %.2f %.2f", p.tx, p.ty, p.tz) or "n n n"))
                        else
                        if p.model and p.model ~= model then model = p.model; f:write(string.format("V %d\n", model)) end
                        local q = p.q and string.format("%.5f %.5f %.5f %.5f", p.q[1], p.q[2], p.q[3], p.q[4]) or "n n n n"
                        f:write(string.format("S %.3f %.3f %.3f %.3f %.2f %s %s\n", p.c, p.x, p.y, p.z, p.h, q,
                            p.st and string.format("%.4f", p.st) or "n"))
                        end
                    end
                end
            end
            f:close()
        end
        local function read(slot)
            local f = io.open(file(slot), "r")
            if not f then return nil end
            local p = { slot = slot, name = "Project " .. slot, bots = {} }
            local b, model_
            for line in f:lines() do
                local tag, rest = line:match("^(%a) (.*)")
                if tag == "N" then p.name = rest
                elseif tag == "B" then
                    local model, start, on = rest:match("(%d+) ([%d%.]+) (%d)")
                    if model then
                        b = { model = tonumber(model), start = tonumber(start), on = on == "1", rec = {} }
                        model_ = b.model
                        p.bots[#p.bots + 1] = b
                    end
                elseif tag == "V" and b then model_ = tonumber(rest) or model_
                elseif tag == "F" and b then
                    local v, n = {}, 0
                    for w in rest:gmatch("%S+") do n = n + 1; v[n] = tonumber(w) end
                    if v[8] then
                        b.rec[#b.rec + 1] = { f = true, c = v[1], x = v[2], y = v[3], z = v[4], h = v[5],
                                              a = v[6], w = v[7], s = v[8], tx = v[9], ty = v[10], tz = v[11] }
                    end
                elseif tag == "S" and b then
                    local v, n = {}, 0
                    for w in rest:gmatch("%S+") do n = n + 1; v[n] = tonumber(w) end
                    if v[5] then
                        b.rec[#b.rec + 1] = { c = v[1], x = v[2], y = v[3], z = v[4], h = v[5],
                                              q = v[9] and { v[6], v[7], v[8], v[9] } or nil, st = v[10], model = model_ }
                    end
                end
            end
            f:close()
            for i = #p.bots, 1, -1 do
                if #p.bots[i].rec < 2 then table.remove(p.bots, i) else measure(p.bots[i].rec) end
            end
            return p
        end
        local function slotName(slot)
            local f = io.open(file(slot), "r")
            if not f then return nil end
            local line = f:read("*l") or ""
            f:close()
            return line:match("^N (.*)") or ("Project " .. slot)
        end

        local function drop(b)
            local car = b.car
            b.car, b.wait, b.live, b.cmodel = nil, nil, nil, nil
            A.drop(b)
            if car then
                anims[car] = nil
                if doesVehicleExist(car) then pcall(deleteCar, car) end
            end
        end
        local function dropAll() if P then for _, b in ipairs(P.bots) do drop(b) end end end
        local function duration()
            local d = 0
            for _, b in ipairs(P.bots) do
                local last = b.rec[#b.rec]
                if last then d = MT.big(d, b.start + last.c) end
            end
            return d
        end
        local function stopRecord()
            local b = ed.rec
            if not b then return end
            ed.rec, ed.playing = nil, false
            if #b.rec < 2 then
                note(string.format(L("Movie maker: không lưu được bot, chỉ ghi được %d mẫu"), #b.rec))
                for i, o in ipairs(P.bots) do if o == b then table.remove(P.bots, i) break end end
                ed.sel = nil
            else
                measure(b.rec)
                ed.t = b.start
            end
            save()
        end
        local function open(slot)
            stopRecord()
            dropAll()
            P = read(slot)
            if not P then
                P = { slot = slot, name = "Project " .. slot, bots = {} }
                -- chuyen duong chay cua ban bot editor cu vao khe 1
                local old = slot == 1 and MT.ghostLoad("bot")
                if old then
                    measure(old)
                    P.bots[1] = { model = 411, start = 0, on = true, rec = old }
                end
                save()
            end
            ed.t, ed.playing, ed.sel, ed.screen, ed.arm = 0, false, P.bots[1] and 1 or nil, nil, nil
            ed.nameBuf = nil
        end

        local function record()
            if ed.rec then stopRecord(); return end
            local car = myCar()
            if #P.bots >= MAXBOTS then note(L("Tối đa 8 bot mỗi project")); return end
            local b = { model = car and getCarModel(car) or 0, start = ed.t, on = true, rec = {} }
            A.shot = nil
            P.bots[#P.bots + 1] = b
            ed.rec, ed.sel, ed.playing, ed.err = b, #P.bots, true, nil
            if M.camOn then M.botCam = false end
        end
        local function toggle()                   -- chi phat / tam dung, khong dung vao viec ghi
            if ed.rec then return end
            if not ed.playing then
                local d = duration()
                if d <= 0 then note(L("Chưa có bot. Bấm GHI BOT MỚI")); return end
                if ed.t >= d - 0.01 then ed.t = 0 end
            end
            ed.playing = not ed.playing
            if ed.playing then print("[G-FORCE] " .. MT.wheelInfo()) end
        end

        -- ---------- DEM CINEMATIC + VHS ----------
        local function night(on)
            if on then
                if not ed.saved and getTimeOfDay then ed.saved = { getTimeOfDay() } end
                ed.saved = ed.saved or {}
                if setTimeOfDay then setTimeOfDay(0, 0) end           -- ep moi frame vi server gui lai gio
                if forceWeatherNow then forceWeatherNow(1) end
            elseif ed.saved then
                if releaseWeather then pcall(releaseWeather) end
                if setTimeOfDay and ed.saved[1] then setTimeOfDay(ed.saved[1], ed.saved[2]) end
                ed.saved = nil
            end
        end
        local function lamps(car)                  -- den pha / den hau bang anh sang dong cua game
            if not drawLightWithRange or not getOffsetFromCarInWorldCoords or not doesVehicleExist(car) then return end
            local function lamp(oy, r, g, b, range)
                local x, y, z = getOffsetFromCarInWorldCoords(car, 0.0, oy, 0.3)
                drawLightWithRange(x, y, z, r, g, b, range)
            end
            lamp(5.0, 190, 205, 255, 8.0)
            lamp(11.0, 150, 165, 215, 10.0)
            lamp(-3.0, 140, 20, 10, 4.0)
        end
        local function hud(show)
            if displayHud then displayHud(show) end
            if displayRadar then displayRadar(show) end
        end
        local function effects()
            night(ed.night)
            if ed.night then
                local mine = myCar()
                if mine then lamps(mine) end
                for _, b in ipairs(P.bots) do if b.car then lamps(b.car) end end
            end
            if ed.hide then hud(false); ed.hudOff = true
            elseif ed.hudOff then hud(true); ed.hudOff = nil end
        end
        local function vhs(sw, sh)
            local dl = imgui.GetBackgroundDrawList()
            local function V2(x, y) return imgui.ImVec2(x, y) end
            local now = clockNow()
            dl:AddRectFilled(V2(0, 0), V2(sw, sh), col32(0.25, 0.2, 0.55, 0.08))            -- am mau tim xanh
            for y = 0, sh, 4 do dl:AddLine(V2(0, y), V2(sw, y), col32(0, 0, 0, 0.22), 1) end
            local dark, clear = col32(0, 0, 0, 0.85), col32(0, 0, 0, 0)                     -- toi 4 goc
            dl:AddRectFilledMultiColor(V2(0, 0), V2(sw * 0.22, sh), dark, clear, clear, dark)
            dl:AddRectFilledMultiColor(V2(sw * 0.78, 0), V2(sw, sh), clear, dark, dark, clear)
            dl:AddRectFilledMultiColor(V2(0, 0), V2(sw, sh * 0.2), dark, dark, clear, clear)
            dl:AddRectFilledMultiColor(V2(0, sh * 0.8), V2(sw, sh), clear, clear, dark, dark)
            for _ = 1, 260 do                                                               -- nhieu hat
                local x, y, v = math.random() * sw, math.random() * sh, math.random()
                dl:AddRectFilled(V2(x, y), V2(x + 2 + v * 3, y + 2), col32(v, v, v, 0.22))
            end
            local band = (now * 0.17 % 1) * sh                                              -- dai nhieu troi
            dl:AddRectFilled(V2(0, band), V2(sw, band + sh * 0.025), col32(1, 1, 1, 0.05))
        end

        -- vet drift + khoi tu ve, tinh tu ban ghi nen tua / cham / tam dung van dung
        local function screen(x, y, z)
            if not isPointOnScreen(x, y, z, 0.1) then return nil end
            local sx, sy = convert3DCoordsToScreen(x, y, z)
            return imgui.ImVec2(sx, sy)
        end
        local function rearWheel(p, side, drop_)
            local h = math.rad(p.h)
            local fx, fy = -math.sin(h), math.cos(h)
            return p.x - fx * 1.4 + fy * side, p.y - fy * 1.4 - fx * side, p.z - drop_
        end
        local function trails()
            local dl = imgui.GetBackgroundDrawList()
            for _, b in ipairs(P.bots) do
                if b.on and b ~= ed.rec and b.car then
                    if not b.base then
                        local ok, v = pcall(function() return getDistanceFromCentreOfMassToBaseOfModel(b.model) end)
                        b.base = (ok and tonumber(v)) or 0.6
                    end
                    local rec, t = b.rec, ed.t - b.start
                    local lo, hi = 1, #rec + 1
                    while lo < hi do                          -- mau dau tien trong 6 giay gan nhat
                        local mid = math.floor((lo + hi) / 2)
                        if rec[mid].c < t - 6 then lo = mid + 1 else hi = mid end
                    end
                    for i = MT.big(lo, 2), #rec do
                        local a, p = rec[i - 1], rec[i]
                        if p.c > t - 0.1 then break end       -- chua toi: khong ve de len duoi xe
                        if p.sl then
                            local age = t - p.c
                            for _, side in ipairs({ -0.8, 0.8 }) do
                                local x1, y1, z1 = rearWheel(a, side, b.base - 0.03)
                                local x2, y2, z2 = rearWheel(p, side, b.base - 0.03)
                                local s1, s2 = screen(x1, y1, z1), screen(x2, y2, z2)
                                if s1 and s2 then
                                    local top = screen(x2 + 0.11, y2, z2)
                                    local top2 = screen(x2, y2 + 0.11, z2)
                                    local w = 3
                                    if top and top2 then
                                        w = clamp(MT.big(math.abs(top.x - s2.x) + math.abs(top.y - s2.y),
                                            math.abs(top2.x - s2.x) + math.abs(top2.y - s2.y)) * 2, 1, 24)
                                    end
                                    dl:AddLine(s1, s2, col32(0.02, 0.02, 0.02, 0.6 * (1 - age / 6)), w)
                                end
                                if age < 1.4 and i % 2 == 0 then   -- khoi: no to, bay len, mo dan
                                    local seed = i * 12.9898 + side * 7
                                    local sx = x2 + math.sin(seed) * 0.6 * age
                                    local sy = y2 + math.cos(seed * 1.7) * 0.6 * age
                                    local sz = z2 + 0.2 + age * 0.7
                                    local c, e = screen(sx, sy, sz), screen(sx, sy, sz + 0.3 + age * 0.8)
                                    if c and e then
                                        local r = clamp(math.sqrt((c.x - e.x) ^ 2 + (c.y - e.y) ^ 2), 2, 140)
                                        local alpha = 0.16 * (1 - age / 1.4)
                                        dl:AddCircleFilled(c, r, col32(0.82, 0.82, 0.84, alpha), 16)
                                        dl:AddCircleFilled(c, r * 0.6, col32(0.92, 0.92, 0.94, alpha), 14)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        function MT.botTrails()
            if not cfg.bot_fx or not isPointOnScreen or not convert3DCoordsToScreen then return end
            local ok, err = pcall(trails)
            if not ok then MT.botError(err) end
        end

        function MT.botStop()                     -- dong editor: xoa xe bot, tra camera
            if not P then MT.botUI = false; return end
            stopRecord()
            if ed.dirty then save() end
            night(false)
            if ed.hudOff then hud(true); ed.hudOff = nil end
            ed.hide = nil
            dropAll()
            ed.playing, ed.rects = false, {}
            if M.camOn then M.botCam = false end
            MT.botUI = false
        end

        -- tu the cua bot tai thoi diem t (tinh tu luc bot bat dau)
        local function poseAt(rec, t)
            local lo, hi = 1, #rec
            while hi - lo > 1 do
                local mid = math.floor((lo + hi) / 2)
                if rec[mid].c <= t then lo = mid else hi = mid end
            end
            local a, b = rec[lo], rec[hi]
            local k = clamp((t - a.c) / MT.big(b.c - a.c, 0.001), 0, 1)
            local function mix(u, v) return u + (v - u) * k end
            if a.f or b.f then
                local o = (k >= 1 or (b.c <= t)) and b or a
                if a.f and b.f then
                    return { f = true, x = mix(a.x, b.x), y = mix(a.y, b.y), z = mix(a.z, b.z), h = lerpAngle(a.h, b.h, k),
                             a = o.a, w = o.w, s = (a.s == 1 or b.s == 1) and 1 or 0, tx = a.tx or b.tx, ty = a.ty or b.ty, tz = a.tz or b.tz }
                end
                return { f = o.f, x = o.x, y = o.y, z = o.z, h = o.h, a = o.a, w = o.w, s = o.s, tx = o.tx, ty = o.ty, tz = o.tz,
                         q = o.q, st = o.st, dist = o.dist, spin = o.spin, nofx = cfg.bot_fx }
            end
            return { x = mix(a.x, b.x), y = mix(a.y, b.y), z = mix(a.z, b.z), h = lerpAngle(a.h, b.h, k),
                     q = k < 0.5 and a.q or b.q, st = a.st and b.st and mix(a.st, b.st), dist = mix(a.dist, b.dist),
                     spin = mix(a.spin or 0, b.spin or 0), nofx = cfg.bot_fx }
        end
        local function place(b)
            local t = ed.t - b.start
            local i = A.index(b.rec, t)
            local cs = A.carAt(b.rec, i)
            local foot = b.rec[i].f
            if b.car and not doesVehicleExist(b.car) then b.car, b.live = nil, nil end
            local model = cs and (cs.model or b.model)
            if b.car and b.cmodel ~= model then      -- doi sang xe khac trong cung mot canh
                anims[b.car] = nil
                A.drop(b)
                pcall(deleteCar, b.car)
                b.car, b.live = nil, nil
            end
            if cs and not b.car and not b.failed then
                if not hasModelLoaded(model) then
                    requestModel(model)
                    b.wait = b.wait or clockNow() + 8
                    if clockNow() > b.wait then b.failed = true; note(L("Không tạo được xe bot")) end
                    if not foot then return end
                else
                    local ok, car = pcall(createCar, model, cs.x, cs.y, cs.z)
                    if not ok or not car or not doesVehicleExist(car) then b.failed = true; note(L("Không tạo được xe bot")); return end
                    b.car, b.wait, b.cmodel = car, nil, model
                    markModelAsNoLongerNeeded(model)
                    if setCarCollision then pcall(setCarCollision, car, false) end
                    if lockCarDoors then pcall(lockCarDoors, car, 1) end
                    pcall(freezeCarPosition, car, true)
                    putCar(car, cs.x, cs.y, cs.z)
                    setCarHeading(car, cs.h)
                    if cs.q and setVehicleQuaternion then pcall(setVehicleQuaternion, car, cs.q[1], cs.q[2], cs.q[3], cs.q[4]) end
                end
            end
            if foot then
                local last = b.rec[#b.rec]
                if b.car then                          -- xe dau yen cho nguoi len / xuong
                    if b.live then
                        b.live = false
                        pcall(freezeCarPosition, b.car, true)
                        if setCarCollision then pcall(setCarCollision, b.car, false) end
                    end
                    putCar(b.car, cs.x, cs.y, cs.z)
                    setCarHeading(b.car, cs.h)
                    if cs.q and setVehicleQuaternion then pcall(setVehicleQuaternion, b.car, cs.q[1], cs.q[2], cs.q[3], cs.q[4]) end
                end
                local ok, err = pcall(A.foot, b, poseAt(b.rec, t), i, ed.playing and t >= 0 and t < last.c, t)
                if not ok then MT.botError(err) end
                return
            end
            if not b.car then return end
            A.sit(b)
            local t = ed.t - b.start
            local p = poseAt(b.rec, t)                   -- truoc gio bat dau: dung cho o vach xuat phat
            local last = b.rec[#b.rec]
            if cfg.bot_xe and ed.playing and t >= 0 and t < last.c then
                if not b.live then                       -- mo dong bang, bat va cham de banh cham duong
                    b.live = true
                    putCar(b.car, p.x, p.y, p.z)
                    setCarHeading(b.car, p.h)
                    if p.q and setVehicleQuaternion then pcall(setVehicleQuaternion, b.car, p.q[1], p.q[2], p.q[3], p.q[4]) end
                    pcall(freezeCarPosition, b.car, false)
                    if setCarCollision then pcall(setCarCollision, b.car, true) end
                    if setCarProofs then pcall(setCarProofs, b.car, true, true, true, true, true) end
                    pcall(setCarForwardSpeed, b.car, 0.1)        -- danh thuc vat ly
                end
                local t0, t1 = math.max(t - 0.1, 0), math.min(t + 0.1, last.c)
                local a, c = poseAt(b.rec, t0), poseAt(b.rec, t1)
                if a.f then a = p end                    -- khong tinh van toc xe tu mau di bo
                if c.f then c = p end
                local k = ed.speed / MT.big(t1 - t0, 0.001)
                local vx, vy = (c.x - a.x) * k, (c.y - a.y) * k
                if MT.physDrive(b.car, p, vx, vy, math.rad(normAngle(c.h - a.h)) * k) then return end
                if MT.easyDrive(b.car, p, vx, vy) then return end
            end
            if b.live then                               -- dung / tat bot vat ly: tro ve kieu cu
                b.live = false
                pcall(freezeCarPosition, b.car, true)
                if setCarCollision then pcall(setCarCollision, b.car, false) end
            end
            putCar(b.car, p.x, p.y, p.z)
            setCarHeading(b.car, p.h)
            if p.q and setVehicleQuaternion then pcall(setVehicleQuaternion, b.car, p.q[1], p.q[2], p.q[3], p.q[4]) end
            animate(b.car, p)
        end

        function MT.botError(err)                 -- bao loi len chat, moi loi mot lan
            err = tostring(err)
            if ed.err == err then return end
            ed.err = err
            print("[G-FORCE] movie maker: " .. err)
            note("Movie maker: " .. err:sub(-120))
        end

        function MT.botStep(dt)
            MT.smokeSweep()
            if not MT.botUI then
                if P then
                    local busy = ed.rec or ed.playing or ed.saved or ed.hudOff
                    for _, b in ipairs(P.bots) do busy = busy or b.car end
                    if busy then MT.botStop() end
                end
                return
            end
            if run or MT.s then MT.botStop(); note(L("Đã đóng Movie maker vì đang chạy / có trận")); return end
            if not P then open(1) end
            local mine = myCar()
            if mine then
                local ok, err = pcall(MT.physScan, mine)
                if not ok then MT.botError(err) end
            end
            if mine and (ed.rec or ed.playing) then
                local ok, err = pcall(MT.wheelScan, mine)
                if not ok then MT.botError(err) end
            end
            local b = ed.rec
            if b then
                A.watch()
                local c = ed.t - b.start
                local last = b.rec[#b.rec]
                if not last or c - last.c >= 0.03 then
                    local ok, smp
                    if mine then
                        ok, smp = pcall(MT.sample, mine, c)
                        if not ok then                  -- van ghi vi tri + huong neu doc goc lai / goc xoay bi loi
                            MT.botError(smp)
                            local x, y, z = getCarCoordinates(mine)
                            ok, smp = true, { c = c, x = x, y = y, z = z, h = getCarHeading(mine) }
                        end
                        smp.model = getCarModel(mine)
                        if b.model == 0 then b.model = smp.model end
                        A.shot = nil
                    else
                        ok, smp = pcall(A.sample, c, last)
                    end
                    if ok then b.rec[#b.rec + 1] = smp else MT.botError(smp) end
                end
                ed.t = ed.t + dt
            elseif ed.playing then
                ed.t = ed.t + dt * ed.speed
                local d = duration()
                if ed.t >= d then
                    if ed.loop and d > 0 then ed.t = 0 else ed.t, ed.playing = d, false end
                end
            end
            for _, o in ipairs(P.bots) do
                if o ~= ed.rec and o.on then place(o) else drop(o) end
            end
            effects()
        end

        -- cham vao cua so editor thi flycam khong duoc nuot
        function M.botHit(x, y)
            if not MT.botUI or not x or not y then return false end
            for _, r in ipairs(ed.rects) do
                if x >= r[1] and x <= r[1] + r[3] and y >= r[2] and y <= r[2] + r[4] then return true end
            end
            return false
        end

        -- ---------- giao dien ----------
        local S = 1                                   -- ti le panel (cfg.bot_scale)
        local function V(x, y) return imgui.ImVec2(x, y) end
        local function V4(r, g, b, a) return imgui.ImVec4(r, g, b, a) end
        local function T(s) return I18N.vn and s or I18N.strip(s) end
        local function accent() return cfg.accr, cfg.accg, cfg.accb end
        -- kind: nil = nut thuong, "on" = dang bat (mau nhan), "rec" = do
        local function btn(s, id, w, h, kind)
            local r, g, b, ink = 0.14, 0.16, 0.22, 0.95
            if kind == "rec" then r, g, b = 0.86, 0.12, 0.18
            elseif kind == "on" then
                r, g, b = accent()
                if r * 0.3 + g * 0.6 + b * 0.1 > 0.55 then ink = 0.05 end      -- nen sang thi chu toi
            end
            imgui.PushStyleColor(imgui.Col.Button, V4(r, g, b, 1))
            imgui.PushStyleColor(imgui.Col.ButtonHovered, V4(r * 1.15, g * 1.15, b * 1.15, 1))
            imgui.PushStyleColor(imgui.Col.ButtonActive, V4(r * 0.7, g * 0.7, b * 0.7, 1))
            imgui.PushStyleColor(imgui.Col.Text, V4(ink, ink, ink, 1))
            local res = imgui.Button(T(s) .. "###bt_" .. id, V(w, h))
            imgui.PopStyleColor(4)
            return res
        end
        local function head(s)
            imgui.TextColored(V4(0.55, 0.6, 0.72, 1), T(s))
        end
        local function setScale(v)
            cfg.bot_scale = clamp(v, 0.5, 1.5)
        end

        local function projects(sh, bh)
            head(L("CHỌN KHE PROJECT"))
            local w = (imgui.GetContentRegionAvail().x - 8) / 2
            for i = 1, SLOTS do
                local name = slotName(i)
                if btn(i .. ".  " .. (name or L("(trống)")), "slot" .. i, w, bh, P.slot == i and "on") then open(i) end
                if i % 2 == 1 then imgui.SameLine() end
            end
            imgui.Separator()
            if not ed.nameBuf then
                ed.nameBuf = imgui.new.char[64]()
                ffi.copy(ed.nameBuf, P.name:sub(1, 63))
            end
            head(L("TÊN PROJECT ĐANG MỞ"))
            imgui.PushItemWidth(-1)
            imgui.InputText("##botname", ed.nameBuf, 64)
            imgui.PopItemWidth()
            if btn(L("LƯU TÊN"), "rename", w, bh, "on") then
                local n = ffi.string(ed.nameBuf)
                if n ~= "" then P.name = n; save() end
            end
            imgui.SameLine()
            if btn(ed.arm == "wipe" and L("BẤM LẦN NỮA") or L("XOÁ PROJECT"), "wipe", w, bh, ed.arm == "wipe" and "rec") then
                if ed.arm == "wipe" then
                    dropAll()
                    os.remove(file(P.slot))
                    if P.slot == 1 then os.remove(mdir() .. "ghost_bot.txt") end
                    open(P.slot)
                    ed.screen = "projects"
                else ed.arm = "wipe" end
            end
            if btn(L("QUAY LẠI TIMELINE"), "back", -1, bh) then ed.screen = nil end
        end

        local function timeline(sh)
            local dl = imgui.GetWindowDrawList()
            local ar, ag, ab = accent()
            local origin = imgui.GetCursorScreenPos()
            local left = imgui.GetContentRegionAvail().x * 0.14
            local width = imgui.GetContentRegionAvail().x - left
            if not ed.dragging then ed.span = MT.big(duration() + 3, 10) end
            local pps = width / ed.span
            local x0 = origin.x + left
            -- thuoc thoi gian: cham / keo de tua
            local rh = sh * 0.05
            dl:AddText(V(origin.x + 4, origin.y + rh * 0.2), col32(ar, ag, ab, 1), string.format("%.2fs", ed.t))
            imgui.SetCursorScreenPos(V(x0, origin.y))
            imgui.InvisibleButton("##ruler", V(width, rh))
            if imgui.IsItemActive() and not ed.rec then
                ed.t = clamp((imgui.GetIO().MousePos.x - x0) / pps, 0, duration())
                ed.playing = false
            end
            dl:AddRectFilled(V(x0, origin.y), V(x0 + width, origin.y + rh), col32(0.13, 0.15, 0.21, 1), 6)
            local tick = ed.span > 120 and 30 or ed.span > 40 and 10 or ed.span > 15 and 5 or 1
            for s = 0, math.floor(ed.span), tick do
                local x = x0 + s * pps
                dl:AddLine(V(x, origin.y + rh * 0.6), V(x, origin.y + rh), col32(1, 1, 1, 0.45), 1)
                dl:AddText(V(x + 3, origin.y + 1), col32(1, 1, 1, 0.65), s .. "s")
            end
            -- moi bot mot lan
            imgui.SetCursorScreenPos(V(origin.x, origin.y + rh + 6))
            imgui.BeginChild("##lanes", V(0, sh * 0.19), false)
            local cdl = imgui.GetWindowDrawList()
            local top = imgui.GetCursorScreenPos()
            local lh = sh * 0.06
            local dragging = false
            for i, b in ipairs(P.bots) do
                local y = top.y + (i - 1) * (lh + 4)
                imgui.SetCursorScreenPos(V(origin.x, y))
                if btn("Bot " .. i .. (b.on and "" or "  (" .. L("tắt") .. ")"), "lane" .. i, left - 8, lh, ed.sel == i and "on") then ed.sel, ed.arm = i, nil end
                local len = b.rec[#b.rec] and b.rec[#b.rec].c or 0
                local cx, cw = x0 + b.start * pps, MT.big(len * pps, 10)
                cdl:AddRectFilled(V(x0, y), V(x0 + width, y + lh), col32(1, 1, 1, 0.04), 6)
                local color = b == ed.rec and col32(0.9, 0.18, 0.22, 1) or b.on and col32(ar * 0.6, ag * 0.6, ab * 0.6, 1) or col32(0.3, 0.32, 0.38, 1)
                cdl:AddRectFilled(V(cx, y), V(cx + cw, y + lh), color, 8)
                cdl:AddRectFilled(V(cx, y), V(cx + 6, y + lh), col32(1, 1, 1, 0.55), 8)
                if ed.sel == i then cdl:AddRect(V(cx, y), V(cx + cw, y + lh), col32(1, 1, 1, 0.95), 8, 15, 2) end
                cdl:AddText(V(cx + 12, y + lh * 0.2), col32(1, 1, 1, 1), string.format("%.1fs + %.1fs", b.start, len))
                imgui.SetCursorScreenPos(V(cx, y))
                imgui.InvisibleButton("##clip" .. i, V(cw, lh))
                if imgui.IsItemActive() and not ed.rec then     -- keo doan de doi gio bat dau
                    ed.sel, dragging = i, true
                    local d = imgui.GetIO().MouseDelta.x / pps
                    if d ~= 0 then b.start, ed.dirty = MT.big(0, b.start + d), true end
                end
            end
            if #P.bots == 0 then imgui.TextWrapped(T(L("Chưa có bot. Bấm GHI BOT MỚI"))) end
            local px = x0 + ed.t * pps
            local bottom = top.y + MT.big(#P.bots, 1) * (lh + 4)
            cdl:AddLine(V(px, top.y), V(px, bottom), col32(1, 0.3, 0.3, 1), 3)
            imgui.EndChild()
            dl:AddLine(V(px, origin.y), V(px, origin.y + rh), col32(1, 0.3, 0.3, 1), 3)
            dl:AddCircleFilled(V(px, origin.y + rh * 0.5), rh * 0.18, col32(1, 0.3, 0.3, 1), 16)
            ed.dragging = dragging
            if ed.dirty and not dragging then save() end
        end

        local function header(bh)
            local avail = imgui.GetContentRegionAvail().x
            local sq = bh * 0.9
            local dl, p = imgui.GetWindowDrawList(), imgui.GetCursorScreenPos()
            local ar, ag, ab = accent()
            dl:AddRectFilled(V(p.x, p.y + 4), V(p.x + 6, p.y + sq - 4), col32(ar, ag, ab, 1), 3)
            dl:AddText(V(p.x + 16, p.y + sq * 0.08), col32(1, 1, 1, 1), "GFMV  MOVIE MAKER")
            dl:AddText(V(p.x + 16, p.y + sq * 0.54), col32(0.55, 0.6, 0.72, 1), T(P.name) .. string.format("  -  %d%%", math.floor(S * 100 + 0.5)))
            imgui.InvisibleButton("##botmove", V(avail - sq * 4 - 8 * 4, sq))   -- keo thanh tieu de de di chuyen
            if imgui.IsItemActive() then
                local m = imgui.GetIO().MousePos           -- keo theo vi tri ngon tay, khong bi nhay
                ed.grab = ed.grab or { x = m.x - ed.x, y = m.y - ed.y }
                ed.x, ed.y = m.x - ed.grab.x, m.y - ed.grab.y
            else ed.grab = nil end
            imgui.SameLine()
            if btn("-", "small", sq, sq) then setScale(cfg.bot_scale - 0.1); saveCfg() end
            imgui.SameLine()
            if btn("+", "big", sq, sq) then setScale(cfg.bot_scale + 0.1); saveCfg() end
            imgui.SameLine()
            if btn(ed.mini and "[ ]" or "_", "mini", sq, sq) then ed.mini = not ed.mini end
            imgui.SameLine()
            if btn("X", "close", sq, sq, "rec") then MT.botStop() end
        end

        local function body(sh)
            local bh = sh * 0.065
            header(bh)
            if not MT.botUI then return end
            imgui.Separator()
            if ed.screen == "projects" then projects(sh, bh); return end
            local avail = imgui.GetContentRegionAvail().x
            local w4 = (avail - 8 * 3) / 4
            -- hang 1: PHAT (an di khi dang ghi)
            if ed.rec then
                head(L("ĐANG GHI") .. string.format("  %.1fs", MT.big(0, ed.t - ed.rec.start)))
            else
                if btn(L("VỀ ĐẦU"), "home", w4, bh * 1.15) then ed.t, ed.playing = 0, false end
                imgui.SameLine()
                if btn(ed.playing and L("TẠM DỪNG") or L("PHÁT"), "play", w4 * 2 + 8, bh * 1.15, "on") then toggle() end
                imgui.SameLine()
                if btn(L("LẶP LẠI"), "loop", w4, bh * 1.15, ed.loop and "on") then ed.loop = not ed.loop end
            end
            -- hang 2: GHI (rieng, mau do) + PROJECT
            if btn(ed.rec and L("DỪNG GHI") or L("GHI BOT MỚI"), "rec", ed.rec and -1 or w4 * 3 + 16, bh, "rec") then record() end
            if not ed.rec then
                imgui.SameLine()
                if btn(L("PROJECT"), "proj", w4, bh) then ed.screen, ed.nameBuf, ed.arm = "projects", nil, nil end
            end
            if ed.mini then return end
            local w5 = (avail - 8 * 4) / 5
            for k, s in ipairs(SPEEDS) do
                if btn("x" .. s, "spd" .. k, w5, bh * 0.8, ed.speed == s and "on") then ed.speed = s end
                if k < #SPEEDS then imgui.SameLine() end
            end
            imgui.Separator()
            timeline(sh)
            local b = ed.sel and P.bots[ed.sel]
            if b and not ed.rec then
                local w = (avail - 8 * 4) / 5
                if btn("-0.1s", "early", w, bh) then b.start = MT.big(0, b.start - 0.1); save() end
                imgui.SameLine()
                if btn("+0.1s", "late", w, bh) then b.start = b.start + 0.1; save() end
                imgui.SameLine()
                if btn(L("ĐẶT TẠI VẠCH"), "here", w, bh) then b.start = ed.t; save() end
                imgui.SameLine()
                if btn(b.on and L("TẮT BOT") or L("BẬT BOT"), "on", w, bh) then b.on = not b.on; save() end
                imgui.SameLine()
                if btn(ed.arm == "del" and L("BẤM LẦN NỮA") or L("XOÁ BOT"), "del", w, bh, ed.arm == "del" and "rec") then
                    if ed.arm == "del" then
                        drop(b); table.remove(P.bots, ed.sel); ed.sel, ed.arm = nil, nil; save()
                    else ed.arm = "del" end
                end
            end
            -- hang cuoi: goc quay va hieu ung
            imgui.Separator()
            if btn(L("FREE CAM"), "cam", w4, bh, M.camOn and "on") then M.botCam = not M.camOn end
            imgui.SameLine()
            if btn(L("ĐÊM CINEMATIC"), "night", w4, bh, ed.night and "on") then ed.night = not ed.night end
            imgui.SameLine()
            if btn("VHS", "vhs", w4, bh, ed.vhs and "on") then ed.vhs = not ed.vhs end
            imgui.SameLine()
            if btn(L("ẨN UI (QUAY)"), "hide", w4, bh) then ed.hide = true end
            local label = L("Bot xe thật") .. ": " .. L(not cfg.bot_xe and "TẮT" or MT.physReady() and "BẬT" or "BẬT - lái xe vài giây cho mượt")
            if btn(label, "phys", -1, bh, cfg.bot_xe and "on") then cfg.bot_xe = not cfg.bot_xe; saveCfg() end
            if btn(L("Khói + vệt drift") .. ": " .. L(cfg.bot_fx and "BẬT" or "TẮT"), "fx", -1, bh, cfg.bot_fx and "on") then cfg.bot_fx = not cfg.bot_fx; saveCfg() end
        end

        function MT.botDraw()
            if not P then return end
            local io_ = imgui.GetIO()
            local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
            MT.botTrails()
            if ed.vhs then vhs(sw, sh) end
            if ed.rec then                         -- dang ghi: tu an panel, chi con nut dung
                local w, h = sw * 0.17, sh * 0.11
                imgui.SetNextWindowPos(V(sw * 0.415, sh * 0.2), imgui.Cond.Always)
                imgui.SetNextWindowSize(V(w, h), imgui.Cond.Always)
                imgui.PushStyleColor(imgui.Col.WindowBg, V4(0, 0, 0, 0))
                imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V(0, 0))
                imgui.Begin("###gf_botrec", nil, imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize
                    + imgui.WindowFlags.NoMove + imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoSavedSettings)
                ed.rects = { { sw * 0.415, sh * 0.2, w, h } }
                if fonts.menu then imgui.PushFont(fonts.menu) end
                local sec = string.format("  %.1fs", MT.big(0, ed.t - ed.rec.start))
                if btn(T(L("DỪNG GHI")) .. sec, "stoprec", w, h, "rec") then stopRecord() end
                if fonts.menu then imgui.PopFont() end
                imgui.End()
                imgui.PopStyleVar(1)
                imgui.PopStyleColor(1)
                return
            end
            if ed.hide then                        -- chi con mot nut mo de hien lai
                imgui.SetNextWindowPos(V(sw * 0.005, sh * 0.45), imgui.Cond.Always)
                imgui.SetNextWindowSize(V(sh * 0.1, sh * 0.1), imgui.Cond.Always)
                imgui.PushStyleColor(imgui.Col.WindowBg, V4(0, 0, 0, 0))
                imgui.PushStyleColor(imgui.Col.Button, V4(1, 1, 1, 0.08))
                imgui.Begin("###gf_bothide", nil, imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoMove)
                local pos, size = imgui.GetWindowPos(), imgui.GetWindowSize()
                ed.rects = { { pos.x, pos.y, size.x, size.y } }
                if imgui.Button("UI###bt_show", V(-1, -1)) then ed.hide = nil end
                imgui.End()
                imgui.PopStyleColor(2)
                return
            end
            S = clamp(cfg.bot_scale or 1, 0.5, 1.5)
            local mini = ed.mini and ed.screen ~= "projects"
            local ww = MT.small(sw * 0.72 * S, sw * 0.98)
            local wh = MT.small(sh * (mini and 0.32 or 0.82) * S, sh * 0.97)
            if ed.h then wh = MT.small(ed.h, sh * 0.97) end          -- khung om dung noi dung ben trong
            ed.x = clamp(ed.x or sw * 0.14, sw * 0.15 - ww, sw * 0.85)   -- luon chua lai mot phan de keo ve
            ed.y = clamp(ed.y or sh * 0.12, 0, sh * 0.9)
            imgui.SetNextWindowPos(V(ed.x, ed.y), imgui.Cond.Always)
            imgui.SetNextWindowSize(V(ww, wh), imgui.Cond.Always)
            local ar, ag, ab = accent()
            imgui.PushStyleColor(imgui.Col.WindowBg, V4(0.055, 0.065, 0.095, 0.93))
            imgui.PushStyleColor(imgui.Col.Border, V4(ar, ag, ab, 0.7))
            imgui.PushStyleColor(imgui.Col.FrameBg, V4(0.14, 0.16, 0.22, 1))
            imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding, 16)
            imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 2)
            imgui.PushStyleVarFloat(imgui.StyleVar.FrameRounding, 9)
            imgui.PushStyleVarVec2(imgui.StyleVar.ItemSpacing, V(8, 8))
            imgui.PushStyleVarVec2(imgui.StyleVar.WindowMinSize, V(1, 1))
            imgui.Begin("###gf_bot", nil, imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse
                + imgui.WindowFlags.NoMove + imgui.WindowFlags.NoSavedSettings)
            local pos, size = imgui.GetWindowPos(), imgui.GetWindowSize()
            ed.rects = { { pos.x, pos.y, size.x, size.y } }
            if fonts.menu then imgui.PushFont(fonts.menu) end
            imgui.SetWindowFontScale(S)
            local ok, err = pcall(body, sh * S)
            -- tay keo goc phai duoi: phong to / thu nho
            if ok and MT.botUI then
                local g = sh * 0.08 * S
                imgui.Dummy(V(1, g * 0.6))                 -- chua cho cho tay keo, khong de len nut
                ed.h = imgui.GetCursorPosY() + 8
                local cx, cy = pos.x + size.x, pos.y + size.y
                imgui.SetCursorScreenPos(V(cx - g, cy - g))
                imgui.InvisibleButton("##botgrip", V(g, g))
                if imgui.IsItemActive() then
                    local mx = imgui.GetIO().MousePos.x
                    ed.sizing = ed.sizing or { x = mx, s = S }
                    setScale(ed.sizing.s + (mx - ed.sizing.x) / (sw * 0.72))
                elseif ed.sizing then ed.sizing = nil; saveCfg() end
                imgui.GetWindowDrawList():AddTriangleFilled(V(cx - g * 0.75, cy - 4), V(cx - 4, cy - 4), V(cx - 4, cy - g * 0.75), col32(ar, ag, ab, 0.9))
            end
            if fonts.menu then imgui.PopFont() end
            imgui.End()
            imgui.PopStyleVar(5)
            imgui.PopStyleColor(3)
            if not ok then print("[G-FORCE] bot editor: " .. tostring(err)); MT.botStop() end
        end
        end

        function MT.ghostStep()
            MT.smokeSweep()
            local pose
            local r, m = MT.sr, MT.s
            if cfg.sr_ghost and r and r.solo and r.phase == "run" and r.ghost and r.t then
                local g, i = r.ghost, r.gi or 1
                while g[i + 1] and g[i + 1].c <= r.t do i = i + 1 end
                r.gi = i
                local a, b = g[i], g[i + 1]
                if b then                                   -- noi suy cho muot
                    local k = clamp((r.t - a.c) / math.max(b.c - a.c, 0.001), 0, 1)
                    pose = { x = a.x + (b.x - a.x) * k, y = a.y + (b.y - a.y) * k, z = a.z + (b.z - a.z) * k,
                             h = lerpAngle(a.h, b.h, k), q = k < 0.5 and a.q or b.q,
                             st = a.st and b.st and a.st + (b.st - a.st) * k }
                else pose = a end
            elseif cfg.sr_ghost and m and m.practice and m.phase == "run" then
                pose = partnerState()
            end
            local car = myCar()
            if car and cfg.sr_ghost then MT.wheelScan(car) end
            if not pose or not car or not createCar then MT.ghostRemove(); return end
            show(getCarModel(car), pose)
        end
    end

    -- quet nguoi o gan 2 lan/giay (khong quet trong luc ve)
    local function nearStep(now)
        if now < (MT.nearAt or 0) then return end
        MT.nearAt = now + 0.5
        local list = {}
        if type(sampGetCharHandleBySampPlayerId) == "function" then
            local mx, my, mz = getCharCoordinates(PLAYER_PED)
            local all = M.players()
            for _, p in ipairs(all) do
                local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, p.id)
                if ok and found and doesCharExist(ped) then
                    local x, y, z = getCharCoordinates(ped)
                    local d = math.sqrt((x - mx) ^ 2 + (y - my) ^ 2 + (z - mz) ^ 2)
                    if d <= 40 then
                        list[#list + 1] = { id = p.id, name = p.name, ped = ped, d = d, did = knownList()[p.name] }
                    end
                end
            end
            table.sort(list, function(a, b) return a.d < b.d end)
        end
        for i = #list, 13, -1 do list[i] = nil end
        MT.near = list
        if cfg.race_others then
            for _, p in ipairs(list) do if p.did then profile(p.did) end end
        end
    end

    -- nguoi choi bam SAN SANG (nut tren man hinh hoac /d1 ready)
    function MT.pressReady()
        local m = MT.s
        if not m or m.phase ~= "prep" or m.ready or not m.home then return end
        local car = myCar()
        if not car or getDriverOfCar(car) ~= PLAYER_PED then note(L("Bạn phải ngồi trong xe")); return end
        local x, y = getCarCoordinates(car)
        if dist(x, y, m.home.x, m.home.y) > 3 then      -- da chay khoi vach: dua ve, bam lai
            m.placedAt, m.home = nil, nil
            note(L("Xe đã rời vạch, đang đưa về. Hãy bấm SẴN SÀNG lại"))
            return
        end
        m.ready, m.readyAt = true, clockNow()
    end

    -- trong luc dem nguoc: xe lan banh som bi tru diem, cang som tru cang nang
    function MT.watchStart(m, car, now)
        local x, y = getCarCoordinates(car)
        local kmh = getCarSpeed(car) * 3.6
        local moved = dist(x, y, m.home.x, m.home.y)
        if kmh > 3 then m.moveAt = m.moveAt or now
        elseif kmh < 1 and moved < 2 then m.moveAt = nil end
        -- nhich duoi 2 m duoc bo qua; luc den gio thi xet ca xe vua lan banh
        if not m.penalty and (moved > 2 or (now >= m.goAt and moved > 0.5)) then
            local early = m.goAt - (m.moveAt or now)
            if early > 0.3 then
                m.penalty = math.floor(clamp(1 + early, 1, 7) * 10 + 0.5) / 10
                note(string.format(L("Xuất phát sớm %.1f giây: trừ %.1f điểm lượt này"), early, m.penalty))
            end
        end
        -- nho checkpoint da vuot qua truoc gio de luot van hoan thanh duoc
        local p = track.pts[m.cpNext]
        if p and m.cpNext < #track.pts and dist(x, y, p.x, p.y) <= math.max(cfg.race_width * 1.5, 6) then
            m.cpNext = m.cpNext + 1
        end
    end

    local function matchStep()
        local now = clockNow()
        nearStep(now)
        if #MT.out > 0 and now - MT.lastSend >= 1.2 then       -- gian cach de khong bi kick spam
            local q = table.remove(MT.out, 1)
            MT.lastSend = now
            sampSendChat(type(q[1]) == "function" and q[1]() or q[1])
            if q[2] then q[2]() end
        end
        if M.discordId() then profile(DC.id) end
        if MT.s and MT.s.discord then profile(MT.s.discord) end
        local s = MT.searching
        if s then
            if now > s.limit then MT.searching = nil; note(L("Không tìm thấy đối thủ, thử lại sau"))
            elseif not MT.s and now >= s.shout then
                s.shout = now + 12
                MT.seq = (MT.seq or os.time() % 1000) + 1
                MT.out[#MT.out + 1] = { string.format("#GF1 %d SEEK# %d", myId() or -1, MT.seq) }
            end
        end
        if MT.offer and now > MT.offer.limit then MT.offer = nil end
        spawnStep()
        local m = MT.s
        if MT.frozen and not MT.sr and (not m or (m.phase ~= "prep" and m.phase ~= "count")) then freeze(false) end
        if not m then return end
        if m.phase == "wait" and not m.practice and m.lastRes and now - m.resAt > 8 then
            m.resAt = now
            send(m.peer, "RES", m.lastRes)
        end
        if m.phase == "run" and now > (m.moveBy or now) + 300 then MT.cancel(L("quá thời gian chờ")); return end
        if not m.practice and not sampIsPlayerConnected(m.peer) then MT.cancel(L("đối thủ đã thoát"), true); return end
        if (m.phase ~= "run" and now > m.limit) then MT.cancel(L("quá thời gian chờ")); return end
        if m.phase == "prep" then
            if now < m.tpAt then return end
            local car = myCar()
            if not car then
                if not m.asked then
                    m.asked = true
                    MT.out[#MT.out + 1] = { CAR_CMD }
                    note(L("Ngồi vào ghế lái để được đưa về vạch xuất phát"))
                end
                return
            end
            if not m.placedAt then
                if getDriverOfCar(car) ~= PLAYER_PED then return end
                freeze(false)
                place(car, m.role)
                m.placedAt = now
            elseif not m.home then
                if now - m.placedAt > 0.8 then       -- cho xe cham dat roi ghi vi tri xuat phat
                    local x, y = getCarCoordinates(car)
                    m.home = { x = x, y = y }
                end
            elseif not m.ready then
                return                               -- cho nguoi choi bam SAN SANG
            elseif m.practice then
                m.phase, m.goAt = "count", now + 5
            elseif not m.sent then
                m.sent, m.sentAt = true, now
                MT.ask(m.peer, "RDY", m.round .. " ")
            elseif m.sent and m.inviter and m.peerReady == m.round and not m.goSent then
                m.goSent = m.round
                local goAt
                MT.reply(m.peer, "GO", m.round .. " ", function() goAt = goAt or clockNow() + MT.LEAD; return goAt end,
                    m.peerTag, m.peerAt, function()
                        if MT.s == m and m.phase == "prep" then m.phase, m.goAt = "count", goAt end
                    end)
            elseif m.sent and not m.goSent and now - m.sentAt > 3.5 then
                m.sentAt = now
                MT.ask(m.peer, "RDY", m.round .. " ")
            end
        elseif m.phase == "count" then
            local car = myCar()
            if not car then MT.cancel(L("bạn đã rời xe")); return end
            MT.watchStart(m, car, now)
            if now >= m.goAt then
                m.phase, m.goSent, m.moveBy = "run", nil, now + 15
                MT.start(m.role)
                if run then run.next = m.cpNext end
            end
        elseif m.phase == "run" and run and not run.moved and now > m.moveBy then
            MT.cancel(L("không xuất phát"))
        end
    end

    function M.hook()
        local ok, ev = pcall(require, "samp.events")
        if not ok then ok, ev = pcall(require, "lib.samp.events") end
        if not ok then print("[G-FORCE] khong co samp.events: tat ghep tran"); return end
        MT.hooked = true
        local previous = ev.onServerMessage
        function ev.onServerMessage(color, text)
            local id, kind, data = text:match("#GF1 (%d+) (%u+) ?([^#]*)#")
            if id then
                -- bo qua ban sao cua tin minh gui; xu ly o vong lap chinh
                if tonumber(id) and tonumber(id) ~= myId() then M.push("_net", { tonumber(id), kind, data }) end
                return false
            end
            if previous then return previous(color, text) end
        end
        local previousChat = ev.onChatMessage
        function ev.onChatMessage(playerId, text)
            local kind = text:match("#GF1 %d+ (%u+)#")
            if kind == "SEEK" or kind == "SRQ" or kind == "HRQ" then
                if playerId ~= myId() then M.push("_net", { playerId, kind, "" }) end
                return false
            end
            if previousChat then return previousChat(playerId, text) end
        end
    end
    function M.matchInfo()
        local m = MT.s
        if not m then return nil, MT.searching ~= nil end
        return m.phase, MT.searching ~= nil, nick(m.peer), m.track
    end

    local tex = {}
    local function texture(path)
        if tex[path] then return tex[path] end
        if not complete(path) then return nil end
        local ok, t = pcall(imgui.CreateTextureFromFile, path)
        if ok then tex[path] = t; return t end
    end
    -- ten + anh cua acc dang dang nhap (cho man hinh login)
    function M.dcUser()
        local id = M.discordId()
        local u = id and DC.users[id]
        if not u then return nil, nil end
        return u.name, texture(u.png)
    end
    -- anh trang tri: "ten" trong gforce_ui, hoac duong dan day du (driftcam_skins/menu_bg)
    function M.art(key)
        if not key:find("/", 1, true) then key = "gforce_ui/" .. key end
        local base = Asset.root(key:match("^[^/]+")) .. key
        for _, ext in ipairs(key:match("line$") and { ".jpg", ".png" } or { ".png", ".jpg" }) do
            local t = texture(base .. ext)
            if t then return t end
        end
    end
    function M.vsVisible()
        local m, r, now = MT.s, MT.sr, clockNow()
        return (m ~= nil and (m.showUntil or 0) > now)
            or (r ~= nil and not r.solo and r.phase == "prep" and (r.showUntil or 0) > now)
    end
    function M.waiting()
        local m, r = MT.s, MT.sr
        return MT.searching ~= nil or MT.offer ~= nil or MT.rq ~= nil
            or (m ~= nil and (m.phase == "incoming" or m.phase == "invited"))
            or (r ~= nil and not r.solo and (r.phase == "lobby" or r.phase == "invited"))
    end
    -- anh dai dien (hoac chu cai dau)
    local function face(dl, x, y, sz, did, name)
        local u = did and DC.users[did]
        local t = u and texture(u.png)
        local a, b = imgui.ImVec2(x, y), imgui.ImVec2(x + sz, y + sz)
        if t then dl:AddImage(t, a, b, imgui.ImVec2(0, 0), imgui.ImVec2(1, 1), col32(1, 1, 1, 1))
        else
            dl:AddRectFilled(a, b, col32(0.2, 0.2, 0.24, 1), sz * 0.15)
            local font = fonts.menu or imgui.GetFont()
            dl:AddTextFontPtr(font, sz * 0.65, imgui.ImVec2(x + sz * 0.32, y + sz * 0.17), col32(1, 1, 1, 1),
                ((name or "?"):match("%w") or "?"):upper())
        end
    end
    local function didOf(id, name)
        if not sampOn() or id == myId() then return M.discordId() end
        return knownList()[name or nick(id)]
    end
    MT.didOf = didOf
    local function plain(size, x, y, color, str)
        local dl = imgui.GetBackgroundDrawList()
        if not I18N.vn then str = I18N.strip(str) end
        local font = fonts.menu or imgui.GetFont()
        dl:AddTextFontPtr(font, size, imgui.ImVec2(x + 2, y + 2), col32(0, 0, 0, 0.85), str)
        dl:AddTextFontPtr(font, size, imgui.ImVec2(x, y), color, str)
    end
    -- man hinh ghep xong: chinh la bang xep hang trong tran (MT.board), phong to va dat giua man hinh
    local function roster(sw, sh)
        local m, r = MT.s, MT.sr
        local rows, map, laps = {}, "", nil
        local function row(did, name, id, role)
            local u = did and DC.users[did]
            local tag = "ID " .. tostring(id)
            if u and u.name then tag = tag .. "  -  " .. u.name end
            rows[#rows + 1] = { did = did, name = name, tag = tag, value = role or "", me = sampOn() and id == myId() }
        end
        if m then
            map = m.track
            local meId = sampOn() and myId() or 0
            local mine = { M.discordId(), sampOn() and nick(meId) or "Player", meId }
            local peer = { m.discord, nick(m.peer), m.peer }
            local lead = m.role == "lead"
            local first, second = lead and mine or peer, lead and peer or mine      -- so 1 la xe dan
            row(first[1], first[2], first[3], "LEAD")
            row(second[1], second[2], second[3], "CHASE")
        elseif r then
            map, laps = r.track, r.laps
            for _, e in ipairs(M.srRanking()) do
                row(didOf(e.id, e.m.nick), e.m.nick or e.m.name, e.id, e.id == r.hostId and "HOST")
            end
        end
        local info = string.format("%d CP  %d CLIP", #track.pts, #track.clips)
        if laps then info = string.format("%d CP  LAP %d", #track.pts, laps) end

        local dl = imgui.GetBackgroundDrawList()
        dl:AddRectFilled(imgui.ImVec2(0, 0), imgui.ImVec2(sw, sh), col32(0, 0, 0, 0.45))
        local w, rh = sw * 0.46, sh * 0.11
        local h = rh * 0.86 + #rows * (rh + 3)
        MT.board(dl, sw, sh, tostring(map):sub(1, 20), info, rows, (sw - w) / 2, (sh - h) / 2, w, rh)
    end
    local function drawVs()
        local io_ = imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        local F = imgui.WindowFlags
        imgui.SetNextWindowPos(imgui.ImVec2(0, 0))
        imgui.SetNextWindowSize(imgui.ImVec2(sw, sh))
        imgui.Begin("##gf_vs", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
        if fonts.menu then imgui.PushFont(fonts.menu) end
        local ok, err
        ok, err = pcall(roster, sw, sh)
        if fonts.menu then imgui.PopFont() end
        imgui.End()
        if not ok then print("[G-FORCE] vs: " .. tostring(err)) end
    end

    -- khung cho o goc: khong che man hinh, van lai xe duoc
    -- gom noi dung theo trang thai: che do, tieu de, cac o nguoi choi, dong phu, nut
    local function waitInfo()
        local m, r, now = MT.s, MT.sr, clockNow()
        local meName = sampOn() and nick(myId()) or "Player"
        local function who(id, sub)
            return { did = didOf(id), name = nick(id), sub = sub or ("ID " .. id) }
        end
        local mine = { did = M.discordId(), name = meName, sub = L("BẠN") }
        local empty = { empty = true }
        local function clock(t) t = math.max(0, math.floor(t)); return string.format("%d:%02d", math.floor(t / 60), t % 60) end
        local function left(t) return clock(math.ceil(t - now)) end
        if m and m.phase == "incoming" then
            return { mode = "TANDEM BATTLE", title = L("Có lời thách đấu"), rows = { who(m.peer), mine }, time = left(m.limit),
                     info = m.track, buttons = { { "CHẤP NHẬN", "ok", go = true }, { "TỪ CHỐI", "no" } } }
        elseif m and m.phase == "invited" then
            return { mode = "TANDEM BATTLE", title = L("Đang chờ đối thủ trả lời"), rows = { mine, who(m.peer) }, time = left(m.limit),
                     info = m.track, spin = true, buttons = { { "HUỶ", "stop" } } }
        elseif MT.searching then
            return { mode = "TANDEM BATTLE", title = L("Đang tìm đối thủ"), rows = { mine, empty },
                     time = clock(now - MT.searching.since), spin = true, buttons = { { "HUỶ TÌM", "stop" } } }
        elseif r and r.phase == "invited" then
            return { mode = "G-FORCE GRAND PRIX", title = L("Mời bạn đua"), rows = { who(r.hostId, L("chủ phòng")) }, time = left(r.limit),
                     info = string.format(L("%s - %d vòng"), r.track, r.laps),
                     buttons = { { "CHẤP NHẬN", "sraccept", go = true }, { "TỪ CHỐI", "srleave" } } }
        elseif r and r.phase == "lobby" then
            local rows = {}
            for _, e in ipairs(M.srRanking()) do
                rows[#rows + 1] = { did = didOf(e.id, e.m.nick), name = e.m.nick or e.m.name,
                                    sub = e.id == r.hostId and L("chủ phòng") or ("ID " .. e.id) }
            end
            local slots = r.host and (r.hw and 6 or math.floor(clamp(cfg.sr_max, 2, 4) + 0.5)) or math.max(2, #rows)
            while #rows < slots do rows[#rows + 1] = empty end
            local buttons = r.host and { { "BẮT ĐẦU ĐUA", "srstart", go = true }, { "RỜI CUỘC ĐUA", "srleave" } }
                or { { "RỜI CUỘC ĐUA", "srleave" } }
            return { mode = "G-FORCE GRAND PRIX", title = r.host and L("Phòng đua") or L("Chờ chủ phòng bắt đầu"), rows = rows,
                     time = r.startAt and left(r.startAt), info = string.format(L("%s - %d vòng"), r.track, r.laps),
                     spin = true, buttons = buttons }
        elseif MT.rq then
            return { mode = "G-FORCE GRAND PRIX", title = L("Đang tìm đối thủ"), rows = { mine, empty },
                     time = clock(now - MT.rq.since), spin = true, buttons = { { "HUỶ TÌM PHÒNG", "srfindstop" } } }
        elseif MT.offer then
            return { mode = "TANDEM BATTLE", title = L("Đang tìm đối thủ"), rows = { who(MT.offer.id) }, time = left(MT.offer.limit),
                     buttons = { { "VÀO TRẬN", "join", go = true }, { "BỎ QUA", "ignore" } } }
        end
    end

    local function waitBody(info, u, W, H)
        local dl = imgui.GetWindowDrawList()
        local o = imgui.GetCursorScreenPos()
        local now = clockNow()
        local V = imgui.ImVec2
        local ar, ag, ab = cfg.accr, cfg.accg, cfg.accb
        local white, grey, accent = col32(1, 1, 1, 1), col32(0.68, 0.68, 0.74, 1), col32(ar, ag, ab, 1)
        local function put(size, x, y, color, str, maxw, center)
            if not I18N.vn then str = I18N.strip(str) end
            local font = fonts.menu or imgui.GetFont()
            imgui.PushFont(font)
            local w = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
            imgui.PopFont()
            if maxw and w > maxw then size, w = size * maxw / w, maxw end
            dl:AddTextFontPtr(font, size, V(center and (x - w / 2) or x, y), color, str)
        end
        local x, y, pad = o.x, o.y, u * 1.6
        -- nen, vien, vach mau ben trai
        dl:AddRectFilled(V(x, y), V(x + W, y + H), col32(0.05, 0.05, 0.07, 0.86), u * 1.8)
        dl:AddRect(V(x, y), V(x + W, y + H), col32(ar, ag, ab, 0.45), u * 1.8)
        dl:AddRectFilled(V(x, y + u * 2), V(x + u * 0.55, y + u * 7), accent, u * 0.3)
        put(u * 2.1, x + pad, y + u * 1.2, accent, info.mode, W * 0.55)
        put(u * 2.9, x + pad, y + u * 3.8, white, info.title, W - pad * 2)
        if info.time then put(u * 2.4, x + W - pad - u * 6, y + u * 1.1, white, info.time, u * 6) end
        if info.spin then                       -- thanh chay duoi tieu de
            local bw, by = W - pad * 2, y + u * 7.4
            local k = (math.sin(now * 2.6) + 1) / 2
            dl:AddRectFilled(V(x + pad, by), V(x + pad + bw, by + u * 0.35), col32(1, 1, 1, 0.1), u * 0.2)
            dl:AddRectFilled(V(x + pad + bw * 0.7 * k, by), V(x + pad + bw * (0.7 * k + 0.3), by + u * 0.35), accent, u * 0.2)
        end
        local cy = y + u * 8.8
        for _, p in ipairs(info.rows) do
            local av = u * 6.6
            dl:AddRectFilled(V(x + pad * 0.6, cy), V(x + W - pad * 0.6, cy + u * 8), col32(1, 1, 1, p.empty and 0.025 or 0.07), u * 1.2)
            local ax, ay = x + pad, cy + u * 0.7
            if p.empty then
                local pulse = 0.5 + 0.5 * math.sin(now * 4)
                dl:AddCircle(V(ax + av / 2, ay + av / 2), av / 2 - 2, col32(ar, ag, ab, 0.25 + 0.55 * pulse), 24, 2)
                put(u * 3.6, ax + av / 2, ay + av * 0.22, col32(1, 1, 1, 0.3 + 0.4 * pulse), "?", nil, true)
                put(u * 2.3, ax + av + pad, cy + u * 2.8, grey, L("Chỗ trống"), W - av - pad * 3.5)
            else
                face(dl, ax, ay, av, p.did, p.name)
                dl:AddRect(V(ax, ay), V(ax + av, ay + av), col32(ar, ag, ab, 0.9), u * 0.8)
                put(u * 2.7, ax + av + pad, cy + u * 1.1, white, p.name, W - av - pad * 3.5)
                put(u * 2, ax + av + pad, cy + u * 4.7, grey, p.sub, W - av - pad * 3.5)
            end
            cy = cy + u * 9
        end
        if info.info then
            put(u * 2.1, x + W / 2, cy + u * 0.6, grey, info.info, W - pad * 2, true)
            cy = cy + u * 3.8
        end
        local n = #info.buttons
        local bw = (W - pad * 2 - (n - 1) * u) / n
        for i, b in ipairs(info.buttons) do
            local bx, bh = x + pad + (i - 1) * (bw + u), u * 7
            imgui.SetCursorScreenPos(V(bx, cy + u * 0.8))
            if imgui.InvisibleButton("##wait_" .. b[2], V(bw, bh)) then M.push(b[2]) end
            local d = imgui.IsItemActive() and 0.7 or 1
            local fill = b.go and col32(ar * d, ag * d, ab * d, 1) or col32(0.62 * d, 0.13 * d, 0.16 * d, 0.95)
            dl:AddRectFilled(V(bx, cy + u * 0.8), V(bx + bw, cy + u * 0.8 + bh), fill, bh / 2)
            put(u * 2.5, bx + bw / 2, cy + u * 0.8 + bh * 0.3, b.go and col32(0.05, 0.05, 0.06, 1) or white,
                L(b[1]), bw * 0.86, true)
        end
    end

    local function drawWait()
        local io_ = imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        local ok, info = pcall(waitInfo)
        if not ok then print("[G-FORCE] wait: " .. tostring(info)); return end
        if not info then return end
        local u, W = sh * 0.01, sw * 0.27
        local H = u * 8.8 + #info.rows * u * 9 + (info.info and u * 3.8 or 0) + u * 9.4
        if H > sh * 0.94 then u = u * sh * 0.94 / H; H = sh * 0.94 end
        local now = clockNow()                  -- truot vao tu canh phai
        if now - (MT.waitSeen or 0) > 0.3 then MT.waitAt = now end
        MT.waitSeen = now
        local k = clamp((now - MT.waitAt) / 0.25, 0, 1)
        local y = math.max(4, math.min(sh * 0.18, sh - H - 4))
        local F = imgui.WindowFlags
        imgui.SetNextWindowPos(imgui.ImVec2(sw - 8 - W * k * (2 - k), y))
        imgui.SetNextWindowSize(imgui.ImVec2(W, H))
        imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, imgui.ImVec2(0, 0))
        imgui.Begin("##gf_wait", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
        local drawn, err = pcall(waitBody, info, u, W, H)
        imgui.End()
        imgui.PopStyleVar()
        if not drawn then print("[G-FORCE] wait: " .. tostring(err)) end
    end

    -- nut SAN SANG giua man hinh (cua so nho, van lai xe duoc)
    function MT.drawReady()
        local m = MT.s
        if not m then return end
        local io_ = imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        local V, F = imgui.ImVec2, imgui.WindowFlags
        local w, h = sw * 0.24, sh * 0.1
        imgui.SetNextWindowPos(V((sw - w) / 2, sh * 0.62))
        imgui.SetNextWindowSize(V(w, h))
        imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V(0, 0))
        imgui.Begin("##gf_ready", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
        local ok, err = pcall(function()
            local dl, o = imgui.GetWindowDrawList(), imgui.GetCursorScreenPos()
            if imgui.InvisibleButton("##gf_readybtn", V(w, h)) then M.push("ready") end
            local d = imgui.IsItemActive() and 0.7 or 1
            dl:AddRectFilled(o, V(o.x + w, o.y + h), col32(0.13 * d, 0.62 * d, 0.32 * d, 0.95), h / 2)
            local str = L("SẴN SÀNG")
            if not I18N.vn then str = I18N.strip(str) end
            local font = fonts.menu or imgui.GetFont()
            imgui.PushFont(font)
            local size = h * 0.45
            local tw = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
            imgui.PopFont()
            dl:AddTextFontPtr(font, size, V(o.x + (w - tw) / 2, o.y + h * 0.27), col32(1, 1, 1, 1), str)
        end)
        imgui.End()
        imgui.PopStyleVar()
        if not ok then print("[G-FORCE] ready: " .. tostring(err)) end
    end

    -- nut thoat tran: o vuong nho ben trai bang xep hang; phai bam 2 lan de khoi cham nham
    function MT.inMatch()
        local m, r = MT.s, MT.sr
        return (m ~= nil and m.phase ~= "incoming" and m.phase ~= "invited")
            or (r ~= nil and (r.phase == "prep" or r.phase == "count" or r.phase == "run"))
    end
    function MT.drawQuit()
        local io_ = imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        local V, F = imgui.ImVec2, imgui.WindowFlags
        local side = sh * 0.07
        local boardX = sw - sw * 0.2 - sw * 0.012          -- mep trai cua MT.board
        imgui.SetNextWindowPos(V(boardX - side - sw * 0.006, sh * 0.025))
        imgui.SetNextWindowSize(V(side, side))
        imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V(0, 0))
        imgui.PushStyleVarVec2(imgui.StyleVar.WindowMinSize, V(1, 1))
        imgui.Begin("##gf_quit", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
        local ok, err = pcall(function()
            local dl, o = imgui.GetWindowDrawList(), imgui.GetCursorScreenPos()
            local armed = (MT.quitArm or 0) > clockNow()
            if imgui.InvisibleButton("##gf_quitbtn", V(side, side)) then
                if armed then MT.quitArm = nil; M.push("quit") else MT.quitArm = clockNow() + 3 end
            end
            local d = imgui.IsItemActive() and 0.7 or 1
            dl:AddRectFilled(o, V(o.x + side, o.y + side), col32((armed and 0.80 or 0.11) * d, (armed and 0.13 or 0.12) * d, 0.16 * d, armed and 1 or 0.8), side * 0.2)
            local white = col32(1, 1, 1, 1)
            local function center(size, y, str)
                if not I18N.vn then str = I18N.strip(str) end
                local font = fonts.menu or imgui.GetFont()
                imgui.PushFont(font)
                local tw = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
                imgui.PopFont()
                if tw > side * 0.9 then size, tw = size * side * 0.9 / tw, side * 0.9 end
                dl:AddTextFontPtr(font, size, V(o.x + (side - tw) / 2, o.y + y), white, str)
            end
            -- dau X ve bang net, chu nho ben duoi
            local cx, cy, k = o.x + side / 2, o.y + side * 0.37, side * 0.17
            dl:AddLine(V(cx - k, cy - k), V(cx + k, cy + k), white, side * 0.08)
            dl:AddLine(V(cx - k, cy + k), V(cx + k, cy - k), white, side * 0.08)
            center(side * 0.24, side * 0.66, armed and L("CHẮC?") or L("THOÁT"))
        end)
        imgui.End()
        imgui.PopStyleVar(2)
        if not ok then print("[G-FORCE] quit: " .. tostring(err)) end
    end

    -- ---------- ho tro lai: ve checkpoint, bao sai huong, chenh lech thoi gian ----------
    do
        local A = {}
        -- checkpoint tiep theo cua luot dang chay (drift hoac dua), nil neu khong chay
        local function current()
            if run then
                if run.armed then return nil end
                return run.next, nil, run
            end
            local r = MT.sr
            if not r or r.phase ~= "run" then return nil end
            local mine = r.members[sampOn() and myId() or 0]
            if not mine or mine.time or mine.dnf then return nil end
            return mine.next, mine, r
        end
        local function splitFile(r)
            local name = (track.name .. "_" .. r.laps .. "_" .. (trackHash(track.name) or "0")):gsub("[^%w_%-]", "_")
            return mdir() .. "split_" .. name .. ".txt"
        end
        local function readSplits(r)
            local t, f = {}, io.open(splitFile(r), "r")
            if f then
                for line in f:lines() do
                    local k, v = line:match("^(%d+) ([%d%.]+)")
                    if k then t[tonumber(k)] = tonumber(v) end
                end
                f:close()
            end
            return t
        end
        local function writeSplits(r)
            makeDir()
            local f = io.open(splitFile(r), "w")
            if not f then return end
            for k, v in pairs(r.splits) do f:write(string.format("%d %.3f\n", k, v)) end
            f:close()
        end

        -- chay moi khung hinh: ghi moc thoi gian va phat hien di nguoc
        local function update()
            local now = clockNow()
            local r = MT.sr
            if r and r.splits and not r.splitSaved then
                local mine = r.members[sampOn() and myId() or 0]
                if mine and mine.time then
                    r.splitSaved = true
                    r.splits[0] = mine.time                       -- moc 0 = thoi gian ve dich
                    if not r.ref[0] or mine.time < r.ref[0] then writeSplits(r) end
                    if r.ref[0] then A.delta, A.deltaAt = mine.time - r.ref[0], now end
                end
            end
            local nxt, mine, owner = current()
            if not nxt then A.owner, A.wrong = nil, false; return end
            local key = mine and ((mine.lap - 1) * #track.pts + nxt) or nxt
            if A.owner ~= owner then A.owner, A.key, A.minD, A.since, A.delta = owner, key, nil, nil, nil end
            if mine and not owner.splits then owner.splits, owner.ref, owner.splitSaved, A.delta = {}, readSplits(owner), false, nil end
            if key ~= A.key then
                if mine then
                    owner.splits[key] = owner.t
                    if owner.ref[key] then A.delta, A.deltaAt = owner.t - owner.ref[key], now end
                end
                A.key, A.minD, A.since = key, nil, nil
            end
            -- sai huong: dang chay ma xa checkpoint them hon 25 m trong 2 giay
            local car = myCar()
            local p = track.pts[nxt]
            if not car or not p then A.wrong = false; return end
            local x, y = getCarCoordinates(car)
            A.kmh = getCarSpeed(car) * 3.6
            local d = dist(x, y, p.x, p.y)
            if not A.minD or d < A.minD then A.minD = d end
            if d > A.minD + 25 and A.kmh > 15 and d > (A.lastD or d) - 0.01 then A.since = A.since or now
            elseif d < (A.lastD or d) - 0.05 then A.since, A.minD = nil, d end
            A.lastD = d
            A.wrong = A.since ~= nil and now - A.since > 2
        end

        -- o thong bao nho duoi dong ho, chi hien khi can
        local function pill(dl, sw, sh, str, c, alpha)
            if not I18N.vn then str = I18N.strip(str) end
            local font, size = fonts.menu or imgui.GetFont(), sh * 0.042
            imgui.PushFont(font)
            local w = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
            imgui.PopFont()
            local V = imgui.ImVec2
            local bw, bh, y = w + sh * 0.06, sh * 0.062, sh * 0.112
            local x = (sw - bw) / 2
            dl:AddRectFilled(V(x, y), V(x + bw, y + bh), col32(0.02, 0.03, 0.05, 0.75 * alpha), bh / 2)
            dl:AddRect(V(x, y), V(x + bw, y + bh), col32(c[1], c[2], c[3], 0.9 * alpha), bh / 2, 15, 2)
            dl:AddTextFontPtr(font, size, V(x + (bw - w) / 2, y + (bh - size) / 2), col32(c[1], c[2], c[3], alpha), str)
        end
        function MT.assistDraw(dl, sw, sh)
            update()
            local now = clockNow()
            if A.wrong then
                pill(dl, sw, sh, "<<  " .. L("SAI HƯỚNG") .. "  >>", { 1, 0.3, 0.25 }, 0.7 + 0.3 * math.sin(now * 8))
            elseif A.delta and now - A.deltaAt < 2.5 then
                pill(dl, sw, sh, string.format("%+.2f s", A.delta),
                    A.delta <= 0 and { 0.2, 1, 0.55 } or { 1, 0.42, 0.3 }, math.min(1, (2.5 - (now - A.deltaAt)) * 2))
            end
        end

        -- nut chi hien khi xe cham (xoay / ket tuong) hoac di sai huong
        function MT.canRespawn()
            return current() ~= nil and A.owner ~= nil and (A.wrong or (A.kmh or 99) < 30)
                and (A.cool or 0) < clockNow()
        end
        function MT.respawn()
            local nxt, mine, owner = current()
            local car = myCar()
            if not nxt or not car or (A.cool or 0) > clockNow() then return end
            local n = #track.pts
            local last = nxt > 1 and nxt - 1 or n
            local p, q = track.pts[last], track.pts[nxt]
            if not p or not q then return end
            if requestCollision then pcall(requestCollision, p.x, p.y) end
            setCarCoordinates(car, p.x, p.y, p.z + 0.3)
            setCarHeading(car, math.deg(math.atan2(-(q.x - p.x), q.y - p.y)))
            setCarForwardSpeed(car, 0.0)
            A.cool, A.since, A.minD, A.lastD, A.wrong = clockNow() + 5, nil, nil, nil, false
            if not mine then
                owner.resets = (owner.resets or 0) + 1
                owner.peak, owner.top, owner.stallT = 0, 0, 0       -- khong tinh la phanh / rua bo
                note(L("Về checkpoint: bị trừ điểm"))
            elseif owner.hw then
                mine.hp = math.max(mine.hp - 10, 1)
                owner.carHp = nil
                note(L("Về checkpoint: mất 10 máu"))
            else
                owner.t0 = owner.t0 - 5
                note(L("Về checkpoint: cộng 5 giây"))
            end
        end

        function MT.drawRespawn()
            local io_ = imgui.GetIO()
            local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
            local V, F = imgui.ImVec2, imgui.WindowFlags
            local side = sh * 0.085
            local boardX = sw - sw * 0.22 - sw * 0.015
            imgui.SetNextWindowPos(V(boardX - side - sw * 0.006, sh * 0.025 + side + sh * 0.012))
            imgui.SetNextWindowSize(V(side, side))
            imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V(0, 0))
            imgui.PushStyleVarVec2(imgui.StyleVar.WindowMinSize, V(1, 1))
            imgui.Begin("##gf_respawn", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
            local ok, err = pcall(function()
                local dl, o = imgui.GetWindowDrawList(), imgui.GetCursorScreenPos()
                if imgui.InvisibleButton("##gf_respawnbtn", V(side, side)) then M.push("respawn") end
                local d = imgui.IsItemActive() and 0.6 or 1
                local white, gold = col32(d, d, d, 1), col32(1, 0.8, 0.1, d)
                dl:AddRectFilled(o, V(o.x + side, o.y + side), col32(0.02, 0.03, 0.05, 0.85), 4)
                dl:AddRect(o, V(o.x + side, o.y + side), gold, 4, 15, 2)
                -- mui ten vong
                local cx, cy, k = o.x + side / 2, o.y + side * 0.38, side * 0.19
                local prev
                for i = 0, 18 do
                    local a = math.rad(-40 + i * 280 / 18)
                    local pt = V(cx + math.cos(a) * k, cy + math.sin(a) * k)
                    if prev then dl:AddLine(prev, pt, white, side * 0.065) end
                    prev = pt
                end
                local a = math.rad(-40)
                local ex, ey, h = cx + math.cos(a) * k, cy + math.sin(a) * k, side * 0.11
                dl:AddTriangleFilled(V(ex - h, ey), V(ex + h * 0.5, ey - h), V(ex + h * 0.5, ey + h * 0.6), white)
                local font, size = fonts.menu or imgui.GetFont(), side * 0.23
                imgui.PushFont(font)
                local tw = imgui.CalcTextSize("RESET").x * size / imgui.GetFontSize()
                imgui.PopFont()
                dl:AddTextFontPtr(font, size, V(o.x + (side - tw) / 2, o.y + side * 0.69), white, "RESET")
            end)
            imgui.End()
            imgui.PopStyleVar(2)
            if not ok then print("[G-FORCE] respawn: " .. tostring(err)) end
        end
    end

    -- ---------- lenh (chay o luong main) ----------
    local function addPoint(clip)
        if run then note(L("Đang chạy, không sửa track")); return end
        local x, y, z = getCharCoordinates(PLAYER_PED)
        local l = clip and track.clips or track.pts
        l[#l + 1] = { x = x, y = y, z = z }
        track.last, track.dirty = l, true
        note((clip and "Clipping " or L("Điểm line ")) .. #l .. L(" đã đặt"))
    end
    -- o chu nhat theo huong h: toa do doc (a) / ngang (b) cua diem so voi tam
    local function zoneLocal(z, x, y)
        local h = math.rad(z.h)
        local fx, fy = -math.sin(h), math.cos(h)
        return (x - z.x) * fx + (y - z.y) * fy, (x - z.x) * fy - (y - z.y) * fx
    end
    function MT.zoneStep(r, me, ang)
        local h = math.rad(me.h or 0)
        local rx, ry = me.x + math.sin(h) * 2.2, me.y - math.cos(h) * 2.2     -- duoi xe
        for i, z in ipairs(track.zones or {}) do
            local function inside(x, y)
                local a, b = zoneLocal(z, x, y)
                return math.abs(a) <= z.l / 2 and math.abs(b) <= z.w / 2 and math.abs((me.z or z.z) - z.z) < 4
            end
            if z.k ~= "line" and (inside(me.x, me.y) or inside(rx, ry)) then
                if z.k == "cpz" then
                    if ang > 12 then r.zhit = r.zhit or {}; r.zhit[i] = true end
                else
                    r.zban = r.zban or {}
                    if not r.zban[i] then r.zban[i] = true; note(L("Chạm vùng cấm: bị trừ điểm")) end
                end
            end
        end
    end
    function MT.zoneSel()
        local list = track.zones
        if not list or #list == 0 then return nil end
        MT.zsel = clamp(MT.zsel or #list, 1, #list)
        return list[MT.zsel], MT.zsel, #list
    end
    function MT.zoneCmd(a, v)
        if run then note(L("Đang chạy, không sửa track")); return end
        track.zones = track.zones or {}
        local car = myCar()
        local x, y, z, h
        if car then x, y, z = getCarCoordinates(car); h = getCarHeading(car)
        else x, y, z = getCharCoordinates(PLAYER_PED); h = getCharHeading(PLAYER_PED) end
        if a == "zadd" then
            local size = ({ cpz = { 8, 3 }, ban = { 8, 3 }, line = { 12, 0.6 } })[v]
            if not size then return end
            track.zones[#track.zones + 1] = { k = v, x = x, y = y, z = z, h = h, l = size[1], w = size[2] }
            MT.zsel, track.last, track.dirty = #track.zones, track.zones, true
            if v == "line" then
                MT.lineRetry()
                note("Line: BUILD " .. M.up.BUILD .. (M.mapSel and "" or ", thieu module map"))
            end
            return
        end
        local q = MT.zoneSel()
        if not q then return end
        if a == "znear" then
            local best = math.huge
            for i, o in ipairs(track.zones) do
                local d = dist(x, y, o.x, o.y)
                if d < best then best, MT.zsel = d, i end
            end
            return
        elseif a == "znext" then MT.zsel = MT.zsel % #track.zones + 1; return
        elseif a == "zlen" then q.l = clamp(q.l + v, q.k == "line" and 2 or 1, 100)
        elseif a == "zwid" then q.w = clamp(q.w + v * (q.k == "line" and 0.2 or 1), 0.2, 40)
        elseif a == "zrot" then q.h = (q.h + v) % 360
        elseif a == "zmove" then q.x, q.y, q.z, q.h = x, y, z, h
        elseif a == "zdel" then table.remove(track.zones, MT.zsel); MT.zsel = nil
        end
        q.mesh, track.dirty = nil, true
    end
    local LOCKED = { zadd = true, znear = true, znext = true, zlen = true, zwid = true, zrot = true, zmove = true, zdel = true, new = true, add = true, undo = true, bend = true, bendby = true, type = true, setsp = true, clrsp = true, rec = true, save = true, load = true, next = true, solo = true, test = true }
    MT.start = forceStart
    local function exec(a, v)
        if a == "_net" then MT.receive(v[1], v[2], v[3]); return end
        if M.up and M.up.blocks(a) then return end
        if a:sub(1, 2) == "sr" then MT.srCmd(a, v); return end
        if MT.sr and LOCKED[a] then note(L("Đang đua, hãy rời cuộc đua trước")); return end
        if MT.s and LOCKED[a] then note(L("Đang trong trận, gõ /d1 stop để huỷ")); return end
        if a == "new" or a == "load" or a == "next" or a == "save" or a == "test" or a == "solo" then MT.rec = nil end
        if a == "rec" then
            if run then return end
            MT.rec = not MT.rec or nil
            note(MT.rec and L("Đang ghi track: hãy lái từ xuất phát tới đích") or L("Đã dừng ghi (nhớ LƯU TRACK)"))
        elseif a == "new" then
            local name = v
            local custom = M.customMap()
            if not name and custom and custom:match("^[%w_%-]+$") then
                local n, base = 1, custom
                name = base
                while fileExists(trk(name)) do n = n + 1; name = base .. "_" .. n end
            end
            if not name or not name:match("^[%w_%-]+$") then
                local n = 1
                while fileExists(trk("track" .. n)) do n = n + 1 end
                name = "track" .. n
            end
            abort(L("tạo track mới"))
            track = { name = name, pts = {}, clips = {}, map = custom }
            note(L("Track mới: ") .. name)
        elseif a == "zadd" or a == "znear" or a == "znext" or a == "zlen" or a == "zwid" or a == "zrot"
            or a == "zmove" or a == "zdel" then MT.zoneCmd(a, v)
        elseif a == "add" then addPoint(v == "clip")
        elseif a == "undo" then if track.last then table.remove(track.last); track.dirty = true; note(L("Đã xoá điểm vừa đặt")) end
        elseif a == "bend" or a == "bendby" then
            local i, cur = M.nearest()
            local n = tonumber(v)
            if not i then note(L("Cần đặt ít nhất 2 điểm trước")); return end
            if not n then note(L("Dùng /d1 bend <độ>: số dương cong phải, số âm cong trái")); return end
            if a == "bendby" then n = cur + n end
            local p = track.pts[i]
            p.a, p.path = clamp(n, -170, 170), nil
            track.dirty = true
            note(string.format(L("Đoạn %d-%d cong %.0f độ (nhớ LƯU TRACK)"), i - 1, i, p.a))
        elseif a == "setsp" then
            if run or (track.type == "race") ~= (v == "start") then return end
            local car, x, y, z, h = myCar()
            if car then x, y, z = getCarCoordinates(car); h = getCarHeading(car)
            else x, y, z = getCharCoordinates(PLAYER_PED); h = getCharHeading(PLAYER_PED) end
            track.sp = track.sp or {}
            track.sp[v] = { x = x, y = y, z = z, h = h }
            track.dirty = true
            note(string.format(L("Đã đặt spawn %s (nhớ LƯU TRACK)"), v:upper()))
        elseif a == "clrsp" then
            track.sp, track.dirty = {}, true
            note(L("Đã xoá spawn (nhớ LƯU TRACK)"))
        elseif a == "save" then save()
        elseif a == "type" then
            if track.type ~= "race" then track.type, track.hw = "race", nil       -- drift -> dua -> highway
            elseif not track.hw then track.hw = true
            else track.type, track.hw = nil, nil end
            track.dirty = true
            note(L("Đã đổi loại track (nhớ LƯU TRACK)"))
        elseif a == "load" then abort(L("đổi track")); load(v or track.name)
            if track.name == (v or track.name) and M.mapSel then M.mapSel.forTrack(track.name) end
        elseif a == "next" then
            local names = listTracks()
            if v == "race" or v == "drift" then      -- tu menu: chi lat qua track cung loai
                local same = {}
                for _, tn in ipairs(names) do
                    local f = io.open(trk(tn), "r")
                    if f then
                        local isRace = (f:read("*l") or ""):match("^T%s+race") ~= nil
                        f:close()
                        if isRace == (v == "race") then same[#same + 1] = tn end
                    end
                end
                names = same
            end
            if #names == 0 then note(L("Chưa có track nào. Dùng /d1 load <tên>")); return end
            local i = 0
            for k, n in ipairs(names) do if n == track.name then i = k end end
            abort(L("đổi track")); load(names[i % #names + 1])
            if M.mapSel and track.name == names[i % #names + 1] then M.mapSel.forTrack(track.name) end
        elseif a == "list" then note("Track: " .. table.concat(listTracks(), ", "))
        elseif a == "editor" then MT.editor, MT.confirmNew = true, nil
        elseif a == "botedit" then MT.botUI = true
        elseif a == "spawn" then spawnAt(v)
        elseif a == "find" then M.search()
        elseif a == "join" then join()
        elseif a == "practice" then
            if idle() and M.ensureTrack("drift")
                and not (M.mapSel and M.mapSel.forTrack(track.name, function() M.push(a, v) end)) then practice() end
        elseif a == "mapfor" then if idle() and #listTracks() > 0 then M.ensureTrack(v) end
        elseif a == "test" then
            if not (M.mapSel and M.mapSel.forTrack(track.name, function() M.push(a, v) end)) then start("solo") end
        elseif a == "layout" then MT.layout = true
        elseif a == "share" then shareCard()
        elseif a == "unstuck" then
            if MT.s then MT.cancel(L("bạn đã dừng")) end
            if MT.sr then MT.srCmd("srleave") end
            freeze(false)
            local car = myCar()
            if car then
                local x, y, z = getCarCoordinates(car)
                setCarCoordinates(car, x, y, z + 1.0)
                setCarForwardSpeed(car, 0.1)
            end
        elseif a == "ignore" then MT.offer = nil
        elseif a == "rs_exit" or a == "rs_again" then
            local rs, r = MT.rs, MT.sr
            if not rs then return end
            MT.rs, result = nil, nil
            if rs.race then
                if r and r.phase == "done" then
                    if r.solo then MT.sr = nil
                    else
                        r.phase = "lobby"
                        for _, m in pairs(r.members) do m.time, m.dnf, m.next, m.lap = nil, nil, 2, 1 end
                    end
                end
                if a == "rs_exit" then
                    if MT.sr then MT.srCmd("srleave") end
                elseif not MT.sr then MT.srCmd("srsolo")
                elseif MT.sr.host then MT.srCmd("srstart") end
            elseif a == "rs_again" then M.push(rs.again[1], rs.again[2]) end
        elseif a == "" or a == "menu" then MT.panel, MT.picker, MT.maps, MT.editor, MT.rs = true, false, false, false, nil
        elseif a == "vs" then
            if not MT.s then MT.searching, MT.offer = nil, nil end
            invite(tonumber(v))
        elseif a == "ok" then accept()
        elseif a == "ready" then MT.pressReady()
        elseif a == "no" then
            if MT.s and MT.s.phase == "incoming" then send(MT.s.peer, "NO", "DENY"); MT.cancel(L("bạn từ chối"), true) end
        elseif a == "solo" then
            if idle() and M.ensureTrack("drift")
                and not (M.mapSel and M.mapSel.forTrack(track.name, function() M.push(a, v) end)) then start(a) end
        elseif a == "stop" then MT.searching = nil; abort(L("bạn đã dừng")); result, MT.rs = nil, nil
        elseif a == "respawn" then MT.respawn()
        elseif a == "quit" then
            if MT.s then MT.cancel(L("bạn đã thoát trận")) end
            if MT.sr then MT.srCmd("srleave") end
            freeze(false)
            result, MT.rs = nil, nil
        elseif a == "report" then            -- chi gui chat khi nguoi choi bam
            if not result or not sampSendChat then note(L("Chưa có kết quả")); return end
            local s
            if result.mode == "solo" then s = I18N.strip(string.format(L("[D1] %s: %.1f điểm"), track.name, result.score))
            else s = I18N.strip(string.format(L("[D1] %s %s: %.1f/10 | tổng %.1f (%d lượt)"), track.name,
                    result.mode, math.min(result.rank, 10), battle.total, battle.runs)) end
            sampSendChat(s)
        else note("/d1 new|add|clip|undo|bend <do>|save|load|list|find|vs <id>|ok|no|ready|solo|stop|report") end
    end
    function M.push(a, v) M.req[#M.req + 1] = { a, v } end
    function M.command(arg)
        local a, v = (arg or ""):match("^(%S*)%s*(%S*)")
        if v == "" then v = nil end
        if a == "clip" then a, v = "add", "clip" end
        M.push(a, v)
    end

    -- ---------- nhac tran: gforce_music/wait (cho tran) va gforce_music/race (dang dau) ----------
    do
        local ROOT = Asset.root("gforce_music") .. "gforce_music/"
        local EXT = { mp3 = true, ogg = true, wav = true }
        local MAX_MB = 12                 -- bo qua file qua nang
        local cur, last, skipped, made = nil, {}, {}, false

        local function makeFolders()
            made = true
            pcall(function()
                local ok, lfs = pcall(require, "lfs")
                local mk = (ok and lfs and lfs.mkdir) or createDirectory
                if mk then mk(ROOT); mk(ROOT .. "wait"); mk(ROOT .. "race") end
            end)
        end
        local function usable(path)
            local f = io.open(path, "rb")
            if not f then return false end
            local size = f:seek("end") or 0
            f:close()
            if size > MAX_MB * 1048576 then
                if not skipped[path] then
                    skipped[path] = true
                    note(string.format(L("Bỏ qua nhạc quá nặng (trên %d MB): "), MAX_MB) .. path:match("[^/]+$"))
                end
                return false
            end
            return size > 0
        end
        local function scan(folder)
            local dir, list = ROOT .. folder .. "/", {}
            local ok, lfs = pcall(require, "lfs")
            if ok and lfs then
                pcall(function()
                    for e in lfs.dir(dir) do             -- nhan moi ten file
                        local ext = e:match("%.(%w+)$")
                        if ext and EXT[ext:lower()] and usable(dir .. e) then list[#list + 1] = dir .. e end
                    end
                end)
            else                                          -- khong co lfs: chi doan duoc 1..20
                for i = 1, 20 do
                    for ext in pairs(EXT) do
                        local p = dir .. i .. "." .. ext
                        if usable(p) then list[#list + 1] = p end
                    end
                end
            end
            return list
        end
        function MT.musicStop()
            if not cur then return end
            if cur.stream then
                pcall(setAudioStreamState, cur.stream, 0)
                if releaseAudioStream then pcall(releaseAudioStream, cur.stream) end
            end
            cur = nil
        end
        local function start(kind)
            cur = { kind = kind, vol = 0, at = clockNow() }
            local list = scan(kind)
            if #list == 0 then return end                 -- thu muc trong: thu lai sau
            local i = math.random(#list)
            if #list > 1 and list[i] == last[kind] then i = i % #list + 1 end
            last[kind] = list[i]
            local ok, h = pcall(loadAudioStream, list[i])
            if ok and h then
                cur.stream = h
                pcall(setAudioStreamVolume, h, 0)
                pcall(setAudioStreamState, h, 1)
            end
        end
        local function wanted()
            local m, r = MT.s, MT.sr
            if (m and (m.phase == "prep" or m.phase == "count" or m.phase == "run" or m.phase == "wait"))
                or (r and (r.phase == "prep" or r.phase == "count" or r.phase == "run")) or run then return "race" end
            if MT.searching or MT.rq or (m and (m.phase == "incoming" or m.phase == "invited"))
                or (r and (r.phase == "lobby" or r.phase == "invited")) then return "wait" end
        end
        -- hold: dang mo panel co nhac / intro / AFK thi nhuong tieng
        function MT.musicStep(dt, hold)
            if type(loadAudioStream) ~= "function" then return end
            if not made then makeFolders() end
            local kind = cfg.race_music and wanted() or nil
            if cur and cur.kind ~= kind then              -- nho dan roi doi
                cur.vol = cur.vol - dt * 1.2
                if not cur.stream or cur.vol <= 0 or gamePaused() then MT.musicStop()
                else pcall(setAudioStreamVolume, cur.stream, cur.vol) end
                return
            end
            if not kind then return end
            if not cur then start(kind); return end
            if not cur.stream then
                if clockNow() - cur.at > 5 then cur = nil end
                return
            end
            local state = getAudioStreamState(cur.stream)
            if gamePaused() or hold then
                if state == 1 then pcall(setAudioStreamState, cur.stream, 2) end
                return
            end
            if state == 2 then pcall(setAudioStreamState, cur.stream, 3)
            elseif state ~= 1 and clockNow() - cur.at > 1.5 then MT.musicStop(); return end   -- het bai: bai khac
            cur.vol = math.min(cur.vol + dt * 0.6, clamp(cfg.race_musicvol, 0, 1))
            pcall(setAudioStreamVolume, cur.stream, cur.vol)
        end
    end

    -- ---------- cap nhat tu GitHub ----------
    do
        local U = { BUILD = 19, latest = 19, log = "", status = "", busy = false }   -- TANG BUILD moi ban moi
        M.up = U
        U.PRIVATE = false     -- ban rieng: chi ghi de khi ban tu bam CAP NHAT (ban phat hanh: false)
        local RAW = "https://raw.githubusercontent.com/gforceimnotthedev/GforceProject/main/"
        local ROOT = getWorkingDirectory() .. "/"
        local CACHE, TMP = ROOT .. "gforce_update.txt", ROOT .. "gforce_update.tmp"
        local TREE = "https://api.github.com/repos/gforceimnotthedev/GforceProject/git/trees/main?recursive=1"
        local STATE = ROOT .. "gforce_files.txt"      -- ghi lai file da tai (sha + duong dan)
        local FOLDERS = { gforce_handling = true, driftcam_music = true, driftcam_skins = true, StreetAmbient = true,
                          gforce_music = true, intro_screen = true, gforce_tracks = true, gforce_ui = true }
        local BLOCK = { vs = true, find = true, join = true, ok = true, srfind = true, srroom = true,
                        srinv = true, sraccept = true, srstart = true }

        local function read(p) local f = io.open(p, "rb"); if not f then return nil end
            local s = f:read("*a"); f:close(); return s end
        local function write(p, s) local f = io.open(p, "wb"); if not f then return false end
            local ok = f:write(s); f:close(); return ok ~= nil end
        local LOG = ROOT .. "gforce_changelog.txt"
        U.latest = math.max(tonumber(read(CACHE)) or 0, U.BUILD)
        U.log = read(LOG) or ""

        function U.locked() return U.latest - U.BUILD >= 3 end   -- cham tu 3 ban: khoa battle
        function U.blocks(a)
            if not (U.locked() and BLOCK[a]) then return false end
            note(L("Bản quá cũ, hãy CẬP NHẬT để chơi battle"))
            return true
        end

        local function download(url, path, useReq)
            os.remove(path)
            url = url .. (url:find("?", 1, true) and "&" or "?") .. "t=" .. os.time()
            if downloadUrlToFile and not useReq then pcall(downloadUrlToFile, url, path); return end
            pcall(function()
                local res = require("requests").get(url, { headers = { ["User-Agent"] = "GForce" } })
                if res.status_code == 200 then write(path, res.text) end
            end)
        end
        -- cho toi khi test(noi dung) tra ve ket qua
        local slow = false     -- downloadUrlToFile khong chay: lan sau dung requests luon cho file nho
        local function try(url, test, seconds, size)
            download(url, TMP, slow and size and size < 300000)
            for i = 1, seconds * 5 do
                wait(200)
                local s = read(TMP)
                local r = s and test(s)
                if r then os.remove(TMP); return r end
                if i == 15 and not s then slow = true; download(url, TMP, true) end
            end
            os.remove(TMP)
        end
        local function get(url, test, seconds, size, tries)    -- mang chap chon: thu lai
            for n = 1, tries or 3 do
                local r = try(url, test, seconds, size)
                if r then return r end
                if n < (tries or 3) then wait(1000 * n) end
            end
        end

        -- danh sach file trong repo (khong can zip)
        local function wanted(name)
            return (name == "gforce.lua" or FOLDERS[name:match("^([^/]+)/") or ""])
                and not name:find("..", 1, true) and not name:find("\\", 1, true)
        end
        local function parseTree(s)
            if not s:match('"truncated"%s*:%s*%a+%s*}%s*$') then return nil end   -- chua tai xong
            local list = {}
            for obj in s:gmatch("{[^{}]*}") do
                local name = obj:match('"path"%s*:%s*"([^"]*)"')
                local sha = obj:match('"sha"%s*:%s*"(%x+)"')
                local size = tonumber(obj:match('"size"%s*:%s*(%d+)'))
                if name and sha and size and obj:match('"type"%s*:%s*"blob"')
                    and wanted(name) then
                    list[#list + 1] = { name = name, sha = sha, size = size }
                end
            end
            return list
        end

        -- du phong khi api.github.com bi gioi han luot: manifest.txt moi dong "sha size duong_dan", ket thuc "END"
        local function parseManifest(s)
            if not s:match("\nEND%s*$") then return nil end
            local list = {}
            for sha, size, name in s:gmatch("(%x+) (%d+) ([^\r\n]+)") do
                if wanted(name) then list[#list + 1] = { name = name, sha = sha, size = tonumber(size) } end
            end
            return list
        end

        local function encode(p)
            return (p:gsub("[^%w%-%._~/]", function(c) return string.format("%%%02X", c:byte()) end))
        end

        local function mkdirs(path)
            local ok, lfs = pcall(require, "lfs")
            local mk = (ok and lfs and lfs.mkdir) or createDirectory
            local cur = ROOT
            for part in path:gmatch("([^/]+)/") do cur = cur .. part; if mk then pcall(mk, cur) end; cur = cur .. "/" end
        end
        -- chi tai file moi hoac da doi; gforce.lua chi tai khi co ban moi
        local function fetch(list, newer)
            local old = {}
            for sha, name in (read(STATE) or ""):gmatch("(%x+) ([^\r\n]+)") do old[name] = sha end
            local files, state, hasLua = {}, {}, false
            table.sort(list, function(a, b) return a.size < b.size end)   -- track va file nho ve truoc
            local todo, total, got = {}, 0, 0
            for _, f in ipairs(list) do
                local need
                if f.name == "gforce.lua" then
                    need, hasLua = newer, true
                else
                    local cur = read(ROOT .. f.name)
                    need = not cur or #cur ~= f.size or (old[f.name] ~= nil and old[f.name] ~= f.sha)
                    if not need then state[#state + 1] = f.sha .. " " .. f.name end
                end
                if need then todo[#todo + 1] = f; total = total + f.size end
            end
            for n, f in ipairs(todo) do
                do
                    U.progress = got / math.max(total, 1)
                    U.status = string.format("%s %d%% (%d/%d, %.1f MB)  %s", L("Đang tải..."), U.progress * 100, n, #todo,
                        total / 1048576, f.name)
                    got = got + f.size
                    local data = ""
                    if f.size > 0 then
                        local r = get(RAW .. encode(f.name), function(s)
                            if #s == f.size then return { s } end
                        end, 180, f.size)
                        if not r then return nil, f.name end
                        data = r[1]
                    end
                    if f.name == "gforce.lua" then
                        files[#files + 1] = { name = f.name, data = data }
                    else                       -- luu ngay: loi giua chung thi lan sau tai tiep
                        mkdirs(f.name)
                        if not write(ROOT .. f.name, data) then return nil, f.name end
                        state[#state + 1] = f.sha .. " " .. f.name
                        old[f.name] = f.sha    -- giu lai sha cua cac file chua toi luot
                        local partial = {}
                        for name, sha in pairs(old) do partial[#partial + 1] = sha .. " " .. name end
                        write(STATE, table.concat(partial, "\n"))
                        data = nil
                    end
                end
            end
            if newer and not hasLua then return nil, L("thiếu gforce.lua trên GitHub") end
            return files, nil, table.concat(state, "\n")
        end

        local function install(files)
            local script, code = thisScript().path, nil
            for _, f in ipairs(files) do if f.name == "gforce.lua" then code = f.data end end
            if code and (tonumber(code:match("local U = { BUILD = (%d+)")) or 0) < U.BUILD then
                return false, "gforce.lua tren GitHub cu hon ban dang dung"
            end
            if code and not loadstring(code) then return false, L("file lua trong zip bị lỗi") end
            table.sort(files, function(a, b) return a.name ~= "gforce.lua" and b.name == "gforce.lua" end)  -- lua chep sau cung
            local done = {}
            for _, f in ipairs(files) do
                local path = f.name == "gforce.lua" and script or ROOT .. f.name
                if f.name ~= "gforce.lua" then mkdirs(f.name) end
                local old = read(path)
                if old then write(path .. ".bak", old) end
                done[#done + 1] = { path, old }
                -- ghi ra file tam roi doi ten: tat game giua chung khong lam hong file dang dung
                local tmp = path .. ".new"
                local okw = write(tmp, f.data) and read(tmp) == f.data
                if okw and not os.rename(tmp, path) then okw = write(path, f.data) end
                os.remove(tmp)
                if not okw then
                    for _, d in ipairs(done) do if d[2] then write(d[1], d[2]) else os.remove(d[1]) end end
                    return false, L("không ghi được ") .. f.name
                end
            end
            return true
        end

        local function busyMatch() return MT.s or MT.sr or run end

        function U.check(install_after)
            if U.busy then return end
            if install_after and busyMatch() then note(L("Đang trong trận, cập nhật sau")); return end
            U.busy, U.status, U.installing = true, L("Đang kiểm tra..."), install_after or nil
            local function job()
                slow = false               -- thu lai thi dung lai cach tai binh thuong
                local info = get(RAW .. "version.json", function(s)
                    return s:match("}%s*$") and { build = tonumber(s:match('"build"%s*:%s*(%d+)')),
                        data = tonumber(s:match('"data"%s*:%s*(%d+)')) }
                end, 20)
                if not info or not info.build then U.busy, U.status = false, L("Không kết nối được GitHub"); return end
                U.latest = info.build
                write(CACHE, tostring(U.latest))
                local prev                                 -- doi file tai xong (noi dung khong doi nua)
                local log = get(RAW .. "changelog.txt", function(s)
                    if s == prev then return s end
                    prev = s
                end, 8)
                if log then U.log = log:gsub("^\239\187\191", ""); write(LOG, U.log) end
                local newer = U.latest > U.BUILD
                if newer and not install_after then
                    U.busy, U.status = false, L("Có bản mới: %d"):format(U.latest); note(U.status); return
                end
                if U.PRIVATE and not newer then U.busy, U.status = false, L("Đang là bản mới nhất"); return end
                -- version.json co "data": tang so nay de may nguoi choi tu tai anh / track / nhac moi
                local tag = info.data and ("DATA " .. info.data) or "DONE"
                local synced = ((read(STATE) or "") .. "\n"):find(tag .. "\n", 1, true)
                -- lan dau chay (chua co STATE) thi tu tai du cac thu muc
                if U.latest < U.BUILD or (not newer and not install_after and synced) or busyMatch() then
                    U.busy, U.status = false, L("Đang là bản mới nhất"); return
                end
                local list = get(TREE, parseTree, 30, nil, 1) or get(RAW .. "manifest.txt", parseManifest, 30)
                local files, err, state
                if list then files, err, state = fetch(list, newer) end
                if files and newer then
                    for _, f in ipairs(files) do
                        if f.name == "gforce.lua" and (tonumber(f.data:match("local U = { BUILD = (%d+)")) or 0) < U.latest then
                            files, err = nil, L("gforce.lua trên GitHub cũ hơn version.json")
                        end
                    end
                end
                local ok = files and not busyMatch()
                if ok and #files > 0 then ok, err = install(files) end
                U.busy = false
                if not ok then U.status = L("Cập nhật lỗi: %s"):format(err or L("chưa tải được / đang trong trận")); note(U.status); return end
                write(STATE, state .. "\nDONE" .. (info.data and ("\nDATA " .. info.data) or ""))
                if #files == 0 then U.status = L("Đang là bản mới nhất"); return end
                note(L("Cập nhật xong, đang nạp lại..."))
                wait(1000)
                thisScript():reload()
            end
            lua_thread.create(function()
                local ok, err = pcall(job)     -- LuaJIT cho phep wait() ben trong pcall
                if not ok then
                    U.busy, U.status = false, L("Cập nhật lỗi: %s"):format(tostring(err):sub(1, 120))
                    print("[G-FORCE] update: " .. tostring(err))
                end
            end)
        end
    end

    function M.update(dt, hold)
        if not gamePaused() and MT.lineStep then
            local ok, err = pcall(MT.lineStep)
            if not ok then MT.lineStep = nil; print("[G-FORCE] line: " .. tostring(err)); note("Line 3D loi: " .. tostring(err):sub(-90)) end
        end
        if not gamePaused() and MT.zoneShadows then
            local ok, err = pcall(MT.zoneShadows)
            if not ok then MT.zoneShadows = nil; print("[G-FORCE] zone: " .. tostring(err)) end
        end
        if not gamePaused() then                  -- Movie maker chay truoc: buoc khac loi cung khong chan viec ghi / phat
            local ok, err = pcall(MT.botStep, dt)
            if not ok then MT.botError(err) end
        end
        if not M.up.checked and sampOn() then M.up.checked = true; M.up.check(false) end
        MT.musicStep(dt, hold)
        while #M.req > 0 do
            local q = table.remove(M.req, 1)
            exec(q[1], q[2])
        end
        if M.discordId() then profile(M.discordId()) end     -- tai ho so ngay tu man hinh login
        if sampOn() then matchStep() end
        prox = nil
        if partner and cfg.race_prox and myCar() then
            local o = partnerState()
            if o then
                local me = carState(myCar())
                local d = dist(me.x, me.y, o.x, o.y)
                if d <= 40 and math.abs(me.z - o.z) < 6 then prox = d end
            end
        end
        if MT.rec and not run and not MT.s and not MT.sr and myCar() then
            local x, y, z = getCarCoordinates(myCar())
            local last = track.pts[#track.pts]
            local d = last and dist(last.x, last.y, x, y)
            if d and d > 150 then
                MT.rec = nil
                note(L("Dừng ghi: ở quá xa điểm trước"))
            elseif not d or d >= 30 then
                track.pts[#track.pts + 1] = { x = x, y = y, z = z }
                track.last, track.dirty = track.pts, true
            end
        end
        if run and not gamePaused() then step(dt) end
        MT.srStep()
        MT.ghostStep()
        MT.hudStep()
    end

    -- an HUD goc + ban do khi dang trong tran (nut cam ung van giu)
    function MT.gameHud(show)
        if type(displayHud) == "function" then displayHud(show) end
        if type(displayRadar) == "function" then displayRadar(show) end
        MT.hudOff = not show
    end
    function MT.hudStep()
        local m, r = MT.s, MT.sr
        local busy = (run and not run.armed)
            or (m and (m.phase == "prep" or m.phase == "count" or m.phase == "run" or m.phase == "wait"))
            or (r and (r.phase == "prep" or r.phase == "count" or r.phase == "run"))
        if busy then MT.gameHud(false) elseif MT.hudOff then MT.gameHud(true) end
    end

    -- ---------- ve ----------
    local function label(dl, size, x, y, color, s)
        if not I18N.vn then s = I18N.strip(s) end
        local font = fonts.menu or imgui.GetFont()
        imgui.PushFont(font)
        local w = imgui.CalcTextSize(s).x * size / imgui.GetFontSize()
        imgui.PopFont()
        dl:AddTextFontPtr(font, size, imgui.ImVec2(x - w / 2 + 2, y + 2), col32(0, 0, 0, 0.8), s)
        dl:AddTextFontPtr(font, size, imgui.ImVec2(x - w / 2, y), color, s)
    end
    -- ---------- HUD dem nguoc: den xuat phat + vong tron + chu trang ----------
    function MT.countdown(dl, sw, sh, remain, sub)
        local V = imgui.ImVec2
        local cx, cy, R = sw / 2, sh * 0.36, sh * 0.125
        local go = remain <= 0
        local n = math.max(1, math.ceil(remain))
        local frac = go and 1 or clamp(n - remain, 0, 1)          -- phan giay da troi qua
        local white = col32(1, 1, 1, 1)
        local accent = go and col32(0.2, 1, 0.55, 1) or col32(cfg.bd_r, cfg.bd_g, cfg.bd_b, 1)
        -- 3 den xuat phat
        local lit = go and 3 or (remain <= 3 and 4 - n or 0)
        for i = 1, 3 do
            local x, y = cx + (i - 2) * sh * 0.07, cy - R - sh * 0.05
            dl:AddCircleFilled(V(x, y), sh * 0.026, col32(0.02, 0.03, 0.05, 0.85), 32)
            local c = col32(1, 1, 1, 0.12)
            if i <= lit then
                c = go and accent or col32(1, 0.22, 0.18, 1)
                dl:AddCircleFilled(V(x, y), sh * 0.027, go and col32(0.2, 1, 0.55, 0.3) or col32(1, 0.22, 0.18, 0.3), 32)
            end
            dl:AddCircleFilled(V(x, y), sh * 0.018, c, 32)
        end
        -- dia tron + vong chay theo tung giay
        dl:AddCircleFilled(V(cx, cy), R, col32(0.02, 0.03, 0.05, 0.72), 64)
        local seg = 72
        for i = 0, seg - 1 do
            local a1 = -math.pi / 2 + i / seg * math.pi * 2
            local a2 = -math.pi / 2 + (i + 1.15) / seg * math.pi * 2
            local r = R * 0.9
            dl:AddLine(V(cx + math.cos(a1) * r, cy + math.sin(a1) * r), V(cx + math.cos(a2) * r, cy + math.sin(a2) * r),
                (go or i / seg < frac) and accent or col32(1, 1, 1, 0.14), sh * 0.009)
        end
        -- so dem (nay nhe moi giay)
        local pop = go and 1 or 1 + 0.3 * (1 - clamp(frac / 0.2, 0, 1))
        if go or remain <= 3 then
            local str, size = go and "GO!" or tostring(n), (go and sh * 0.11 or sh * 0.17) * pop
            local font = fonts.hud or fonts.menu or imgui.GetFont()
            imgui.PushFont(font)
            local t = imgui.CalcTextSize(str)
            local k = size / imgui.GetFontSize()
            imgui.PopFont()
            local x, y = cx - t.x * k / 2, cy - t.y * k / 2
            dl:AddTextFontPtr(font, size, V(x + 3, y + 3), col32(0, 0, 0, 0.6), str)
            dl:AddTextFontPtr(font, size, V(x, y), white, str)
        else
            label(dl, sh * 0.042, cx, cy - sh * 0.022, white, L("SẴN SÀNG"))
        end
        -- the chu ben duoi
        local y = cy + R + sh * 0.025
        local function pill(py, w, h, str, size, line)
            dl:AddRectFilled(V(cx - w / 2, py), V(cx + w / 2, py + h), col32(0.02, 0.03, 0.05, 0.78), h / 2)
            if line then dl:AddRectFilled(V(cx - w * 0.18, py + h - 4), V(cx + w * 0.18, py + h), accent, 2) end
            label(dl, size, cx, py + (h - size) / 2 - 2, white, str)
        end
        local head = go and L("XUẤT PHÁT!") or (remain <= 3 and L("SẴN SÀNG") or L("Sắp xuất phát"))
        pill(y, sh * 0.5, sh * 0.075, head, sh * 0.042, true)
        if sub then pill(y + sh * 0.09, sh * 0.44, sh * 0.048, sub, sh * 0.028) end
    end

    local function screen(p, z)
        z = z or groundZ(p)
        if not isPointOnScreen(p.x, p.y, z, 1.0) then return nil end
        local x, y = convert3DCoordsToScreen(p.x, p.y, z)
        return x and imgui.ImVec2(x, y)
    end
    function M.preview() M.previewUntil = clockNow() + 0.25 end
    local function previewing() return (M.previewUntil or 0) > clockNow() end
    local function phaseText(m)
        if m.phase == "prep" then return m.ready and L("Chờ đối thủ sẵn sàng") or (m.home and L("Bấm nút SẴN SÀNG")) or L("Đang về vạch xuất phát")
        elseif m.phase == "count" then return L("Sắp xuất phát")
        elseif m.phase == "run" then return L("Đang đấu")
        elseif m.phase == "wait" then return L("Chờ kết quả đối thủ") end
    end
    -- mot the nguoi choi: chi pfp + chu (khong nen). flip = pfp nam ben phai
    -- at = { x, y, scale }: ve lam nametag, day the nam tai (x, y)
    local function playerCard(dl, sw, sh, px, py, flip, size, title, name, did, sub, status, at, avoid)
        local u = did and DC.users[did]
        local k = sh * clamp(size, 0.5, 1.6)
        if at then k = k * 0.6 * at.scale end
        local w, h = k * 0.52, k * 0.15
        local x = math.max(0, sw - w) * clamp(px, 0, 100) / 100
        local y = math.max(0, sh - h) * clamp(py, 0, 100) / 100
        if at then x, y = at.x - w / 2, at.y - h end
        local function hits()
            return avoid and x < avoid.x + avoid.w and avoid.x < x + w and y < avoid.y + avoid.h and avoid.y < y + h
        end
        if hits() then
            -- trung the cua minh: chuyen sang phia doi dien, khong duoc thi xep duoi / tren
            if not at then x = (avoid.x + avoid.w / 2 < sw / 2) and (sw - w) or 0 end
            if hits() then
                y = avoid.y + avoid.h + h * 0.1
                if y + h > sh then y = avoid.y - h - h * 0.1 end
            end
        end
        local white, gold, grey = col32(1, 1, 1, 1), col32(1, 0.75, 0.2, 1), col32(0.82, 0.82, 0.86, 1)
        local black = col32(0, 0, 0, 0.9)
        local pad = h * 0.1
        local side = h - pad * 2
        local ax = flip and (x + w - pad - side) or (x + pad)
        local a, b = imgui.ImVec2(ax, y + pad), imgui.ImVec2(ax + side, y + pad + side)
        local room = w - side - pad * 3.5
        local function put(fs, row, color, str)
            if not I18N.vn then str = I18N.strip(str) end
            local font = fonts.menu or imgui.GetFont()
            imgui.PushFont(font)
            local tw = imgui.CalcTextSize(str).x * fs / imgui.GetFontSize()
            imgui.PopFont()
            if tw > room then fs, tw = fs * room / tw, room end
            local tx = flip and (ax - pad * 1.5 - tw) or (ax + side + pad * 1.5)
            dl:AddTextFontPtr(font, fs, imgui.ImVec2(tx + 2, y + h * row + 2), black, str)   -- bong chu de doc
            dl:AddTextFontPtr(font, fs, imgui.ImVec2(tx, y + h * row), color, str)
        end
        local t = u and texture(u.png)
        if t then dl:AddImage(t, a, b)
        else
            dl:AddRectFilled(a, b, col32(0.2, 0.2, 0.24, 1), k * 0.012)
            local font = fonts.menu or imgui.GetFont()
            dl:AddTextFontPtr(font, side * 0.65, imgui.ImVec2(a.x + side * 0.32, a.y + side * 0.17), white,
                (name:match("%w") or "?"):upper())
        end
        put(h * 0.19, 0.07, gold, title)
        put(h * 0.32, 0.27, white, name)
        if u and u.name then put(h * 0.17, 0.60, grey, u.name) end
        put(h * 0.17, u and u.name and 0.78 or 0.64, white, status and (sub .. "  -  " .. status) or sub)
        return { x = x, y = y, w = w, h = h }
    end

    -- diem tren man hinh ngay tren dau (nil = khong nhin thay)
    local function headPoint(x, y, z, sw)
        if not isPointOnScreen or not convert3DCoordsToScreen then return nil end
        local top = z + 1.0 + cfg.race_tagh
        if not isPointOnScreen(x, y, top, 0.5) then return nil end
        local sx, sy = convert3DCoordsToScreen(x, y, top)
        if not sx then return nil end
        local mx, my, mz = getCharCoordinates(PLAYER_PED)
        local d = math.sqrt((x - mx) ^ 2 + (y - my) ^ 2 + (z - mz) ^ 2)
        if d > 80 then return nil end
        return { x = sx + sw * cfg.race_tagx / 100, y = sy, scale = clamp(15 / math.max(d, 1), 0.55, 1) }
    end
    local function peerPoint(m, sw)
        if m.practice then
            local g = partnerState()
            return g and headPoint(g.x, g.y, g.z, sw)
        end
        if type(sampGetCharHandleBySampPlayerId) ~= "function" then return nil end
        local ok, found, ped = pcall(sampGetCharHandleBySampPlayerId, m.peer)
        if not ok or not found or not doesCharExist(ped) then return nil end
        local x, y, z = getCharCoordinates(ped)
        return headPoint(x, y, z, sw)
    end

    -- the cua minh: luon hien. The doi thu: chi khi dang trong tran (hoac xem thu / sua vi tri)
    local function drawCards(sw, sh)
        M.rects = {}
        local m, demo = MT.s, previewing() or MT.layout
        if not demo and M.vsVisible() then return end
        local tag = cfg.race_tag and not MT.layout
        if not demo and not tag and ((run and not run.armed) or (m and (m.phase == "run" or m.phase == "wait"))
            or (MT.sr and MT.sr.phase == "run")) then return end
        local dl = (demo and not tag) and imgui.GetForegroundDrawList() or imgui.GetBackgroundDrawList()
        if cfg.race_me then
            local ok, id = pcall(myId)
            local name = ok and id and nick(id) or "Player"
            local at
            if tag then
                local x, y, z = getCharCoordinates(PLAYER_PED)
                at = headPoint(x, y, z, sw)
            end
            if not tag or at then
                M.rects.me = playerCard(dl, sw, sh, cfg.race_mex, cfg.race_mey, false, cfg.race_mesize, L("BẠN"), name,
                    M.discordId(), ok and id and ("ID " .. id) or "ID ?", nil, at)
            end
        end
        if not cfg.race_opp then return end
        if m then
            local status = phaseText(m) or ""
            if m.phase == "wait" or (m.phase == "prep" and m.ready) then
                status = status .. " (" .. math.max(0, math.ceil(m.limit - clockNow())) .. "s)"
            end
            local at
            if tag then at = peerPoint(m, sw) end
            if not tag or at then
                M.rects.opp = playerCard(dl, sw, sh, cfg.race_foex, cfg.race_foey, not tag, cfg.race_fosize,
                    m.practice and L("TẬP MỘT MÌNH") or L("ĐỐI THỦ"), m.practice and "Ghost" or nick(m.peer), m.discord,
                    string.format(L("Lượt %d/2"), m.round), status, at, M.rects.me)
            end
        elseif demo and not tag then
            M.rects.opp = playerCard(dl, sw, sh, cfg.race_foex, cfg.race_foey, true, cfg.race_fosize, L("ĐỐI THỦ"),
                "Player_Name", nil, L("XEM THỬ"), nil, nil, M.rects.me)
        end
    end

    local function drawOthers(sw, sh)
        if M.vsVisible() then return end
        local dl = imgui.GetBackgroundDrawList()
        local list = MT.near or {}
        for i = #list, 1, -1 do                  -- xa ve truoc, gan de len tren
            local p = list[i]
            local inMatch = MT.s and MT.s.peer == p.id and cfg.race_tag and cfg.race_opp
            if not inMatch and doesCharExist(p.ped) then
                local x, y, z = getCharCoordinates(p.ped)
                local at = headPoint(x, y, z, sw)
                if at then
                    playerCard(dl, sw, sh, 0, 0, false, cfg.race_fosize, L("NGƯỜI CHƠI"), p.name, p.did, "ID " .. p.id, nil, at)
                end
            end
        end
    end

    -- keo tha the bang ngon tay
    local function layoutBody(sw, sh)
        local function grab(key, kx, ky)
            local r = M.rects and M.rects[key]
            if not r then return end
            imgui.SetCursorScreenPos(imgui.ImVec2(r.x, r.y))
            imgui.InvisibleButton("##drag_" .. key, imgui.ImVec2(r.w, r.h))
            if imgui.IsItemActive() then
                local p = imgui.GetIO().MousePos
                if not MT.grab or MT.grab.key ~= key then MT.grab = { key = key, x = p.x - r.x, y = p.y - r.y } end
                cfg[kx] = clamp((p.x - MT.grab.x) / math.max(1, sw - r.w) * 100, 0, 100)
                cfg[ky] = clamp((p.y - MT.grab.y) / math.max(1, sh - r.h) * 100, 0, 100)
            elseif MT.grab and MT.grab.key == key then
                MT.grab = nil
            end
            imgui.GetWindowDrawList():AddRect(imgui.ImVec2(r.x, r.y), imgui.ImVec2(r.x + r.w, r.y + r.h), col32(1, 0.75, 0.2, 0.9), 8)
        end
        grab("me", "race_mex", "race_mey")
        grab("opp", "race_foex", "race_foey")
        imgui.SetCursorScreenPos(imgui.ImVec2(sw * 0.4, sh * 0.82))
        local done = L("XONG")
        if not I18N.vn then done = I18N.strip(done) end
        if imgui.Button(done .. "###layout_done", imgui.ImVec2(sw * 0.2, sh * 0.1)) then
            MT.layout, MT.grab = false, nil
            saveCfg()
        end
    end
    local function drawLayout()
        local io_ = imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        local F = imgui.WindowFlags
        imgui.SetNextWindowPos(imgui.ImVec2(0, 0))
        imgui.SetNextWindowSize(imgui.ImVec2(sw, sh))
        imgui.Begin("##gf_layout", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
        if fonts.menu then imgui.PushFont(fonts.menu) end
        local ok, err = pcall(layoutBody, sw, sh)
        if fonts.menu then imgui.PopFont() end
        imgui.End()
        if not ok then print("[G-FORCE] layout: " .. tostring(err)); MT.layout = false end
    end

    local function fmtTime(t) return string.format("%d:%06.3f", math.floor(t / 60), t % 60) end
    -- bang xep hang goc tren trai (co avatar)
    local function textW(size, str)
        if not I18N.vn then str = I18N.strip(str) end
        imgui.PushFont(fonts.menu or imgui.GetFont())
        local w = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
        imgui.PopFont()
        return w
    end
    function MT.board(dl, sw, sh, title, info, rows, bx0, by0, bw0, brh0)
        local V = imgui.ImVec2
        local w, rh = bw0 or sw * 0.2, brh0 or sh * 0.052
        local x, y = bx0 or (sw - w - sw * 0.012), by0 or sh * 0.02
        local function box(x0, y0, x1, y1, c, r) dl:AddRectFilled(V(x0, y0), V(x1, y1), c, r or 8) end
        local white, grey = col32(1, 1, 1, 1), col32(0.7, 0.72, 0.78, 1)
        local yellow, green = col32(1, 0.78, 0.22, 1), col32(0.3, 0.9, 0.6, 1)
        local hh = rh * 0.85
        box(x, y, x + w, y + hh, col32(0.11, 0.12, 0.16, 0.92))
        local art = M.art(title:find("HIGHWAY") and "highway" or title:find("PRIX") and "race" or "drift")
        if art then
            local k = math.min(1, hh / w)
            dl:AddImage(art, V(x, y), V(x + w, y + hh), V(0, 0.6 - k / 2), V(1, 0.6 + k / 2), col32(1, 1, 1, 0.3))
        end
        box(x + 8, y + hh - 3, x + w * 0.35, y + hh, yellow, 2)
        plain(rh * 0.42, x + 10, y + hh * 0.22, white, title)
        plain(rh * 0.38, x + w - 10 - textW(rh * 0.38, info), y + hh * 0.26, yellow, info)
        for i, e in ipairs(rows) do
            local top = y + hh + 3 + (i - 1) * (rh + 2)
            box(x, top, x + w, top + rh, e.me and col32(0.16, 0.40, 0.68, 0.85) or col32(0.11, 0.12, 0.16, 0.66), 6)
            plain(rh * 0.5, x + 9, top + rh * 0.22, i == 1 and yellow or grey, tostring(i))
            face(dl, x + rh * 0.65, top + rh * 0.12, rh * 0.76, e.did, e.name)
            local nx = x + rh * 1.55
            local value = tostring(e.value)
            plain(rh * 0.4, nx, top + (e.tag and rh * 0.08 or rh * 0.24), white, tostring(e.name):sub(1, 16))
            if e.tag then plain(rh * 0.28, nx, top + rh * 0.55, grey, e.tag) end
            plain(rh * 0.42, x + w - 10 - textW(rh * 0.42, value), top + rh * 0.24, white, value)
            if e.hp then
                local bw, k = x + w - 10 - nx, clamp(e.hp / 100, 0, 1)
                box(nx, top + rh * 0.8, nx + bw, top + rh * 0.9, col32(1, 1, 1, 0.14), 2)
                if k > 0 then box(nx, top + rh * 0.8, nx + bw * k, top + rh * 0.9, k > 0.3 and green or col32(1, 0.3, 0.25, 1), 2) end
            end
        end
    end
    -- o so lon o giua phia tren: vien thuoc gon
    function MT.centerBox(dl, sw, sh, value, sub, color)
        local V = imgui.ImVec2
        local w, y, h = math.max(sw * 0.11, textW(sh * 0.02, sub) + sh * 0.04), sh * 0.015, sh * 0.075
        dl:AddRectFilled(V(sw / 2 - w / 2, y), V(sw / 2 + w / 2, y + h), col32(0.11, 0.12, 0.16, 0.72), h * 0.25)
        dl:AddRectFilled(V(sw / 2 - w * 0.18, y + h - 3), V(sw / 2 + w * 0.18, y + h), col32(1, 0.78, 0.22, 1), 2)
        label(dl, sh * 0.04, sw / 2, y + sh * 0.004, color, value)
        label(dl, sh * 0.02, sw / 2, y + sh * 0.048, col32(0.82, 0.85, 0.92, 1), sub)
    end
    function MT.driftHud(dl, sw, sh)
        local m = MT.s
        local on = m and (m.phase == "run" or m.phase == "wait")
        if not on and not (run and not run.armed) then return end
        local ok, id = pcall(myId)
        local rows = { { me = true, name = ok and id and nick(id) or "Player", did = M.discordId(),
                         score = on and (m.mine or 0) + (m.myRes or 0) or battle.total } }
        if on then
            local lead = m.role == "lead"
            rows[1].tag = lead and "LEAD" or "CHASE"
            rows[2] = { name = m.practice and "Ghost" or nick(m.peer), did = m.discord,
                        score = (m.theirs or 0) + (m.peerRes or 0), tag = lead and "CHASE" or "LEAD" }
            if rows[2].score > rows[1].score then rows[1], rows[2] = rows[2], rows[1] end
        end
        for _, e in ipairs(rows) do e.value = string.format("%.1f", e.score) end
        MT.board(dl, sw, sh, on and "D1 BATTLE" or "SOLO DRIFT", on and string.format(L("Lượt %d/2"), m.round) or "", rows)
        local cp = run and string.format("CP %d/%d  %.1fs", run.cpHit, #track.pts - 1, run.t) or L("Chờ kết quả đối thủ")
        if prox and on then
            MT.centerBox(dl, sw, sh, string.format("%.1f m", prox), L("KHOẢNG CÁCH") .. "  |  " .. cp,
                prox < 6 and col32(0.2, 1, 0.5, 1) or col32(1, 0.3, 0.25, 1))
        else
            MT.centerBox(dl, sw, sh, tostring(math.floor(math.abs(st.slip))), L("GÓC") .. "  |  " .. cp, col32(1, 1, 1, 1))
        end
    end

    function MT.hwBar(dl, sw, sh, mine)
        local V = imgui.ImVec2
        local x, y, w, h = sw * 0.012, sh * 0.2, sw * 0.27, sh * 0.062
        local hp = mine.dnf and 0 or mine.hp or 100
        local k = clamp(hp / 100, 0, 1)
        local color = k > 0.5 and col32(0.3, 0.9, 0.6, 1) or k > 0.25 and col32(1, 0.78, 0.22, 1) or col32(1, 0.25, 0.2, 1)
        dl:AddRectFilled(V(x, y), V(x + w, y + h), col32(0.11, 0.12, 0.16, 0.75), 10)
        face(dl, x + 6, y + 6, h - 12, M.discordId(), "P")
        local bx, bw = x + h + 4, w - h - 14
        local pct = string.format("%d%%", math.ceil(hp))
        plain(h * 0.38, bx, y + h * 0.1, col32(1, 1, 1, 1), L("BẠN"))
        plain(h * 0.38, bx + bw - textW(h * 0.38, pct), y + h * 0.1, color, pct)
        dl:AddRectFilled(V(bx, y + h * 0.6), V(bx + bw, y + h * 0.82), col32(1, 1, 1, 0.14), 4)
        if k > 0 then dl:AddRectFilled(V(bx, y + h * 0.6), V(bx + bw * k, y + h * 0.82), color, 4) end
    end

    local function drawRace(sw, sh)
        local r = M.srState()
        if not r or r.phase == "invited" or r.phase == "lobby" or M.vsVisible() then return end
        local dl = imgui.GetBackgroundDrawList()
        local size = sh * 0.038
        local white, gold, grey = col32(1, 1, 1, 1), col32(1, 0.75, 0.2, 1), col32(0.75, 0.75, 0.8, 1)
        local me = sampOn() and myId() or 0
        if r.phase == "count" then
            MT.countdown(dl, sw, sh, r.goAt - clockNow(), r.hw and "HIGHWAY BATTLE" or (r.solo and "TIME ATTACK" or "G-FORCE GRAND PRIX"))
        elseif r.phase == "run" and r.t and r.t < 0.9 then
            MT.countdown(dl, sw, sh, 0)
        end
        -- kieu Wangan Midnight: mui ten + anh dai dien + so met cua nguoi dang bam sau
        if r.phase == "run" then
            for _, b in ipairs(MT.behind or {}) do
                local sz = sh * 0.075 * (1.25 - 0.5 * clamp(b.d / 150, 0, 1))      -- cang gan cang to
                local cx, cy = sw * 0.5 + b.side * sw * 0.3, sh * 0.76
                local color = b.d < 15 and col32(1, 0.25, 0.2, 1) or gold
                face(dl, cx - sz / 2, cy, sz, didOf(b.id, b.nick), b.name)
                dl:AddRect(imgui.ImVec2(cx - sz / 2 - 2, cy - 2), imgui.ImVec2(cx + sz / 2 + 2, cy + sz + 2), color, 4, 15, 3)
                dl:AddTriangleFilled(imgui.ImVec2(cx - sz * 0.4, cy + sz + 8), imgui.ImVec2(cx + sz * 0.4, cy + sz + 8),
                    imgui.ImVec2(cx, cy + sz + 8 + sz * 0.4), color)       -- mui ten chi ra phia sau
                label(dl, sz * 0.45, cx, cy - sz * 0.55, color, string.format("%d m", math.floor(b.d + 0.5)))
            end
        end
        local mine = r.members[me]
        if r.phase ~= "run" or not mine then return end
        local list, rows, pos = M.srRanking(), {}, 1
        for i, e in ipairs(list) do
            if e.id == me then pos = i end
            rows[i] = { me = e.id == me, name = e.m.nick or e.m.name, did = didOf(e.id, e.m.nick),
                value = e.m.time and fmtTime(e.m.time) or (e.m.dnf and "DNF") or string.format("LAP %d/%d", e.m.lap, r.laps) }
            if r.hw then
                rows[i].hp = e.m.dnf and 0 or e.m.hp or 100
                rows[i].value = e.m.dnf and "KO" or string.format("%d%%", math.ceil(rows[i].hp))
                if e.m.lost and not e.m.dnf and e.id ~= me then       -- khong thay xe: khong biet mau that
                    rows[i].hp, rows[i].value = nil, "--"
                end
            end
        end
        MT.board(dl, sw, sh, r.hw and "HIGHWAY BATTLE" or "G-FORCE GRAND PRIX", string.format("LAP %d/%d", mine.lap, r.laps), rows)
        if r.hw then
            MT.hwBar(dl, sw, sh, mine)
            MT.centerBox(dl, sw, sh, string.format("%d m", math.floor((r.gap or 0) + 0.5)), L("CÁCH XE DẪN"),
                (r.gap or 0) <= 10 and col32(0.2, 1, 0.65, 1) or col32(1, 0.35, 0.3, 1))
            return
        end
        local sub = r.solo and (r.best and (L("KỶ LỤC") .. " " .. fmtTime(r.best)) or "TIME ATTACK")
            or string.format(L("HẠNG %d/%d"), pos, #list)
        MT.centerBox(dl, sw, sh, fmtTime(mine.time or r.t or 0), sub, col32(0.2, 1, 0.65, 1))
    end

    -- chia o 1.5 m, moi dinh bam mat dat, dan anh bang AddImageQuad
    local ZSTYLE = { cpz = { "cpz", 0.2, 1, 0.45 }, ban = { "cpban", 1, 0.2, 0.2 }, line = { "line", 1, 1, 1 } }
    local function zoneMesh(z)
        if z.mesh then return z.mesh end
        local nl = math.max(1, math.min(60, math.ceil(z.l / 1.5)))
        local nw = math.max(1, math.min(16, math.ceil(z.w / 1.5)))
        local h = math.rad(z.h)
        local fx, fy = -math.sin(h), math.cos(h)
        local m = { nl = nl, nw = nw }
        for i = 0, nl do
            m[i] = {}
            for j = 0, nw do
                local a, b = (i / nl - 0.5) * z.l, (j / nw - 0.5) * z.w
                m[i][j] = { x = z.x + fx * a + fy * b, y = z.y + fy * a - fx * b, z = z.z }
            end
        end
        z.mesh = m
        return m
    end
    -- kieu den xe: CShadows ve anh bam theo mat duong, bi xe / dia hinh che dung
    local SH = { tex = {}, mode = 1, frames = 0 }      -- mode: 1 tu dong, 2 den xe, 3 lop phu
    local LOCK = getWorkingDirectory() .. "/gforce_zone.lock"   -- con file = lan truoc vang game khi ve
    do
        local f = io.open(LOCK, "r")
        if f then f:close(); SH.mode = 3 end
    end
    function MT.zoneMode() return SH.mode end
    function MT.zoneCycle()
        SH.mode = SH.mode % 3 + 1
        SH.failed, SH.tex, SH.frames = nil, {}, 0
        os.remove(LOCK)
    end
    function MT.zoneNative()
        if SH.failed or SH.mode == 3 then return false end
        return SH.mode == 2 or not M.customMap()    -- map custom la object: bong do game khong phu len
    end
    local function zoneTexture(kind)
        if SH.tex[kind] ~= nil then return SH.tex[kind] end
        local name = ZSTYLE[kind][1]
        local base = Asset.root("gforce_ui") .. "gforce_ui/" .. name
        SH.tex[kind] = false
        for _, ext in ipairs(kind == "line" and { ".jpg", ".png" } or { ".png", ".jpg" }) do
            local ok, t = pcall(M.mapSel.gameTexture, base .. ext)
            if ok and t then SH.tex[kind] = t; break
            elseif not ok then print("[G-FORCE] zone texture: " .. tostring(t)) end
        end
        return SH.tex[kind]
    end
    function MT.zoneShadows()
        if not track.zones or #track.zones == 0 or not M.mapSel or not MT.zoneNative() then return end
        local px, py = getCharCoordinates(PLAYER_PED)
        local near = {}
        for i, z in ipairs(track.zones) do
            local d = dist(px, py, z.x, z.y) - z.l / 2
            if d < 100 and not MT.lineReal(z) then near[#near + 1] = { d = d, i = i, z = z } end
        end
        if #near == 0 then return end
        table.sort(near, function(a, b) return a.d < b.d end)
        if not SH.fn then
            local ffi = require("ffi")
            local ok, f = pcall(M.mapSel.shadowFn)
            if not ok then SH.failed = true; print("[G-FORCE] zone: " .. tostring(f)); return end
            SH.fn, SH.pos = f, ffi.new("float[3]")
        end
        if SH.frames == 0 then local f = io.open(LOCK, "w"); if f then f:close() end end
        local left = 30          -- game chi giu 48 bong moi khung hinh, chua cho cho xe
        for _, e in ipairs(near) do
            local z = e.z
            local tex = zoneTexture(z.k)
            if tex then
                local h = math.rad(z.h)
                local fx, fy = -math.sin(h), math.cos(h)
                local parts = z.k == "line" and math.max(1, math.ceil(z.l / 6)) or 1
                local len = z.l / parts
                local power = (run and run.zhit and run.zhit[e.i]) and 110 or 255
                for n = 1, parts do
                    if left <= 0 then break end
                    left = left - 1
                    local a = -z.l / 2 + len * (n - 0.5)
                    SH.pos[0], SH.pos[1], SH.pos[2] = z.x + fx * a, z.y + fy * a, z.z + 1.0
                    SH.fn(2, tex, SH.pos, fx * len / 2, fy * len / 2, fy * z.w / 2, -fx * z.w / 2,
                        power, 255, 255, 255, 6.0, false, 1.0, nil, true)
                end
            else SH.failed = true end      -- khong tao duoc anh: chuyen sang lop phu
        end
        if SH.frames < 180 then
            SH.frames = SH.frames + 1
            if SH.frames == 180 then os.remove(LOCK) end
        end
    end

    -- line la vat the that: cac doan 2 m noi nhau, nghieng theo mat duong, khong va cham
    local LN = { made = {}, t = 0 }
    local LLOCK = getWorkingDirectory() .. "/gforce_line.lock"     -- con file = lan truoc vang game khi nap model
    do
        local f = io.open(LLOCK, "r")
        if f then f:close(); LN.failed = true end
    end
    local function lineDrop(z)
        for _, o in ipairs(LN.made[z].objs) do
            if doesObjectExist(o) then deleteObject(o) end
        end
        LN.made[z] = nil
    end
    function MT.lineClear()
        for z in pairs(LN.made) do lineDrop(z) end
        os.remove(LLOCK)          -- tat script binh thuong khong tinh la vang game
    end
    function MT.lineRetry() LN.failed, LN.why, LN.say = nil, nil, true; os.remove(LLOCK) end
    function MT.lineReal(z) return LN.made[z] ~= nil end
    function MT.lineStatus()
        if LN.failed then return "LINE 3D: LOI - " .. (LN.why or "lan truoc vang game, bam VE ZONE de thu lai") end
        local n = 0
        for _, m in pairs(LN.made) do n = n + #m.objs end
        return "LINE 3D: " .. n .. " obj"
    end
    local function lineBuild(z, sig)
        local path = Asset.root("gforce_ui") .. "gforce_ui/line"
        path = fileExists(path .. ".jpg") and path .. ".jpg" or fileExists(path .. ".png") and path .. ".png" or nil
        if not LN.tested then local f = io.open(LLOCK, "w"); if f then f:close() end end
        local ok, model = pcall(M.mapSel.lineModel, z.w, path)
        if not ok or not model then
            LN.failed, LN.why = true, tostring(model or "khong tao duoc model")
            os.remove(LLOCK)
            M.mapSel.lineLog("LOI " .. LN.why)
            note("Line 3D loi: " .. LN.why:sub(-90))
            return
        end
        local base = 1.0        -- tam xe cach mat duong, dung khi game khong do duoc dat
        if isCharInAnyCar(PLAYER_PED) then
            local okb, v = pcall(function()
                return getDistanceFromCentreOfMassToBaseOfModel(getCarModel(storeCarCharIsInNoSave(PLAYER_PED)))
            end)
            base = okb and tonumber(v) or 0.6
        end
        local function ground(x, y)
            local okg, g = pcall(getGroundZFor3dCoord, x, y, z.z + 3)
            if okg and g and g ~= 0 and math.abs(g - (z.z - base)) < 8 then return g end
            return z.z - base
        end
        local h = math.rad(z.h)
        local fx, fy = -math.sin(h), math.cos(h)
        local n = math.max(1, math.ceil(z.l / 2))
        local made = { sig = sig, objs = {} }
        LN.made[z] = made
        local make = createObjectNoOffset or createObject
        for i = 1, n do
            local a = n == 1 and 0 or -z.l / 2 + 1 + (z.l - 2) * (i - 1) / (n - 1)
            local x, y = z.x + fx * a, z.y + fy * a
            local back, front = ground(x - fx, y - fy), ground(x + fx, y + fy)
            local left = ground(x - fy * z.w / 2, y + fx * z.w / 2)
            local right = ground(x + fy * z.w / 2, y - fx * z.w / 2)
            local o = make(model, x, y, (back + front) / 2 + 0.04)
            setObjectCollision(o, false)
            setObjectRotation(o, math.deg(math.atan2(front - back, 2)),
                math.deg(math.atan2(left - right, math.max(z.w, 0.2))), z.h)
            made.objs[#made.objs + 1] = o
        end
        if not LN.tested then LN.tested = os.clock() end
        M.mapSel.lineLog("7 da tao " .. #made.objs .. " object, model " .. model)
        if LN.say then
            LN.say = nil
            local shown = 0
            for _, o in ipairs(made.objs) do if doesObjectExist(o) then shown = shown + 1 end end
            note("Line 3D: " .. shown .. "/" .. #made.objs .. " object")
        end
    end
    function MT.lineStep()
        local now = os.clock()
        if type(LN.tested) == "number" and now - LN.tested > 3 then os.remove(LLOCK); LN.tested = true end
        if now - LN.t < 0.25 then return end
        LN.t = now
        local px, py = getCharCoordinates(PLAYER_PED)
        local want, total = {}, 0
        for _, z in ipairs(track.zones or {}) do
            if z.k == "line" and M.mapSel and not LN.failed then
                local d = dist(px, py, z.x, z.y) - z.l / 2
                local sig = string.format("%.2f %.2f %.2f %.1f %.1f %.1f %s", z.x, z.y, z.z, z.h, z.l, z.w, tostring(M.customMap()))
                if d < (LN.made[z] and 150 or 100) and total < 150 then
                    total = total + math.ceil(z.l / 2)
                    want[z] = true
                    if LN.made[z] and LN.made[z].sig ~= sig then lineDrop(z) end
                    if not LN.made[z] then
                        local ok, err = pcall(lineBuild, z, sig)
                        if not ok then
                            LN.failed, LN.why, LN.made[z] = true, tostring(err), nil
                            os.remove(LLOCK)
                            M.mapSel.lineLog("LOI " .. LN.why)
                            note("Line 3D loi: " .. LN.why:sub(-90))
                        end
                        return
                    end   -- moi nhip dung 1 line
                end
            end
        end
        for z in pairs(LN.made) do
            if not want[z] then lineDrop(z) end
        end
    end

    function MT.drawZones(dl, outline)
        if not track.zones or #track.zones == 0 or not isPointOnScreen or not convert3DCoordsToScreen then return end
        local px, py = getCharCoordinates(PLAYER_PED)
        local cars = { { x = px, y = py } }          -- chua lo duoi xe de anh khong de len xe
        for _, p in ipairs(MT.near or {}) do
            if doesCharExist(p.ped) then
                local x, y = getCharCoordinates(p.ped)
                cars[#cars + 1] = { x = x, y = y }
            end
        end
        local hole = isCharInAnyCar(PLAYER_PED) and 2.3 or 0.6
        local V = imgui.ImVec2
        for i, z in ipairs(track.zones) do
            if dist(px, py, z.x, z.y) < 90 + z.l / 2 then
                local m, st = zoneMesh(z), ZSTYLE[z.k]
                local tex = not outline and M.art(st[1])
                local dim = (run and run.zhit and run.zhit[i]) and 0.5 or 1
                local tint = tex and col32(1, 1, 1, 0.85 * dim) or col32(st[2], st[3], st[4], 0.4 * dim)
                local tile = z.k == "line" and math.max(1, math.floor(z.l / 4 + 0.5)) or 1   -- line: lap anh moi ~4 m
                local pt = {}
                for a = 0, m.nl do
                    pt[a] = {}
                    for b = 0, m.nw do pt[a][b] = screen(m[a][b]) or false end
                end
                for a = 0, (outline or MT.lineReal(z)) and -1 or m.nl - 1 do
                    local v0 = a / m.nl * tile
                    local v1 = v0 + tile / m.nl
                    local base = math.floor(v0 + 1e-4)
                    v0, v1 = v0 - base, math.min(1, v1 - base)
                    for b = 0, m.nw - 1 do
                        local p1, p2, p3, p4 = pt[a][b], pt[a][b + 1], pt[a + 1][b + 1], pt[a + 1][b]
                        if p1 and p2 and p3 and p4 then
                            local cx = (m[a][b].x + m[a + 1][b + 1].x) / 2
                            local cy = (m[a][b].y + m[a + 1][b + 1].y) / 2
                            local covered = false
                            for _, c in ipairs(cars) do
                                if dist(cx, cy, c.x, c.y) < hole then covered = true; break end
                            end
                            if not covered then
                                if tex then
                                    local u0, u1 = b / m.nw, (b + 1) / m.nw
                                    dl:AddImageQuad(tex, p1, p2, p3, p4, V(u0, v0), V(u1, v0), V(u1, v1), V(u0, v1), tint)
                                else
                                    dl:AddQuadFilled(p1, p2, p3, p4, tint)
                                end
                            end
                        end
                    end
                end
                if MT.editor and MT.zoneSel() == z then
                    local c = { pt[0][0], pt[0][m.nw], pt[m.nl][m.nw], pt[m.nl][0] }
                    for k = 1, 4 do
                        if c[k] and c[k % 4 + 1] then dl:AddLine(c[k], c[k % 4 + 1], col32(1, 0.78, 0.22, 1), 4) end
                    end
                end
            end
        end
    end

    local function draw()
        local dl = imgui.GetBackgroundDrawList()
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local size = sh * 0.038
        local white, gold = col32(1, 1, 1, 1), col32(1, 0.75, 0.2, 1)

        -- o vuong xanh: vi tri spawn (khi dang mo TAO TRACK hoac cho xuat phat)
        if isPointOnScreen and convert3DCoordsToScreen and not run
            and (MT.editor or (MT.s and (MT.s.phase == "prep" or MT.s.phase == "count"))
                or (MT.sr and (MT.sr.phase == "prep" or MT.sr.phase == "count"))) then
            local green = col32(0.15, 1, 0.3, 0.95)
            local roles = track.type == "race" and { 1, 2, 3, 4 } or { "lead", "chase" }
            for _, role in ipairs(roles) do
                local q
                if track.type == "race" then q = MT.gridPos(role) else q = spawnPos(role) end
                if q then
                    local hr = math.rad(q.h)
                    local fx, fy = -math.sin(hr), math.cos(hr)
                    local c = {}
                    for k, m in ipairs({ { 1, 1 }, { 1, -1 }, { -1, -1 }, { -1, 1 } }) do
                        c[k] = screen({ x = q.x + fx * 2.5 * m[1] + fy * 1.4 * m[2],
                                        y = q.y + fy * 2.5 * m[1] - fx * 1.4 * m[2], z = q.z })
                    end
                    for k = 1, 4 do
                        if c[k] and c[k % 4 + 1] then dl:AddLine(c[k], c[k % 4 + 1], green, 6) end
                    end
                    local mid = screen({ x = q.x, y = q.y, z = q.z })
                    if mid then
                        label(dl, size * 0.8, mid.x, mid.y - size, green,
                            track.type == "race" and ("P" .. role) or role:upper())
                    end
                end
            end
        end

        MT.drawZones(dl, MT.zoneNative())

        if cfg.race_line and isPointOnScreen and convert3DCoordsToScreen then
            for i = 2, MT.editor and #track.pts or 1 do   -- line chi hien khi tao track
                local prev, ref
                for _, q in ipairs(dense(i)) do
                    local z, grounded = groundZ(q, ref)
                    ref = grounded and z or nil
                    local s = grounded and screen(q, z) or nil      -- chua do duoc dat thi khong ve
                    if s and prev then dl:AddLine(prev, s, col32(1, 0.75, 0.2, 0.45), math.max(18, sh * 0.035)) end   -- line to
                    prev = s
                end
            end
            for i, p in ipairs(track.pts) do
                local s = screen(p)
                if s and not run then label(dl, size * 0.8, s.x, s.y - size, gold, tostring(i)) end
            end
            for i, c in ipairs(track.clips) do
                local s = screen(c)
                if s then
                    local hit = run and run.hits[i]
                    dl:AddCircleFilled(s, sh * 0.012, hit and col32(0.2, 1, 0.3, 0.9) or col32(1, 0.2, 0.2, 0.9), 20)
                end
            end
        end

        local g = MT.s and MT.s.practice and partnerState()
        if g and not MT.gcar and convert3DCoordsToScreen then      -- khung xe bong ma (khi khong tao duoc xe)
            local hr = math.rad(g.h)
            local fx, fy, c = -math.sin(hr) * 2.2, math.cos(hr) * 2.2, {}
            for k, s in ipairs({ { 1, 1 }, { 1, -1 }, { -1, -1 }, { -1, 1 } }) do
                c[k] = screen({ x = g.x + fx * s[1] - fy * 0.45 * s[2], y = g.y + fy * s[1] + fx * 0.45 * s[2], z = g.z })
            end
            for k = 1, 4 do
                if c[k] and c[k % 4 + 1] then dl:AddLine(c[k], c[k % 4 + 1], col32(0.3, 0.9, 1, 1), 5) end
            end
            if c[1] then label(dl, size * 0.8, c[1].x, c[1].y - size * 2, col32(0.3, 0.9, 1, 1), "GHOST LEAD") end
        end

        if cfg.race_others and sampOn() then drawOthers(sw, sh) end
        drawCards(sw, sh)
        drawRace(sw, sh)
        if not M.vsVisible() then
            MT.cpMarker(dl, sw, sh)
            MT.assistDraw(dl, sw, sh)
        end

        if prox and not run then              -- thanh do sat voi doi thu
            local k = clamp((20 - prox) / 16, 0, 1)
            local w, y = sw * 0.28, sh * 0.19
            local x = sw / 2 - w / 2
            dl:AddRectFilled(imgui.ImVec2(x, y), imgui.ImVec2(x + w, y + sh * 0.022), col32(0, 0, 0, 0.55), 6)
            dl:AddRectFilled(imgui.ImVec2(x, y), imgui.ImVec2(x + w * k, y + sh * 0.022),
                col32(1 - k * 0.8, 0.3 + k * 0.7, 0.2, 0.95), 6)
            label(dl, size * 0.8, sw / 2, y + sh * 0.028, white, string.format(L("ĐỘ SÁT  %.1f m"), prox))
        end

        local m = MT.s
        if m and m.phase == "count" then
            MT.countdown(dl, sw, sh, m.goAt - clockNow(), m.role == "lead" and L("BẠN DẪN (LEAD)") or L("BẠN ĐUỔI (CHASE)"))
        elseif m and m.phase == "run" and m.goAt and clockNow() - m.goAt < 0.9 then
            MT.countdown(dl, sw, sh, 0)
        elseif m and m.phase == "incoming" then
            label(dl, size, sw / 2, sh * 0.2, gold, L("CÓ LỜI MỜI ĐẤU: /d1 ok  hoặc  /d1 no"))
        end

        MT.driftHud(dl, sw, sh)
        if run then
            if run.armed then label(dl, size, sw / 2, sh * 0.2, gold, L("VÀO VẠCH XUẤT PHÁT")) end
        elseif result and not MT.rs then
            local y = sh * 0.28
            if result.spin then label(dl, size * 1.6, sw / 2, y, col32(1, 0.3, 0.2, 1), L("XOAY VÒNG - 0 ĐIỂM"))
            elseif result.mode == "chase" then
                label(dl, size * 1.6, sw / 2, y, gold, string.format("CHASE  %.1f / 10", result.rank))
                label(dl, size, sw / 2, y + size * 2, white, string.format(L("Sát %d%%  Góc %d%%  Lỗi -%d"),
                    result.close, result.match, result.pen))
            else
                label(dl, size * 1.6, sw / 2, y, gold, string.format(L("%.1f ĐIỂM"), result.score))
                label(dl, size, sw / 2, y + size * 2, white, string.format("Angle %.1f  CP %d%%  Clip %s  +%d  -%d",
                    result.angle or 0, result.cp or 0, result.clip and string.format("%d%%", result.clip) or "-",
                    result.swing or 0, result.pen or 0))
            end
            if result.mode ~= "solo" then
                label(dl, size, sw / 2, y + size * 3.3, white,
                    string.format(L("Tổng battle: %.1f (%d lượt)"), battle.total, battle.runs))
            end
        end
    end

    local function editorBody(bh)
        local function T(s) return I18N.vn and s or I18N.strip(s) end
        local half = (imgui.GetContentRegionAvail().x - 8) / 2
        local function btn(s, id, w)
            return imgui.Button(T(s) .. "###ed_" .. id, imgui.ImVec2(w or half, bh))
        end
        local function cmd2(s1, a1, v1, s2, a2, v2)
            if btn(s1, a1 .. tostring(v1)) then M.push(a1, v1) end
            imgui.SameLine()
            if btn(s2, a2 .. tostring(v2)) then M.push(a2, v2) end
        end
        imgui.TextWrapped(T(string.format(L("%s: %d điểm, %d clipping"), track.name, #track.pts, #track.clips)))
        if btn(MT.confirmNew and L("BẤM LẦN NỮA") or L("TRACK MỚI"), "new") then
            if MT.confirmNew or #track.pts == 0 then M.push("new"); MT.confirmNew = nil
            else MT.confirmNew = true end
        end
        imgui.SameLine()
        if btn(L("NẠP TRACK KẾ"), "next") then M.push("next") end
        local custom = M.customMap()
        imgui.TextWrapped(T(L("Map: ") .. (custom or "San Andreas")))
        if btn(L("CHỌN MAP CUSTOM"), "pickmap", -1) and M.mapSel then MT.editor = false; M.mapSel.open() end
        imgui.Separator()
        cmd2(L("TẠO LINE"), "add", nil, L("TẠO CLIPPING"), "add", "clip")
        if btn(L("XOÁ ĐIỂM VỪA ĐẶT"), "undo", -1) then M.push("undo") end
        imgui.Separator()
        local third = (imgui.GetContentRegionAvail().x - 16) / 3
        if btn("CLIP ZONE", "zcpz", third) then M.push("zadd", "cpz") end
        imgui.SameLine()
        if btn(L("VÙNG CẤM"), "zban", third) then M.push("zadd", "ban") end
        imgui.SameLine()
        if btn("LINE", "zline", third) then M.push("zadd", "line") end
        imgui.TextWrapped(T(MT.lineStatus() .. "   |   BUILD " .. M.up.BUILD))
        local mode = MT.zoneMode()
        if btn(mode == 1 and L("VẼ ZONE: TỰ ĐỘNG") or mode == 2 and L("VẼ ZONE: KIỂU ĐÈN XE") or L("VẼ ZONE: LỚP PHỦ"), "zmode", -1) then
            MT.zoneCycle(); MT.lineRetry()
        end
        local q, qi, qn = MT.zoneSel()
        if q then
            local kind = ({ cpz = "CLIP ZONE", ban = L("VÙNG CẤM"), line = "LINE" })[q.k]
            imgui.TextWrapped(T(string.format("%s %d/%d: %.1f x %.1f m", kind, qi, qn, q.l, q.w)))
            cmd2(L("CHỌN GẦN NHẤT"), "znear", nil, L("CHỌN KẾ"), "znext", nil)
            cmd2(L("DÀI -"), "zlen", -1, L("DÀI +"), "zlen", 1)
            cmd2(L("RỘNG -"), "zwid", -1, L("RỘNG +"), "zwid", 1)
            cmd2(L("XOAY TRÁI"), "zrot", 5, L("XOAY PHẢI"), "zrot", -5)
            cmd2(L("DỜI TỚI XE"), "zmove", nil, L("XOÁ ZONE"), "zdel", nil)
        end
        local seg, bend = M.nearest()
        imgui.TextWrapped(T(seg and string.format(L("Đoạn %d-%d: cong %.0f độ"), seg - 1, seg, bend)
            or L("Đặt 2 điểm để chỉnh độ cong")))
        cmd2(L("< TRÁI 10"), "bendby", -10, L("PHẢI 10 >"), "bendby", 10)
        cmd2(L("TRÁI 90"), "bend", -90, L("PHẢI 90"), "bend", 90)
        if btn(L("LÀM THẲNG"), "straight", -1) then M.push("bend", 0) end
        imgui.Separator()
        imgui.TextWrapped(T(string.format(L("Bề rộng đường: %.0f m"), cfg.race_width)))
        local d = 0
        if btn(L("HẸP HƠN"), "narrow") then d = -1 end
        imgui.SameLine()
        if btn(L("RỘNG HƠN"), "wider") then d = 1 end
        if d ~= 0 then
            cfg.race_width = clamp(cfg.race_width + d, 4, 20)
            saveCfg()
        end
        imgui.Separator()
        if track.type ~= "race" then
            cmd2(L("ĐẶT SPAWN LEAD"), "setsp", "lead", L("ĐẶT SPAWN CHASE"), "setsp", "chase")
            cmd2(L("VỀ LEAD"), "spawn", "lead", L("VỀ CHASE"), "spawn", "chase")
        else
            if btn(L("ĐẶT SPAWN XUẤT PHÁT"), "setsp_start", -1) then M.push("setsp", "start") end
        end
        if btn(L("XOÁ SPAWN"), "clrsp", -1) then M.push("clrsp") end
        if btn(MT.rec and L("DỪNG GHI TRACK") or L("TỰ GHI TRACK KHI LÁI"), "rec", -1) then M.push("rec") end
        cmd2(L("CHẠY THỬ"), "test", nil, L("DỪNG"), "stop", nil)
        if btn(track.hw and L("LOẠI: HIGHWAY RACING") or track.type == "race" and L("LOẠI: ĐUA TỐC ĐỘ") or L("LOẠI: DRIFT BATTLE"), "type", -1) then M.push("type") end
        if btn(L("LƯU TRACK"), "save", -1) then M.push("save") end
        if btn(L("ĐÓNG"), "close", -1) then MT.editor = false end
    end
    local function drawEditor()
        local io_ = imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        imgui.SetNextWindowPos(imgui.ImVec2(sw * 0.05, sh * 0.08), imgui.Cond.FirstUseEver)
        imgui.SetNextWindowSize(imgui.ImVec2(sw * 0.32, sh * 0.84), imgui.Cond.Always)
        imgui.PushStyleColor(imgui.Col.WindowBg, imgui.ImVec4(0.11, 0.12, 0.16, 0.94))
        imgui.PushStyleColor(imgui.Col.Border, imgui.ImVec4(1, 0.78, 0.22, 1))
        imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 4)
        imgui.Begin("TRACK EDITOR###gf_editor", nil,
            imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse)
        if fonts.menu then imgui.PushFont(fonts.menu) end
        local ok, err = pcall(editorBody, sh * 0.075)
        if fonts.menu then imgui.PopFont() end
        imgui.End()
        imgui.PopStyleVar()
        imgui.PopStyleColor(2)
        if not ok then print("[G-FORCE] editor: " .. tostring(err)); MT.editor = false end
    end

    -- ---------- bang ket qua ----------
    do
        local V = function(x, y) return imgui.ImVec2(x, y) end
        local TONE = { win = { 1, 0.78, 0.12 }, lose = { 0.95, 0.2, 0.28 }, draw = { 0.2, 0.78, 1 } }
        local function ease(t) t = clamp(t, 0, 1); return 1 - (1 - t) ^ 3 end
        local function put(dl, size, x, y, str, color, align, maxw)
            if not I18N.vn then str = I18N.strip(str) end
            local font = (not str:find("[\128-\255]") and fonts.hud) or fonts.menu or imgui.GetFont()
            imgui.PushFont(font)
            local w = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
            imgui.PopFont()
            if maxw and w > maxw then size, w = size * maxw / w, maxw end
            dl:AddTextFontPtr(font, size, V(x - w * (align or 0), y), color, str)
        end
        local function slant(dl, x, y, w, h, color)   -- hinh binh hanh kieu game dua
            local k = h * 0.3
            dl:AddQuadFilled(V(x + k, y), V(x + w + k, y), V(x + w - k, y + h), V(x - k, y + h), color)
        end
        local function body(rs, sw, sh)
            local dl = imgui.GetWindowDrawList()
            dl:PushClipRectFullScreen()
            local t, c = clockNow() - rs.at, TONE[rs.tone]
            local a, k = ease(t / 0.3), ease(t / 0.5)
            local function tint(al) return col32(c[1], c[2], c[3], al * a) end
            local function white(al) return col32(1, 1, 1, (al or 1) * a) end
            local ink = col32(0.04, 0.04, 0.07, a)
            dl:AddRectFilled(V(0, 0), V(sw, sh), col32(0.02, 0.02, 0.05, 0.86 * a))
            dl:AddRectFilledMultiColor(V(0, 0), V(sw, sh * 0.45), tint(0.28), tint(0.05), col32(0, 0, 0, 0), col32(0, 0, 0, 0))
            -- tieu de truot vao tu ben trai
            local bx = -sw * 0.6 * (1 - k)
            slant(dl, bx - sw * 0.05, sh * 0.07, sw * 0.62, sh * 0.15, tint(1))
            slant(dl, bx + sw * 0.59, sh * 0.07, sw * 0.012, sh * 0.15, white(0.9))
            put(dl, sh * 0.11, bx + sw * 0.07, sh * 0.088, L(rs.title), ink, 0, sw * 0.47)
            put(dl, sh * 0.04, bx + sw * 0.07, sh * 0.245, rs.sub, white(0.75), 0, sw * 0.6)
            put(dl, sh * 0.04, sw * 0.93, sh * 0.245, L("KẾT QUẢ"), tint(1), 1)

            if rs.rows then
                local rh = sh * 0.105
                for i, e in ipairs(rs.rows) do
                    local p = ease((t - 0.15 - i * 0.1) / 0.4)
                    local x, y = sw * 0.14 + sw * 0.5 * (1 - p), sh * 0.33 + (i - 1) * rh * 1.15
                    if p > 0 then
                        slant(dl, x, y, sw * 0.72, rh, e.me and tint(0.32) or col32(0.12, 0.12, 0.16, 0.95 * a))
                        slant(dl, x, y, sw * 0.075, rh, i == 1 and tint(1) or white(0.18))
                        put(dl, rh * 0.62, x + sw * 0.037, y + rh * 0.18, tostring(i), i == 1 and ink or white(), 0.5)
                        face(dl, x + sw * 0.095, y + rh * 0.1, rh * 0.8, e.did, e.name)
                        put(dl, rh * 0.44, x + sw * 0.095 + rh, y + rh * 0.27, e.name, white(), 0, sw * 0.34)
                        put(dl, rh * 0.52, x + sw * 0.69, y + rh * 0.23, e.value, i == 1 and tint(1) or white(), 1)
                    end
                end
            else
                put(dl, sh * 0.2, sw / 2, sh * 0.31, rs.big, white(), 0.5, sw * 0.8)
                put(dl, sh * 0.042, sw / 2, sh * 0.52, L(rs.unit), tint(1), 0.5)
                local n = #rs.stats
                local cw = math.min(sw * 0.17, sw * 0.86 / n)
                for i, s in ipairs(rs.stats) do
                    local p = ease((t - 0.25 - i * 0.08) / 0.4)
                    local x, y = sw / 2 - cw * n / 2 + (i - 1) * cw, sh * 0.6 + sh * 0.08 * (1 - p)
                    if p > 0 then
                        slant(dl, x + cw * 0.06, y, cw * 0.88, sh * 0.15, col32(0.12, 0.12, 0.16, 0.95 * p))
                        dl:AddRectFilled(V(x + cw * 0.2, y), V(x + cw * 0.8, y + sh * 0.006), tint(p))
                        put(dl, sh * 0.03, x + cw / 2, y + sh * 0.022, L(s[1]), white(0.65), 0.5, cw * 0.75)
                        put(dl, sh * 0.058, x + cw / 2, y + sh * 0.068, s[2], white(), 0.5, cw * 0.75)
                    end
                end
            end

            local function button(label, x, act, main)
                local y, w, h = sh * 0.84, sw * 0.26, sh * 0.1
                imgui.SetCursorScreenPos(V(x, y))
                local hit = imgui.InvisibleButton("##gf_" .. act, V(w, h))
                if hit and t > 0.7 then M.push(act) end      -- tranh bam nham luc vua hien
                local d = imgui.IsItemActive() and 0.7 or 1
                slant(dl, x, y, w, h, main and col32(c[1] * d, c[2] * d, c[3] * d, a) or col32(0.2 * d, 0.2 * d, 0.25 * d, a))
                put(dl, h * 0.46, x + w / 2, y + h * 0.26, label, main and ink or white(), 0.5, w * 0.8)
            end
            button(L("THOÁT"), sw * 0.07, "rs_exit")
            local r = MT.sr
            if rs.race and r and not r.solo and not r.host then
                put(dl, sh * 0.035, sw * 0.93, sh * 0.79, L("Chờ chủ phòng bắt đầu"), white(0.7), 1)
            end
            button(L("ĐẤU LẠI"), sw * 0.67, "rs_again", true)
            dl:PopClipRect()
        end
        function MT.drawRs()
            local rs = MT.rs
            if not rs then return end
            local d = imgui.GetIO().DisplaySize
            local F = imgui.WindowFlags
            imgui.SetNextWindowPos(V(0, 0))
            imgui.SetNextWindowSize(V(d.x, d.y))
            imgui.Begin("##gf_result", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground)
            local ok, err = pcall(body, rs, d.x, d.y)
            imgui.End()
            if not ok then print("[G-FORCE] result: " .. tostring(err)); MT.rs = nil end
        end
    end

    -- ---------- PANEL /d1: ho so, moi nguoi choi, chon che do, tim tran ----------
    -- anh tuy chon (thay duoc): gforce_ui/drift.png  race.png  highway.png  editor.png  bg.png  leaderboard_bg.png
    do
        local V = function(x, y) return imgui.ImVec2(x, y) end
        local MODES = {
            { key = "drift",   name = "TANDEM DRIFT",   sub = "1 vs 1: dẫn và đuổi",       c = { 0.55, 0.25, 0.95 } },
            { key = "race",    name = "SPEED RACE",     sub = "Về đích nhanh nhất, 2-4 người", c = { 0.10, 0.62, 0.52 } },
            { key = "highway", name = "HIGHWAY RACING", sub = "Đấu thanh máu, 2-6 người",    c = { 0.95, 0.45, 0.10 } },
            { key = "editor",  name = "TẠO TRACK",      sub = "Drift, đua, highway",         c = { 0.18, 0.40, 0.90 } },
        }
        local function mode() return MODES[MT.pmode or 1] end
        local function fmtPlaytime(sec)
            sec = sec or 0
            local h, mm = math.floor(sec / 3600), math.floor(sec % 3600 / 60)
            return h > 0 and string.format("%dh%02d", h, mm) or string.format("%dm", mm)
        end
        local function uiImage(key)
            local base = Asset.root("gforce_ui") .. "gforce_ui/" .. key
            return texture(base .. ".png") or texture(base .. ".jpg")
        end
        local function put(dl, size, x, y, color, str, maxw, center)
            str = L(str)
            if not I18N.vn then str = I18N.strip(str) end
            local font = fonts.menu or imgui.GetFont()
            imgui.PushFont(font)
            local w = imgui.CalcTextSize(str).x * size / imgui.GetFontSize()
            imgui.PopFont()
            if maxw and w > maxw then size, w = size * maxw / w, maxw end
            dl:AddTextFontPtr(font, size, V(center and (x - w / 2) or x, y), color, str)
        end
        local function hit(id, x, y, w, h)
            imgui.SetCursorScreenPos(V(x, y))
            local clicked = imgui.InvisibleButton("##pn_" .. id, V(w, h))
            return clicked, imgui.IsItemActive()
        end
        -- ===== animation cua panel =====
        local AN = { a = 1, last = -1, open = 0, view = "", t = 0, page = 0, pt = 0, press = {} }
        -- 0 -> 1 (ease-out cubic), bat dau sau "delay" giay ke tu moc t0
        function AN.k(t0, delay, dur)
            local k = 1 - clamp((clockNow() - t0 - delay) / (dur or 0.35), 0, 1)
            return 1 - k * k * k
        end
        -- nay nhe qua dich roi ve cho
        function AN.back(t0, delay, dur)
            local k = clamp((clockNow() - t0 - delay) / (dur or 0.45), 0, 1) - 1
            return 1 + k * k * (2.4 * k + 1.4)
        end
        -- vet sang quet ngang nut chinh
        function AN.shine(dl, x, y, w, h)
            local k = (clockNow() % 2.8) / 0.7
            if k > 1 then return end
            local sx = x - h + (w + h * 2) * k
            dl:PushClipRect(V(x + h * 0.08, y), V(x + w - h * 0.08, y + h), true)
            dl:AddLine(V(sx - h * 0.25, y + h), V(sx + h * 0.25, y), col32(1, 1, 1, 0.22), h * 0.3)
            dl:AddLine(V(sx + h * 0.1, y + h), V(sx + h * 0.6, y), col32(1, 1, 1, 0.14), h * 0.1)
            dl:PopClipRect()
        end
        local function button(dl, id, text, x, y, w, h, fill, ink)
            local clicked, held = hit(id, x, y, w, h)
            -- nhan giu: nut lun xuong muot roi bat len
            local p = AN.press[id] or 0
            p = p + ((held and 1 or 0) - p) * clamp(imgui.GetIO().DeltaTime * 18, 0, 1)
            AN.press[id] = p
            local dx, dy = w * 0.025 * p, h * 0.05 * p
            local p0, p1 = V(x + dx, y + dy), V(x + w - dx, y + h - dy)
            dl:AddRectFilled(p0, p1, fill, h * 0.12)
            if p > 0.01 then dl:AddRectFilled(p0, p1, col32(1, 1, 1, 0.22 * p), h * 0.12) end
            put(dl, h * 0.42 * (1 - 0.05 * p), x + w / 2, y + h * 0.29 + dy * 0.4, ink, text, w * 0.86, true)
            return clicked and not AN.out
        end
        -- the che do: anh rieng neu co, khong thi ve mac dinh
        local function art(dl, m, x, y, w, h)
            local img = uiImage(m.key)
            if img then
                -- anh vuong: cat giua theo ty le khung, khong bi keo meo
                local cu, cv = math.max(0, (1 - w / h) / 2), math.max(0, (1 - h / w) / 2)
                dl:AddImage(img, V(x, y), V(x + w, y + h), V(cu, cv), V(1 - cu, 1 - cv), col32(1, 1, 1, 1))
            else
                dl:AddRectFilled(V(x, y), V(x + w, y + h), col32(m.c[1] * 0.45, m.c[2] * 0.45, m.c[3] * 0.45, 1), 10)
                dl:PushClipRect(V(x, y), V(x + w, y + h), true)
                for i = 0, 5 do
                    local sx = x + w * 0.3 + i * w * 0.17
                    dl:AddLine(V(sx, y + h), V(sx + h * 0.55, y), col32(m.c[1], m.c[2], m.c[3], 0.55), (i % 2 == 0) and w * 0.07 or w * 0.02)
                end
                dl:PopClipRect()
            end
            dl:AddRectFilled(V(x, y + h * 0.66), V(x + w, y + h), col32(0, 0, 0, 0.6))
        end

        -- the chon track noi bat: ban do nho, vien sang nhap nhay
        function AN.trackCard(dl, m, x, y, w, h)
            local clicked, held = hit("tpick", x, y, w, h)
            local r, g, b = math.min(1, m.c[1] * 1.6), math.min(1, m.c[2] * 1.6), math.min(1, m.c[3] * 1.6)
            local d = held and w * 0.015 or 0
            x, y, w, h = x + d, y + d, w - d * 2, h - d * 2
            dl:AddRectFilled(V(x, y), V(x + w, y + h), col32(0.06, 0.07, 0.12, 0.96), 13)
            dl:AddRectFilled(V(x, y), V(x + w, y + h * 0.2), col32(r, g, b, 0.9), 13, 3)
            put(dl, h * 0.11, x + w / 2, y + h * 0.045, col32(0.04, 0.05, 0.08, 1), "CHỌN TRACK", w * 0.9, true)
            local name = M.trackFits(m.key) and tostring((M.info())) or nil
            put(dl, h * 0.16, x + w / 2, y + h * 0.5, col32(1, 1, 1, 1), name or "NGẪU NHIÊN", w * 0.9, true)
            AN.shine(dl, x, y, w, h)
            return clicked and not AN.out
        end

        local function hosting()
            local r = MT.sr
            return r and r.host and not r.solo and r.phase == "lobby" and r or nil
        end
        local function memberCount(r) local n = 0; for _ in pairs(r.members) do n = n + 1 end return n end
        local function invitePlayer(id)
            local key = mode().key
            if key == "drift" then
                if MT.sr then note(L("Đang đua, hãy rời cuộc đua trước")); return end
                if M.ensureTrack("drift") then M.push("vs", id) end
                return
            end
            local hw = key == "highway"
            if not MT.sr then MT.srCmd(hw and "srhw" or "srroom") end
            local r = hosting()
            if not r then return end
            if (r.hw or false) ~= hw then note(L("Phòng đang mở khác chế độ, hãy rời phòng trước")); return end
            MT.srCmd("srinv", id)
        end

        -- nguoi dung G-Force (biet Discord) len truoc, roi nguoi choi gan day
        local function playerList()
            if not sampOn() then return {} end
            local known, recent, out = knownList(), {}, {}
            for _, p in ipairs((select(2, M.players()))) do if p.id then recent[p.id] = true end end
            for _, p in ipairs(onlinePlayers()) do
                out[#out + 1] = { id = p.id, name = p.name, did = known[p.name],
                                  rank = known[p.name] and 1 or recent[p.id] and 2 or 3 }
            end
            table.sort(out, function(a, b) if a.rank ~= b.rank then return a.rank < b.rank end return a.id < b.id end)
            return out
        end

        -- ---------- man chon map (full man hinh) ----------
        function MT.drawMaps(dl, sw, sh, now, fade)
            local MS = M.mapSel
            local list, status, cur, busy, prog = MS.state()
            local ar, ag, ab = cfg.accr, cfg.accg, cfg.accb
            local white, grey, dark, glass
            local function a(k)
                fade(k)
                white, grey, dark = col32(1, 1, 1, 1), col32(0.68, 0.72, 0.8, 1), col32(0.05, 0.06, 0.1, 1)
                glass = col32(0.1, 0.12, 0.18, 0.95)
            end
            local function cover(img, x, y, w, h, zoom)   -- anh 16:9 lap day khung, khong meo
                local r = (w / h) / (16 / 9)
                local u, v = r < 1 and (1 - r) / 2 or 0, r > 1 and (1 - 1 / r) / 2 or 0
                u, v = u + (1 - 2 * u) * zoom, v + (1 - 2 * v) * zoom
                dl:AddImage(img, V(x, y), V(x + w, y + h), V(u, v), V(1 - u, 1 - v), col32(1, 1, 1, 1))
            end

            MT.msel = math.max(1, math.min(MT.msel or 1, #list))
            local m = list[MT.msel]

            -- tieu de + nut tren
            local tk = AN.k(AN.mt, 0)
            a(tk)
            local ty = sh * 0.04 - (1 - tk) * sh * 0.08
            dl:AddRectFilled(V(sw * 0.045, ty), V(sw * 0.045 + sh * 0.012, ty + sh * 0.075), col32(ar, ag, ab, 1), 3)
            put(dl, sh * 0.07, sw * 0.045 + sh * 0.035, ty, white, "CHỌN MAP", sw * 0.4)
            if button(dl, "mref", "LÀM MỚI", sw * 0.69, ty, sw * 0.13, sh * 0.08, glass, white) then MS.act("refresh") end
            if button(dl, "mback", "QUAY LẠI", sw * 0.835, ty, sw * 0.12, sh * 0.08, glass, white) then
                MT.maps, AN.view = false, ""
            end

            if not m then
                put(dl, sh * 0.045, sw / 2, sh * 0.47, grey, status ~= "" and status or "Chưa có map nào", sw * 0.8, true)
                return
            end

            -- anh lon ben trai: doi map thi truot vao va thu phong nhe
            if AN.msel ~= MT.msel then AN.msel, AN.mc = MT.msel, now end
            local hk, ck = AN.back(AN.mt, 0.06), AN.k(AN.mc, 0, 0.35)
            local x, y, w, h = sw * 0.045 - (1 - hk) * sw * 0.2, sh * 0.15, sw * 0.6, sh * 0.62
            a(AN.k(AN.mt, 0.06) * (0.25 + 0.75 * ck))
            dl:AddRectFilled(V(x, y), V(x + w, y + h), glass, 14)
            local img = MS.preview(m)
            local slide = (1 - ck) * w * 0.05
            if img then
                dl:PushClipRect(V(x, y), V(x + w, y + h), true)
                cover(img, x + slide, y, w, h, 0.012 + 0.012 * math.sin(now * 0.6))
                dl:PopClipRect()
            else
                put(dl, sh * 0.04, x + w / 2, y + h * 0.45, grey, "Chưa có ảnh xem trước", w * 0.8, true)
            end
            dl:AddRectFilled(V(x, y + h * 0.82), V(x + w, y + h), col32(0, 0, 0, 0.62))
            put(dl, h * 0.09, x + w * 0.03 + slide, y + h * 0.855, white, m.name, w * 0.7)
            if m.kind then
                dl:AddRectFilled(V(x + w * 0.77, y + h * 0.855), V(x + w * 0.97, y + h * 0.96), col32(ar, ag, ab, 1), 8)
                local light = 0.299 * ar + 0.587 * ag + 0.114 * ab > 0.5
                put(dl, h * 0.055, x + w * 0.87, y + h * 0.877, light and col32(0.07, 0.06, 0.05, 1) or white, m.kind, w * 0.18, true)
            end
            local on = cur == m
            dl:AddRect(V(x, y), V(x + w, y + h), on and col32(ar, ag, ab, 0.7 + 0.3 * math.sin(now * 4)) or col32(1, 1, 1, 0.3), 14, 15, on and 6 or 2)

            -- cot nut ben phai, troi len lan luot
            local bx, bw = sw * 0.665, sw * 0.29
            local function row(i, id, text, yy, hh, fill, ink)
                local d = 0.1 + i * 0.07
                a(AN.k(AN.mt, d, 0.25))
                local ox = (1 - AN.back(AN.mt, d)) * sw * 0.15
                return button(dl, id, text, bx + ox, sh * yy, bw, sh * hh, fill or glass, ink or white)
            end
            a(AN.k(AN.mt, 0.1))
            local state = on and "ĐANG ĐẶT TRONG GAME" or m.ready and "SẴN SÀNG" or "CHƯA TẢI"
            put(dl, sh * 0.036, bx + bw / 2, sh * 0.165, on and col32(0.3, 1, 0.65, 1) or grey, state, bw, true)
            local red = col32(ar, ag, ab, 1)
            if m.ready then
                if m.touge then     -- map deo: hai diem xuat phat
                    if row(0, "mtpup", "UPHILL  (LÊN ĐÈO)", 0.24, 0.095, red, dark) then MS.act("tp", m, "up"); AN.out = now end
                    if row(1, "mtpdn", "DOWNHILL  (XUỐNG ĐÈO)", 0.345, 0.095, red, dark) then MS.act("tp", m, "down"); AN.out = now end
                else
                    if row(0, "mtp", m.city and "TP TỚI THÀNH PHỐ" or "TP TỚI ĐƯỜNG ĐUA", 0.24, 0.2, red, dark) then MS.act("tp", m); AN.out = now end
                    AN.shine(dl, bx, sh * 0.24, bw, sh * 0.2)
                end
            else
                local label = busy and "ĐANG TẢI..." or string.format(L("TẢI MAP  %.1f MB"), (m.total or 0) / 1048576)
                if row(0, "mdl", label, 0.24, 0.2, red, dark) and not busy then MS.act("download", m) end
                AN.shine(dl, bx, sh * 0.24, bw, sh * 0.2)
                if busy then
                    a(1)
                    dl:AddRectFilled(V(bx, sh * 0.47), V(bx + bw, sh * 0.5), col32(1, 1, 1, 0.12), sh * 0.015)
                    dl:AddRectFilled(V(bx, sh * 0.47), V(bx + bw * clamp(prog, 0.03, 1), sh * 0.5), red, sh * 0.015)
                end
            end
            a(1)
            if status ~= "" then put(dl, sh * 0.028, bx + bw / 2, sh * 0.538, grey, status, bw, true) end

            -- dai anh nho phia duoi (moi trang 5 map)
            local per = 5
            local pages = math.max(1, math.ceil(#list / per))
            MT.mpage = math.min(MT.mpage or 0, pages - 1)
            local gap, tw, th = sw * 0.008, sw * 0.164, sh * 0.17
            for i = 1, per do
                local n = MT.mpage * per + i
                local e = list[n]
                if e then
                    local d = 0.12 + i * 0.06
                    a(AN.k(AN.mt, d, 0.25))
                    local tx, yy = sw * 0.045 + (i - 1) * (tw + gap), sh * 0.8 + (1 - AN.back(AN.mt, d)) * sh * 0.2
                    local sel = n == MT.msel
                    if sel then yy = yy - sh * 0.012 end
                    dl:AddRectFilled(V(tx, yy), V(tx + tw, yy + th), glass, 8)
                    local t = MS.preview(e)
                    if t then cover(t, tx, yy, tw, th, 0) end
                    dl:AddRectFilled(V(tx, yy + th * 0.7), V(tx + tw, yy + th), col32(0, 0, 0, 0.65))
                    put(dl, th * 0.17, tx + tw / 2, yy + th * 0.76, white, e.name, tw * 0.92, true)
                    dl:AddRect(V(tx, yy), V(tx + tw, yy + th), sel and red or col32(1, 1, 1, 0.2), 8, 15, sel and 6 or 2)
                    if hit("mthumb" .. n, tx, yy, tw, th) then MT.msel = n end
                end
            end
            if pages > 1 then
                a(1)
                if button(dl, "mprev", "<", sw * 0.91, sh * 0.8, sw * 0.045, sh * 0.08, glass, white) then MT.mpage = (MT.mpage - 1) % pages end
                if button(dl, "mnext", ">", sw * 0.91, sh * 0.89, sw * 0.045, sh * 0.08, glass, white) then MT.mpage = (MT.mpage + 1) % pages end
            end
        end

        local function body(sw, sh)
            local dl = imgui.GetWindowDrawList()
            dl:PushClipRectFullScreen()
            local now = clockNow()
            if now - AN.last > 0.25 then AN.open, AN.view, AN.out, AN.press = now, "", nil, {} end   -- vua mo panel
            AN.last = now
            AN.a = AN.k(AN.open, 0, 0.25)
            if AN.out then
                AN.a = AN.a * clamp(1 - (now - AN.out) / 0.18, 0, 1)
                if now - AN.out >= 0.18 then MT.panel, MT.picker, MT.maps, MT.tpick, AN.last = false, false, false, false, -1 end
            end
            local white, grey, dark, panel
            -- dat do mo cho phan sap ve (mau phai tao lai theo do mo moi)
            local function fade(k)
                gfAlpha = AN.a * clamp(k, 0, 1)
                white, grey, dark = col32(1, 1, 1, 1), col32(0.65, 0.69, 0.78, 1), col32(0.05, 0.06, 0.1, 1)
                panel = col32(0.1, 0.12, 0.18, 0.95)
            end
            fade(1)
            local ar, ag, ab = cfg.accr, cfg.accg, cfg.accb
            local bg = uiImage("bg")
            if not (MT.maps or MT.lb or MT.tpick) then
                dl:AddRectFilled(V(0, 0), V(sw, sh), col32(0, 0, 0, 0.2))
            elseif bg then
                dl:AddImage(bg, V(0, 0), V(sw, sh), V(0, 0), V(1, 1), col32(1, 1, 1, 1))
                dl:AddRectFilled(V(0, 0), V(sw, sh), col32(0, 0, 0, 0.45))
            else
                dl:AddRectFilled(V(0, 0), V(sw, sh), col32(0.035, 0.045, 0.08, 0.96))
                for i = -1, 5 do            -- soc cheo troi cham
                    local x = sw * 0.45 + (i + (now * 0.12) % 1) * sh * 0.2
                    dl:AddLine(V(x, sh), V(x + sh * 0.45, 0), col32(ar, ag, ab, 0.1), sh * 0.018)
                end
            end

            if MT.maps then
                if not AN.mapsOn then AN.mapsOn, AN.mt, AN.msel = true, now, nil; M.mapSel.begin() end
                MT.drawMaps(dl, sw, sh, now, fade)
                dl:PopClipRect()
                return
            end
            AN.mapsOn = false

            local info = not MT.picker and waitInfo() or nil
            local view = MT.tpick and "tpick" or MT.lb and "lb" or info and "wait" or "main"
            if view ~= AN.view then AN.view, AN.t, AN.pt = view, now, now + 0.12 end

            if MT.tpick then
                -- chon track: 6 the moi trang, co ban do nho
                local list = MT.tlist or {}
                local pages = math.max(1, math.ceil(#list / 6))
                local page = (MT.tpage or 0) % pages
                local c = MT.tkind == "race" and MODES[2].c or MODES[1].c
                local r, g, b = math.min(1, c[1] * 1.6), math.min(1, c[2] * 1.6), math.min(1, c[3] * 1.6)
                fade(1)
                put(dl, sh * 0.06, sw / 2, sh * 0.1, white, "CHỌN TRACK", sw * 0.8, true)
                if #list == 0 then
                    put(dl, sh * 0.035, sw / 2, sh * 0.45, grey,
                        MT.tkind == "race" and "Chưa có track đua" or "Chưa có track drift", sw * 0.8, true)
                end
                local gap = sw * 0.02
                local w, h = (sw * 0.8 - gap * 2) / 3, sh * 0.29
                -- vua mo / doi trang -> chay lai hieu ung
                local t, key = imgui.GetTime(), tostring(MT.tkind) .. page
                if AN.tkey ~= key or t - (AN.tseen or 0) > 0.25 then AN.tkey, AN.tin, AN.tp = key, t, {} end
                AN.tseen = t
                for i = 1, 6 do
                    local n = list[page * 6 + i]
                    if n then
                        local x, y = sw * 0.1 + ((i - 1) % 3) * (w + gap), sh * 0.21 + math.floor((i - 1) / 3) * (h + gap)
                        local clicked, held = hit("trk" .. i, x, y, w, h)
                        local on = M.trackFits(MT.tkind) and tostring((M.info())) == n
                        local age = t - AN.tin - (i - 1) * 0.06
                        local u = clamp(age / 0.45, 0, 1) - 1
                        local pop = 1 + u * u * (2.4 * u + 1.4)          -- nay nhe
                        local pr = AN.tp[i] or 0
                        pr = pr + ((held and 1 or 0) - pr) * clamp(imgui.GetIO().DeltaTime * 18, 0, 1)
                        AN.tp[i] = pr
                        local grow = (on and 0.012 * (1 + math.sin(t * 3)) or 0) - 0.04 * pr
                        local cx, cy = x - w * grow / 2, y - h * grow / 2 + (1 - pop) * h * 0.35
                        local cw, ch = w * (1 + grow), h * (1 + grow)
                        gfAlpha = AN.a * clamp(age / 0.25, 0, 1)
                        dl:AddRectFilled(V(cx, cy), V(cx + cw, cy + ch), col32(0.1, 0.12, 0.18, 0.95), 14)
                        if on then dl:AddRectFilled(V(cx, cy), V(cx + cw, cy + ch), col32(1, 0.8, 0.2, 0.12 + 0.06 * math.sin(t * 3)), 14) end
                        if pr > 0.01 then dl:AddRectFilled(V(cx, cy), V(cx + cw, cy + ch), col32(r, g, b, 0.3 * pr), 14) end
                        put(dl, h * 0.15, cx + cw / 2, cy + ch * 0.42, col32(1, 1, 1, 1), n, cw * 0.92, true)
                        if on then
                            local bw = cw * (0.3 + 0.08 * math.sin(t * 3))
                            dl:AddRectFilled(V(cx + (cw - bw) / 2, cy + ch * 0.93), V(cx + (cw + bw) / 2, cy + ch * 0.955), col32(1, 0.8, 0.2, 1), 4)
                        end
                        if clicked then
                            M.push("load", n)
                            MT.tpick = false
                        end
                    end
                end
                gfAlpha = AN.a
                if pages > 1 and button(dl, "tnext", L("TRANG KẾ ") .. (page + 1) .. "/" .. pages, sw * 0.73, sh * 0.86, sw * 0.2, sh * 0.075, panel, white) then
                    MT.tpage = page + 1
                end
                if button(dl, "tback", "ĐÓNG", sw * 0.4, sh * 0.86, sw * 0.2, sh * 0.075, panel, white) then MT.tpick = false end
                dl:PopClipRect()
                return
            end

            if MT.lb then
                if not MT.lbOpened then MT.lbOpened = true; M.lbRefresh() end
                local ttl = AN.k(AN.t, 0)
                fade(ttl)
                local lbg = uiImage("leaderboard_bg") or M.art("driftcam_skins/menu_bg") or bg
                if lbg then
                    dl:AddImage(lbg, V(0, 0), V(sw, sh), V(0, 0), V(1, 1), col32(1, 1, 1, ttl))
                    dl:AddRectFilled(V(0, 0), V(sw, sh), col32(0, 0, 0, 0.45 * ttl))
                end
                put(dl, sh * 0.065, sw / 2, sh * (0.045 - 0.04 * (1 - ttl)), white, "BẢNG XẾP HẠNG", sw * 0.8, true)
                local top = M.lbTop()
                local x, y, w, h = sw * 0.045, sh * 0.12, sw * 0.91, sh * 0.78
                dl:AddRectFilled(V(x, y), V(x + w, y + h), panel, 14)
                local per, rh, gap = 6, h * 0.095, h * 0.028
                local avSz = rh * 0.8
                local nameX = 0.03 + (avSz / w) + 0.015     -- avSz la pixel-h, quy doi tam ve ty le w de cot thang hang voi avatar
                local hy = y + h * 0.025
                put(dl, sh * 0.026, x + w * nameX, hy, grey, "TÊN", w * 0.3)
                put(dl, sh * 0.026, x + w * 0.56, hy, grey, "GIỜ CHƠI", w * 0.16, true)
                put(dl, sh * 0.026, x + w * 0.74, hy, grey, "THẮNG", w * 0.14, true)
                put(dl, sh * 0.026, x + w * 0.92, hy, grey, "D / R / H", w * 0.18, true)
                local rows = top.rows or {}
                local pages = math.max(1, math.ceil(#rows / per))
                MT.lbpage = math.min(MT.lbpage or 0, pages - 1)
                for i = 1, per do
                    local rk = AN.k(AN.pt, (i - 1) * 0.05, 0.3)
                    local rx = x - (1 - rk) * w * 0.12
                    fade(ttl * rk)
                    local e = rows[MT.lbpage * per + i]
                    if e then
                        local ry = y + h * 0.1 + (i - 1) * (rh + gap)
                        -- moi hang mot o rieng, co khoang cach, khong dinh chum
                        dl:AddRectFilled(V(rx + w * 0.025, ry), V(rx + w * 0.975, ry + rh), col32(1, 1, 1, 0.07), 8)
                        local rank = MT.lbpage * per + i
                        if e.did then profile(e.did) end
                        local u = e.did and DC.users[e.did]
                        local shown = (u and u.name) or e.name     -- co Discord: ten that; khong thi: ten SAMP luc bao cao
                        face(dl, rx + w * 0.03, ry + rh * 0.1, avSz, e.did, shown)
                        local nameCol = rank <= 3 and col32(1, 0.8, 0.2, 1) or white
                        put(dl, rh * 0.34, rx + w * nameX, ry + rh * 0.14, nameCol,
                            string.format("#%d  %s", rank, shown), w * 0.3)
                        if u and u.uname then
                            put(dl, rh * 0.22, rx + w * nameX, ry + rh * 0.58, grey, "@" .. u.uname, w * 0.3)
                        end
                        put(dl, rh * 0.32, rx + w * 0.56, ry + rh * 0.32, grey, fmtPlaytime(e.sec), w * 0.16, true)
                        put(dl, rh * 0.38, rx + w * 0.74, ry + rh * 0.3, col32(0.3, 1, 0.65, 1),
                            tostring((e.dw or 0) + (e.rw or 0) + (e.hw or 0)), w * 0.14, true)
                        put(dl, rh * 0.26, rx + w * 0.92, ry + rh * 0.34, grey,
                            string.format("%d/%d/%d", e.dw or 0, e.rw or 0, e.hw or 0), w * 0.18, true)
                    end
                end
                fade(ttl)
                if top.status ~= "" then put(dl, sh * 0.03, x + w / 2, y + h * 0.5, grey, top.status, w * 0.6, true) end
                local by = y + h * 0.9
                if button(dl, "lbrefresh2", "LÀM MỚI", x, by, w * 0.17, h * 0.08, panel, white) then M.lbRefresh() end
                if pages > 1 then
                    if button(dl, "lbprev", "<", x + w * 0.42, by, w * 0.07, h * 0.08, col32(1, 1, 1, 0.1), white) then
                        MT.lbpage, AN.pt = (MT.lbpage - 1) % pages, now
                    end
                    put(dl, sh * 0.026, x + w * 0.5, by + h * 0.022, grey, (MT.lbpage + 1) .. "/" .. pages, w * 0.1, true)
                    if button(dl, "lbnext", ">", x + w * 0.51, by, w * 0.07, h * 0.08, col32(1, 1, 1, 0.1), white) then
                        MT.lbpage, AN.pt = (MT.lbpage + 1) % pages, now
                    end
                end
                if button(dl, "lbback", "ĐÓNG", x + w - w * 0.17, by, w * 0.17, h * 0.08, panel, white) then
                    MT.lb, MT.lbOpened = false, false
                end
                dl:PopClipRect()
                return
            end

            local m = mode()
            local r = MT.sr
            -- mau cua menu
            local navy = function() return col32(0.09, 0.11, 0.17, 1) end
            local bar = function() return col32(0.11, 0.12, 0.16, 0.96) end
            local paper = function() return col32(0.92, 0.93, 0.95, 0.97) end
            local yellow = function() return col32(1, 0.78, 0.22, 1) end
            if info then MT.tab, MT.inv = 2, false end
            local tab = MT.tab or 1
            local x0, W, gap = sw * 0.045, math.min(sw * 0.46, sh * 1.05), sh * 0.014

            -- thanh tren kieu hub: tab + cai dat + BXH + dong
            local tk = AN.k(AN.open, 0.05)
            local ty, th = sh * 0.04 - (1 - tk) * sh * 0.1, sh * 0.1
            local newVer = M.up and M.up.latest > M.up.BUILD
            fade(tk)
            dl:AddRectFilled(V(x0, ty), V(x0 + sw * 0.6, ty + th), bar(), 10)
            local cx = x0
            local function top(id, ww, on, draw)
                local x, w = cx, sw * ww
                cx = cx + w
                local clicked = hit(id, x, ty, w, th)
                draw(x, w, on and white or grey)
                if on then dl:AddRectFilled(V(x + w * 0.1, ty + th - 5), V(x + w * 0.9, ty + th), col32(0.2, 0.6, 0.95, 1), 2) end
                return clicked and not AN.out
            end
            local function label(text)
                return function(x, w, ink) put(dl, th * 0.34, x + w / 2, ty + th * 0.32, ink, text, w * 0.9, true) end
            end
            local function goTab(i) if not info then MT.tab, MT.inv, AN.t = i, false, now end end
            for i, name in ipairs({ "CHƠI ĐƠN", "NHIỀU NGƯỜI", "XƯỞNG" }) do
                if top("tab" .. i, ({ 0.13, 0.165, 0.1 })[i], tab == i, label(name)) then goTab(i) end
            end
            if top("tab4", 0.11, false, label("CÀI ĐẶT")) and not info then MT.panel, M.wantSettings = false, "general" end
            if newVer then      -- nhan do kieu "CLAIM" phia tren tab
                local bx = cx - sw * 0.092
                dl:AddRectFilled(V(bx, ty - th * 0.3), V(bx + sw * 0.074, ty + th * 0.12), col32(0.93, 0.2, 0.3, 1), 8)
                put(dl, th * 0.26, bx + sw * 0.037, ty - th * 0.23, white, "MỚI", sw * 0.07, true)
            end
            if top("lbopen", 0.055, false, function(x, w)          -- cup = bang xep hang
                local mx, u = x + w / 2, th * 0.11
                dl:AddRectFilled(V(mx - u * 1.4, ty + u * 2.3), V(mx + u * 1.4, ty + u * 4.8), white, u * 1.1, 12)
                dl:AddCircle(V(mx - u * 1.5, ty + u * 3.3), u * 0.8, white, 12, 2)
                dl:AddCircle(V(mx + u * 1.5, ty + u * 3.3), u * 0.8, white, 12, 2)
                dl:AddRectFilled(V(mx - u * 0.3, ty + u * 4.6), V(mx + u * 0.3, ty + u * 6), white)
                dl:AddRectFilled(V(mx - u * 1.2, ty + u * 6), V(mx + u * 1.2, ty + u * 6.7), white, 2)
            end) then MT.lb, MT.lbOpened, MT.lbpage = true, false, 0 end
            if top("close", 0.04, false, label("X")) then AN.out = now end

            -- ho so nguoi choi (goc tren phai)
            local rx, rw = sw * 0.685, sw * 0.27
            do
                local w, h = rw, sh * 0.12
                local x, y = rx + (1 - tk) * sw * 0.1, sh * 0.04
                dl:AddRectFilled(V(x, y), V(x + w, y + h), bar(), 10)
                local ok, id = pcall(myId)
                local name = ok and id and nick(id) or "Player"
                local did = M.discordId()
                local av = h * 0.8
                face(dl, x + w - av - h * 0.1, y + h * 0.1, av, did, name)
                dl:AddRect(V(x + w - av - h * 0.1, y + h * 0.1), V(x + w - h * 0.1, y + h * 0.9), yellow(), 6, 15, 3)
                local u = did and DC.users[did]
                put(dl, h * 0.36, x + w * 0.05, y + h * 0.14, white, name, w - av - w * 0.12)
                put(dl, h * 0.23, x + w * 0.05, y + h * 0.62, grey,
                    u and u.name or (did and "Discord" or "Discord: chưa đăng nhập"), w - av - w * 0.12)
            end

            -- hinh ve tren the
            local function car(x, y, sz, ink, hole)   -- xe nhin tu tren
                dl:AddRectFilled(V(x, y), V(x + sz * 0.5, y + sz), ink, sz * 0.18)
                dl:AddRectFilled(V(x + sz * 0.09, y + sz * 0.24), V(x + sz * 0.41, y + sz * 0.4), hole, sz * 0.05)
                dl:AddRectFilled(V(x + sz * 0.09, y + sz * 0.66), V(x + sz * 0.41, y + sz * 0.76), hole, sz * 0.05)
            end
            local function icon(kind, x, y, sz, ink, hole)
                if kind == "drift" then
                    car(x + sz * 0.45, y, sz, ink, hole)
                    for i = 0, 1 do dl:AddLine(V(x + i * sz * 0.22, y + sz), V(x + sz * 0.42 + i * sz * 0.22, y + sz * 0.5), ink, sz * 0.05) end
                elseif kind == "tandem" then
                    car(x + sz * 0.1, y + sz * 0.18, sz * 0.8, ink, hole)
                    car(x + sz * 0.65, y, sz * 0.8, ink, hole)
                elseif kind == "flag" then
                    dl:AddRectFilled(V(x + sz * 0.1, y), V(x + sz * 0.16, y + sz), ink)
                    for i = 0, 3 do for j = 0, 2 do
                        if (i + j) % 2 == 0 then
                            local px, py, c = x + sz * 0.16 + i * sz * 0.21, y + j * sz * 0.19, sz * 0.21
                            dl:AddRectFilled(V(px, py), V(px + c, py + sz * 0.19), ink)
                        end
                    end end
                    dl:AddRect(V(x + sz * 0.16, y), V(x + sz, y + sz * 0.57), ink, 0, 15, 2)
                elseif kind == "road" then
                    dl:AddLine(V(x + sz * 0.1, y + sz), V(x + sz * 0.4, y), ink, sz * 0.08)
                    dl:AddLine(V(x + sz * 0.95, y + sz), V(x + sz * 0.65, y), ink, sz * 0.08)
                    for i = 0, 2 do dl:AddRectFilled(V(x + sz * 0.49, y + i * sz * 0.36), V(x + sz * 0.56, y + i * sz * 0.36 + sz * 0.22), ink) end
                elseif kind == "house" then
                    dl:AddLine(V(x, y + sz * 0.42), V(x + sz * 0.6, y), ink, sz * 0.08)
                    dl:AddLine(V(x + sz * 0.6, y), V(x + sz * 1.2, y + sz * 0.42), ink, sz * 0.08)
                    dl:AddRectFilled(V(x + sz * 0.3, y + sz * 0.5), V(x + sz * 0.9, y + sz * 0.86), ink, sz * 0.14)
                    for _, k in ipairs({ 0.34, 0.74 }) do dl:AddRectFilled(V(x + sz * k, y + sz * 0.82), V(x + sz * (k + 0.12), y + sz), ink, 3) end
                end
            end

            if info then
                local u, Wd = sh * 0.01, sw * 0.3
                local H = u * 8.8 + #info.rows * u * 9 + (info.info and u * 3.8 or 0) + u * 9.4
                if H > sh * 0.76 then u = u * sh * 0.76 / H; H = sh * 0.76 end
                fade(AN.k(AN.t, 0.05))
                imgui.SetCursorScreenPos(V(sw * 0.955 - Wd, sh * 0.2))
                waitBody(info, u, Wd, H)
            end

            if MT.inv then
                -- danh sach moi (thay cho cac the)
                local lk = AN.k(AN.t, 0.04)
                local x, y, w, h = x0, sh * 0.165, W, sh * 0.795
                fade(lk)
                dl:AddRectFilled(V(x, y), V(x + w, y + h), bar(), 12)
                put(dl, sh * 0.038, x + w * 0.05, y + h * 0.03, white, "MỜI NGƯỜI CHƠI", w * 0.7)
                if button(dl, "invclose", "ĐÓNG", x + w * 0.77, y + h * 0.015, w * 0.2, h * 0.085, col32(1, 1, 1, 0.1), white) then MT.inv = false end
                local list, per = playerList(), 5
                local pages = math.max(1, math.ceil(#list / per))
                MT.ppage = math.min(MT.ppage or 0, pages - 1)
                local rh = h * 0.14
                if #list == 0 then put(dl, sh * 0.032, x + w * 0.05, y + h * 0.16, grey, "Chưa thấy ai trong server", w * 0.9) end
                local x0 = x
                for i = 1, per do
                    local rk = AN.k(AN.pt, (i - 1) * 0.05, 0.3)      -- dong truot vao lan luot
                    local x = x0 - (1 - rk) * w * 0.18
                    fade(lk * rk)
                    local p = list[MT.ppage * per + i]
                    if p then
                        local top = y + h * 0.12 + (i - 1) * (rh + h * 0.008)
                        dl:AddRectFilled(V(x + w * 0.03, top), V(x + w * 0.97, top + rh), col32(1, 1, 1, 0.06), 6)
                        face(dl, x + w * 0.05, top + rh * 0.1, rh * 0.8, p.did, p.name)
                        put(dl, rh * 0.38, x + w * 0.07 + rh * 0.8, top + rh * 0.12, white, p.name, w * 0.45)
                        put(dl, rh * 0.28, x + w * 0.07 + rh * 0.8, top + rh * 0.58, p.did and col32(0.3, 1, 0.65, 1) or grey,
                            "ID " .. p.id .. (p.did and "  G-FORCE" or ""), w * 0.45)
                        local inRoom = r and r.members and r.members[p.id]
                        local waiting = r and r.pending and (r.pending[p.id] or 0) > clockNow()
                        if inRoom then put(dl, rh * 0.34, x + w * 0.83, top + rh * 0.32, col32(0.3, 1, 0.65, 1), "ĐÃ VÀO", w * 0.24, true)
                        elseif waiting then put(dl, rh * 0.34, x + w * 0.83, top + rh * 0.32, grey, "ĐÃ MỜI", w * 0.24, true)
                        elseif button(dl, "inv" .. p.id, "MỜI", x + w * 0.71, top + rh * 0.14, w * 0.24, rh * 0.72, col32(ar, ag, ab, 1), dark) then
                            invitePlayer(p.id)
                        end
                    end
                end
                fade(lk)
                local by = y + h * 0.88
                if pages > 1 then
                    if button(dl, "prev", "<", x + w * 0.05, by, w * 0.22, h * 0.09, col32(1, 1, 1, 0.1), white) then MT.ppage, AN.pt = (MT.ppage - 1) % pages, now end
                    put(dl, sh * 0.03, x + w / 2, by + h * 0.025, grey, (MT.ppage + 1) .. "/" .. pages, w * 0.3, true)
                    if button(dl, "nextp", ">", x + w * 0.73, by, w * 0.22, h * 0.09, col32(1, 1, 1, 0.1), white) then MT.ppage, AN.pt = (MT.ppage + 1) % pages, now end
                end
                dl:PopClipRect()
                return
            end

            -- the: cot (0/1), hang (0/1/2), rong (1 = nua, 2 = ca hang)
            local tw, hh = (W - gap) / 2, sh * 0.23
            local n = 0
            local function tile(id, title, sub, kind, col, row, span, on)
                n = n + 1
                local d = 0.04 + n * 0.04
                local x, y = x0 + col * (tw + gap), sh * 0.165 + row * (hh + gap)
                local w, h = span == 2 and W or tw, row == 2 and sh * 0.2 or hh
                x = x - (1 - AN.k(AN.t, d)) * sw * 0.06
                fade(AN.k(AN.t, d, 0.25))
                local clicked, held = hit(id, x, y, w, h)
                local wide = span == 2
                local ink = wide and white or navy()
                local back = wide and col32(0.16, 0.4, 0.68, 0.98) or paper()
                dl:AddRectFilled(V(x, y), V(x + w, y + h), back, 8)
                if held then dl:AddRectFilled(V(x, y), V(x + w, y + h), col32(0.2, 0.6, 0.95, 0.25), 8) end
                if on then dl:AddRect(V(x, y), V(x + w, y + h), yellow(), 8, 15, 5) end
                local sz = h * 0.48
                icon(kind, x + w - sz * 1.4, y + h - sz * 1.1, sz, ink, back)
                put(dl, sh * 0.046, x + sh * 0.025, y + sh * 0.02, ink, title, w * 0.9)
                if sub then put(dl, sh * 0.027, x + sh * 0.025, y + sh * 0.078, wide and white or navy(), sub, w * (wide and 0.65 or 0.9)) end
                return clicked and not AN.out
            end
            local function pickTrack(kind)
                if MT.sr then return end
                MT.tpick, MT.tkind, MT.tpage, MT.shapes = true, kind, 0, nil
                MT.tlist = kind == "race" and M.raceTracks() or M.driftTracks()
            end
            local function trackName(kind) return M.trackFits(kind) and tostring((M.info())) or "NGẪU NHIÊN" end
            local function page(id) MT.panel, M.wantSettings = false, id end       -- mo trang cai dat chi tiet
            local function garage()                                                 -- the xanh to: do xe
                if tile("tune", "TUNE XE", "Chỉnh handling xe đang lái", "house", 0, 2, 2) then MT.panel, M.wantTune = false, true end
                local x, y = x0 + sh * 0.025 - (1 - AN.k(AN.t, 0.24)) * sw * 0.06, sh * 0.165 + 2 * (hh + gap) + sh * 0.128
                dl:AddRectFilled(V(x, y), V(x + sh * 0.13, y + sh * 0.052), yellow(), sh * 0.026)
                put(dl, sh * 0.03, x + sh * 0.065, y + sh * 0.01, navy(), "FREE", sh * 0.11, true)
            end

            if tab == 1 then
                if tile("practice", "TẬP DRIFT", nil, "drift", 0, 0, 1) then M.push("practice") end
                if tile("srsolo", "ĐUA MỘT MÌNH", nil, "flag", 1, 0, 1) then M.push("srsolo") end
                if tile("trkd", "TRACK DRIFT", trackName("drift"), "road", 0, 1, 1) then pickTrack("drift") end
                if tile("trkr", "TRACK ĐUA", trackName("race"), "road", 1, 1, 1) then pickTrack("race") end
                garage()
            elseif tab == 2 then
                if m.key == "editor" then MT.pmode, m = 1, MODES[1] end
                local sel = MT.pmode or 1
                if tile("m1", MODES[1].name, MODES[1].sub, "tandem", 0, 0, 1, sel == 1) and not info then MT.pmode, MT.ppage = 1, 0 end
                if tile("m2", MODES[2].name, MODES[2].sub, "flag", 1, 0, 1, sel == 2) and not info then MT.pmode, MT.ppage = 2, 0 end
                if tile("m3", MODES[3].name, MODES[3].sub, "road", 0, 1, 1, sel == 3) and not info then MT.pmode, MT.ppage = 3, 0 end
                if tile("invite", "MỜI NGƯỜI CHƠI", nil, "tandem", 1, 1, 1) then MT.inv, AN.t, AN.pt = true, now, now end
                if not info then
                    m = mode()
                    if tile("find", "TÌM TRẬN", m.name, "flag", 0, 2, 2) then
                        if m.key == "drift" then
                            if M.ensureTrack("drift") then M.push("find") end
                        else M.push("srfind", m.key == "highway" and "hw" or nil) end
                    end
                end
            elseif tab == 3 then
                if tile("editor", "TẠO TRACK", MODES[4].sub, "road", 0, 0, 1) then MT.panel = false; M.push("editor") end
                if tile("botedit", "MOVIE MAKER", nil, "drift", 1, 0, 1) then MT.panel = false; M.push("botedit") end
                if tile("fly", "FLY CAM", "Quay phim tự do", "flag", 0, 1, 1) then MT.panel, M.wantFly = false, true end
                if tile("flyset", "CHỈNH FLY CAM", nil, "drift", 1, 1, 1) then page("flycam") end
                garage()
            end

            -- cot phai: Discord / cap nhat, thanh tich, track hien tai, chon map
            if not info and tab ~= 4 then
                local k = AN.k(AN.t, 0.1)
                local x = rx + (1 - k) * sw * 0.08
                fade(k)
                local did = M.discordId()
                if button(dl, "rdc", did and "DISCORD ✓" or "DISCORD", x, sh * 0.175, rw * 0.49, sh * 0.085,
                    col32(0.62, 0.32, 0.82, 1), white) then
                    if did then page("race") else M.dcLogin() end
                end
                if button(dl, "rup", newVer and "CẬP NHẬT !" or "CẬP NHẬT", x + rw * 0.51, sh * 0.175, rw * 0.49, sh * 0.085,
                    bar(), newVer and yellow() or white) then page("update") end

                local st = M.lbStats()
                dl:AddRectFilled(V(x, sh * 0.275), V(x + rw, sh * 0.34), bar(), 8)
                put(dl, sh * 0.033, x + rw * 0.05, sh * 0.291, yellow(),
                    L("THẮNG") .. " " .. ((st.dw or 0) + (st.rw or 0) + (st.hw or 0)), rw * 0.4)
                put(dl, sh * 0.03, x + rw * 0.58, sh * 0.293, white, L("GIỜ CHƠI") .. " " .. fmtPlaytime(st.playtime), rw * 0.38)

                local cy, chh = sh * 0.36, sh * 0.35
                dl:AddRectFilled(V(x, cy), V(x + rw, cy + chh), paper(), 10)
                put(dl, sh * 0.042, x + rw * 0.05, cy + sh * 0.018, navy(), "TRACK HIỆN TẠI", rw * 0.9)
                local tname, pts, clips = M.info()
                local kind = M.isRaceTrack() and "race" or "drift"
                put(dl, sh * 0.055, x + rw / 2, cy + chh * 0.32, navy(), tostring(tname or "-"), rw * 0.9, true)
                put(dl, sh * 0.028, x + rw / 2, cy + chh * 0.54, navy(),
                    string.format(L("%d điểm, %d clipping"), pts or 0, clips or 0), rw * 0.9, true)
                if button(dl, "rtrk", "ĐỔI TRACK", x + rw * 0.45, cy + chh * 0.73, rw * 0.51, chh * 0.21, navy(), white) then pickTrack(kind) end
                put(dl, sh * 0.027, x + rw * 0.05, cy + chh * 0.8, navy(), kind == "race" and "RACE" or "DRIFT", rw * 0.35)

                if button(dl, "rmap", "CHỌN MAP", x, sh * 0.73, rw, sh * 0.09, col32(0.03, 0.03, 0.04, 0.97), white) then MT.maps = true end
                dl:AddRect(V(x, sh * 0.73), V(x + rw, sh * 0.82), white, sh * 0.09 * 0.12, 15, 2)
            end

            -- thanh goi y duoi cung
            do
                local k = AN.k(AN.open, 0.12)
                local y, h = sh * 0.885 + (1 - k) * sh * 0.12, sh * 0.08
                fade(k)
                local items = { { "ĐÓNG", function() AN.out = now end },
                    { "GỠ KẸT XE", function() M.push("unstuck"); AN.out = now end },
                    { "TRỢ GIÚP", function() page("help") end },
                    { "NGÔN NGỮ", function() page("language") end } }
                local bw = sw * 0.13
                dl:AddRectFilled(V(x0, y), V(x0 + bw * #items, y + h), bar(), 10)
                for i, it in ipairs(items) do
                    local x = x0 + (i - 1) * bw
                    local clicked, held = hit("foot" .. i, x, y, bw, h)
                    if held then dl:AddRectFilled(V(x, y), V(x + bw, y + h), col32(1, 1, 1, 0.12), 10) end
                    put(dl, h * 0.38, x + bw / 2, y + h * 0.3, white, it[1], bw * 0.88, true)
                    if clicked and not AN.out then it[2]() end
                end
            end
            dl:PopClipRect()
        end

        -- vao tran / co loi moi thi tu dong dong panel de hien khung tran
        -- vao tran / co loi moi thi tu dong dong panel de hien khung tran
        function MT.panelVisible()
            if not MT.panel then return false end
            local s, r = MT.s, MT.sr
            if (s and s.phase ~= "incoming" and s.phase ~= "invited")
                or (r and r.phase ~= "lobby" and r.phase ~= "invited" and r.phase ~= "done") or run or MT.editor then
                MT.panel, MT.picker = false, false
                return false
            end
            return true
        end
        function MT.drawPanel()
            local io = imgui.GetIO()
            local sw, sh = io.DisplaySize.x, io.DisplaySize.y
            local F = imgui.WindowFlags
            imgui.SetNextWindowPos(V(0, 0))
            imgui.SetNextWindowSize(V(sw, sh))
            imgui.Begin("##gf_panel", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground + F.NoSavedSettings)
            local ok, err = pcall(body, sw, sh)
            gfAlpha = nil       -- tra lai do mo binh thuong cho cac khung khac, ke ca khi loi
            imgui.End()
            if not ok then print("[G-FORCE] panel: " .. tostring(err)); MT.panel = false end
        end
    end

    -- hub = panel chinh (gom moi tinh nang)
    function M.hubOpen() return MT.panel end
    function M.hubOk()
        local s, r = MT.s, MT.sr
        return not ((s and s.phase ~= "incoming" and s.phase ~= "invited")
            or (r and r.phase ~= "lobby" and r.phase ~= "invited" and r.phase ~= "done") or M.running() or MT.editor)
    end
    function M.openHub(tab) if tab then MT.tab = tab end; M.push("menu") end
    function M.closeHub() MT.panel, MT.picker, MT.maps, MT.tpick, MT.lb, MT.inv = false, false, false, false, false, false end
    function M.showMaps() MT.panel, MT.picker, MT.maps, MT.editor, MT.rs = true, false, true, false, nil end
    function M.clearResult() result, MT.rs = nil, nil end
    function M.register(f)
        fonts = f
        local frame = imgui.OnFrame(function()
            return not gamePaused() and not Intro.active() and not Street.isAfk()
                and (MT.sr ~= nil or MT.rq ~= nil or MT.layout or (cfg.race_others and sampOn()) or previewing() or (cfg.race_me and sampOn()) or MT.s ~= nil or run ~= nil or result ~= nil or prox ~= nil or MT.editor or (cfg.race_line and #track.pts > 0))
        end, draw)
        frame.HideCursor = true
        local waitFrame = imgui.OnFrame(function()
            return M.waiting() and not MT.panel and not MT.rs and not M.vsVisible() and not MT.layout and not gamePaused()
                and not Intro.active() and not Street.isAfk()
        end, drawWait)
        waitFrame.HideCursor = true
        local panelFrame = imgui.OnFrame(function()
            return not gamePaused() and not Intro.active() and not Street.isAfk() and MT.panelVisible()
        end, function() MT.drawPanel() end)
        panelFrame.HideCursor = true
        local readyFrame = imgui.OnFrame(function()
            local m = MT.s
            return m ~= nil and m.phase == "prep" and m.home ~= nil and not m.ready and not MT.layout
                and not gamePaused() and not Intro.active() and not Street.isAfk() and not M.vsVisible()
        end, function() MT.drawReady() end)
        readyFrame.HideCursor = true
        local quitFrame = imgui.OnFrame(function()
            return MT.inMatch() and not MT.layout and not gamePaused() and not Intro.active()
                and not Street.isAfk() and not M.vsVisible()
        end, function() MT.drawQuit() end)
        quitFrame.HideCursor = true
        local respawnFrame = imgui.OnFrame(function()
            return MT.canRespawn() and not MT.layout and not gamePaused() and not Intro.active()
                and not Street.isAfk() and not M.vsVisible()
        end, function() MT.drawRespawn() end)
        respawnFrame.HideCursor = true
        imgui.OnFrame(function()
            -- co luot / tran moi thi tu dong dong bang ket qua
            local r = MT.sr
            if MT.rs and (run or MT.s or (r and (r.phase == "prep" or r.phase == "count"))) then MT.rs = nil end
            return MT.rs ~= nil and not gamePaused() and not Intro.active() and not Street.isAfk() and not M.vsVisible()
        end, MT.drawRs)
        imgui.OnFrame(function()
            return MT.layout and not gamePaused() and not Intro.active() and not Street.isAfk() and not M.vsVisible()
        end, drawLayout)
        imgui.OnFrame(function()
            return MT.editor and not MT.s and not MT.searching and not gamePaused()
                and not Intro.active() and not Street.isAfk()
        end, drawEditor)
        imgui.OnFrame(function()
            return MT.botUI and not gamePaused() and not Intro.active() and not Street.isAfk() and not M.vsVisible()
        end, function() MT.botDraw() end)
        imgui.OnFrame(function()
            return not gamePaused() and not Intro.active() and not Street.isAfk() and M.vsVisible()
        end, drawVs)
    end

    -- ---------- bang xep hang (leaderboard: tong thang theo che do + gio choi) ----------
    do
        local LB_API = "https://gforce-leaderboard.springfiledjeremy.workers.dev/"
        local LB_KEY = "ldgforcesupersecret"  -- phai khop SHARED_KEY tren worker; chi chong spam vat, khong phai bao mat that
        local KEYS = { drift = { "dw", "dl", "dd" }, race = { "rw", "rl", "rd" }, highway = { "hw", "hl", "hd" } }
        local st, loaded = { playtime = 0 }, false
        local function loadLB()
            if loaded then return end
            loaded = true
            local s = readAll(mdir() .. "leaderboard.txt")
            if not s then return end
            for k, v in s:gmatch("(%a+)=(%-?%d+)") do st[k] = tonumber(v) end
        end
        local function saveLB()
            makeDir()
            local f = io.open(mdir() .. "leaderboard.txt", "w")
            if not f then return end
            f:write("playtime=" .. math.floor(st.playtime) .. "\n")
            for _, k3 in pairs(KEYS) do for _, k in ipairs(k3) do f:write(k .. "=" .. (st[k] or 0) .. "\n") end end
            f:close()
        end
        local function enc(s)
            return (tostring(s):gsub("[^%w%-%._~]", function(c) return string.format("%%%02X", c:byte()) end))
        end
        -- ghi 1 tran thang/thua/hoa cho 1 che do (drift / race / highway); goi ngay sau khi tran ket thuc that su
        function M.lbReport(mode, tone)
            loadLB()
            local k3 = KEYS[mode]
            if not k3 then return end
            local k = (tone == "win" and k3[1]) or (tone == "lose" and k3[2]) or k3[3]
            st[k] = (st[k] or 0) + 1
            saveLB()
            local id = M.discordId()
            if not id then return end     -- khach: chi tinh tren may, khong len BXH chung
            local name = enc((sampOn() and nick(myId()) or "Player"):sub(1, 20))
            fetch(LB_API .. "?a=report&id=" .. id .. "&name=" .. name .. "&mode=" .. mode
                .. "&r=" .. tone .. "&k=" .. LB_KEY, mdir() .. "lb_report.tmp")
        end
        -- goi moi frame tu vong lap chinh: cong don thoi gian choi, dong bo len server moi 60s
        local lastFlush = 0
        function M.lbTick(dt)
            loadLB()
            st.playtime = st.playtime + dt
            local now = clockNow()
            if now - lastFlush > 60 then
                lastFlush = now
                saveLB()
                local id = M.discordId()
                if id then fetch(LB_API .. "?a=sec&id=" .. id .. "&sec=60&k=" .. LB_KEY, mdir() .. "lb_report.tmp") end
            end
        end
        function M.lbStats()
            loadLB()
            return st
        end
        local top = { rows = nil, status = "", busy = false }
        function M.lbTop() return top end
        function M.lbRefresh()
            if top.busy then return end
            top.busy, top.status, top.rows = true, L("Đang tải..."), top.rows
            local path = mdir() .. "lb_top.txt"
            lua_thread.create(function()
                os.remove(path)
                fetch(LB_API .. "?a=top&limit=100", path)
                for _ = 1, 20 do
                    wait(300)
                    local s = readAll(path)
                    if s then
                        local rows = {}
                        for line in s:gmatch("[^\r\n]+") do
                            local did, name, dw, rw, hw, sec = line:match("^(%d+)|(.-)|(%-?%d+)|(%-?%d+)|(%-?%d+)|(%-?%d+)$")
                            if did then rows[#rows + 1] = { did = did, name = name, dw = tonumber(dw),
                                rw = tonumber(rw), hw = tonumber(hw), sec = tonumber(sec) } end
                        end
                        top.busy, top.rows = false, rows
                        top.status = #rows > 0 and "" or L("Chưa có dữ liệu")
                        return
                    end
                end
                top.busy, top.status = false, L("Không tải được BXH")
            end)
        end
    end

    function M.shutdown() MT.lineClear(); if MT.hudOff then MT.gameHud(true) end; freeze(false); removeCp(); MT.ghostRemove(); MT.botStop(); MT.musicStop() end
    return M
end)()

-- ===================== fly cam =====================
local FlyCam = (function()
    local M = { on = false, want = nil, wantMenu = false, changed = {}, edit = false }
    local anchor, ah = nil, 0            -- diem bam va huong da lam muot khi khoa
    local PUSH, POP, MOVE = 2, 1, 3
    pcall(function()
        local t = require("monetloader").touch_events
        PUSH = t.PUSH or t.TOUCH_PUSH or PUSH
        POP = t.POP or t.TOUCH_POP or POP
        MOVE = t.MOVE or t.TOUCH_MOVE or MOVE
    end)

    local pos, cur = {}, {}              -- pos: vi tri cam, cur: van toc hien tai
    local yaw, pitch, tyaw, tpitch = 0, 0, 0, 0
    local touches, swallow = {}, {}
    local hidden, hiddenAt, menuShown = false, 0, false
    local sw, sh = 0, 0

    local function set(key, v, lo, hi)
        cfg[key] = clamp(v, lo, hi)
        M.changed[key] = true
    end
    local function editing() return not cfg.fly_lock or M.edit end

    -- ---------- cam bien: huong may (rotation vector) + dem buoc chan ----------
    do
        local G = {}
        M.gyro = G
        G.pitchOff = 0
        local ffi, lib, mgr, queue, rot, acc, buf
        local side, q, fresh = 1, {}, false
        local gyr, up, yawSum, gyrT, gyrSeen      -- con quay tho: xoay trai/phai quanh truc thang dung
        local grav, wave, armed, lastPeak, stepT, steps = nil, 0, true, nil, nil, 0

        -- dem buoc tu do lon gia toc; phai co 2 buoc lien tiep moi tinh (tranh lac may)
        local function walk(m, t)
            local dt = stepT and clamp(tonumber(t - stepT) / 1e9, 0, 0.05) or 0
            stepT = t
            grav = grav or m
            grav = grav + (m - grav) * smooth(2, dt)
            wave = wave + (m - grav - wave) * smooth(18, dt)
            if wave < 0.2 then armed = true end
            if armed and wave > 1.1 then
                local gap = lastPeak and tonumber(t - lastPeak) / 1e9 or 99
                if gap > 0.3 then
                    armed = false
                    if gap < 1.2 then
                        steps = steps + (G.walking and 1 or 2)
                        G.walking = true
                    else
                        G.walking = false
                    end
                    lastPeak = t
                end
            end
        end
        function G.takeSteps()
            local n = steps
            steps = 0
            return n
        end

        local function init()
            ffi = require("ffi")
            pcall(ffi.cdef, "typedef struct { int32_t version; int32_t sensor; int32_t type; int32_t reserved0; int64_t timestamp; float data[16]; uint32_t flags; int32_t reserved1[3]; } GfSensorEvent;")
            for _, d in ipairs({
                "void* ASensorManager_getInstance(void);",
                "const void* ASensorManager_getDefaultSensor(void* m, int type);",
                "void* ALooper_prepare(int opts);",
                "void* ASensorManager_createEventQueue(void* m, void* looper, int ident, void* cb, void* data);",
                "int ASensorEventQueue_enableSensor(void* q, const void* s);",
                "int ASensorEventQueue_disableSensor(void* q, const void* s);",
                "int ASensorEventQueue_setEventRate(void* q, const void* s, int32_t usec);",
                "long ASensorEventQueue_getEvents(void* q, GfSensorEvent* e, size_t n);",
                "int ASensorManager_destroyEventQueue(void* m, void* q);",
            }) do pcall(ffi.cdef, d) end
            lib = ffi.load("libandroid.so")
            mgr = lib.ASensorManager_getInstance()
            rot = lib.ASensorManager_getDefaultSensor(mgr, 15)          -- game rotation vector
            if rot == nil then rot = lib.ASensorManager_getDefaultSensor(mgr, 11) end
            if rot == nil then return false end
            acc = lib.ASensorManager_getDefaultSensor(mgr, 1)
            buf = ffi.new("GfSensorEvent[16]")
            queue = lib.ASensorManager_createEventQueue(mgr, lib.ALooper_prepare(1), 3, nil, nil)
            if queue == nil then return false end
            gyr = lib.ASensorManager_getDefaultSensor(mgr, 4)
            yawSum, gyrT, gyrSeen, up = 0, nil, false, nil
            G.hasGyro = gyr ~= nil
            for _, s in pairs({ rot, acc, gyr }) do
                if s ~= nil then
                    lib.ASensorEventQueue_enableSensor(queue, s)
                    lib.ASensorEventQueue_setEventRate(queue, s, 10000)
                end
            end
            return true
        end

        function G.stop()
            if queue ~= nil then
                pcall(function()
                    lib.ASensorEventQueue_disableSensor(queue, rot)
                    if acc ~= nil then lib.ASensorEventQueue_disableSensor(queue, acc) end
                    if gyr ~= nil then lib.ASensorEventQueue_disableSensor(queue, gyr) end
                    lib.ASensorManager_destroyEventQueue(mgr, queue)
                end)
            end
            queue, fresh = nil, false
            grav, wave, armed, lastPeak, stepT, steps = nil, 0, true, nil, nil, 0
            G.walking, G.roll, G.lastYaw, G.setPitch, G.pitchOff = false, 0, nil, nil, 0
        end

        -- xoay vector cua may (x, y, z) sang he toa do the gioi bang quaternion
        local function turn(x, y, z)
            local a, b, c, w = q[1], q[2], q[3], q[4]
            local tx, ty, tz = 2 * (b * z - c * y), 2 * (c * x - a * z), 2 * (a * y - b * x)
            return x + w * tx + b * tz - c * ty, y + w * ty + c * tx - a * tz, z + w * tz + a * ty - b * tx
        end

        -- tra ve yaw, pitch, roll (do) cua camera sau khi cam may ngang;
        -- false = chua co du lieu; nil = may khong co cam bien
        function G.read()
            if queue == nil then
                local ok, done = pcall(init)
                if not ok or not done then
                    if not ok then print("[G-FORCE] gyro: " .. tostring(done)) end
                    G.stop()
                    return nil
                end
            end
            for _ = 1, 32 do
                local got = tonumber(lib.ASensorEventQueue_getEvents(queue, buf, 16))
                if got <= 0 then break end
                for i = 0, got - 1 do
                    local e = buf[i]
                    if e.type == 15 or e.type == 11 then
                        q[1], q[2], q[3], q[4] = e.data[0], e.data[1], e.data[2], e.data[3]
                        fresh = true
                    elseif e.type == 1 then
                        local ax, ay, az = e.data[0], e.data[1], e.data[2]
                        if math.abs(ax) > 6 then
                            local s = ax > 0 and 1 or -1          -- may dang xoay ngang ben nao
                            if s ~= side then side, G.lastYaw = s, nil end
                        end
                        walk(math.sqrt(ax * ax + ay * ay + az * az), e.timestamp)
                        if up then up[1], up[2], up[3] = up[1] + (ax - up[1]) * 0.1, up[2] + (ay - up[2]) * 0.1, up[3] + (az - up[3]) * 0.1
                        else up = { ax, ay, az } end
                    elseif e.type == 4 and up then
                        local len = math.sqrt(up[1] ^ 2 + up[2] ^ 2 + up[3] ^ 2)
                        local dt = gyrT and clamp(tonumber(e.timestamp - gyrT) / 1e9, 0, 0.05) or 0
                        gyrT, gyrSeen = e.timestamp, true
                        if len > 1 then
                            local w = (e.data[0] * up[1] + e.data[1] * up[2] + e.data[2] * up[3]) / len
                            yawSum = yawSum + math.deg(w) * dt
                        end
                    end
                end
            end
            if not fresh then return false end
            local fx, fy, fz = turn(0, 0, -1)          -- ong kinh sau
            local _, _, rz = turn(0, -side, 0)         -- canh phai man hinh
            local _, _, uz = turn(side, 0, 0)          -- canh tren man hinh
            return gyrSeen and normAngle(yawSum) or math.deg(math.atan2(-fx, fy)), math.deg(math.asin(clamp(fz, -1, 1))),
                math.deg(math.atan2(rz, uz))
        end
    end

    local function buttons()
        local u = sh * 0.11
        local up = { id = "up", x = sw - u * 2.0, y = sh * 0.48, w = u * 1.5, h = u * 1.3, t = "fly_up" }
        local down = { id = "down", x = sw - u * 2.0, y = sh * 0.66, w = u * 1.5, h = u * 1.3, t = "fly_down" }
        if hidden then
            local list = { { id = "show", x = sw - u * 1.6, y = 0, w = u * 1.6, h = u * 1.2 } }
            if editing() then list[2], list[3] = up, down end   -- khong ve nhung van bam duoc
            return list
        end
        local list = {}
        local top = { { "exit", "fly_exit" }, { "menu", "fly_menu" }, { "hide", "fly_hide" },
                      { "lock", cfg.fly_lock and "fly_locked" or "fly_unlocked" } }
        if cfg.fly_lock then top[#top + 1] = { "edit", M.edit and "fly_done" or "fly_edit" } end
        if not cfg.fly_lock then top[#top + 1] = { "gyro", cfg.fly_gyro and "fly_gyroon" or "fly_gyrooff" } end
        local bw, gap = sw * 0.12, sw * 0.01
        local x = (sw - (#top * bw + (#top - 1) * gap)) / 2
        for _, b in ipairs(top) do
            list[#list + 1] = { id = b[1], t = b[2], x = x, y = sh * 0.04, w = bw, h = u }
            x = x + bw + gap
        end
        local function pair(cx, minus, plus)
            list[#list + 1] = { id = minus, x = cx - u * 1.8, y = sh - u * 1.3, w = u, h = u, s = "-" }
            list[#list + 1] = { id = plus, x = cx + u * 0.8, y = sh - u * 1.3, w = u, h = u, s = "+" }
        end
        pair(sw * 0.62, "rough", "soft")
        -- thanh FOV ben trai (keo duoc) + 2 nut chinh do muot
        list[#list + 1] = { id = "fov", x = 0, y = sh * 0.2, w = sw * 0.09, h = sh * 0.48 }
        list[#list + 1] = { id = "fovrough", x = sw * 0.012, y = sh * 0.72, w = u, h = u, s = "-" }
        list[#list + 1] = { id = "fovsoft", x = sw * 0.012 + u * 1.25, y = sh * 0.72, w = u, h = u, s = "+" }
        if editing() then
            list[#list + 1], list[#list + 2] = up, down
        end
        if not cfg.fly_lock then pair(sw * 0.38, "slow", "fast") end
        return list
    end

    local function dragFov(y)
        local k = clamp((sh * 0.66 - y) / (sh * 0.44), 0, 1)
        set("fly_fov", math.floor(20 + k * 100 + 0.5), 20, 120)
    end

    local function lockPlayer(on)
        if type(lockPlayerControl) == "function" then pcall(lockPlayerControl, on) end
    end
    local function gameHud(show)
        if type(displayHud) == "function" then pcall(displayHud, show) end
        if type(displayRadar) == "function" then pcall(displayRadar, show) end
    end

    local function start()
        if M.on or not imgui or not doesCharExist(PLAYER_PED) or isCharDead(PLAYER_PED) then return end
        local px, py, pz = getCharCoordinates(PLAYER_PED)
        local cx, cy, cz, ax, ay, az
        if type(getActiveCameraCoordinates) == "function" and type(getActiveCameraPointAt) == "function" then
            cx, cy, cz = getActiveCameraCoordinates()
            ax, ay, az = getActiveCameraPointAt()
        end
        if not (cx and ax) then
            local h = math.rad(getCharHeading(PLAYER_PED))
            cx, cy, cz = px + math.sin(h) * 5, py - math.cos(h) * 5, pz + 2
            ax, ay, az = px, py, pz + 0.5
        end
        local dx, dy, dz = ax - cx, ay - cy, az - cz
        local len = math.max(math.sqrt(dx * dx + dy * dy + dz * dz), 0.001)
        yaw, pitch = math.deg(math.atan2(-dx, dy)), math.deg(math.asin(clamp(dz / len, -1, 1)))
        tyaw, tpitch = yaw, pitch
        pos.x, pos.y, pos.z = cx, cy, cz
        cur.x, cur.y, cur.z = 0, 0, 0
        touches, hidden, menuShown = {}, false, false
        anchor, M.edit, M.walk = nil, false, nil
        M.fov = cfg.fly_fov
        M.on, M.locked, M.hudHidden = true, false, false
    end

    function M.stop()
        if not M.on then return end
        M.on = false
        M.gyro.stop()
        touches = {}
        if M.locked then lockPlayer(false); M.locked = false end
        if M.hudHidden then gameHud(true); M.hudHidden = false end
        if type(cameraPersistFov) == "function" then pcall(cameraPersistFov, false) end
        if type(cameraSetLerpFov) == "function" then pcall(cameraSetLerpFov, M.fov or cfg.fly_fov, 70.0, 300, true) end
        pcall(restoreCameraJumpcut)
        pcall(setCameraBehindPlayer)
    end

    local function press(id)
        if id == "exit" then M.want = false
        elseif id == "menu" then M.wantMenu = true
        elseif id == "hide" then hidden, hiddenAt = true, clockNow(); touches = {}
        elseif id == "show" then hidden = false
        elseif id == "slow" or id == "fast" then
            if cfg.fly_gyro and cfg.fly_gyromove and not cfg.fly_lock then    -- dang di bo: chinh toc do di
                set("fly_walkspeed", math.floor(cfg.fly_walkspeed * (id == "fast" and 1.35 or 0.74) * 10 + 0.5) / 10, 0.5, 40)
            else
                set("fly_speed", math.floor(cfg.fly_speed * (id == "fast" and 1.35 or 0.74) + 0.5), 1, 150)
            end
        elseif id == "rough" or id == "soft" then
            set("fly_looksmooth", cfg.fly_looksmooth + (id == "soft" and 0.1 or -0.1), 0, 1)
        elseif id == "lock" then
            cfg.fly_lock = not cfg.fly_lock
            M.changed.fly_lock = true
            anchor, M.edit, touches = nil, false, {}
        elseif id == "gyro" then
            set("fly_gyrosens", cfg.fly_gyrosens, 0.2, 3)
            cfg.fly_gyro = not cfg.fly_gyro
            M.changed.fly_gyro = true
        elseif id == "fovrough" or id == "fovsoft" then
            set("fly_fovsmooth", cfg.fly_fovsmooth + (id == "fovsoft" and 0.1 or -0.1), 0, 1)
        elseif id == "edit" then
            M.edit, touches = not M.edit, {}
        end
    end

    -- tra ve false = chan cham, khong cho lot vao game
    function M.onTouch(kind, id, x, y)
        if kind == PUSH then
            swallow[id] = nil
            if not M.on or menuShown or gamePaused() or sw == 0 or not x or not y then return end
            if Race.botHit and Race.botHit(x, y) then return end   -- de bot editor nhan cham
            for _, b in ipairs(buttons()) do
                if x >= b.x and x <= b.x + b.w and y >= b.y and y <= b.y + b.h then
                    swallow[id] = true
                    if b.id == "up" or b.id == "down" then touches[id] = { role = b.id }
                    elseif b.id == "fov" then touches[id] = { role = "fov" }; dragFov(y) end
                    press(b.id)
                    return false
                end
            end
            if not editing() then return end     -- dang khoa: de cham vao game
            swallow[id] = true
            local role = (x < sw * 0.5) and "stick" or "look"
            for _, t in pairs(touches) do if t.role == role then return false end end
            touches[id] = { role = role, x0 = x, y0 = y, x = x, y = y }
            return false
        end
        if not swallow[id] then return end
        local t = touches[id]
        if t and kind == MOVE and x and y then
            t.x, t.y = x, y
            if t.role == "fov" then dragFov(y) end
        elseif kind == POP then
            touches[id], swallow[id] = nil, nil
        end
        return false
    end

    -- nghieng khung hinh: gan cam vao nhan vat (ham nay moi co tham so tilt)
    local function placeTilted(lx, ly, lz, roll)
        if type(attachCameraToChar) ~= "function" or type(getOffsetFromCharInWorldCoords) ~= "function" then return false end
        return (pcall(function()
            local ox, oy, oz = getOffsetFromCharInWorldCoords(PLAYER_PED, 0, 0, 0)
            local axes = {}
            for i, v in ipairs({ { 1, 0, 0 }, { 0, 1, 0 }, { 0, 0, 1 } }) do
                local x, y, z = getOffsetFromCharInWorldCoords(PLAYER_PED, v[1], v[2], v[3])
                axes[i] = { x - ox, y - oy, z - oz }
            end
            local function localPos(x, y, z)
                local r = {}
                for i, a in ipairs(axes) do r[i] = (x - ox) * a[1] + (y - oy) * a[2] + (z - oz) * a[3] end
                return r[1], r[2], r[3]
            end
            local a, b, c = localPos(pos.x, pos.y, pos.z)
            local d, e, f = localPos(lx, ly, lz)
            attachCameraToChar(PLAYER_PED, a, b, c, d, e, f, roll or cfg.fly_roll, 2)
        end))
    end

    -- khoa cam vao nhan vat / xe: tra ve diem nhin
    local function follow(dt, strafe, forward, up)
        if strafe ~= 0 then
            local d = strafe * 3 * dt            -- dich khung hinh sang ngang
            set("fly_ox", cfg.fly_ox + d, -30, 30)
            set("fly_tx", cfg.fly_tx + d, -10, 10)
        end
        if forward ~= 0 then                     -- lai gan / ra xa
            local k = math.exp(-forward * dt)
            set("fly_ox", cfg.fly_tx + (cfg.fly_ox - cfg.fly_tx) * k, -30, 30)
            set("fly_oy", cfg.fly_ty + (cfg.fly_oy - cfg.fly_ty) * k, -30, 30)
        end
        if up ~= 0 then set("fly_oz", cfg.fly_oz + up * 3 * dt, -3, 20) end

        local px, py, pz = getCharCoordinates(PLAYER_PED)
        local h = isCharInAnyCar(PLAYER_PED) and getCarHeading(storeCarCharIsInNoSave(PLAYER_PED))
            or getCharHeading(PLAYER_PED)
        if not cfg.fly_lockrot then h = 0 end
        if not anchor or math.abs(px - anchor[1]) + math.abs(py - anchor[2]) > 30 then
            anchor, ah = { px, py, pz }, h
        end
        local kp = smooth(8 + 40 * (1 - clamp(cfg.fly_smooth, 0, 1)) ^ 3, dt)
        anchor[1] = anchor[1] + (px - anchor[1]) * kp
        anchor[2] = anchor[2] + (py - anchor[2]) * kp
        anchor[3] = anchor[3] + (pz - anchor[3]) * kp
        ah = lerpAngle(ah, h, smooth(1.5 + 38.5 * (1 - clamp(cfg.fly_looksmooth, 0, 1)) ^ 3, dt))

        local c, sn = math.cos(math.rad(ah)), math.sin(math.rad(ah))
        local function world(x, y, z)
            return anchor[1] + x * c - y * sn, anchor[2] + x * sn + y * c, anchor[3] + z
        end
        pos.x, pos.y, pos.z = world(cfg.fly_ox, cfg.fly_oy, cfg.fly_oz)
        local lx, ly, lz = world(cfg.fly_tx, cfg.fly_ty, cfg.fly_tz)
        local dx, dy, dz = lx - pos.x, ly - pos.y, lz - pos.z
        local len = math.max(math.sqrt(dx * dx + dy * dy + dz * dz), 0.001)
        yaw, pitch = math.deg(math.atan2(-dx, dy)), math.deg(math.asin(clamp(dz / len, -1, 1)))
        tyaw, tpitch = yaw, pitch                -- mo khoa khong bi giat
        cur.x, cur.y, cur.z = 0, 0, 0
        return lx, ly, lz
    end

    -- do lech joystick trong khoang -1..1 (y: len tren la duong)
    local function stickValue(t)
        local r = sh * 0.16
        local dx, dy = (t.x - t.x0) / r, (t.y0 - t.y) / r
        local m = math.sqrt(dx * dx + dy * dy)
        if m > 1 then dx, dy = dx / m, dy / m end
        return dx, dy
    end

    local function step(dt, panelOpen)
        menuShown = panelOpen
        if panelOpen then touches = {} end

        local freeze = cfg.fly_freeze and editing()
        if freeze ~= M.locked then lockPlayer(freeze); M.locked = freeze end
        if cfg.fly_hidehud ~= M.hudHidden then gameHud(not cfg.fly_hidehud); M.hudHidden = cfg.fly_hidehud end

        -- joystick phai: xoay lien tuc theo do day (day nhe = xoay cham)
        for _, t in pairs(touches) do
            if t.role == "look" then
                local dx, dy = stickValue(t)
                local m = math.sqrt(dx * dx + dy * dy)
                if m > 0.08 then                                -- vung chet chong rung
                    local k = m * cfg.fly_sens * dt             -- duong cong binh phuong
                    if cfg.fly_lock then
                        local a = -math.rad(dx * k * 100)
                        local ox, oy = cfg.fly_ox - cfg.fly_tx, cfg.fly_oy - cfg.fly_ty
                        set("fly_ox", cfg.fly_tx + ox * math.cos(a) - oy * math.sin(a), -30, 30)
                        set("fly_oy", cfg.fly_ty + ox * math.sin(a) + oy * math.cos(a), -30, 30)
                        set("fly_oz", cfg.fly_oz - dy * k * 5, -3, 20)
                    else
                        k = k * clamp(cfg.fly_fov / 70, 0.3, 1.5)
                        tyaw = tyaw - dx * k * 110
                        tpitch = clamp(tpitch + dy * k * 75, -89, 89)
                    end
                end
            end
        end

        -- gyro: huong camera = huong dien thoai (chi khi cam tu do)
        local gyroOn = false
        if cfg.fly_gyro and not cfg.fly_lock then
            local G = M.gyro
            local gy, gp, gr = G.read()
            if gy == nil then
                cfg.fly_gyro, M.changed.fly_gyro = false, true
                say(I18N.chat("fly_nogyro"))
            elseif panelOpen then
                G.lastYaw, G.setPitch = nil, nil       -- dong menu khong bi giat
                G.takeSteps()
            elseif gy then
                gyroOn = true
                local sens = cfg.fly_gyrosens
                gp = gp * sens * (cfg.fly_gyroinvy and -1 or 1)
                -- joystick / cham van chinh duoc: cong don vao do lech
                if G.setPitch then G.pitchOff = G.pitchOff + (tpitch - G.setPitch) end
                if not G.hasGyro and not G.warned then
                    G.warned = true
                    say(I18N.chat("fly_gyrowarn"))
                end
                if G.hasGyro or math.abs(gp) < 85 then   -- khong co con quay thi goc yaw khong on dinh khi may thang dung
                    if G.lastYaw then
                        tyaw = tyaw + normAngle(gy - G.lastYaw) * sens * (cfg.fly_gyroinvx and -1 or 1)
                    end
                    G.lastYaw = gy
                else
                    G.lastYaw = nil
                end
                tpitch = clamp(gp + (G.pitchOff or 0), -89, 89)
                G.setPitch = tpitch
                local want = cfg.fly_gyrotilt and gr * (cfg.fly_gyroinvz and -1 or 1) or 0
                G.roll = (G.roll or 0) + normAngle(want - (G.roll or 0)) * smooth(30 - 24 * clamp(cfg.fly_stab, 0, 1), dt)
            end
        else
            M.gyro.stop()
        end

        -- xoay muot (dang cam may thi dung bo chong rung rieng, do tre thap)
        local kl = smooth(gyroOn and (30 - 24 * clamp(cfg.fly_stab, 0, 1))
            or (1.5 + 38.5 * (1 - clamp(cfg.fly_looksmooth, 0, 1)) ^ 3), dt)
        yaw = lerpAngle(yaw, tyaw, kl)
        -- len / xuong cua gyro co do muot rieng
        local kp = gyroOn and smooth(1.5 + 28.5 * (1 - clamp(cfg.fly_gyrosmooth_v, 0, 1)) ^ 3, dt) or kl
        pitch = pitch + (tpitch - pitch) * kp

        local strafe, forward, up = 0, 0, 0
        for _, t in pairs(touches) do
            if t.role == "up" then up = 1
            elseif t.role == "down" then up = -1
            elseif t.role == "stick" then
                strafe, forward = stickValue(t)
            end
        end

        -- nut LEN / XUONG: tang giam toc tu tu
        M.lift = (M.lift or 0) + (up - (M.lift or 0)) * smooth(1.2 + 28.8 * (1 - clamp(cfg.fly_updownsmooth, 0, 1)) ^ 3, dt)

        local lx, ly, lz
        if cfg.fly_lock then
            lx, ly, lz = follow(dt, strafe, forward, up)
        else
            anchor = nil
            local a, p = math.rad(yaw), math.rad(pitch)
            local fx, fy, fz = -math.sin(a) * math.cos(p), math.cos(a) * math.cos(p), math.sin(p)
            local rx, ry = math.cos(a), math.sin(a)
            local kv = smooth(1.2 + 28.8 * (1 - clamp(cfg.fly_smooth, 0, 1)) ^ 3, dt)
            if gyroOn and cfg.fly_gyromove then
                -- di bo: di ngang mat dat theo huong may, cao ngang tam mat, co nhun theo buoc
                local G = M.gyro
                local sx, sy = -math.sin(a), math.cos(a)
                local ws = cfg.fly_walkspeed
                cur.x = cur.x + ((sx * forward + rx * strafe) * ws - cur.x) * kv
                cur.y = cur.y + ((sy * forward + ry * strafe) * ws - cur.y) * kv
                cur.z = 0
                -- mat dat tinh ca vat the (map custom tren cao), khong dung getGroundZ cua dia hinh goc
                local function floorZ(x, y, from, to)
                    if type(processLineOfSight) ~= "function" then return nil end
                    local ok, hit, cp = pcall(processLineOfSight, x, y, from, x, y, to,
                        true, false, false, true, false, false, false, false)
                    if ok and hit and type(cp) == "table" and cp.pos then return cp.pos[3] or cp.pos.z end
                end
                if not M.walk then
                    M.walk = { eye = 1.65, left = 0, bob = 1, z = pos.z }
                    M.walk.ground = floorZ(pos.x, pos.y, pos.z + 0.5, pos.z - 300) or (pos.z - 1.65)
                end
                local w = M.walk
                local n = G.takeSteps()
                if n > 0 then w.left, w.bob = w.left + n * cfg.fly_stride, 0 end
                local d = w.left * smooth(4, dt)
                w.left = w.left - d
                pos.x, pos.y = pos.x + cur.x * dt + sx * d, pos.y + cur.y * dt + sy * d
                local eye = clamp(w.eye + M.lift * math.max(ws, 2) * dt, 0.3, 300)   -- nut len / xuong
                w.z, w.eye = w.z + (eye - w.eye), eye
                w.ground = floorZ(pos.x, pos.y, w.ground + 1.5, w.ground - 30) or w.ground   -- het duong thi giu do cao
                w.z = w.z + (w.ground + w.eye - w.z) * smooth(5, dt)
                w.bob = math.min(w.bob + dt * 2.5, 1)
                pos.z = w.z + math.sin(w.bob * math.pi) * 0.04
            else
                M.walk = nil
                local v = cfg.fly_speed
                cur.x = cur.x + ((fx * forward + rx * strafe) * v - cur.x) * kv
                cur.y = cur.y + ((fy * forward + ry * strafe) * v - cur.y) * kv
                cur.z = cur.z + (fz * forward * v - cur.z) * kv
                pos.x, pos.y, pos.z = pos.x + cur.x * dt, pos.y + cur.y * dt, pos.z + (cur.z + M.lift * v) * dt
            end

            lx, ly, lz = pos.x + fx * 10, pos.y + fy * 10, pos.z + fz * 10
        end
        -- gyro tilt dang bat thi luon dung che do nghieng, tranh giat khi goc di qua 0
        local tilting = cfg.fly_gyro and cfg.fly_gyrotilt and not cfg.fly_lock
        local roll = cfg.fly_roll + (tilting and M.gyro.roll or 0)
        if (not tilting and math.abs(roll) < 0.5) or not placeTilted(lx, ly, lz, roll) then
            setFixedCameraPosition(pos.x, pos.y, pos.z, 0.0, 0.0, 0.0)
            pointCameraAtPoint(lx, ly, lz, 2)
        end
        if type(cameraSetLerpFov) == "function" then
            M.fov = (M.fov or cfg.fly_fov)
                + (cfg.fly_fov - (M.fov or cfg.fly_fov)) * smooth(1.2 + 28.8 * (1 - clamp(cfg.fly_fovsmooth, 0, 1)) ^ 3, dt)
            pcall(cameraSetLerpFov, M.fov, M.fov, 1000, true)
            if type(cameraPersistFov) == "function" then pcall(cameraPersistFov, true) end
        end
    end

    -- goi moi frame o vong lap chinh
    function M.update(dt, panelOpen, blocked)
        if M.want ~= nil then
            local w = M.want
            M.want = nil
            if w and not blocked then start() elseif not w then M.stop() end
        end
        if not M.on then return end
        if blocked or not doesCharExist(PLAYER_PED) or isCharDead(PLAYER_PED) then M.stop(); return end
        if gamePaused() then touches = {}; M.gyro.stop(); return end
        local ok, err = pcall(step, dt, panelOpen)
        if not ok then
            M.stop()
            print("[G-FORCE] loi flycam: " .. tostring(err))
            say("flycam: " .. tostring(err):sub(1, 150))
        end
    end

    if imgui then
        local function draw()
            local io = imgui.GetIO()
            sw, sh = io.DisplaySize.x, io.DisplaySize.y
            if menuShown then return end
            local V = imgui.ImVec2
            local dl = imgui.GetBackgroundDrawList()
            local font, size = imgui.GetFont(), sh * 0.04
            local function label(cx, cy, s)
                local w = imgui.CalcTextSize(s).x * size / imgui.GetFontSize()
                dl:AddTextFontPtr(font, size, V(cx - w / 2, cy - size / 2), col32(1, 1, 1, 0.95), s)
            end
            if hidden then
                if clockNow() - hiddenAt < 3 then label(sw / 2, sh * 0.9, I18N.ui("fly_hidden")) end
                return
            end
            for _, b in ipairs(buttons()) do
                if b.id == "fov" then
                    local cx, y0, y1 = sw * 0.045, sh * 0.22, sh * 0.66
                    local ky = y1 - (y1 - y0) * clamp((cfg.fly_fov - 20) / 100, 0, 1)
                    local accent = col32(cfg.accr, cfg.accg, cfg.accb, 1)
                    dl:AddRectFilled(V(cx - sh * 0.014, y0 - sh * 0.014), V(cx + sh * 0.014, y1 + sh * 0.014), col32(0, 0, 0, 0.45), sh * 0.014)
                    dl:AddRectFilled(V(cx - sh * 0.006, ky), V(cx + sh * 0.006, y1), accent, sh * 0.006)
                    dl:AddCircleFilled(V(cx, ky), sh * 0.03, col32(1, 1, 1, 0.95), 24)
                    dl:AddCircle(V(cx, ky), sh * 0.03, accent, 24, 3)
                    label(cx, y0 - sh * 0.05, string.format("FOV %d", math.floor(cfg.fly_fov + 0.5)))
                else
                    dl:AddRectFilled(V(b.x, b.y), V(b.x + b.w, b.y + b.h), col32(0, 0, 0, 0.45), 10)
                    label(b.x + b.w / 2, b.y + b.h / 2, b.s or I18N.ui(b.t))
                end
            end
            local by = sh - sh * 0.11 * 0.8
            if not cfg.fly_lock then label(sw * 0.38, by, cfg.fly_gyro and cfg.fly_gyromove and string.format("%.1f m/s", cfg.fly_walkspeed) or string.format("%d m/s", math.floor(cfg.fly_speed + 0.5))) end
            label(sw * 0.62, by, I18N.ui("fly_smoothbar", math.floor(cfg.fly_looksmooth * 100 + 0.5)))
            label(sw * 0.012 + sh * 0.12, sh * 0.865, I18N.ui("fly_smoothbar", math.floor(cfg.fly_fovsmooth * 100 + 0.5)))
            for _, t in pairs(touches) do
                if t.role == "stick" or t.role == "look" then
                    local r = sh * 0.16
                    local dx, dy = t.x - t.x0, t.y - t.y0
                    local m = math.sqrt(dx * dx + dy * dy)
                    if m > r then dx, dy = dx * r / m, dy * r / m end
                    dl:AddCircleFilled(V(t.x0, t.y0), r, col32(1, 1, 1, 0.12), 32)
                    dl:AddCircleFilled(V(t.x0 + dx, t.y0 + dy), r * 0.35, col32(1, 1, 1, 0.55), 24)
                end
            end
        end
        local frame = imgui.OnFrame(function() return M.on and not gamePaused() end, draw)
        frame.HideCursor = true
    end

    return M
end)()

-- ================================================================================
--  MAP DFF rieng + bang chon map (/gfmap)
--  Moi map 1 thu muc: gforce_maps/<ten>/ (*.dff, *.col, *.ipl, *.txd, textures/, preview.png, name.txt)
-- ================================================================================
local MapSel = (function()
    local M = {}
    local ffi = require("ffi")
    pcall(ffi.cdef, [[
        void* dlopen(const char* name, int flags);
        void* dlsym(void* handle, const char* symbol);
    ]])
    pcall(ffi.cdef, "void* malloc(unsigned int size);")
    pcall(ffi.cdef, [[ typedef struct { uint8_t* start; uint32_t length; } GfRwMemory; ]])

    -- model object bi muon, moi manh map dung 1 cai
    local MODELS = { 8661, 8558 }   -- khong dung model thung (3798...): tong vao la ca manh map roi
    local used, keep = 0, {}
    local ROOT = getWorkingDirectory() .. "/gforce_maps/"
    local LOG = getWorkingDirectory() .. "/gforce_map.log"
    local progress = 0
    local maps, objs, current, pending, broken = {}, {}, nil, nil, false
    local open = imgui and imgui.new.bool(false)

    local function tx(id, en, vi, tl)
        local n = I18N.cur()
        return n == 1 and id or n == 2 and en or n == 4 and tl or vi
    end
    local function say(s)
        s = I18N.strip(s)
        print("[map] " .. s)
        if type(sampAddChatMessage) == "function" then sampAddChatMessage("[map] " .. s, -1) end
    end
    local function step(s)
        local f = io.open(LOG, "a")
        if f then f:write(os.date("%H:%M:%S ") .. s .. "\n") f:close() end
    end
    local function readAny(dir, name, ext)
        for _, e in ipairs({ ext, ext:upper() }) do
            local f = io.open(dir .. name .. "." .. e, "rb")
            if f then
                local d = f:read("*a")
                f:close()
                if #d > 12 then return d end
            end
        end
    end
    local function list(dir)
        local out = {}
        local ok, lfs = pcall(require, "lfs")
        if ok then
            pcall(function()
                for e in lfs.dir(dir) do if e ~= "." and e ~= ".." then out[#out + 1] = e end end
            end)
        end
        table.sort(out)
        return out
    end
    local function listTextures(dir)
        local out = {}
        for _, e in ipairs(list(dir .. "textures/")) do
            local n = e:match("^(.+)%.[pP][nN][gG]$")
            if n then out[#out + 1] = n end
        end
        return out
    end

    local lib
    local function fn(symbol, ctype)
        local p = ffi.C.dlsym(lib, symbol)
        assert(p ~= nil, "thieu ham " .. symbol)
        return ffi.cast(ctype, p)
    end

    -- ---------- tach DFF thanh tung manh ----------
    local function u32(d, off)
        local a, b, c, e = d:byte(off, off + 3)
        if not e then return nil end
        return a + b * 256 + c * 65536 + e * 16777216
    end
    local function le32(v)
        return string.char(v % 256, math.floor(v / 256) % 256, math.floor(v / 65536) % 256, math.floor(v / 16777216) % 256)
    end
    -- cac chunk RenderWare trong doan [from, to)
    local function chunks(d, from, to)
        local list, p = {}, from
        while p + 12 <= to do
            local t, n = u32(d, p), u32(d, p + 4)
            if p + 12 + n > to then break end
            list[#list + 1] = { type = t, pos = p, size = n, data = p + 12, stop = p + 12 + n }
            p = p + 12 + n
        end
        return list
    end

    local function splitDff(dff)
        local clump
        for _, c in ipairs(chunks(dff, 1, #dff + 1)) do
            if c.type == 0x10 then clump = c break end
        end
        assert(clump, "file khong phai DFF")
        -- DFF bi "khoa": kich thuoc struct dau clump bi ghi sai, dat lai 12 thi doc duoc
        local size = u32(dff, clump.data + 4)
        if u32(dff, clump.data) == 0x01 and size and size > 12 and size % 65536 == 12 then
            dff = dff:sub(1, clump.data + 3) .. le32(12) .. dff:sub(clump.data + 8)
        end
        local st, frames, geos, ext, atomics, names = nil, nil, nil, "", {}, {}
        local function raw(c) return dff:sub(c.pos, c.stop - 1) end
        for _, c in ipairs(chunks(dff, clump.data, clump.stop)) do
            if c.type == 0x01 and not st then st = c
            elseif c.type == 0x0E then frames = c
            elseif c.type == 0x1A then geos = c
            elseif c.type == 0x14 then atomics[#atomics + 1] = c
            elseif c.type == 0x03 then ext = raw(c) end
        end
        assert(st and frames and geos and #atomics > 0, "DFF thieu du lieu")
        for _, c in ipairs(chunks(dff, frames.data, frames.stop)) do
            if c.type == 0x03 then
                local name = ""
                for _, e in ipairs(chunks(dff, c.data, c.stop)) do
                    if e.type == 0x253F2FE then name = dff:sub(e.data, e.stop - 1):match("^[^%z]*") end
                end
                names[#names + 1] = name
            end
        end
        local out = {}
        for _, a in ipairs(atomics) do
            -- clump moi: chi 1 atomic, giu nguyen danh sach frame va geometry
            local head = dff:sub(st.pos, st.data - 1) .. le32(1) .. string.rep("\0", st.size - 4)
            local body = head .. raw(frames) .. raw(geos) .. raw(a) .. ext
            local data = le32(0x10) .. le32(#body) .. dff:sub(clump.pos + 8, clump.pos + 11) .. body
            local frame = u32(dff, a.data + 12) or 0
            out[#out + 1] = { dff = data, name = names[frame + 1] or "" }
        end
        return out
    end

    -- ---------- va cham ----------
    local function colEntries(data)
        local list, pos = {}, 1
        while data and pos + 31 <= #data do
            local tag, size = data:sub(pos, pos + 3), u32(data, pos + 4)
            if not tag:match("^COL[L23]$") or size < 24 or pos + 7 + size > #data then break end
            list[#list + 1] = { tag = tag, size = size, raw = data:sub(pos, pos + 7 + size),
                name = data:sub(pos + 8, pos + 29):match("^[^%z]*") }
            pos = pos + 8 + size
        end
        return list
    end

    local function setCollision(model, e)
        local ctor = fn("_ZN9CColModelC1Ev", "void(*)(void*)")
        local setCol = fn("_ZN14CBaseModelInfo11SetColModelEP9CColModelb", "void(*)(void*, void*, bool)")
        local infos = fn("_ZN10CModelInfo16ms_modelInfoPtrsE", "void**")
        assert(infos[model] ~= nil, "khong co thong tin model " .. model)

        local buf = ffi.new("uint8_t[?]", #e.raw)
        ffi.copy(buf, e.raw, #e.raw)
        keep[#keep + 1] = { buf }
        local cm = ffi.C.malloc(128)   -- khong bi giai phong khi tai lai script
        ffi.fill(cm, 128)
        ctor(cm)
        if e.tag == "COLL" then
            local f = fn("_ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc", "bool(*)(uint8_t*, void*, const char*)")
            f(buf + 32, cm, e.name)
        else
            local f = fn("_ZN11CFileLoader22LoadCollisionModelVer" .. e.tag:sub(4) .. "EPhjR9CColModelPKc",
                "bool(*)(uint8_t*, unsigned int, void*, const char*)")
            f(buf + 32, e.size - 24, cm, e.name)
        end
        setCol(infos[model], cm, false)

        -- tim cho game luu con tro va cham, o ngay sau la tam nhin
        local mi = ffi.cast("uint8_t*", infos[model])
        for off = 8, 0x50, 4 do
            if ffi.cast("void**", mi + off)[0] == cm then
                local dd = ffi.cast("float*", mi + off + 4)
                if dd[0] >= 10 and dd[0] <= 3000 then dd[0] = 3000 return true end
            end
        end
        return false
    end

    local function be32(d, off)
        local a, b, c, e = d:byte(off, off + 3)
        return a * 16777216 + b * 65536 + c * 256 + e
    end

    local function decodePng(d, uncompress)
        assert(d:sub(1, 8) == "\137PNG\r\n\26\n", "khong phai PNG")
        local p, w, h, color, idat, pal, trns = 9, nil, nil, nil, {}, nil, nil
        local SIZE = { [0] = 1, [2] = 3, [3] = 1, [4] = 2, [6] = 4 }
        while p + 8 <= #d do
            local n, t = be32(d, p), d:sub(p + 4, p + 7)
            if t == "IHDR" then
                w, h = be32(d, p + 8), be32(d, p + 12)
                local depth, ct, _, _, lace = d:byte(p + 16, p + 20)
                color = ct
                assert(depth == 8 and SIZE[ct] and lace == 0, "PNG phai la 8 bit, khong interlace")
            elseif t == "PLTE" then pal = d:sub(p + 8, p + 7 + n)
            elseif t == "tRNS" then trns = d:sub(p + 8, p + 7 + n)
            elseif t == "IDAT" then idat[#idat + 1] = d:sub(p + 8, p + 7 + n)
            elseif t == "IEND" then break end
            p = p + 12 + n
        end
        assert(w and w <= 4096 and h <= 4096, "PNG qua lon hoac hong")
        local bpp = SIZE[color]
        local z, row = table.concat(idat), w * bpp
        local raw = ffi.new("uint8_t[?]", (row + 1) * h)
        local len = ffi.new("unsigned long[1]", (row + 1) * h)
        assert(uncompress(raw, len, z, #z) == 0, "giai nen loi")
        local px = ffi.new("uint8_t[?]", row * h)
        for y = 0, h - 1 do
            local src, dst = y * (row + 1), y * row
            local filter, s0 = raw[src], y * (row + 1) + 1
            if filter == 0 then
                ffi.copy(px + dst, raw + s0, row)
            else
                for x = 0, row - 1 do
                    local a = x >= bpp and px[dst + x - bpp] or 0
                    local b = y > 0 and px[dst + x - row] or 0
                    local add
                    if filter == 1 then add = a
                    elseif filter == 2 then add = b
                    elseif filter == 3 then add = math.floor((a + b) / 2)
                    else
                        local c = (x >= bpp and y > 0) and px[dst + x - row - bpp] or 0
                        local q = a + b - c
                        local pa, pb, pc = math.abs(q - a), math.abs(q - b), math.abs(q - c)
                        add = (pa <= pb and pa <= pc) and a or (pb <= pc and b or c)
                    end
                    px[dst + x] = (raw[s0 + x] + add) % 256
                end
            end
        end
        if color == 6 then return px, w, h end
        local out = ffi.new("uint8_t[?]", w * h * 4)
        for i = 0, w * h - 1 do
            local o, q = i * 4, i * bpp
            local r, g, b, a = 0, 0, 0, 255
            if color == 2 then r, g, b = px[q], px[q + 1], px[q + 2]
            elseif color == 0 then r = px[q]; g, b = r, r
            elseif color == 4 then r = px[q]; g, b, a = r, r, px[q + 1]
            else
                local k = px[q]
                r, g, b = (pal or ""):byte(k * 3 + 1, k * 3 + 3)
                a = trns and trns:byte(k + 1) or 255
            end
            out[o], out[o + 1], out[o + 2], out[o + 3] = r or 0, g or 0, b or 0, a
        end
        return out, w, h
    end

    -- ---------- doc TXD (ban PC: D3D8 / D3D9) ----------
    -- Tu giai ma ra RGBA vi RenderWare tren dien thoai khong doc duoc texture PC
    local bit = require("bit")
    local band, bor, rshift, lshift = bit.band, bit.bor, bit.rshift, bit.lshift

    local function rgb565(v)
        local r, g, b = rshift(v, 11), band(rshift(v, 5), 63), band(v, 31)
        return bor(lshift(r, 3), rshift(r, 2)), bor(lshift(g, 2), rshift(g, 4)), bor(lshift(b, 3), rshift(b, 2))
    end

    local function decodeDxt(src, len, w, h, kind)
        local out = ffi.new("uint8_t[?]", w * h * 4)
        local size = kind == 1 and 8 or 16
        local bw, bh = math.floor((w + 3) / 4), math.floor((h + 3) / 4)
        assert(len >= bw * bh * size, "du lieu DXT thieu")
        local col, alp = {}, {}
        for i = 0, 3 do col[i] = { 0, 0, 0, 255 } end
        for by = 0, bh - 1 do
            for bx = 0, bw - 1 do
                local p = (by * bw + bx) * size
                local c = p + (size - 8)
                local v0, v1 = src[c] + src[c + 1] * 256, src[c + 2] + src[c + 3] * 256
                local a, b, m, n = col[0], col[1], col[2], col[3]
                a[1], a[2], a[3] = rgb565(v0)
                b[1], b[2], b[3] = rgb565(v1)
                local four = kind ~= 1 or v0 > v1
                for k = 1, 3 do
                    if four then
                        m[k], n[k] = math.floor((2 * a[k] + b[k]) / 3), math.floor((a[k] + 2 * b[k]) / 3)
                    else
                        m[k], n[k] = math.floor((a[k] + b[k]) / 2), 0
                    end
                end
                n[4] = four and 255 or 0
                if kind == 5 then
                    local a0, a1 = src[p], src[p + 1]
                    alp[0], alp[1] = a0, a1
                    if a0 > a1 then
                        for k = 1, 6 do alp[k + 1] = math.floor(((7 - k) * a0 + k * a1) / 7) end
                    else
                        for k = 1, 4 do alp[k + 1] = math.floor(((5 - k) * a0 + k * a1) / 5) end
                        alp[6], alp[7] = 0, 255
                    end
                end
                for i = 0, 15 do
                    local x, y = bx * 4 + i % 4, by * 4 + math.floor(i / 4)
                    if x < w and y < h then
                        local px = col[band(rshift(src[c + 4 + math.floor(i / 4)], (i % 4) * 2), 3)]
                        local alpha = px[4]
                        if kind == 3 then
                            alpha = band(rshift(src[p + math.floor(i / 2)], (i % 2) * 4), 15) * 17
                        elseif kind == 5 then
                            -- 48 bit chi so, chia 2 nhom 24 bit
                            local g = i < 8 and 2 or 5
                            local bits = src[p + g] + src[p + g + 1] * 256 + src[p + g + 2] * 65536
                            alpha = alp[band(rshift(bits, (i % 8) * 3), 7)]
                        end
                        local o = (y * w + x) * 4
                        out[o], out[o + 1], out[o + 2], out[o + 3] = px[1], px[2], px[3], alpha
                    end
                end
            end
        end
        return out
    end

    -- d = noi dung file, c = chunk struct cua 1 texture native
    local function decodeNative(d, c)
        local s = c.data
        local platform = u32(d, s)
        assert(platform == 8 or platform == 9, "TXD khong phai ban PC (platform " .. tostring(platform) .. ")")
        local format, d3d = u32(d, s + 72), u32(d, s + 76)
        local w, h = d:byte(s + 80) + d:byte(s + 81) * 256, d:byte(s + 82) + d:byte(s + 83) * 256
        local depth, flags = d:byte(s + 84), d:byte(s + 87)
        assert(w > 0 and h > 0 and w <= 4096 and h <= 4096, "kich thuoc texture la")
        local dxt = 0
        local fourcc = d:sub(s + 76, s + 79)
        if platform == 9 and fourcc:match("^DXT[135]$") then dxt = tonumber(fourcc:sub(4))
        elseif platform == 8 then dxt = flags end

        local p, pal = s + 88, nil
        local palSize = band(format, 0x2000) ~= 0 and 1024 or band(format, 0x4000) ~= 0 and 128 or 0
        if palSize > 0 then pal, p = d:sub(p, p + palSize - 1), p + palSize end
        local len = u32(d, p)
        assert(len and p + 4 + len <= c.stop, "du lieu texture thieu")
        local src = ffi.new("uint8_t[?]", len)
        ffi.copy(src, d:sub(p + 4, p + 3 + len), len)
        if dxt ~= 0 then
            assert(dxt == 1 or dxt == 3 or dxt == 5, "DXT" .. dxt .. " chua ho tro")
            return decodeDxt(src, len, w, h, dxt), w, h
        end

        local out = ffi.new("uint8_t[?]", w * h * 4)
        local kind = band(format, 0x0F00)
        local opaque = kind == 0x0600 or kind == 0x0200
        if pal then
            local half = len < w * h
            assert(not half or len * 2 >= w * h, "du lieu bang mau thieu")
            for i = 0, w * h - 1 do
                local v
                if half then v = band(rshift(src[math.floor(i / 2)], (i % 2) * 4), 15)
                else v = src[i] end
                local r, g, b, a = pal:byte(v * 4 + 1, v * 4 + 4)
                out[i * 4], out[i * 4 + 1], out[i * 4 + 2], out[i * 4 + 3] = r or 0, g or 0, b or 0, opaque and 255 or a or 255
            end
            return out, w, h
        end

        local bpp = math.floor(depth / 8)
        assert(bpp >= 1 and bpp <= 4 and len >= w * h * bpp, "dinh dang texture chua ho tro")
        local stride = math.floor(len / h)
        for y = 0, h - 1 do
            for x = 0, w - 1 do
                local i, o = y * stride + x * bpp, (y * w + x) * 4
                local r, g, b, a = 0, 0, 0, 255
                if bpp >= 3 then
                    b, g, r = src[i], src[i + 1], src[i + 2]
                    if bpp == 4 and not opaque then a = src[i + 3] end
                elseif bpp == 1 then
                    r = src[i]; g, b = r, r
                else
                    local v = src[i] + src[i + 1] * 256
                    if kind == 0x0200 then r, g, b = rgb565(v)
                    elseif kind == 0x0300 then
                        a, r = rshift(v, 12) * 17, band(rshift(v, 8), 15) * 17
                        g, b = band(rshift(v, 4), 15) * 17, band(v, 15) * 17
                    else        -- 1555 / 555
                        r, g, b = band(rshift(v, 10), 31), band(rshift(v, 5), 31), band(v, 31)
                        r, g, b = bor(lshift(r, 3), rshift(r, 2)), bor(lshift(g, 3), rshift(g, 2)), bor(lshift(b, 3), rshift(b, 2))
                        if kind == 0x0100 and v < 32768 then a = 0 end
                    end
                end
                out[o], out[o + 1], out[o + 2], out[o + 3] = r, g, b, a
            end
        end
        return out, w, h
    end

    local function listTxd(dir)
        local out = {}
        for _, sub in ipairs({ "", "textures/" }) do
            for _, e in ipairs(list(dir .. sub)) do
                if e:lower():match("%.txd$") then out[#out + 1] = sub .. e end
            end
        end
        return out
    end

    -- goi add(ten, pixel, rong, cao) cho tung texture; texture loi thi bo qua
    local function readTxd(path, add)
        local f = io.open(path, "rb")
        if not f then return end
        local d = f:read("*a")
        f:close()
        local found = false
        for _, root in ipairs(chunks(d, 1, #d + 1)) do
            if root.type == 0x16 then
                found = true
                for _, native in ipairs(chunks(d, root.data, root.stop)) do
                    if native.type == 0x15 then
                        local c = chunks(d, native.data, native.stop)[1]
                        if c and c.type == 0x01 and c.size >= 92 then
                            local name = d:sub(c.data + 8, c.data + 39):match("^[^%z]*")
                            local ok, px, w, h = pcall(decodeNative, d, c)
                            if ok then add(name, px, w, h)
                            else step("TXD bo qua " .. name .. ": " .. tostring(px))  end
                        end
                    end
                end
            end
        end
        if not found then say("File TXD hong: " .. path) end
    end

    -- thu nho ve luy thua cua 2, toi da 512: do ton RAM, tranh crash tren dien thoai
    local function fitTexture(px, w, h)
        local function pot(v) local n = 1; while n * 2 <= v and n < 512 do n = n * 2 end return n end
        local tw, th = pot(w), pot(h)
        if tw == w and th == h then return px, w, h end
        local out = ffi.new("uint8_t[?]", tw * th * 4)
        for y = 0, th - 1 do
            local y0, y1 = math.floor(y * h / th), math.floor((y + 1) * h / th) - 1
            for x = 0, tw - 1 do
                local x0, x1 = math.floor(x * w / tw), math.floor((x + 1) * w / tw) - 1
                local r, g, b, a, n = 0, 0, 0, 0, 0
                for sy = y0, y1 do
                    for sx = x0, x1 do
                        local i = (sy * w + sx) * 4
                        r, g, b, a, n = r + px[i], g + px[i + 1], b + px[i + 2], a + px[i + 3], n + 1
                    end
                end
                local o = (y * tw + x) * 4
                out[o], out[o + 1], out[o + 2], out[o + 3] = r / n, g / n, b / n, a / n
            end
        end
        return out, tw, th
    end

    -- tra ve 1 TXD tam chua cac texture tao tu PNG va file .txd
    local function buildDictionary(DIR, TEXTURES)
        local zlib = ffi.C.dlopen("libz.so", 1)
        assert(zlib ~= nil, "khong mo duoc libz.so")
        local uncompress = ffi.cast("int(*)(uint8_t*, unsigned long*, const char*, unsigned long)",
            ffi.C.dlsym(zlib, "uncompress"))
        local newDict = fn("_Z21RwTexDictionaryCreatev", "void*(*)(void)")
        local addTex  = fn("_Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture", "void*(*)(void*, void*)")
        local newRas  = fn("_Z14RwRasterCreateiiii", "void*(*)(int, int, int, int)")
        local lock    = fn("_Z12RwRasterLockP8RwRasterhi", "uint8_t*(*)(void*, uint8_t, int)")
        local unlock  = fn("_Z14RwRasterUnlockP8RwRaster", "void*(*)(void*)")
        local newTex  = fn("_Z15RwTextureCreateP8RwRaster", "void*(*)(void*)")

        local dict = newDict()
        assert(dict ~= nil, "khong tao duoc TXD")
        local count, have = 0, {}
        -- cache texture da giai ma: lan sau chi doc file, khong phai giai ma lai
        local function sizeOf(path)
            local f = io.open(path, "rb")
            if not f then return 0 end
            local n = f:seek("end")
            f:close()
            return n
        end
        local sig = { "GFTEX1" }
        for _, n in ipairs(TEXTURES) do sig[#sig + 1] = n .. "=" .. sizeOf(DIR .. "textures/" .. n .. ".png") end
        for _, n in ipairs(listTxd(DIR)) do sig[#sig + 1] = n .. "=" .. sizeOf(DIR .. n) end
        sig = table.concat(sig, "|")
        local CACHE, out = DIR .. "tex.cache", nil
        local function add(name, px, w, h)
            if have[name:lower()] then return end      -- PNG nap truoc nen duoc uu tien
            have[name:lower()] = true
            local ow, oh = w, h
            px, w, h = fitTexture(px, w, h)
            step(string.format("tex %s %dx%d -> %dx%d", name, ow, oh, w, h))
            local ras = newRas(w, h, 32, 0x0504)   -- 8888, loai texture
            assert(ras ~= nil, "khong tao duoc raster " .. name)
            local dst = lock(ras, 0, 1)
            assert(dst ~= nil, "khong lock duoc raster " .. name)
            local stride = ffi.cast("int32_t*", ras)[6]
            if stride < w * 4 or stride > w * 16 then stride = w * 4 end
            for y = 0, h - 1 do ffi.copy(dst + y * stride, px + y * w * 4, w * 4) end
            unlock(ras)
            local tex = newTex(ras)
            assert(tex ~= nil, "khong tao duoc texture " .. name)
            local t = ffi.cast("uint8_t*", tex)
            ffi.fill(t + 16, 64)
            ffi.copy(t + 16, name, math.min(#name, 31))
            ffi.cast("uint32_t*", t + 80)[0] = 0x1102   -- loc muot, lap lai
            addTex(dict, tex)
            count = count + 1
            if out then
                out:write(name, "\n", w, " ", h, "\n")
                out:write(ffi.string(px, w * h * 4))
            end
        end
        local function loadCache()
            local f = io.open(CACHE, "rb")
            if not f then return false end
            local head = f:read("*l")
            local ok = head == sig or head == "GFTEX1|prebuilt"   -- cache lam san: khong phu thuoc ten file txd
            while ok do
                local name = f:read("*l")
                if not name then ok = false break end
                if name == "//END" then break end
                local w, h = (f:read("*l") or ""):match("^(%d+) (%d+)$")
                w, h = tonumber(w), tonumber(h)
                if not w or w > 512 or h > 512 then ok = false break end
                local d = f:read(w * h * 4)
                if not d or #d ~= w * h * 4 then ok = false break end
                local px = ffi.new("uint8_t[?]", #d)
                ffi.copy(px, d, #d)
                add(name, px, w, h)
            end
            f:close()
            return ok
        end
        if loadCache() then
            step("texture " .. count .. " (cache)")
            return dict
        end
        out = io.open(CACHE, "wb")
        if out then out:write(sig, "\n") end
        for _, name in ipairs(TEXTURES) do
            local f = io.open(DIR .. "textures/" .. name .. ".png", "rb")
            if f then
                local data = f:read("*a")
                f:close()
                step("PNG " .. name)
                local ok, px, w, h = pcall(decodePng, data, uncompress)
                if ok then add(name, px, w, h)
                else say("Bo qua anh " .. name .. ".png: " .. tostring(px):sub(-60)) end
            else
                say("Thieu " .. name .. ".png")
            end
        end
        for _, file in ipairs(listTxd(DIR)) do
            step("TXD " .. file)
            readTxd(DIR .. file, add)
        end
        if out then out:write("//END\n") out:close() end
        step("texture " .. count)
        return dict
    end

    -- thieu model thi muon them object Las Venturas, chi lay model cung loai voi MODELS[1]
    local function growModels(need)
        if #MODELS - used >= need then return true end
        local infos = fn("_ZN10CModelInfo16ms_modelInfoPtrsE", "void**")
        assert(infos[MODELS[1]] ~= nil, "khong co thong tin model " .. MODELS[1])
        local vt = ffi.cast("void**", infos[MODELS[1]])[0]
        local taken = {}
        for _, id in ipairs(MODELS) do taken[id] = true end
        for id = 8300, 9100 do
            if not taken[id] and infos[id] ~= nil and ffi.cast("void**", infos[id])[0] == vt
                and (type(isModelAvailable) ~= "function" or isModelAvailable(id)) then
                MODELS[#MODELS + 1] = id
                if #MODELS - used >= need then return true end
            end
        end
        return false
    end

    -- ---------- nap ----------
    local function loadMap(m)
        local DIR, name = m.dir, m.base
        local dff = readAny(DIR, name, "dff")
        -- bo cac model LOD (ban nhin xa, trung hinh voi ban chinh)
        local cols = {}
        for _, e in ipairs(colEntries(readAny(DIR, name, "col"))) do
            if not e.name:lower():match("^lod") then cols[#cols + 1] = e end
        end

        -- moi model trong COL co the la 1 file DFF rieng (ebisuland1, ebisuland2...)
        local parts, missing, seen = {}, {}, {}
        local files = {}                          -- ten thuong -> ten file that
        for _, e in ipairs(list(DIR)) do
            local n = e:match("^(.+)%.[dD][fF][fF]$")
            if n then files[n:lower()] = n end
        end
        local function take(d, fileName)
            seen[d] = true
            local ok, split = pcall(splitDff, d)
            if not ok then say("File " .. fileName .. ".dff loi: " .. tostring(split):sub(-60)) return end
            for _, part in ipairs(split) do
                if #split == 1 then part.name = fileName end
                parts[#parts + 1] = part
            end
        end
        for _, e in ipairs(cols) do
            local real = files[e.name:lower()]
            local d = real and readAny(DIR, real, "dff")
            if d then take(d, e.name)
            else
                missing[#missing + 1] = e.name
            end
        end
        -- file <ten>.dff: chi them khi con thieu manh va khong trung file da nap
        if dff and not seen[dff] and (#parts == 0 or #missing > 0) then
            for _, part in ipairs(splitDff(dff)) do parts[#parts + 1] = part end
        end
        -- ten file khong khop COL: nap moi file .dff trong thu muc (tru LOD)
        if #parts == 0 then
            local sorted = {}
            for low, n in pairs(files) do if not low:match("^lod") then sorted[#sorted + 1] = n end end
            table.sort(sorted)
            for _, n in ipairs(sorted) do
                local d = readAny(DIR, n, "dff")
                if d then take(d, n) end
            end
            missing = {}
        end
        if #parts == 0 then
            say("Khong thay file .dff nao trong " .. DIR)
            return nil   -- chua goi ham game nao, sua file roi thu lai duoc
        end
        step(string.format("DFF %d manh, COL %d model", #parts, #cols))
        if #missing > 0 then say("Thieu DFF: " .. table.concat(missing, ", "):sub(1, 90)) end
        if #cols == 0 then say("Map khong co file .col: xe se roi xuyen qua duong") end
        m.touched = true                  -- tu day goi ham cua game: loi thi phai khoi dong lai
        lib = ffi.C.dlopen("libGTASA.so", 1)
        assert(lib ~= nil, "khong mo duoc libGTASA.so")
        if not growModels(#parts) then say("Het model trong, thoat game roi chon map nay truoc") return nil end
        local open  = fn("_Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv", "void*(*)(int, int, const void*)")
        local close = fn("_Z13RwStreamCloseP8RwStreamPv", "int(*)(void*, void*)")
        local push    = fn("_ZN9CTxdStore14PushCurrentTxdEv", "void(*)(void)")
        local pop     = fn("_ZN9CTxdStore13PopCurrentTxdEv", "void(*)(void)")
        local loadDff = fn("_ZN11CFileLoader14LoadAtomicFileEP8RwStreamj", "bool(*)(void*, unsigned int)")

        local function memStream(data)
            local buf = ffi.new("uint8_t[?]", #data)
            ffi.copy(buf, data, #data)
            local mem = ffi.new("GfRwMemory")
            mem.start, mem.length = buf, #data
            keep[#keep + 1] = { buf, mem }
            local s = open(3, 1, mem)
            assert(s ~= nil, "khong mo duoc stream")
            return s
        end

        local setDict = fn("_Z25RwTexDictionarySetCurrentP15RwTexDictionary", "void*(*)(void*)")
        local find = fn("_Z13RwTextureReadPKcS0_", "void*(*)(const char*, const char*)")
        local dict = buildDictionary(DIR, listTextures(DIR))

        local distOk = true
        for i = 1, #parts do
            used = used + 1
            local part, model = parts[i], MODELS[used]
            step("manh " .. i .. " '" .. part.name .. "' -> model " .. model)
            requestModel(model)
            loadAllModelsNow()
            push()
            setDict(dict)
            local s = memStream(part.dff)
            local ok = loadDff(s, model)
            close(s, nil)
            pop()
            if ok then
                -- va cham trung ten, khong co ten trung thi lay theo thu tu
                local col = cols[i]
                for _, e in ipairs(cols) do
                    if e.name:lower() == part.name:lower() then col = e break end
                end
                if col then
                    step("COL '" .. col.name .. "'")
                    if not setCollision(model, col) then distOk = false end
                end
                step("manh " .. i .. " xong: va cham " .. (col and col.name or "khong"))
                m.pieces[#m.pieces + 1] = { model = model, name = part.name:lower() }
            else
                say("Manh " .. i .. " nap that bai")
            end
        end
        step("Da nap " .. #m.pieces .. " manh" .. (distOk and "" or ", chua tang duoc tam nhin"))
        return #m.pieces > 0
    end


    -- ---------- danh sach map ----------
    local function readIpl(dir, file, pos)
        local ide = {}    -- map goc dat ten "cheeseburger" trong IPL: lay ten that theo ID tu file .ide
        local ok, lfs = pcall(require, "lfs")
        if ok and lfs then
            pcall(function()
                for e in lfs.dir(dir) do
                    if e:lower():match("%.ide$") then
                        for l in io.lines(dir .. e) do
                            local id, n = l:match("^%s*(%d+)%s*,%s*([^,%s]+)%s*,")
                            if id then ide[id] = n end
                        end
                    end
                end
            end)
        end
        local port = {}   -- Road Atlanta: moi manh deu ten "cheeseburger", chi khac ID
        for line in io.lines(dir .. file) do
            local id, n, x, y, z = line:match("^%s*(%d+)%s*,%s*([^,]-)%s*,%s*%-?%d+%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)")
            x, y, z = tonumber(x), tonumber(y), tonumber(z)
            if n and n:lower() == "cheeseburger" and ide[id] then n = ide[id] end
            if n and x and y and z then
                if n:lower() == "cheeseburger" then
                    port[#port + 1] = { x, y, z, id = tonumber(id) }
                else
                    pos[n:lower()] = { x, y, z }
                end
            end
        end
        if #port > 0 then
            -- bo cac object sua day bien di kem, ghep manh thu k voi ID thu k
            for n in pairs(pos) do pos[n] = nil end
            table.sort(port, function(a, b) return a.id < b.id end)
            for k, q in ipairs(port) do pos["chzbrgr_rdat" .. k] = { q[1], q[2], q[3] } end
        end
    end

    -- diem goc: manh dau tien theo ten
    local function anchor(m)
        local best
        for n in pairs(m.pos) do
            if not n:match("^lod") and (not best or n < best) then
                best = n
            end
        end
        return best and m.pos[best]
    end

    local function applySaved(m)
        local f = io.open(m.dir .. "pos.txt", "r")
        if not f then return end
        local x, y, z = f:read("*a"):match("(%-?[%d%.]+)[%s,]+(%-?[%d%.]+)[%s,]+(%-?[%d%.]+)")
        f:close()
        local a = anchor(m)
        x, y, z = tonumber(x), tonumber(y), tonumber(z)
        if not (a and x and y and z) then return end
        local dx, dy, dz = x - a[1], y - a[2], z - a[3]
        for _, p in pairs(m.pos) do p[1], p[2], p[3] = p[1] + dx, p[2] + dy, p[3] + dz end
    end

    -- ---------- tai map tu GitHub (thu muc gforce_maps/<ten>/ trong repo) ----------
    local RAW = "https://raw.githubusercontent.com/gforceimnotthedev/GforceProject/main/"
    local TREE = "https://api.github.com/repos/gforceimnotthedev/GforceProject/git/trees/main?recursive=1"
    local remote, fetched, netBusy, status = {}, false, false, ""

    local function fileSize(p)
        local f = io.open(p, "rb")
        if not f then return nil end
        local n = f:seek("end")
        f:close()
        return n
    end
    local function mkdirs(path)
        local ok, lfs = pcall(require, "lfs")
        local cur = ""
        for part in path:gmatch("([^/]*)/") do
            cur = cur .. part .. "/"
            if ok then pcall(lfs.mkdir, cur) elseif createDirectory then pcall(createDirectory, cur) end
        end
    end
    local function request(url, path, useReq)
        url = url .. (url:find("?", 1, true) and "&" or "?") .. "t=" .. os.time()
        if downloadUrlToFile and not useReq then pcall(downloadUrlToFile, url, path) return end
        pcall(function()
            local res = require("requests").get(url, { headers = { ["User-Agent"] = "GForce" } })
            if res.status_code == 200 then
                local f = io.open(path, "wb")
                f:write(res.text)
                f:close()
            end
        end)
    end
    -- cho toi khi done() dung; sau 8 giay chua co gi thi thu cach 2
    local function fetch(url, path, done)
        os.remove(path)
        request(url, path)
        local t, second = 0, false
        while t < 90000 do
            local step_ms = t < 4000 and 50 or 250
            wait(step_ms)
            t = t + step_ms
            if done() then return true end
            if not second and t >= 8000 and not fileSize(path) then second = true; request(url, path, true) end
        end
        return false
    end
    local function encode(p)
        return (p:gsub("[^%w%-%._~/]", function(c) return string.format("%%%02X", c:byte()) end))
    end
    local function get(f)
        local dst = getWorkingDirectory() .. "/" .. f.path
        if fileSize(dst) == f.size then return true end
        mkdirs(dst)
        local tmp = dst .. ".tmp"
        if not fetch(RAW .. encode(f.path), tmp, function() return fileSize(tmp) == f.size end) then return false end
        os.remove(dst)
        return os.rename(tmp, dst) and true or false
    end
    local function installed(files)
        for _, f in ipairs(files) do
            if fileSize(getWorkingDirectory() .. "/" .. f.path) ~= f.size then return false end
        end
        return true
    end

    local function refresh()
        status = tx("Mengambil daftar map...", "Getting map list...", "Đang lấy danh sách map...", "Kinukuha ang listahan ng map...")
        local tmp, body = getWorkingDirectory() .. "/gforce_maps_tree.tmp", nil
        fetch(TREE, tmp, function()
            local f = io.open(tmp, "rb")
            if not f then return false end
            local t = f:read("*a")
            f:close()
            if t:match('"truncated"%s*:%s*%a+%s*}%s*$') then body = t return true end
            return false
        end)
        os.remove(tmp)
        if not body then status = tx("Gagal mengambil daftar, tekan MUAT ULANG", "Could not get the list, press REFRESH", "Không lấy được danh sách, bấm LÀM MỚI", "Hindi nakuha ang listahan, pindutin ang I-REFRESH") return end
        remote = {}
        for obj in body:gmatch("{[^{}]*}") do
            local path = obj:match('"path"%s*:%s*"([^"]*)"')
            local size = tonumber(obj:match('"size"%s*:%s*(%d+)'))
            local id = path and path:match("^gforce_maps/([%w_%-]+)/")
            if id and size and not path:find("..", 1, true) then
                remote[id] = remote[id] or { files = {}, total = 0 }
                table.insert(remote[id].files, { path = path, size = size })
                remote[id].total = remote[id].total + size
            end
        end
        -- tai truoc ten va anh xem truoc
        for id, r in pairs(remote) do
            mkdirs(ROOT .. id .. "/")
            for _, f in ipairs(r.files) do
                local low = f.path:lower()
                if low:match("/preview%.png$") or low:match("/preview%.jpe?g$") or low:match("/name%.txt$") then get(f) end
            end
        end
        status = next(remote) and "" or tx("Belum ada map di gforce_maps/", "No maps in gforce_maps/ yet", "Repo chưa có map nào trong gforce_maps/", "Wala pang map sa gforce_maps/")
    end

    local CITY_LIST = { { "ls", "LOS SANTOS", 1 }, { "sf", "SAN FIERRO", 3 }, { "lv", "LAS VENTURAS", 2 } }
    local IS_CITY = { ls = true, sf = true, lv = true }

    local function findPreview(dir)
        for _, n in ipairs({ "preview.png", "preview.jpg", "preview.jpeg", "preview.PNG", "preview.JPG", "preview.JPEG" }) do
            local f = io.open(dir .. n, "rb")
            if f then f:close() return dir .. n end
        end
    end

    local function setPreview(m)
        local file = findPreview(m.dir)
        if file ~= m.prevFile then m.prevFile, m.tex = file, nil end
    end

    local function scan()
        local old = {}
        for _, m in ipairs(maps) do old[m.id] = m end
        maps = {}
        for _, c in ipairs(CITY_LIST) do
            local dir = ROOT .. c[1] .. "/"
            mkdirs(dir)
            local m = old[c[1]] or { id = c[1], dir = dir, pieces = {}, pos = {} }
            m.name, m.city, m.ready = c[2], c[3], true
            setPreview(m)
            maps[#maps + 1] = m
        end
        for _, id in ipairs(list(ROOT)) do
            local dir = ROOT .. id .. "/"
            local col, ipl, dffName
            for _, e in ipairs(list(dir)) do
                dffName = dffName or e:match("^(.+)%.[dD][fF][fF]$")
                col = col or e:match("^(.+)%.[cC][oO][lL]$")
                if e:lower():match("%.ipl$") then ipl = e end
            end
            local r = remote[id]
            if not IS_CITY[id] and (((col or dffName) and (not r or installed(r.files))) or r) then
                local m = old[id] or { id = id, dir = dir, pieces = {}, pos = {} }
                m.base = col or dffName
                m.noIpl = ipl == nil
                m.ready = m.base ~= nil and (not r or installed(r.files))
                m.total = r and r.total
                if not m.tex then m.tex = nil end
                m.name = id
                local f = io.open(dir .. "name.txt", "r")
                m.kind = nil
                if f then
                    for line in f:lines() do
                        line = line:gsub("^\239\187\191", ""):match("^%s*(.-)%s*$")
                        local kind = line:match("^[Tt][Yy][Pp][Ee]%s*:%s*(.+)$")
                        if kind then m.kind = kind
                        elseif line ~= "" and m.name == id then m.name = line end
                    end
                    f:close()
                end
                -- map deo: name.txt co "type: TOUGE" / "type: Đèo", hoac co san tp_up/tp_down.txt
                local k = (m.kind or ""):lower()
                m.touge = k:find("touge", 1, true) ~= nil or k:find("đèo", 1, true) ~= nil
                    or k:find("Đèo", 1, true) ~= nil or k:find("ĐÈo", 1, true) ~= nil
                    or k:find("deo", 1, true) ~= nil
                for _, n in ipairs({ "tp_up.txt", "tp_down.txt" }) do
                    local t = io.open(dir .. n, "r")
                    if t then t:close() m.touge = true end
                end
                m.pos = {}
                if ipl then pcall(readIpl, dir, ipl, m.pos) end
                if m.ready then applySaved(m) end
                setPreview(m)
                maps[#maps + 1] = m
            end
        end
    end

    local function remove()
        for _, o in ipairs(objs) do
            if doesObjectExist(o) then deleteObject(o) end
        end
        objs, current = {}, nil
    end

    local function place(m)
        if not m.ready then say(tx("Map ini belum diunduh", "This map is not downloaded", "Chưa tải map này", "Hindi pa na-download ang map")) return end
        if broken then say(tx("Sebelumnya error, keluar game lalu coba lagi", "Last load failed, restart the game and retry", "Lần trước bị lỗi, thoát game rồi thử lại", "Nag-error kanina, i-restart ang game")) return end
        if #m.pieces == 0 then
            say(tx("Memuat ", "Loading ", "Đang nạp ", "Nilo-load ang ") .. m.name .. "...")
            wait(100)
            local ran, res = pcall(loadMap, m)
            if not ran then broken = m.touched or false step("LOI " .. tostring(res)) say("Loi: " .. tostring(res)) return end
            if not res then return end
        end
        remove()
        local make = createObjectNoOffset or createObject
        local home = {}                      -- vi tri goc cua tung manh, de dung lai neu bi tong roi
        local origin                         -- dung khi map khong co IPL: pos.txt, khong co thi tren troi
        if m.noIpl then
            local f = io.open(m.dir .. "pos.txt", "r")
            if f then
                local x, y, z = f:read("*a"):match("(%-?[%d%.]+)[%s,]+(%-?[%d%.]+)[%s,]+(%-?[%d%.]+)")
                f:close()
                if tonumber(x) and tonumber(y) and tonumber(z) then origin = { tonumber(x), tonumber(y), tonumber(z) } end
            end
            origin = origin or { 0, 0, 600 }
        end
        for _, p in ipairs(m.pieces) do
            local pos = m.pos[p.name]
            if not pos and origin then
                pos = { origin[1], origin[2], origin[3] }
                m.pos[p.name] = pos
            elseif not pos and #m.pieces == 1 then
                pos = anchor(m)
                m.pos[p.name] = pos
            end
            if pos then
                local o = make(p.model, pos[1], pos[2], pos[3])
                objs[#objs + 1] = o
                home[#objs] = { p.model, pos[1], pos[2], pos[3] }
                if type(setObjectDynamic) == "function" then pcall(setObjectDynamic, o, false) end
            else
                step("Khong co toa do cho " .. p.name)
                say("IPL khong co toa do cho '" .. p.name .. "'")
            end
        end
        current = m
        local mine = objs                    -- doi map / go map thi vong nay tu dung
        lua_thread.create(function()
            while objs == mine do
                wait(200)
                for i, h in ipairs(home) do
                    if objs ~= mine then return end
                    local o, moved = mine[i], true
                    if doesObjectExist(o) then
                        local a, b, c, d = getObjectCoordinates(o)
                        if type(a) ~= "boolean" then a, b, c, d = true, a, b, c end
                        moved = a and (math.abs(b - h[2]) > 0.05 or math.abs(c - h[3]) > 0.05 or math.abs(d - h[4]) > 0.05)
                    end
                    if moved then            -- xoa roi tao lai: vat the moi dung yen tro lai
                        if doesObjectExist(o) then deleteObject(o) end
                        mine[i] = make(h[1], h[2], h[3], h[4])
                        if type(setObjectDynamic) == "function" then pcall(setObjectDynamic, mine[i], false) end
                    end
                end
            end
        end)
        say(tx("Terpasang: ", "Placed ", "Đã đặt ", "Nailagay ang ") .. m.name)
    end

    local CITY_SPOT = {
        { 1480.9, -1738.3, 13.6 },  -- Los Santos
        { 2027.0, 1545.0, 10.9 },   -- Las Venturas
        { -1988.0, 138.0, 27.7 },   -- San Fierro
    }

    -- doc cac mat phang (nam ngang) trong COL de tim cho dung tren mat duong
    local function flatFaces(e, base, out)
        local d = e.raw
        local function u16(o) local a, b = d:byte(o + 1, o + 2) return a + b * 256 end
        local function s16(o) local v = u16(o) return v >= 32768 and v - 65536 or v end
        local function add(a, b, c, mat)
            local ux, uy, uz = b[1] - a[1], b[2] - a[2], b[3] - a[3]
            local vx, vy, vz = c[1] - a[1], c[2] - a[2], c[3] - a[3]
            local nx, ny, nz = uy * vz - uz * vy, uz * vx - ux * vz, ux * vy - uy * vx
            local len = math.sqrt(nx * nx + ny * ny + nz * nz)
            if len > 4 and math.abs(nz) / len > 0.95 then
                out[#out + 1] = { x = base[1] + (a[1] + b[1] + c[1]) / 3, y = base[2] + (a[2] + b[2] + c[2]) / 3,
                    z = base[3] + (a[3] + b[3] + c[3]) / 3, road = mat >= 1 and mat <= 3 }
            end
        end
        if e.tag == "COLL" then
            local o = 72
            local function count() local n = u32(d, o + 1) o = o + 4 return n end
            o = o + count() * 20            -- sphere
            count()                         -- line
            o = o + count() * 28            -- box
            local nv, verts = count(), o
            o = o + nv * 12
            local nf = count()
            local f = ffi.new("float[3]")
            local function v(i)
                ffi.copy(f, d:sub(verts + i * 12 + 1, verts + i * 12 + 12), 12)
                return { f[0], f[1], f[2] }
            end
            for i = 0, nf - 1 do
                local q = o + i * 16
                add(v(u32(d, q + 1)), v(u32(d, q + 5)), v(u32(d, q + 9)), d:byte(q + 13))
            end
        else
            local nf, verts, faces = u16(76), u32(d, 97) + 4, u32(d, 101) + 4
            local function v(i)
                local q = verts + i * 6
                return { s16(q) / 128, s16(q + 2) / 128, s16(q + 4) / 128 }
            end
            for i = 0, nf - 1 do
                local q = faces + i * 8
                add(v(u16(q)), v(u16(q + 2)), v(u16(q + 4)), d:byte(q + 7))
            end
        end
    end

    -- diem TP: tp.txt (luu bang /gfsetp) -> mat duong trong COL
    local function findSpot(m)
        -- map deo: m.way = "up"/"down" -> tp_up.txt / tp_down.txt (x y z huong)
        local f = io.open(m.dir .. (m.way and ("tp_" .. m.way .. ".txt") or "tp.txt"), "r")
        if f then
            local x, y, z, h = f:read("*a"):match("(%-?[%d%.]+)%s+(%-?[%d%.]+)%s+(%-?[%d%.]+)[ \t]*(%-?[%d%.]*)")
            f:close()
            if tonumber(x) and tonumber(y) and tonumber(z) then
                return { tonumber(x), tonumber(y), tonumber(z), tonumber(h) }
            end
        end
        if m.way then
            say(tx("Titik belum diatur, pakai /gfsetp ", "Spot not set, use /gfsetp ",
                "Chưa đặt điểm này, hãy dùng /gfsetp ", "Wala pang spot, gamitin ang /gfsetp ") .. m.way)
        end
        local all = {}
        for _, e in ipairs(colEntries(readAny(m.dir, m.base, "col"))) do
            local base = m.pos[e.name:lower()]
            if base and not e.name:lower():match("^lod") then pcall(flatFaces, e, base, all) end
        end
        local road = {}
        for _, p in ipairs(all) do if p.road then road[#road + 1] = p end end
        if #road > 0 then all = road end
        if #all == 0 then return nil end
        local cx, cy = 0, 0
        for _, p in ipairs(all) do cx, cy = cx + p.x / #all, cy + p.y / #all end
        local best, bd
        for _, p in ipairs(all) do
            local dist = (p.x - cx) ^ 2 + (p.y - cy) ^ 2
            if not bd or dist < bd then best, bd = p, dist end
        end
        return { best.x, best.y, best.z + 1.2 }
    end

    local function go(x, y, z, h)
        local car = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED)
        local function freeze(on)
            if car and doesVehicleExist(car) then freezeCarPosition(car, on)
            else freezeCharPosition(PLAYER_PED, on) end
        end
        setCharInterior(PLAYER_PED, 0)
        setInteriorVisible(0)
        freeze(true)          -- giu nguoi choi den khi va cham kip nap
        step("tp: nap va cham")
        requestCollision(x, y)
        step("tp: loadScene")
        loadScene(x, y, z)
        step("tp: dat toa do")
        if car then setCarCoordinates(car, x, y, z) else setCharCoordinates(PLAYER_PED, x, y, z) end
        if h then
            if car then setCarHeading(car, h) else setCharHeading(PLAYER_PED, h) end
        end
        step("tp: cho 1.5s")
        wait(1500)
        freeze(false)
        step("tp: xong")
        lua_thread.create(function() wait(10000); step("tp: van chay sau 10s") end)
    end

    -- vung cua map (de biet khi nao di qua xa)
    local function mapArea(m)
        local pts = {}
        for _, e in ipairs(colEntries(readAny(m.dir, m.base, "col"))) do
            local base = m.pos[e.name:lower()]
            if base and not e.name:lower():match("^lod") then pcall(flatFaces, e, base, pts) end
        end
        local margin = 80
        if #pts == 0 then
            margin = 300
            for _, p in pairs(m.pos) do pts[#pts + 1] = { x = p[1], y = p[2], z = p[3] } end
        end
        if m.spot then pts[#pts + 1] = { x = m.spot[1], y = m.spot[2], z = m.spot[3] } end
        if #pts == 0 then return nil end
        -- khong dung math.min/max: tren may that da ra x2, y2 = -inf (xem gforce_map.log)
        local x1, x2, y1, y2, z1
        for _, p in ipairs(pts) do
            local x, y, z = p.x, p.y, p.z
            if x == x and y == y and z == z then      -- bo diem NaN
                if not x1 or x < x1 then x1 = x end
                if not x2 or x > x2 then x2 = x end
                if not y1 or y < y1 then y1 = y end
                if not y2 or y > y2 then y2 = y end
                if not z1 or z < z1 then z1 = z end
            end
        end
        if not x1 then return nil end
        x1, x2, y1, y2, z1 = x1 - margin, x2 + margin, y1 - margin, y2 + margin, z1 - 30
        step(string.format("vung map: x %.0f..%.0f  y %.0f..%.0f  z %.0f  (%d diem)", x1, x2, y1, y2, z1, #pts))
        -- vung vo ly (nguoc hoac vo cuc) thi tat keo ve, khong dich chuyen nham
        if not (x2 > x1 and y2 > y1 and x2 - x1 < 1e5 and y2 - y1 < 1e5) then return nil end
        return { x1, x2, y1, y2, z1 }
    end

    local wetSince, restUntil, outSince

    local function goTrack(m)
        wait(200)             -- cho man hinh loading hien truoc khi nap model
        if current ~= m then place(m) end
        if current ~= m then return end
        m.spot = findSpot(m)
        local t = m.spot
        if not t then
            local a = anchor(m)
            if not a then return end
            t = { a[1], a[2], a[3] + 3.0 }
            say(tx("Titik lintasan tidak ketemu, pakai /gfsetp", "Track spot not found, use /gfsetp",
                "Không tìm thấy mặt đường, hãy dùng /gfsetp", "Walang nakitang daan, gamitin ang /gfsetp"))
        end
        step(string.format("TP: %.1f %.1f %.1f", t[1], t[2], t[3]))
        m.spot = t
        m.area = mapArea(m)
        go(t[1], t[2], t[3], t[4])
        wetSince, restUntil = nil, getGameTimer() + 3000
    end

    -- keo ve map custom dang dung
    local function goBack(m)
        wait(200)
        if current ~= m or not m.spot then return end
        local car = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED)
        local wet = wetSince ~= nil
        go(m.spot[1], m.spot[2], m.spot[3], m.spot[4])
        if wet and car and doesVehicleExist(car) then pcall(fixCar, car) end   -- xe chet may do nuoc
        wetSince, restUntil = nil, getGameTimer() + 3000
    end

    local function goCity(m)
        wait(200)             -- cho man hinh loading hien truoc
        remove()
        local c = CITY_SPOT[m.city]
        go(c[1], c[2], c[3])
        Race.resetGround()
    end

    -- JPG: dung bo giai ma cua Android (11 tro len)
    local function decodeJpg(d)
        pcall(ffi.cdef, [[
            int AImageDecoder_createFromBuffer(const void* buf, size_t len, void** out);
            int AImageDecoder_setAndroidBitmapFormat(void* dec, int32_t format);
            const void* AImageDecoder_getHeaderInfo(const void* dec);
            int32_t AImageDecoderHeaderInfo_getWidth(const void* info);
            int32_t AImageDecoderHeaderInfo_getHeight(const void* info);
            size_t AImageDecoder_getMinimumStride(void* dec);
            int AImageDecoder_decodeImage(void* dec, void* pixels, size_t stride, size_t size);
            void AImageDecoder_delete(void* dec);
        ]])
        local j = ffi.load("libjnigraphics.so")
        local box = ffi.new("void*[1]")
        assert(j.AImageDecoder_createFromBuffer(d, #d, box) == 0, "JPG loi")
        local dec = box[0]
        j.AImageDecoder_setAndroidBitmapFormat(dec, 1)
        local info = j.AImageDecoder_getHeaderInfo(dec)
        local w, h = j.AImageDecoderHeaderInfo_getWidth(info), j.AImageDecoderHeaderInfo_getHeight(info)
        local stride = tonumber(j.AImageDecoder_getMinimumStride(dec))
        local out = ffi.new("uint8_t[?]", stride * h)
        local res = j.AImageDecoder_decodeImage(dec, out, stride, stride * h)
        j.AImageDecoder_delete(dec)
        assert(res == 0 and stride == w * 4, "JPG loi")
        return out, w, h
    end

    -- RwTexture tu file png / jpg, dung cho bong do tren mat duong (kieu den xe: cong sang)
    function M.gameTexture(path, name)
        local d
        if path then
            local f = io.open(path, "rb")
            if not f then return nil end
            d = f:read("*a")
            f:close()
        end
        if not lib then lib = ffi.C.dlopen("libGTASA.so", 1) end
        local px, w, h
        if not d then               -- khong co file anh: tam trang tron
            w, h = 4, 16
            px = ffi.new("uint8_t[?]", w * h * 4)
            ffi.fill(px, w * h * 4, 255)
        elseif d:sub(2, 4) == "PNG" then
            pcall(ffi.cdef, "int uncompress(uint8_t* dest, unsigned long* destLen, const char* source, unsigned long sourceLen);")
            local zlib = ffi.C.dlopen("libz.so", 1)
            local un = ffi.cast("int(*)(uint8_t*, unsigned long*, const char*, unsigned long)", ffi.C.dlsym(zlib, "uncompress"))
            px, w, h = decodePng(d, un)
        else px, w, h = decodeJpg(d) end
        px, w, h = fitTexture(px, w, h)
        for i = 0, name and -1 or w * h - 1 do  -- cong sang: phan trong suot phai thanh mau den
            local o = i * 4
            local a = px[o + 3] / 255
            px[o], px[o + 1], px[o + 2] = px[o] * a, px[o + 1] * a, px[o + 2] * a
        end
        local newRas = fn("_Z14RwRasterCreateiiii", "void*(*)(int, int, int, int)")
        local lock   = fn("_Z12RwRasterLockP8RwRasterhi", "uint8_t*(*)(void*, uint8_t, int)")
        local unlock = fn("_Z14RwRasterUnlockP8RwRaster", "void*(*)(void*)")
        local newTex = fn("_Z15RwTextureCreateP8RwRaster", "void*(*)(void*)")
        local ras = newRas(w, h, 32, 0x0504)
        assert(ras ~= nil, "khong tao duoc raster")
        local dst = lock(ras, 0, 1)
        assert(dst ~= nil, "khong lock duoc raster")
        local stride = ffi.cast("int32_t*", ras)[6]
        if stride < w * 4 or stride > w * 16 then stride = w * 4 end
        for y = 0, h - 1 do ffi.copy(dst + y * stride, px + y * w * 4, w * 4) end
        unlock(ras)
        local tex = newTex(ras)
        assert(tex ~= nil, "khong tao duoc texture")
        local t = ffi.cast("uint8_t*", tex)
        if name then ffi.fill(t + 16, 64); ffi.copy(t + 16, name, math.min(#name, 31)) end
        ffi.cast("uint32_t*", t + 80)[0] = 0x3302     -- loc muot, kep mep
        return tex
    end
    function M.shadowFn()
        if not lib then lib = ffi.C.dlopen("libGTASA.so", 1) end
        return fn("_ZN8CShadows25StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb",
            "void(*)(uint8_t, void*, float*, float, float, float, float, short, uint8_t, uint8_t, uint8_t, float, bool, float, void*, bool)")
    end

    -- DFF tu tao: 1 tam phang rong w, dai len, dan anh "gfline" (dai = truc Y)
    local function lineDff(w, len)
        local f1 = ffi.new("float[1]")
        local function fl(...)
            local out = {}
            for i, v in ipairs({ ... }) do f1[0] = v; out[i] = ffi.string(f1, 4) end
            return table.concat(out)
        end
        local function u16(v) return string.char(v % 256, math.floor(v / 256) % 256) end
        local function chunk(id, body) return le32(id) .. le32(#body) .. le32(0x1803FFFF) .. body end
        local function str(v) return chunk(0x02, v .. string.rep("\0", 4 - #v % 4)) end
        local x, y, white = w / 2, len / 2, string.rep("\255", 4)
        local geo = le32(0x0001004E) .. le32(2) .. le32(4) .. le32(1)
            .. string.rep(white, 4)                                  -- mau dinh (khong bi toi)
            .. fl(0, 0, 1, 0, 1, 1, 0, 1)                            -- uv
            .. u16(1) .. u16(0) .. u16(0) .. u16(2)                  -- 2 tam giac, mat huong len
            .. u16(2) .. u16(0) .. u16(0) .. u16(3)
            .. fl(0, 0, 0, math.sqrt(x * x + y * y)) .. le32(1) .. le32(0)
            .. fl(-x, -y, 0, x, -y, 0, x, y, 0, -x, y, 0)
        local texture = chunk(0x06, chunk(0x01, le32(0x3302)) .. str("gfline") .. str("") .. chunk(0x03, ""))
        local material = chunk(0x07, chunk(0x01, le32(0) .. white .. le32(0) .. le32(1) .. fl(1, 1, 1))
            .. texture .. chunk(0x03, ""))
        local mats = chunk(0x08, chunk(0x01, le32(1) .. le32(0xFFFFFFFF)) .. material)
        local mesh = chunk(0x50E, le32(0) .. le32(1) .. le32(6) .. le32(6) .. le32(0)
            .. le32(0) .. le32(1) .. le32(2) .. le32(0) .. le32(2) .. le32(3))
        local geometry = chunk(0x0F, chunk(0x01, geo) .. mats .. chunk(0x03, mesh))
        local frames = chunk(0x0E, chunk(0x01, le32(1) .. fl(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)
            .. le32(0xFFFFFFFF) .. le32(0)) .. chunk(0x03, ""))
        return chunk(0x10, chunk(0x01, le32(1) .. le32(0) .. le32(0)) .. frames
            .. chunk(0x1A, chunk(0x01, le32(1)) .. geometry)
            .. chunk(0x14, chunk(0x01, le32(0) .. le32(0) .. le32(5) .. le32(0)) .. chunk(0x03, ""))
            .. chunk(0x03, ""))
    end

    local lineModels, lineCount, lineDict = {}, 0, nil
    function M.lineLog(t)
        local f = io.open(getWorkingDirectory() .. "/gforce_line.log", "a")
        if f then f:write(os.date("%H:%M:%S ") .. tostring(t) .. "\n"); f:close() end
    end
    -- moi be rong dung 1 model muon (toi da 6), nap 1 lan
    function M.lineModel(w, texPath)
        local key = math.floor(w * 10 + 0.5)
        if lineModels[key] then return lineModels[key] end
        if lineCount >= 6 then
            local best, bd
            for k, id in pairs(lineModels) do
                if not bd or math.abs(k - key) < bd then best, bd = id, math.abs(k - key) end
            end
            return best
        end
        M.lineLog("1 mo libGTASA")
        if not lib then lib = ffi.C.dlopen("libGTASA.so", 1) end
        assert(growModels(1), "het model trong")
        M.lineLog("2 tao texture " .. tostring(texPath))
        if not lineDict then
            local ok, tex = pcall(M.gameTexture, texPath, "gfline")
            if not ok or not tex then
                print("[G-FORCE] line texture: " .. tostring(tex))
                tex = M.gameTexture(nil, "gfline")      -- anh hong: van dung line trang
            end
            lineDict = fn("_Z21RwTexDictionaryCreatev", "void*(*)(void)")()
            fn("_Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture", "void*(*)(void*, void*)")(lineDict, tex)
        end
        M.lineLog("3 tao DFF")
        local data = lineDff(key / 10, 2)
        local buf = ffi.new("uint8_t[?]", #data)
        ffi.copy(buf, data, #data)
        local mem = ffi.new("GfRwMemory")
        mem.start, mem.length = buf, #data
        keep[#keep + 1] = { buf, mem }
        used = used + 1
        local model = MODELS[used]
        M.lineLog("4 request model " .. model)
        requestModel(model)
        loadAllModelsNow()
        M.lineLog("5 nap DFF vao model")
        fn("_ZN9CTxdStore14PushCurrentTxdEv", "void(*)(void)")()
        fn("_Z25RwTexDictionarySetCurrentP15RwTexDictionary", "void*(*)(void*)")(lineDict)
        local s = fn("_Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv", "void*(*)(int, int, const void*)")(3, 1, mem)
        local ok = s ~= nil and fn("_ZN11CFileLoader14LoadAtomicFileEP8RwStreamj", "bool(*)(void*, unsigned int)")(s, model)
        if s ~= nil then fn("_Z13RwStreamCloseP8RwStreamPv", "int(*)(void*, void*)")(s, nil) end
        fn("_ZN9CTxdStore13PopCurrentTxdEv", "void(*)(void)")()
        M.lineLog("6 ket qua nap " .. tostring(ok))
        assert(ok, "game khong nhan model line")
        lineModels[key], lineCount = model, lineCount + 1
        return model
    end

    local function printPos()
        local x, y, z = getCharCoordinates(PLAYER_PED)
        say(string.format("X %.2f  Y %.2f  Z %.2f", x, y, z))
    end

    local function saveSpot(arg)
        if not current then
            say(tx("Tekan TP ke lintasan dulu", "Teleport to the track first", "Hãy TP tới đường đua trước", "Mag-teleport muna sa track"))
            return
        end
        local way = tostring(arg or ""):lower():match("^%s*(%a+)")
        if way ~= "up" and way ~= "down" then way = nil end
        if current.touge and not way then
            say("/gfsetp up  |  /gfsetp down")
            return
        end
        if not current.touge then way = nil end
        local x, y, z = getCharCoordinates(PLAYER_PED)
        local h = isCharInAnyCar(PLAYER_PED) and getCarHeading(storeCarCharIsInNoSave(PLAYER_PED))
            or getCharHeading(PLAYER_PED)
        local name = way and ("tp_" .. way .. ".txt") or "tp.txt"
        local f = io.open(current.dir .. name, "w")
        if not f then return end
        f:write(string.format("%.3f %.3f %.3f %.1f", x, y, z, h))
        f:close()
        current.way, current.spot = way, { x, y, z, h }
        say(tx("Titik TP disimpan", "TP spot saved", "Đã lưu điểm TP", "Na-save ang TP spot") .. " (" .. name .. ")")
    end

    M.shutdown = remove

    local function network(job, m)
        if netBusy then say(tx("Sedang mengunduh, tunggu", "Downloading, please wait", "Đang tải, chờ chút", "Nagda-download, sandali")) return end
        netBusy = true
        lua_thread.create(function()
            local ok, err = pcall(job, m)
            if not ok then status = tx("Gagal unduh: ", "Download error: ", "Lỗi tải: ", "Error sa download: ") .. tostring(err) end
            netBusy = false
            scan()
        end)
    end

    local function downloadMap(m)
        local r = remote[m.id]
        if not r then return end
        -- tai song song: moi file van la mot yeu cau rieng, nhung khong phai cho nhau
        local queue, active, done = {}, {}, 0
        for _, f in ipairs(r.files) do
            if fileSize(getWorkingDirectory() .. "/" .. f.path) == f.size then done = done + 1
            else queue[#queue + 1] = f end
        end
        local nextFile, failed = 1, false
        while (nextFile <= #queue and not failed) or #active > 0 do
            while not failed and #active < 4 and nextFile <= #queue do
                local f = queue[nextFile]
                nextFile = nextFile + 1
                local dst = getWorkingDirectory() .. "/" .. f.path
                mkdirs(dst)
                os.remove(dst .. ".tmp")
                request(RAW .. encode(f.path), dst .. ".tmp")
                active[#active + 1] = { f = f, dst = dst, t = os.time() }
            end
            wait(50)
            for i = #active, 1, -1 do
                local x = active[i]
                local tmp = x.dst .. ".tmp"
                if fileSize(tmp) == x.f.size then
                    os.remove(x.dst)
                    if os.rename(tmp, x.dst) then done = done + 1 else failed = true end
                    table.remove(active, i)
                elseif not x.second and os.time() - x.t >= 8 and not fileSize(tmp) then
                    x.second = true
                    request(RAW .. encode(x.f.path), tmp, true)
                elseif os.time() - x.t >= 90 then
                    failed = true
                    table.remove(active, i)
                end
            end
            status = string.format(tx("Mengunduh %s: %d/%d", "Downloading %s: %d/%d", "Đang tải %s: %d/%d", "Dina-download %s: %d/%d"), m.name, done, #r.files)
            progress = done / #r.files
        end
        if failed then status = tx("Unduhan gagal, tekan UNDUH lagi", "Download failed, press DOWNLOAD again", "Tải thất bại, bấm TẢI lại để tiếp tục", "Nabigo, pindutin ulit ang I-DOWNLOAD") return end
        m.tex = nil
        status = tx("Selesai mengunduh ", "Downloaded ", "Đã tải xong ", "Na-download na ang ") .. m.name
    end

    local peeked = false
    function M.peek() if not peeked then peeked = true scan() end end
    function M.begin()
        scan()
        if not fetched then fetched = true network(refresh) end
    end
    function M.open()
        M.begin()
        Race.showMaps()
    end

    local loading            -- { m, t0, done }
    local function ticks() return getGameTimer() / 1000 end

    local function drawLoading()
        local L = loading
        if not L then return end
        local now = ticks()
        local a = 1
        if L.done then
            a = 1 - (now - math.max(L.done, L.t0 + 0.8)) / 0.7
            if a <= 0 then loading = nil return end
            a = math.min(a, 1)
        end
        local V, io_ = imgui.ImVec2, imgui.GetIO()
        local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
        local dl = imgui.GetForegroundDrawList()
        local function col(r, g, b, al) return imgui.ColorConvertFloat4ToU32(imgui.ImVec4(r, g, b, al * a)) end
        dl:AddRectFilled(V(0, 0), V(sw, sh), col(0.04, 0.05, 0.08, 1))
        local img = M.preview(L.m)
        if L.long then      -- trinh chieu hinh intro, doi moi 1.6 s
            local shots = { 1, 2, 3, 4, 5, 6 }
            local have = {}
            for _, n in ipairs(shots) do
                local t = Race.art("intro_screen/bg/" .. n)
                if t then have[#have + 1] = t end
            end
            if #have > 0 then img = have[math.floor((now - L.t0) / 1.6) % #have + 1] end
        end
        if img then
            local r = (sw / sh) / (16 / 9)     -- phu kin man hinh, khong meo
            local u, v = r < 1 and (1 - r) / 2 or 0, r > 1 and (1 - 1 / r) / 2 or 0
            dl:AddImage(img, V(0, 0), V(sw, sh), V(u, v), V(1 - u, 1 - v), col(1, 1, 1, 1))
        end
        dl:AddRectFilled(V(0, sh * 0.8), V(sw, sh), col(0, 0, 0, 0.6))
        dl:AddTextFontPtr(imgui.GetFont(), sh * 0.065, V(sw * 0.05, sh * 0.835), col(1, 1, 1, 1), I18N.strip(L.m.name))
        local bx, bw, by = sw * 0.05, sw * 0.9, sh * 0.935
        dl:AddRectFilled(V(bx, by), V(bx + bw, by + sh * 0.01), col(1, 1, 1, 0.18))
        local k = L.done and 1 or math.min(0.97, (now - L.t0) / (L.long and 5 or 2))
        dl:AddRectFilled(V(bx, by), V(bx + bw * k, by + sh * 0.01), col(cfg.accr, cfg.accg, cfg.accb, 1))
        dl:AddTextFontPtr(imgui.GetFont(), sh * 0.04, V(sw * 0.89, sh * 0.85), col(1, 1, 1, 1), string.format("%d%%", k * 100))
    end

    -- roi khoi vung map, hoac ngap nuoc va ket qua 2.5 giay
    local function watch()
        local m = current
        if not (m and m.spot and m.area) or pending or loading then return end
        local now = getGameTimer()
        if restUntil and now < restUntil then return end
        if isCharDead(PLAYER_PED) then wetSince, outSince = nil, nil return end
        local x, y, z = getCharCoordinates(PLAYER_PED)
        local A = m.area
        local out = x < A[1] or x > A[2] or y < A[3] or y > A[4] or z < A[5]
        local wet, speed = false, 0
        if isCharInAnyCar(PLAYER_PED) then
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            wet, speed = isCarInWater(car), getCarSpeed(car)
        else
            wet = isCharInWater(PLAYER_PED)
        end
        wet = wet and z < A[5] + 30     -- cao hon day map thi khong the la roi xuong nuoc
        if wet and speed < 3 then wetSince = wetSince or now else wetSince = nil end
        if out then outSince = outSince or now else outSince = nil end
        local far = outSince and now - outSince > 1500
        if far or (wetSince and now - wetSince > 2500) then
            step(string.format("ve map: %s  pos %.1f %.1f %.1f  vung %.0f %.0f %.0f %.0f %.0f",
                far and "ra ngoai" or "nuoc", x, y, z, A[1], A[2], A[3], A[4], A[5]))
            outSince = nil
            loading = { m = m, t0 = ticks() }
            pending = { goBack, m }
        end
    end

    function M.init()
        if imgui then
            imgui.OnFrame(function() return loading ~= nil end, function(self)
                self.HideCursor = true
                local ok, err = pcall(drawLoading)
                if not ok then loading = nil print("[map] " .. tostring(err)) end
            end)
        end
        if type(sampRegisterChatCommand) == "function" then
            sampRegisterChatCommand("gfmap", M.open)
            sampRegisterChatCommand("gfpos", printPos)
            sampRegisterChatCommand("gfsetp", saveSpot)
        end
        -- goi ham game o luong script, khong goi trong luong ve
        lua_thread.create(function()
            while true do
                wait(50)
                local seen, werr = pcall(watch)
                if not seen then print("[map] " .. tostring(werr)) current = nil end
                if pending then
                    local job = pending
                    pending = nil
                    local ran, err = pcall(job[1], job[2])
                    if not ran then say("Loi: " .. tostring(err)) end
                    if ran and loading and loading.long and current then
                        -- giu xe them de map va va cham nap on dinh
                        local car = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED)
                        local function hold(on)
                            if car and doesVehicleExist(car) then freezeCarPosition(car, on)
                            else freezeCharPosition(PLAYER_PED, on) end
                        end
                        hold(true)
                        local x, y = getCharCoordinates(PLAYER_PED)
                        pcall(requestCollision, x, y)
                        while ticks() - loading.t0 < 5 do wait(100) end
                        hold(false)
                        Race.resetGround()
                    end
                    if loading then loading.done = ticks() end
                    if ran and job[3] and current == job[2] then job[3]() end   -- map da dat xong moi chay tiep
                end
            end
        end)
    end

        -- ---------- cho panel D1 ve (xem MT.drawMaps) ----------
    function M.state() return maps, status, current, netBusy, progress end
    function M.preview(m)     -- chi goi trong OnFrame
        if m.prevFile and m.tex == nil then
            local ok, tex = pcall(imgui.CreateTextureFromFile, m.prevFile)
            m.tex = ok and tex or false
        end
        return m.tex or nil
    end
    function M.act(what, m, way, after)
        if what == "tp" then
            if loading or pending then return end
            m.way = way
            loading = { m = m, t0 = ticks(), long = true }
            pending = { m.city and goCity or goTrack, m, after }
        elseif what == "download" then network(downloadMap, m)
        elseif what == "refresh" then network(refresh) end
    end

    -- track trung ten folder map custom (vd "tenfolder" hoac "tenfolder_2") thi nap map do
    function M.forTrack(name, after)     -- true = map chua san sang, cho da
        scan()
        local bound = Race.trackMap(name)        -- dong "M <map>" trong file track
        local full = tostring(bound or name):lower()
        local short = bound and full or full:gsub("_%d+$", "")
        local found
        for _, m in ipairs(maps) do
            if not m.city then
                local id = m.id:lower()
                if id == full then found = m break end    -- uu tien trung nguyen ten
                if id == short then found = m end
            end
        end
        if not found or found == current then return false end  -- map goc, hoac map da nap san
        if not found.ready then
            say(tx("Map ini belum diunduh", "This map is not downloaded", "Chưa tải map này", "Hindi pa na-download ang map"))
            return true
        end
        M.act("tp", found, nil, after)    -- cung man hinh loading voi phan chon map
        return true
    end

    return M
end)()

Race.mapSel = MapSel

-- du lieu cho bang chao: thanh tich cua minh + doi thu gan nhat tren BXH
Intro.wall = {
    load = function() Race.lbRefresh() end,
    data = function()
        local st, top, id = Race.lbStats(), Race.lbTop(), Race.discordId()
        local d = { dw = st.dw or 0, rw = st.rw or 0, hw = st.hw or 0, playtime = st.playtime,
            guest = not id, loading = top.busy }
        d.wins = d.dw + d.rw + d.hw
        local rows = top.rows
        if not (id and rows and #rows > 0) then return d end
        id = tostring(id)
        local mine
        for _, p in ipairs(rows) do if p.did == id then mine = p end end
        if mine then          -- uu tien so tren server
            d.dw, d.rw, d.hw, d.playtime = mine.dw, mine.rw, mine.hw, math.max(mine.sec, st.playtime)
            d.wins = d.dw + d.rw + d.hw
        end
        local above = 0
        for _, p in ipairs(rows) do
            if p.did ~= id then
                if p.dw + p.rw + p.hw > d.wins then above = above + 1 end
                for _, k in ipairs({ { "dw", "drift" }, { "rw", "race" }, { "hw", "highway" } }) do
                    local gap = p[k[1]] - d[k[1]]
                    if gap > 0 and (not d.rival or gap < d.rival.gap) then
                        d.rival = { name = p.name, gap = gap, mode = k[2] }
                    end
                end
            end
        end
        if mine then d.rank, d.count, d.first = above + 1, #rows, above == 0 end
        return d
    end,
}

-- ===================== Tune handling (bang rieng ben phai) =====================
-- gan vao hud.tune de khong ton them local / upvalue cua LuaJIT
hud.tune = (function()
local M = {}
local okFfi, ffi = pcall(require, "ffi")
if not okFfi then
    local function no() return false end
    M.init, M.update, M.shutdown, M.register, M.open, M.close, M.isOpen, M.hit, M.lock = no, no, no, no, no, no, no, no, no
    return M
end

-- ten theo thu tu ID, EN, VI, FIL
local function T(t)
    local s = t[I18N.cur()] or t[2]
    if not I18N.vn then s = I18N.strip(s) end
    return s
end

-- { khoa, ten, offset handling, kieu (x = nhan, set = gia tri, add = cong them), min, max, nhom }
local P = {
    { "accel", { "Akselerasi", "Acceleration", "Gia tốc", "Arangkada" }, 0x7C, "x", 0.5, 8, 1 },
    { "vmax", { "Kecepatan maks", "Top speed", "Tốc độ tối đa", "Top speed" }, 0x84, "x", 0.6, 2, 1 },
    { "brake", { "Daya rem", "Brake force", "Lực phanh", "Lakas ng preno" }, 0x94, "x", 0.3, 4, 1 },
    { "lock", { "Sudut setir (derajat)", "Steering lock (deg)", "Góc lái (độ)", "Anggulo ng manibela" }, 0xA0, "set", 20, 75, 2 },
    { "grip", { "Cengkeraman", "Grip", "Độ bám", "Kapit" }, 0x28, "x", 0.4, 3, 2 },
    { "loss", { "Cengkeraman saat selip", "Grip while sliding", "Bám khi trượt", "Kapit habang dumudulas" }, 0xA4, "x", 0.4, 1.8, 2 },
    { "bias", { "Grip depan/belakang (+ depan)", "Grip bias (+ front)", "Bám trước/sau (+ = trước)", "Kapit harap/likod (+ harap)" }, 0xA8, "add", -0.25, 0.25, 2 },
    { "mass", { "Massa", "Mass", "Khối lượng", "Bigat" }, 0x04, "x", 0.3, 3, 3 },
    { "turn", { "Inersia putar", "Turn inertia", "Quán tính xoay", "Inertia sa pagliko" }, 0x0C, "x", 0.3, 3, 3 },
    { "force", { "Kekakuan per", "Spring stiffness", "Độ cứng lò xo", "Tigas ng spring" }, 0xAC, "x", 0.3, 4, 3 },
    { "damp", { "Peredam", "Damping", "Giảm chấn", "Damping" }, 0xB0, "x", 0.3, 4, 3 },
    { "low", { "Tinggi (- angkat, + turun)", "Height (- lift, + lower)", "Hạ gầm (- nâng, + hạ)", "Taas (- angat, + baba)" }, 0xBC, "add", -0.2, 0.15, 3 },
    { "inertia", { "Inersia mesin (kecil = cepat)", "Engine inertia (low = revs fast)", "Quán tính động cơ (thấp = lên tua nhanh)", "Inertia ng makina (mababa = mabilis)" }, 0x80, "x", 0.2, 3, 1 },
    { "bbias", { "Rem depan/belakang (+ depan)", "Brake bias (+ front)", "Phanh trước/sau (+ = trước)", "Preno harap/likod (+ harap)" }, 0x98, "add", -0.4, 0.4, 2 },
    { "comy", { "Titik berat (+ ke depan)", "Center of mass (+ forward)", "Trọng tâm (+ = về trước)", "Sentro ng bigat (+ harap)" }, 0x18, "add", -0.5, 0.5, 3 },
    { "comz", { "Titik berat (+ lebih tinggi)", "Center of mass (+ higher)", "Trọng tâm (+ = cao lên)", "Sentro ng bigat (+ taas)" }, 0x1C, "add", -0.4, 0.3, 3 },
    { "sbias", { "Suspensi depan/belakang", "Suspension bias (+ front)", "Treo trước/sau (+ = trước cứng)", "Suspension harap/likod" }, 0xC0, "add", -0.25, 0.25, 3 },
    { "dive", { "Anti menukik saat rem", "Anti-dive", "Chống chúi đầu khi phanh", "Anti-dive" }, 0xC4, "x", 0, 3, 3 },
    { "damage", { "Kerusakan tabrakan (0 = kebal)", "Crash damage (0 = none)", "Sát thương va chạm (0 = không hỏng)", "Sira sa banggaan (0 = wala)" }, 0xC8, "x", 0, 2, 3 },
}
local CLAMP = { bias = true, bbias = true, sbias = true }
local GROUPS = {
    { "MESIN", "ENGINE", "ĐỘNG CƠ", "MAKINA" },
    { "SETIR", "HANDLING", "LÁI, BÁM", "MANIBELA" },
    { "SASIS", "CHASSIS", "KHUNG GẦM", "CHASSIS" },
}
local mgr
local function f32(a) return ffi.cast("float*", a)[0] end
local cfgPath = getWorkingDirectory() .. "/gforce_tune3.cfg"
local saved, slider = {}, {}
local sym = {}
local car, model, hand, carPtr, massAddr, comAddr
local needSusp, needGears = false, false
local driveOrig = {}
local original = {}
local blocked = false
local timer = { state = "idle", start = 0, last = nil }
local function active() return cfg.tune_on and not blocked end

local function load()
    local f = io.open(cfgPath, "r"); if not f then return end
    for line in f:lines() do
        local k, v = line:match("^([^=]+)=(%-?[%d%.]+)$")
        if k then saved[k] = tonumber(v) end
    end
    f:close()
end
local function save()
    local f = io.open(cfgPath, "w"); if not f then return end
    for k, v in pairs(saved) do f:write(k, "=", v, "\n") end
    f:close()
end

local function F(a) return ffi.cast("float*", a) end
local base = {}          -- gia tri nen cua tung xe: handling goc + file handling dang chon
local HL = { ids = nil, files = {}, raw = {}, drive = nil, msg = "" }
local function default(p) return p[4] == "x" and 1 or p[4] == "add" and 0 or base[hand][p[3]] end

-- ---------- doc handling.cfg (doi duoc khi dang trong game) ----------
-- gforce_handling/gforce.cfg = handling GForce, gforce_handling/mine.cfg = handling cua nguoi choi
local function hdir() return Asset.root("gforce_handling") .. "gforce_handling/" end
local function profile() return saved.profile == 2 and 2 or 1 end
local function key(k) return (profile() == 2 and "gf" or "") .. model .. ":" .. k end
local function readCfg(path)
    local f = io.open(path, "r"); if not f then return nil end
    local list = {}
    for line in f:lines() do
        local t = {}
        for w in line:gmatch("%S+") do t[#t + 1] = w end
        -- chi dong xe hoi: ten (hoac id model) + it nhat 32 gia tri
        if #t >= 33 and t[1]:match("^[%w_]+$") then list[t[1]:upper()] = t end
    end
    f:close()
    return list
end
local function loadIds()
    local wd = getWorkingDirectory()
    local paths = { hdir() .. "vehicles.ide", wd .. "/../data/vehicles.ide", wd .. "/../files/data/vehicles.ide",
        "/storage/emulated/0/Android/data/com.rockstargames.gtasa/files/data/vehicles.ide" }
    for _, path in ipairs(paths) do
        local f = io.open(path, "r")
        if f then
            HL.ids = {}
            for line in f:lines() do
                local id, name = line:match("^%s*(%d+)%s*,[^,]*,[^,]*,[^,]*,%s*([%w_]+)")
                if id then HL.ids[tonumber(id)] = name:upper() end
            end
            f:close()
            return
        end
    end
end
local function loadFiles()
    HL.files = { mine = readCfg(hdir() .. "mine.cfg"), gf = readCfg(hdir() .. "gforce.cfg") }
    loadIds()
end
local function rowOf(list)
    if not list then return nil end
    return list[tostring(model)] or (HL.ids and HL.ids[model] and list[HL.ids[model]])
end
local function num(row, i) return row and tonumber(row[i + 1]) end

-- { offset trong bo nho, cot trong handling.cfg }: ghi thang
local DIRECT = { { 0x04, 1 }, { 0x0C, 2 }, { 0x10, 3 }, { 0x14, 4 }, { 0x18, 5 }, { 0x1C, 6 }, { 0x28, 8 }, { 0xA4, 9 }, { 0xA8, 10 },
    { 0x80, 14 }, { 0x98, 18 }, { 0xA0, 20 }, { 0xAC, 21 }, { 0xB0, 22 }, { 0xB4, 23 }, { 0xB8, 24 }, { 0xBC, 25 },
    { 0xC0, 26 }, { 0xC4, 27 } }
local EXTRA = { 0x84, 0x88, 0x8C, 0x7C, 0x94, 0xC8 }     -- phai doi don vi

-- nho gia tri goc cua moi o se ghi (de tra lai)
local function capture()
    if original[hand] then return end
    local o, r = {}, {}
    for _, p in ipairs(P) do o[p[3]] = F(hand + p[3])[0] end
    for _, d in ipairs(DIRECT) do o[d[1]] = F(hand + d[1])[0] end
    for _, off in ipairs(EXTRA) do o[off] = F(hand + off)[0] end
    r.engine, r.gears = ffi.cast("uint8_t*", hand + 0x75)[0], ffi.cast("uint8_t*", hand + 0x76)[0]
    r.mflags, r.hflags = ffi.cast("uint32_t*", hand + 0xCC)[0], ffi.cast("uint32_t*", hand + 0xD0)[0]
    original[hand], HL.raw[hand] = o, r
end
local function restoreRaw(h)
    local r = HL.raw[h]; if not r then return end
    ffi.cast("uint8_t*", h + 0x75)[0], ffi.cast("uint8_t*", h + 0x76)[0] = r.engine, r.gears
    ffi.cast("uint32_t*", h + 0xCC)[0], ffi.cast("uint32_t*", h + 0xD0)[0] = r.mflags, r.hflags
end

-- dung base[hand] tu handling goc + dong handling dang chon
local function buildBase()
    local o, b = original[hand], {}
    for off, v in pairs(o) do b[off] = v end
    base[hand], HL.drive = b, nil
    local gf = profile() == 2
    local row = rowOf(gf and HL.files.gf or HL.files.mine)
    if not row then
        HL.note = nil
        if not gf then
            HL.msg = { "Memakai handling game.", "Using the game's handling.", "Đang dùng handling của game.", "Gamit ang handling ng laro." }
        elseif not HL.files.gf then
            HL.msg = { "gforce_handling/gforce.cfg belum ada.", "gforce_handling/gforce.cfg is missing.", "Chưa có gforce_handling/gforce.cfg.", "Wala pa ang gforce_handling/gforce.cfg." }
        elseif HL.ids then
            HL.msg = { "GForce belum punya mobil ini, pakai handling asli.", "GForce has no data for this car, using stock handling.", "GForce chưa có xe này, dùng handling gốc.", "Wala pa sa GForce ang kotseng ito, stock ang gamit." }
        else
            HL.msg = { "vehicles.ide tidak ada di gforce_handling.", "vehicles.ide is missing in gforce_handling.", "Thiếu vehicles.ide trong gforce_handling.", "Walang vehicles.ide sa gforce_handling." }
        end
        return nil
    end
    for _, d in ipairs(DIRECT) do b[d[1]] = num(row, d[2]) or b[d[1]] end
    -- he so doi don vi: suy tu mine.cfg (neu game dang nap dung file do), khong thi dung hang so cua game
    local mine = rowOf(HL.files.mine)
    local function factor(off, i, std)
        local m = num(mine, i)
        local k = m and m ~= 0 and o[off] / m
        if k and (not std or math.abs(k / std - 1) < 0.05) then return k end
        return std
    end
    local ka, kb = factor(0x7C, 13, 0.0004), factor(0x94, 17, 0.0004)
    if num(row, 13) then b[0x7C] = num(row, 13) * ka end
    if num(row, 17) then b[0x94] = num(row, 17) * kb end
    local note
    local kv, kd = factor(0x84, 12), factor(0xC8, 29)
    if kv and num(row, 12) and o[0x84] ~= 0 then
        local ratio = num(row, 12) * kv / o[0x84]
        for _, off in ipairs({ 0x84, 0x88, 0x8C }) do b[off] = o[off] * ratio end
    else
        note = { " Kecepatan maks tetap (perlu mine.cfg).", " Top speed unchanged (needs mine.cfg).", " Tốc độ tối đa giữ nguyên (cần mine.cfg).", " Hindi nabago ang top speed (kailangan ang mine.cfg)." }
    end
    if kd and num(row, 29) then b[0xC8] = num(row, 29) * kd end
    HL.note = note
    HL.msg = gf and { "Handling GForce.", "GForce handling.", "Handling GForce.", "Handling ng GForce." }
        or { "Handling milikmu (mine.cfg).", "Your handling (mine.cfg).", "Handling của bạn (mine.cfg).", "Handling mo (mine.cfg)." }
    return row
end
local function writeBase(row)
    if not row then return end
    for off, v in pairs(base[hand]) do F(hand + off)[0] = v end
    local gears = tonumber(row[12])
    if gears and gears >= 1 and gears <= 5 then ffi.cast("uint8_t*", hand + 0x76)[0] = gears end
    local engine = ({ P = 80, D = 68, E = 69 })[row[17]:upper()]
    if engine then ffi.cast("uint8_t*", hand + 0x75)[0] = engine end
    HL.drive = ({ F = 70, R = 82, ["4"] = 52 })[row[16]:upper()]
    local mf, hf = tonumber(row[32], 16), tonumber(row[33], 16)
    if mf then ffi.cast("uint32_t*", hand + 0xCC)[0] = mf end
    if hf then ffi.cast("uint32_t*", hand + 0xD0)[0] = hf end
    needSusp, needGears = true, true
end

-- ---------- tim tHandlingData ----------
local is32 = ffi.abi("32bit")
local maps = {}
local function loadMaps()                 -- cac vung nho doc duoc, de khong doc bua gay crash
    maps = {}
    local f = io.open("/proc/self/maps", "r"); if not f then return end
    for line in f:lines() do
        local x, y, r = line:match("^(%x+)%-(%x+) (.)")
        if r == "r" then maps[#maps + 1] = { tonumber(x, 16), tonumber(y, 16) } end
    end
    f:close()
end
local function readable(a, n)
    for _, m in ipairs(maps) do
        if a >= m[1] and a + n <= m[2] then return true end
    end
    return false
end
local function looks(v)
    local function g(o) return f32(v + o) end
    return g(0x04) >= 50 and g(0x04) <= 100000 and g(0x0C) >= 100 and g(0x0C) <= 1e6
        and g(0xA0) >= 10 and g(0xA0) <= 75 and g(0xA8) >= 0.1 and g(0xA8) <= 0.9
        and math.abs(g(0x18)) < 5 and math.abs(g(0xB8)) < 1 and math.abs(g(0xBC)) < 1
end
local function loose(v)          -- con tro nam trong gHandlingDataMgr: chi can khoi luong hop ly
    local m, t = f32(v + 0x04), f32(v + 0x0C)
    return m >= 1 and m <= 1e6 and t >= 1 and t <= 1e8
end
local function relaxed(v)        -- quet bo nho: noi rong de xe drift (goc lai lon) van nhan ra
    local function g(o) return f32(v + o) end
    return g(0x04) >= 50 and g(0x04) <= 100000 and g(0x0C) >= 50 and g(0x0C) <= 1e7
        and g(0xA0) >= 5 and g(0xA0) <= 120 and g(0xA8) >= 0 and g(0xA8) <= 10
        and math.abs(g(0x18)) < 10 and math.abs(g(0xB8)) < 5 and math.abs(g(0xBC)) < 5
end
local function findHandling(vehicle)
    local p = tonumber(ffi.cast("uintptr_t", getCarPointer(vehicle)))
    if not is32 then p = p % 2^56 end
    loadMaps()
    local function pointer(off)
        local raw = ffi.cast("uintptr_t*", p + off)[0]
        if not is32 then raw = require("bit").band(raw, 0x00FFFFFFFFFFFFFFULL) end
        return tonumber(raw)
    end
    local step = is32 and 4 or 8
    if mgr then
        for off = 0x100, 0xA00, step do
            local v = pointer(off)
            if v >= mgr and v < mgr + 0x10000 and v % 4 == 0 and readable(v, 0xD4) and loose(v) then return v end
        end
    end
    -- bo chinh gioi han handling (fastman92...) doi bang sang cho khac: quet theo noi dung
    for _, test in ipairs({ looks, relaxed }) do
        for off = 0x100, 0xA00, step do
            local v = pointer(off)
            if v > 0x10000 and v % 4 == 0 and readable(v, 0xD4) and test(v) then return v end
        end
    end
    libError = string.format("model %d, mgr %s, %s", getCarModel(vehicle), mgr and "ok" or "-", is32 and "32bit" or "64bit")
    print("[G-FORCE] tune: " .. libError)
end

-- chi ghi khi gia tri thuc su khac, thong so de mac dinh khong bi dong toi
local function write(p)
    local root, v = base[hand][p[3]], slider[p[1]][0]
    local value = v
    if p[4] == "x" then value = root * v
    elseif p[4] == "add" then
        value = root + v
        if CLAMP[p[1]] and v ~= 0 then value = math.max(0, math.min(1, value)) end
    end
    local at = F(hand + p[3])
    if math.abs(at[0] - value) > 0.00001 then
        at[0] = value
        if p[7] == 3 then needSusp = true end
        if p[1] == "vmax" then needGears = true end
    end
end
local function copyIfDiff(to, from)
    if math.abs(F(to)[0] - F(from)[0]) > 0.00001 then F(to)[0] = F(from)[0] end
end
-- mot so thong so phai bao cho xe / hop so tinh lai
local function refresh()
    if massAddr then copyIfDiff(massAddr, hand + 0x04); copyIfDiff(massAddr + 4, hand + 0x0C) end
    if comAddr then copyIfDiff(comAddr + 4, hand + 0x18); copyIfDiff(comAddr + 8, hand + 0x1C) end
    if needGears and sym.gears then sym.gears(hand + 0x2C) end
    if needSusp and sym.susp then sym.susp(carPtr) end
    needGears, needSusp = false, false
end
local function applyAll()
    if not (hand and active()) then return end
    for _, p in ipairs(P) do write(p) end
    refresh()
end
local DRIVE = { [70] = "FWD", [82] = "RWD", [52] = "AWD" }
local function setDrive(code)
    local at = ffi.cast("uint8_t*", hand + 0x74)
    if DRIVE[at[0]] and DRIVE[code] then at[0] = code end
end
local function restoreAll()
    for h, o in pairs(original) do
        restoreRaw(h)
        for off, v in pairs(o) do
            if F(h + off)[0] ~= v then F(h + off)[0] = v; needSusp, needGears = true, true end
        end
    end
    for h, code in pairs(driveOrig) do
        local at = ffi.cast("uint8_t*", h + 0x74)
        if at[0] ~= code then at[0] = code end
    end
    if hand and car and doesVehicleExist(car) then refresh() end
end
local function findCom(p, h)
    local o = original[h]
    if math.abs(o[0x18]) < 0.001 and math.abs(o[0x1C]) < 0.001 then return end   -- khong du de nhan dien
    for off = 0x40, 0x200, 4 do
        local a = F(p + off)
        if math.abs(a[0] - f32(h + 0x14)) < 0.0005 and math.abs(a[1] - o[0x18]) < 0.0005
            and math.abs(a[2] - o[0x1C]) < 0.0005 then return p + off end
    end
end

-- khoi luong / quan tinh duoc copy vao tung xe khi spawn
local function findMass(p, h)
    local o = original[h]
    for off = 0x40, 0x200, 4 do
        local a = F(p + off)
        if math.abs(a[0] - o[0x04]) < 0.01 and math.abs(a[1] - o[0x0C]) < 0.01 then return p + off end
    end
end

-- thu nhieu cach mo libGTASA, cach nao duoc thi dung
local function openLib()
    local names = { "gHandlingDataMgr", "_ZN11CAutomobile20SetupSuspensionLinesEv", "_ZN13cTransmission14InitGearRatiosEv" }
    pcall(ffi.cdef, "extern char gHandlingDataMgr[];")
    pcall(ffi.cdef, "void _ZN11CAutomobile20SetupSuspensionLinesEv(void*);")
    pcall(ffi.cdef, "void _ZN13cTransmission14InitGearRatiosEv(void*);")
    local found = {}
    for _, libName in ipairs({ "GTASA", "libGTASA.so" }) do
        local ok, lib = pcall(ffi.load, libName)
        if ok then
            for _, n in ipairs(names) do
                local ok2, v = pcall(function() return lib[n] end)
                if ok2 and not found[n] then found[n] = v end
            end
        else
            libError = tostring(lib):sub(1, 120)
        end
    end
    pcall(function()          -- du phong: dlopen / dlsym
        pcall(ffi.cdef, "void* dlopen(const char* name, int flags);")
        pcall(ffi.cdef, "void* dlsym(void* handle, const char* symbol);")
        local h = ffi.C.dlopen("libGTASA.so", 1)
        if h == nil then return end
        for _, n in ipairs(names) do
            if not found[n] then
                local q = ffi.C.dlsym(h, n)
                if q ~= nil then found[n] = q end
            end
        end
    end)
    if found[names[1]] then mgr = tonumber(ffi.cast("uintptr_t", found[names[1]])); libError = nil end
    local function fn(v) if v then return ffi.cast("void(*)(uintptr_t)", v) end end
    sym.susp, sym.gears = fn(found[names[2]]), fn(found[names[3]])
end


local function setDriveSaved()
    if not active() then return end
    local code = saved[key("drive")] or HL.drive
    if code then setDrive(code) end
end

-- chi xe 4 banh: may bay, thuyen, xe may dung cau truc khac, goi ham treo se crash
local function currentCar()
    local ped = PLAYER_PED
    if not isCharInAnyCar(ped) then return nil end
    for _, name in ipairs({ "isCharInAnyHeli", "isCharInAnyPlane", "isCharInAnyBoat", "isCharOnAnyBike", "isCharInAnyTrain" }) do
        local fn = _G[name]
        if type(fn) == "function" and fn(ped) then return nil end
    end
    local v = storeCarCharIsInNoSave(ped)
    if getDriverOfCar(v) ~= ped then return nil end
    return v
end

-- nap lai xe dang lai theo nguon handling dang chon
local function useProfile()
    if not (hand and model) then return end
    restoreAll()
    local row = buildBase()
    if not imgui then return end
    for _, p in ipairs(P) do slider[p[1]] = imgui.new.float(saved[key(p[1])] or default(p)) end
    if active() then
        writeBase(row)
        applyAll()
        setDriveSaved()
        refresh()
    end
end

function M.update()
    local nowBlocked = cfg.tune_race_lock and Race.running() and true or false
    if nowBlocked ~= blocked then
        blocked = nowBlocked
        if blocked then restoreAll() elseif hand then useProfile() end
    end
    local now = currentCar()
    if now ~= car then
        restoreAll()
        car, hand, model, massAddr, comAddr, timer.state, timer.last = now, nil, nil, nil, nil, "idle", nil
        if car then
            model = getCarModel(car)
            carPtr = tonumber(ffi.cast("uintptr_t", getCarPointer(car)))
            hand = findHandling(car)
            if hand then
                capture()
                massAddr, comAddr = findMass(carPtr, hand), findCom(carPtr, hand)
                local code = ffi.cast("uint8_t*", hand + 0x74)[0]
                if not driveOrig[hand] and DRIVE[code] then driveOrig[hand] = code end
                useProfile()
            end
        end
    end
    if not car then return end
    local kmh = getCarSpeed(car) * 3.6
    if timer.state == "wait" and kmh < 1 then timer.state = "ready" end
    if timer.state == "ready" and kmh > 2 then timer.state, timer.start = "run", os.clock() end
    if timer.state == "run" and kmh >= 100 then timer.state, timer.last = "idle", os.clock() - timer.start end
end

-- ---------- giao dien ----------
local shown, mini, group, rect = false, false, 1, nil

function M.open() shown, mini = true, false end
function M.lock() return hand and F(hand + 0xA0)[0] or nil end      -- goc lai toi da cua xe (do)
function M.close() if shown then shown, rect = false, nil; save() end end
function M.isOpen() return shown end
function M.hit(x, y)
    return rect ~= nil and x >= rect[1] and x <= rect[1] + rect[3] and y >= rect[2] and y <= rect[2] + rect[4]
end

function M.register(fonts, guard, visible, openMenu, setCfg)
    local function col(dp, name, r, g, b, a)
        imgui.PushStyleColor(imgui.Col[name], imgui.ImVec4(r, g, b, a or 1))
        dp.col = dp.col + 1
    end
    local function button(dp, label, w, h, on)
        if on then
            col(dp, "Button", 0.16, 0.40, 0.68)
            col(dp, "ButtonHovered", 0.16, 0.40, 0.68)
            col(dp, "ButtonActive", 0.16, 0.40, 0.68, 0.75)
            col(dp, "Text", 1, 1, 1)
        end
        local hit = imgui.Button(label, imgui.ImVec2(w, h))
        if on then imgui.PopStyleColor(4); dp.col = dp.col - 4 end
        return hit
    end
    local function text(dp, s, r, g, b)
        col(dp, "Text", r, g, b)
        imgui.TextWrapped(s)
        imgui.PopStyleColor(); dp.col = dp.col - 1
    end

    local function param(dp, p)
        local key, s = p[1], slider[p[1]]
        local fmt = p[4] == "x" and "x%.2f" or key == "lock" and "%.0f" or "%+.2f"
        local changed = math.abs(s[0] - default(p)) > 0.001
        if changed then text(dp, T(p[2]), 0.16, 0.40, 0.68) else imgui.TextWrapped(T(p[2])) end
        local step = key == "lock" and 1 or (p[6] - p[5]) / 50
        local bw, dirty, done = 44, false, false
        if imgui.Button("-##m" .. key, imgui.ImVec2(bw, 0)) then s[0] = clamp(s[0] - step, p[5], p[6]); dirty, done = true, true end
        imgui.SameLine()
        imgui.PushItemWidth(imgui.GetContentRegionAvail().x - bw - 10)
        if imgui.SliderFloat("##" .. key, s, p[5], p[6], fmt) then dirty = true end
        if imgui.IsItemDeactivatedAfterEdit() then done = true end
        imgui.PopItemWidth()
        imgui.SameLine()
        if imgui.Button("+##p" .. key, imgui.ImVec2(bw, 0)) then s[0] = clamp(s[0] + step, p[5], p[6]); dirty, done = true, true end
        if dirty then
            if active() then write(p) end
            saved[(profile() == 2 and "gf" or "") .. model .. ":" .. key] = s[0]
        end
        if done then
            if active() then refresh() end
            save()
        end
        imgui.TextDisabled(string.format("%.3f  >  %.3f", base[hand][p[3]], F(hand + p[3])[0]))
        imgui.Separator()
    end

    imgui.OnFrame(function() return shown and visible() end, guard("tune", function(self, dp)
        self.HideCursor = true
        if fonts.menu then imgui.PushFont(fonts.menu); dp.font = true end
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local w = clamp(sw * 0.34, 360, sw * 0.5)
        local h = mini and 74 or sh * 0.68       -- chua trong goc duoi cho nut ga / phanh
        local x, y = sw - w - 8, 8
        rect = { x, y, w, h }
        imgui.SetNextWindowPos(imgui.ImVec2(x, y), imgui.Cond.Always)
        imgui.SetNextWindowSize(imgui.ImVec2(w, h), imgui.Cond.Always)
        col(dp, "WindowBg", 0.92, 0.93, 0.95, 0.95)
        col(dp, "ChildBg", 1, 1, 1, 0.6)
        col(dp, "Border", 0.11, 0.12, 0.16, 0.9)
        col(dp, "Separator", 0.09, 0.11, 0.17, 0.18)
        col(dp, "Text", 0.09, 0.11, 0.17)
        col(dp, "TextDisabled", 0.36, 0.40, 0.50)
        col(dp, "Button", 0.81, 0.84, 0.90)
        col(dp, "ButtonHovered", 0.74, 0.80, 0.91)
        col(dp, "ButtonActive", 0.55, 0.70, 0.92)
        col(dp, "FrameBg", 0.81, 0.84, 0.90)
        col(dp, "FrameBgHovered", 0.81, 0.84, 0.90)
        col(dp, "FrameBgActive", 0.72, 0.79, 0.92)
        col(dp, "SliderGrab", 1, 0.78, 0.22)
        col(dp, "SliderGrabActive", 1, 0.86, 0.45)
        col(dp, "CheckMark", 0.16, 0.40, 0.68)
        local flags = imgui.WindowFlags
        imgui.Begin("##gf_tune", nil, flags.NoTitleBar + flags.NoResize + flags.NoMove + flags.NoScrollbar + flags.NoSavedSettings)
        dp.win = true

        -- tieu de: menu / thu gon / dong
        col(dp, "Text", 0.16, 0.40, 0.68)
        imgui.Text(mini and timer.state == "run" and string.format("%.2f s", os.clock() - timer.start)
            or mini and timer.last and string.format("%.2f s", timer.last) or "G-TUNE")
        imgui.PopStyleColor(); dp.col = dp.col - 1
        imgui.SameLine(w - 188)
        if imgui.Button("MENU##tm", imgui.ImVec2(72, 44)) then openMenu() end
        imgui.SameLine()
        if imgui.Button(mini and "+##tmin" or "_##tmin", imgui.ImVec2(44, 44)) then mini = not mini end
        imgui.SameLine()
        if imgui.Button("X##tx", imgui.ImVec2(44, 44)) then M.close() end

        if not mini and shown then
            imgui.Separator()
            if blocked then
                imgui.TextWrapped(T({ "Tune dimatikan selama balapan.", "Tune is off during a match.",
                    "Đang đua: tune tạm tắt.", "Naka-off ang tune habang may laban." }))
            elseif not car then
                imgui.TextWrapped(T({ "Naik mobil (sebagai sopir) untuk mulai.", "Get in a car (driver seat) to start.",
                    "Lên xe hơi (ghế lái) để chỉnh.", "Sumakay ng kotse (driver) para magsimula." }))
            elseif not hand then
                imgui.TextWrapped(T({ "Handling tidak ditemukan.", "Handling data not found.",
                    "Không tìm thấy handling của xe này.", "Hindi nakita ang handling." }) .. (libError and ("\n" .. libError) or ""))
            else
                local third = (imgui.GetContentRegionAvail().x - 20) / 3
                local quarter = (imgui.GetContentRegionAvail().x - 30) / 4
                local drive = DRIVE[ffi.cast("uint8_t*", hand + 0x74)[0]]
                if button(dp, (cfg.tune_on and "ON" or "OFF") .. "###ton", quarter, 42, cfg.tune_on) then
                    setCfg("tune_on", not cfg.tune_on)
                    if cfg.tune_on then useProfile() else restoreAll() end
                end
                if drive then
                    for _, code in ipairs({ 82, 70, 52 }) do
                        imgui.SameLine()
                        if button(dp, DRIVE[code] .. "##d" .. code, quarter, 42, drive == DRIVE[code]) and active() then
                            setDrive(code); saved[key("drive")] = code; save()
                        end
                    end
                end
                if button(dp, T({ "PUNYAMU", "YOURS", "CỦA BẠN", "SA IYO" }) .. "##h1", third, 42, profile() == 1) then saved.profile = 1; save(); useProfile() end
                imgui.SameLine()
                if button(dp, "GFORCE##h2", third, 42, profile() == 2) then saved.profile = 2; save(); useProfile() end
                imgui.SameLine()
                if button(dp, T({ "MUAT ULANG", "RELOAD", "NẠP LẠI", "I-RELOAD" }) .. "##h3", third, 42, false) then loadFiles(); useProfile() end
                imgui.TextWrapped(HL.msg and (T(HL.msg) .. (HL.note and T(HL.note) or "")) or "")
                for i, g in ipairs(GROUPS) do
                    if i > 1 then imgui.SameLine() end
                    if button(dp, T(g) .. "##g" .. i, third, 42, group == i) then group = i end
                end

                imgui.BeginChild("##gf_tune_list" .. group, imgui.ImVec2(0, -112), true)
                dp.child = true
                for _, p in ipairs(P) do
                    if p[7] == group then param(dp, p) end
                end
                dp.child = false
                imgui.EndChild()

                local label
                if timer.state == "wait" then label = T({ "Berhenti dulu...", "Stop the car...", "Dừng xe hẳn lại...", "Huminto muna..." })
                elseif timer.state == "ready" then label = T({ "GAS!", "GO!", "Đạp ga!", "ARANGKADA!" })
                elseif timer.state == "run" then label = string.format("%.2f s", os.clock() - timer.start)
                elseif timer.last then label = string.format("0-100: %.2f s", timer.last)
                else label = T({ "UKUR 0-100", "TEST 0-100", "ĐO 0-100 km/h", "SUKATIN 0-100" }) end
                local half = (imgui.GetContentRegionAvail().x - 10) / 2
                if imgui.Button(label .. "###t100", imgui.ImVec2(half, 46)) then timer.state, timer.last = "wait", nil end
                imgui.SameLine()
                if imgui.Button(T({ "KEMBALI ASLI", "RESET CAR", "VỀ GỐC", "IBALIK" }) .. "###treset", imgui.ImVec2(-1, 46)) then
                    for _, p in ipairs(P) do saved[key(p[1])] = nil end
                    saved[key("drive")] = nil
                    save(); useProfile()
                end
            end
            do
                if imgui.Checkbox("##tlock", imgui.new.bool(cfg.tune_race_lock)) then setCfg("tune_race_lock", not cfg.tune_race_lock) end
                imgui.SameLine()
                imgui.TextWrapped(T({ "Matikan tune saat balapan", "Turn tune off during matches",
                    "Tắt tune khi đang đua", "I-off ang tune habang may laban" }))
            end
        end

        dp.win = false
        imgui.End()
        imgui.PopStyleColor(dp.col); dp.col = 0
        if dp.font then imgui.PopFont(); dp.font = false end
    end))
end

function M.init() load(); openLib(); pcall(loadFiles) end
function M.shutdown() restoreAll(); save() end
return M
end)()

-- ===================== Lai bang nghieng may (tilt) =====================
-- gan vao hud.tilt de khong ton them local / upvalue cua LuaJIT
hud.tilt = (function()
local M = {}
local S = { on = false, angle = 0, out = 0, side = 1, ax = nil, ay = nil, err = nil }
local gyro          -- con quay hoi chuyen
local ffi, lib, sm, sensor, queue, buf, widgets, failed
local hidden = {}          -- [id] = { ptr = dia chi widget, offs = { offset cua khung tren man hinh } }
local IDS = { 5, 6, 0xAC } -- nut queo trai, queo phai, can analog
local AWAY = 20000

-- ---------- cam bien trong luc ----------
local function startSensor()
    if queue ~= nil then return true end
    if failed then return false end
    local ok, err = pcall(function()
        ffi = ffi or require("ffi")
        pcall(ffi.cdef, "typedef struct { int32_t version; int32_t sensor; int32_t type; int32_t reserved0; int64_t timestamp; float data[16]; uint32_t flags; int32_t reserved1[3]; } GfSensorEvent;")
        for _, d in ipairs({
            "void* ASensorManager_getInstance(void);",
            "const void* ASensorManager_getDefaultSensor(void* m, int type);",
            "void* ALooper_prepare(int opts);",
            "void* ASensorManager_createEventQueue(void* m, void* looper, int ident, void* cb, void* data);",
            "int ASensorEventQueue_enableSensor(void* q, const void* s);",
            "int ASensorEventQueue_disableSensor(void* q, const void* s);",
            "int ASensorEventQueue_setEventRate(void* q, const void* s, int32_t usec);",
            "long ASensorEventQueue_getEvents(void* q, GfSensorEvent* e, size_t n);",
            "int ASensorManager_destroyEventQueue(void* m, void* q);",
        }) do pcall(ffi.cdef, d) end
        lib = ffi.load("libandroid.so")
        sm = lib.ASensorManager_getInstance()
        sensor = lib.ASensorManager_getDefaultSensor(sm, 9)                        -- trong luc
        if sensor == nil then sensor = lib.ASensorManager_getDefaultSensor(sm, 1) end   -- gia toc ke
        assert(sensor ~= nil, "no accelerometer")
        gyro = lib.ASensorManager_getDefaultSensor(sm, 4)          -- con quay hoi chuyen
        buf = ffi.new("GfSensorEvent[16]")
        queue = lib.ASensorManager_createEventQueue(sm, lib.ALooper_prepare(1), 4, nil, nil)
        assert(queue ~= nil, "no sensor queue")
        lib.ASensorEventQueue_enableSensor(queue, sensor)
        lib.ASensorEventQueue_setEventRate(queue, sensor, 10000)
        if gyro ~= nil then
            lib.ASensorEventQueue_enableSensor(queue, gyro)
            lib.ASensorEventQueue_setEventRate(queue, gyro, 10000)
        end
    end)
    if not ok then failed, S.err = true, tostring(err); queue = nil end
    return ok
end

local function stopSensor()
    if queue ~= nil then
        pcall(function()
            lib.ASensorEventQueue_disableSensor(queue, sensor)
            if gyro ~= nil then lib.ASensorEventQueue_disableSensor(queue, gyro) end
            lib.ASensorManager_destroyEventQueue(sm, queue)
        end)
        queue = nil
    end
    S.ax, S.ay, S.az, S.ready, S.gt, S.gyroSeen, S.at = nil, nil, false, nil, false, nil
end

-- goc nghieng = tich phan con quay (nhanh, khong rung), trong luc keo lai de khong bi troi
-- goc = atan2(gy, gx) nen toc do doi = -wz + gz*(wx*gx + wy*gy)/(gx^2 + gy^2)
-- (so hang thu 2 can khi may nga ra sau, neu bo thi vach bi hut goc roi bo tu tu)
local function readSensor()
    for _ = 1, 16 do
        local got = tonumber(lib.ASensorEventQueue_getEvents(queue, buf, 16))
        if got <= 0 then break end
        for i = 0, got - 1 do
            local e = buf[i]
            if e.type == 4 then
                local dt = S.gt and clamp(tonumber(e.timestamp - S.gt) / 1e9, 0, 0.05) or 0
                S.gt, S.gyroSeen = e.timestamp, true
                if S.ready then
                    local rate = -e.data[2]
                    local flat = S.ax * S.ax + S.ay * S.ay
                    if flat > 9 then rate = rate + S.az * (e.data[0] * S.ax + e.data[1] * S.ay) / flat end
                    S.angle = normAngle(S.angle + math.deg(rate) * dt)
                end
            else
                local x, y, z = e.data[0], e.data[1], e.data[2]
                S.ax = S.ax and S.ax + (x - S.ax) * 0.2 or x
                S.ay = S.ay and S.ay + (y - S.ay) * 0.2 or y
                S.az = S.az and S.az + (z - S.az) * 0.2 or z
                -- chi doi ben khi may that su lat nguoc (> ~135 do), tranh goc nhay 180 do
                if not S.ready then
                    if math.abs(S.ax) > 2 then S.side = S.ax > 0 and 1 or -1 end
                elseif S.ax * S.side < -7 then
                    S.side, S.ready = -S.side, false
                end
                local dt = S.at and clamp(tonumber(e.timestamp - S.at) / 1e9, 0, 0.1) or 0
                S.at = e.timestamp
                if S.ax * S.ax + S.ay * S.ay > 9 then                          -- may nam gan phang: chi tin con quay
                    local g = math.deg(math.atan2(S.ay * S.side, S.ax * S.side))   -- duong = nghieng sang phai
                    local k = (S.ready and S.gyroSeen) and dt / (0.5 + dt) or 1
                    S.angle, S.ready = normAngle(S.angle + normAngle(g - S.angle) * k), true
                end
            end
        end
    end
end

-- ---------- an nut queo: day khung nut ra ngoai man hinh, tat tilt thi keo ve ----------
local function findWidgets()
    if widgets ~= nil then return widgets end
    widgets = false
    pcall(function()
        ffi = ffi or require("ffi")
        local name = "_ZN15CTouchInterface11m_pWidgetsE"
        pcall(ffi.cdef, "extern char " .. name .. "[];")
        local found
        for _, libName in ipairs({ "GTASA", "libGTASA.so" }) do
            local ok, v = pcall(function() return ffi.load(libName)[name] end)
            if ok and v ~= nil then found = v; break end
        end
        if not found then
            pcall(ffi.cdef, "void* dlopen(const char* name, int flags);")
            pcall(ffi.cdef, "void* dlsym(void* handle, const char* symbol);")
            local h = ffi.C.dlopen("libGTASA.so", 1)
            if h ~= nil then
                local q = ffi.C.dlsym(h, name)
                if q ~= nil then found = q end
            end
        end
        if found then widgets = ffi.cast("uintptr_t*", found) end
    end)
    return widgets
end

local function fl(a) return ffi.cast("float*", a) end

-- khung hop le = 4 so float trong man hinh, kich thuoc co nhu mot nut
local function isRect(p, off, sw, sh)
    local r = fl(p + off)
    local x1, y1, x2, y2 = r[0], r[1], r[2], r[3]
    local function inX(v) return v >= -50 and v <= sw + 50 end
    local function inY(v) return v >= -50 and v <= sh + 50 end
    if not (inX(x1) and inX(x2) and inY(y1) and inY(y2)) then return false end
    local w, h = math.abs(x2 - x1), math.abs(y2 - y1)
    return w >= 40 and w <= sw * 0.6 and h >= 40 and h <= sh * 0.8
end

local function hideButtons()
    local list = findWidgets()
    if not list then return false end
    local sw, sh = getScreenResolution()
    local any = false
    for _, id in ipairs(IDS) do
        local p = tonumber(list[id])
        if p ~= 0 then
            local rec = hidden[id]
            if not rec or rec.ptr ~= p then
                rec = { ptr = p, offs = {} }
                local off = 4
                while off <= 0x60 do
                    if isRect(p, off, sw, sh) then rec.offs[#rec.offs + 1] = off; off = off + 16
                    else off = off + 4 end
                end
                hidden[id] = rec
            end
            for _, off in ipairs(rec.offs) do
                local r = fl(p + off)
                if r[0] < AWAY / 2 then r[0], r[2] = r[0] + AWAY, r[2] + AWAY end
                any = true
            end
        end
    end
    return any
end

local function showButtons()
    if widgets then
        for id, rec in pairs(hidden) do
            if tonumber(widgets[id]) == rec.ptr then      -- widget cu da bi game xoa thi bo qua
                for _, off in ipairs(rec.offs) do
                    local r = fl(rec.ptr + off)
                    if r[0] > AWAY / 2 then r[0], r[2] = r[0] - AWAY, r[2] - AWAY end
                end
            end
        end
    end
    hidden = {}
end

-- ---------- chay moi khung hinh ----------
local function release()
    if S.on then
        S.on, S.out = false, 0
        pcall(setGameKeyState, 0, 0)
    end
    stopSensor()
    showButtons()
end

function M.update(dt, car, blocked)
    if gamePaused() then return end
    local ok = cfg.tilt_on and car and type(setGameKeyState) == "function" and getDriverOfCar(car) == PLAYER_PED
    if not ok or not startSensor() then
        release()
        if S.err and not S.told then S.told = true; say("Tilt: " .. S.err:sub(1, 120)) end
        return
    end
    if type(isPlayerControlLocked) == "function" and isPlayerControlLocked() then release(); return end
    readSensor()
    if not S.ready then return end         -- chua co du lieu thi giu nut queo
    S.on = true
    if blocked then
        S.out = 0
        setGameKeyState(0, 0)
        return
    end
    local d = normAngle(S.angle - cfg.tilt_zero) * (cfg.tilt_inv and -1 or 1)
    local dead = clamp(cfg.tilt_dead, 0, 10)
    local range = math.max(cfg.tilt_range - dead, 1)
    local goal = 0
    if math.abs(d) > dead then -- do cong > 1: gan giua rat em, cang nghieng sau cang an
        local k = clamp((math.abs(d) - dead) / range, 0, 1) ^ clamp(cfg.tilt_curve, 1, 3)
        goal = k * clamp(cfg.tilt_power, 0.1, 1) * (d > 0 and 1 or -1)
    end
    S.out = S.out + (goal - S.out) * smooth(18, dt)
    -- analog: gui gia tri lien tuc theo do nghieng (khong nhap nut: mot nhip nhan da la goc lon)
    setGameKeyState(0, math.floor(S.out * 127 + 0.5))
    hideButtons()
end

function M.recenter()
    if S.ready then cfg.tilt_zero = S.angle; hud.dirty = true end
end
function M.active() return S.on end

M.shutdown = release
return M
end)()

-- ===================== UI (mimgui, cam ung) =====================
local menuOpen, ui
if imgui then
    menuOpen = imgui.new.bool(false)
    ui = {}
    local fontVN = nil      -- (tat nap font: dung chu khong dau cho an toan)

    -- Neu Lua loi giua Begin..End, imgui bi lech stack va game crash. guard() luon dong lai.
    local function guard(name, body)
        return function(self)
            local dp = { win = false, child = false, col = 0, font = false }
            local ok, err = pcall(body, self, dp)
            if not ok then
                if name == "menu" then pcall(function() imgui.GetStyle().Alpha = 1.0 end) end
                for _ = 1, dp.col do pcall(imgui.PopStyleColor) end
                if dp.child then pcall(imgui.EndChild) end
                if dp.win then pcall(imgui.End) end
                if dp.font then pcall(imgui.PopFont) end
                hud.err = name .. ": " .. tostring(err)
            end
        end
    end
    local function syncUi()
        for k, v in pairs(cfg) do
            if type(v) == "boolean" then ui[k] = imgui.new.bool(v)
            else ui[k] = imgui.new.float(v) end
        end
    end
    local NOUI = { hudx = true, hudy = true, fabx = true, faby = true, camx2 = true, camy2 = true, emox = true, emoy = true, reactx = true, reacty = true, hudv = true,
                   race_mex = true, race_mey = true, race_foex = true, race_foey = true, tilt_zero = true }     -- vi tri HUD do keo tha, khong phai o nhap
    local function readUi()
        for k, _ in pairs(cfg) do
            if not NOUI[k] then cfg[k] = ui[k][0] end
        end
    end
    syncUi()
    -- lenh chat / man dang nhap co the doi cfg: nap lai truoc khi ve de khong bi ghi nguoc gia tri cu
    local function refreshUi()
        for k, v in pairs(cfg) do
            if ui[k] then ui[k][0] = v end
        end
    end

    local function applyKeys(t)
        for k, v in pairs(t) do cfg[k] = v end
        syncUi()
    end

    local KEEP = { lang = true, accr = true, accg = true, accb = true,
                   bd_r = true, bd_g = true, bd_b = true }
    local function applyPreset(t)
        for k, v in pairs(DEFAULT) do
            if not KEEP[k] and not (k:match("^intro_") or k:match("^amb_") or k:match("^fx_") or k:match("^race_") or k:match("^sr_") or k:match("^fly_") or k:match("^tilt_")) then cfg[k] = v end
        end
        for k, v in pairs(t) do cfg[k] = v end
        syncUi()
    end

    -- FONT: font mac dinh cua ImGui (13px bitmap) bi phong to -> vo/nhoe. Nap TTF that o nhieu co chu.
    local fonts = { hud = nil, menu = nil }
    hud.fonts = fonts             -- cho khung chat dung chung (hud.chat nam ngoai block nay)
    local fontKeep = {}
    Fx.register()                 -- thu tu dang ky = thu tu ve: PostFX -> AFK -> Intro
    Street.register(fonts)
    Intro.register(fonts)
    Intro.login.register(fonts, Race, function(i)
        cfg.lang = i
        if ui then ui.lang[0] = i end
        saveCfg()
    end)
    Race.register(fonts)
    hud.tune.register(fonts, guard,
        function() return not menuOpen[0] and not FlyCam.on and not Intro.active() and not Street.isAfk() end,
        function() hud.openTab, menuOpen[0] = "general", true; hud.tune.close() end,
        function(k, v) cfg[k] = v; if ui[k] then ui[k][0] = v end; hud.dirty = true end)
    function hud.openMain()
        if menuOpen[0] then menuOpen[0] = false; saveCfg()
        elseif Race.hubOpen() then Race.closeHub()
        elseif Race.hubOk() then Race.openHub()
        else hud.openTab, menuOpen[0] = "general", true end     -- dang trong tran: mo bang cai dat nhanh
    end
    local drawSkinList          -- dinh nghia ben duoi (can ham doc file/texture)
    local function findFontFile()
        local cands = {
            skinBase() .. "font.ttf", skinBase() .. "font.otf",     -- font rieng cua ban (tuy chon)
            "/system/fonts/Roboto-Bold.ttf", "/system/fonts/Roboto-Medium.ttf",
            "/system/fonts/Roboto-Regular.ttf", "/system/fonts/NotoSans-Bold.ttf",
            "/system/fonts/NotoSans-Regular.ttf", "/system/fonts/DroidSans-Bold.ttf",
            "/system/fonts/DroidSans.ttf",
        }
        for _, c in ipairs(cands) do
            local f = io.open(c, "rb")
            if f then f:close(); return c end
        end
        return nil
    end

    imgui.OnInitialize(function()
        local io = imgui.GetIO()
        io.IniFilename = nil
        io.FontGlobalScale = 1.0
        local path = findFontFile()
        if path then
            pcall(function()
                local ffi = require("ffi")
                -- HUD: chi ASCII, co lon (128px) de phong/thu nho van sac net
                local rng = ffi.new("ImWchar[3]", { 0x20, 0x7E, 0 })
                fontKeep[#fontKeep + 1] = rng
                fonts.hud = io.Fonts:AddFontFromFileTTF(path, 128, nil, rng)
            end)
            pcall(function()
                -- bang ky tu tieng Viet + mot so khoi ky hieu hay gap trong ten Discord cach dieu
                -- (sao, mui ten, so khung tron, fullwidth...) de tenten nguoi choi hien duoc thay vi o trong.
                -- Luu y: ky tu ngoai Basic Multilingual Plane (chu toan hoc Fraktur, chu tuong hinh Ai Cap,
                -- phan lon emoji...) thuong khong hien duoc du co font nao, do gioi han cua thu vien ImGui dang dung.
                local ffi = require("ffi")
                local extra = {
                    0x0020, 0x00FF,     -- Basic Latin + Latin-1
                    0x0300, 0x036F,     -- dau to hop (tieng Viet go kieu to hop)
                    0x0102, 0x0103, 0x0110, 0x0111, 0x0128, 0x0129, 0x0168, 0x0169,
                    0x01A0, 0x01A1, 0x01AF, 0x01B0, 0x1EA0, 0x1EF9, 0x20AB, 0x20AB,   -- tieng Viet co dau + ky hieu Dong
                    0x2000, 0x206F,     -- dau cau mo rong
                    0x2100, 0x214F,     -- ky hieu chu (Letterlike Symbols)
                    0x2190, 0x21FF,     -- mui ten
                    0x2200, 0x22FF,     -- ky hieu toan hoc co ban
                    0x2460, 0x24FF,     -- so/chu trong khung tron
                    0x25A0, 0x25FF,     -- hinh khoi
                    0x2600, 0x27BF,     -- ky hieu linh tinh, sao, dingbats
                    0xFF00, 0xFFEF,     -- chu toan chieu rong (fullwidth)
                    0,
                }
                local rngv = ffi.new("ImWchar[" .. #extra .. "]", extra)
                fontKeep[#fontKeep + 1] = rngv
                fonts.menu = io.Fonts:AddFontFromFileTTF(path, 24, nil, rngv)
                I18N.vn = fonts.menu ~= nil
                if fonts.menu == nil then
                    fonts.menu = io.Fonts:AddFontFromFileTTF(path, 24, nil, io.Fonts:GetGlyphRangesDefault())
                end
            end)
            print("[G-FORCE] font: " .. path .. " hud=" .. tostring(fonts.hud ~= nil) .. " menu=" .. tostring(fonts.menu ~= nil))
        else
            print("[G-FORCE] khong tim thay font TTF -> dung font mac dinh")
            io.FontGlobalScale = 1.25
        end
        Intro.loadFont(io)
        local s = imgui.GetStyle()
        s.FramePadding = imgui.ImVec2(10, 12)
        s.ItemSpacing = imgui.ImVec2(10, 14)
        s.GrabMinSize = 34
        s.ScrollbarSize = 28
        s.WindowPadding = imgui.ImVec2(14, 12)
        s.WindowRounding = 12
        s.ChildRounding = 12
        s.FrameRounding = 8
        s.GrabRounding = 8
    end)

    local function C(r, g, b, a)
        if imgui.ColorConvertFloat4ToU32 then
            return imgui.ColorConvertFloat4ToU32(imgui.ImVec4(r, g, b, a or 1))
        end
        local function ch(v) return math.floor(clamp(v, 0, 1) * 255 + 0.5) end
        return ch(a or 1) * 16777216 + ch(b) * 65536 + ch(g) * 256 + ch(r)   -- ABGR
    end

    -- ===== trang cai dat: cung kieu voi bang chinh (thanh xanh den, the giay, xanh duong, vang) =====
    do
    local NAVY, BAR = { 0.09, 0.11, 0.17 }, { 0.11, 0.12, 0.16, 0.96 }
    local PAPER, CARD = { 0.92, 0.93, 0.95, 0.97 }, { 0.81, 0.84, 0.90 }
    local BLUE, YELLOW, WHITE = { 0.16, 0.40, 0.68 }, { 1, 0.78, 0.22 }, { 1, 1, 1 }
    local SHEET = {
        Text = NAVY, TextDisabled = { 0.36, 0.40, 0.50 },
        ChildBg = PAPER, PopupBg = PAPER, Border = { 0, 0, 0, 0 }, Separator = { 0.09, 0.11, 0.17, 0.18 },
        FrameBg = CARD, FrameBgHovered = CARD, FrameBgActive = { 0.72, 0.79, 0.92 }, CheckMark = BLUE,
        SliderGrab = YELLOW, SliderGrabActive = { 1, 0.86, 0.45 },
        Button = CARD, ButtonHovered = { 0.74, 0.80, 0.91 }, ButtonActive = { 0.55, 0.70, 0.92 },
        Header = CARD, HeaderHovered = { 0.74, 0.80, 0.91 }, HeaderActive = { 0.55, 0.70, 0.92 },
        ScrollbarBg = { 0, 0, 0, 0.06 }, ScrollbarGrab = { 0.16, 0.40, 0.68, 0.65 },
        ScrollbarGrabHovered = BLUE, ScrollbarGrabActive = BLUE,
    }
    local TABS = {
        { "race",     { "Balap D1", "D1 race", "Đua D1", "Karera D1" } },
        { "music",    { "Suara & musik", "Sound & music", "Âm thanh & nhạc", "Tunog at music" } },
        { "general",  { "Umum", "General", "Chung", "Pangkalahatan" } },
        { "camera",   { "Kamera", "Camera", "Camera", "Camera" } },
        { "drift",    { "Drift", "Drift", "Drift", "Drift" } },
        { "reverse",  { "Mundur", "Reverse", "Đi lùi", "Pag-atras" } },
        { "slope",    { "Peredam", "Damping", "Giảm chấn", "Pampahina" } },
        { "tilt",     { "Tilt", "Tilt steering", "Lái nghiêng", "Tilt" } },
        { "flycam",   { "Fly cam", "Fly cam", "Fly cam", "Fly cam" } },
        { "hud",      { "HUD", "HUD", "HUD", "HUD" } },
        { "skin",     { "Skin", "Skin", "Skin", "Skin" } },
        { "fab",      { "Tombol", "Button", "Nút menu", "Button" } },
        { "fx",       { "Efek", "PostFX", "Hiệu ứng", "Efekto" } },
        { "timecyc",  { "Timecyc", "Timecyc", "Màu trời", "Timecyc" } },
        { "street",   { "Jalanan", "Street / AFK", "Phố / AFK", "Kalye / AFK" } },
        { "intro",    { "Intro", "Intro", "Intro", "Intro" } },
        { "update",   { "Pembaruan", "Update", "Cập nhật", "Update" } },
        { "help",     { "Bantuan", "Help", "Trợ giúp", "Tulong" } },
        { "maps",     { "Peta", "Map", "Map", "Mapa" } },
        { "tune",     { "Tune", "Tune", "Độ xe (Tune)", "Tune" } },
        { "preset",   { "Preset", "Presets", "Preset", "Preset" } },
        { "theme",    { "Tampilan", "Theme", "Giao diện", "Tema" } },
        { "language", { "Bahasa", "Language", "Ngôn ngữ", "Wika" } },
    }
    local tab = "general"
    Race.settingsTabs = TABS
    -- nhom muc: cot trai la nhom, ben phai la cac muc trong nhom
    local GROUPS = {
        { { "Balapan", "Racing", "Trận đấu", "Karera" },       { "race", "music", "maps" } },
        { { "Berkendara", "Driving", "Lái xe", "Pagmamaneho" }, { "general", "drift", "reverse", "tilt", "tune", "preset" } },
        { { "Kamera", "Camera", "Camera", "Camera" },           { "camera", "slope", "flycam" } },
        { { "Tampilan", "Display", "Hiển thị", "Display" },     { "hud", "skin", "fab", "theme" } },
        { { "Efek", "Effects", "Hiệu ứng", "Mga efekto" },      { "fx", "timecyc", "street", "intro" } },
        { { "Sistem", "System", "Hệ thống", "Sistema" },        { "language", "update", "help" } },
    }
    local BY_ID, lastOf = {}, {}
    for _, t in ipairs(TABS) do BY_ID[t[1]] = t end
    local fade, held, heldNow = 1.0, nil, nil
    local lastDraw = -1

    local function color(name, c, dp)
        imgui.PushStyleColor(imgui.Col[name], imgui.ImVec4(c[1], c[2], c[3], c[4] or 1))
        dp.col = dp.col + 1
    end
    local function popColors(n, dp) imgui.PopStyleColor(n); dp.col = dp.col - n end
    local function tabName(t)
        local s = t[2][I18N.cur()]
        if not I18N.vn then s = I18N.strip(s) end
        return s
    end
    Race.tabName = tabName
    -- nut theo mau; on = true: muc dang chon (xanh duong, chu trang)
    local function tinted(label, w, h, fill, ink, dp)
        color("Button", fill, dp); color("ButtonHovered", fill, dp)
        color("ButtonActive", { fill[1] * 0.8, fill[2] * 0.8, fill[3] * 0.8, fill[4] }, dp); color("Text", ink, dp)
        local clicked = imgui.Button(label, imgui.ImVec2(w, h))
        popColors(4, dp)
        return clicked
    end
    local function button(label, w, h, on, dp)
        if on then return tinted(label, w, h, BLUE, WHITE, dp) end
        return imgui.Button(label, imgui.ImVec2(w, h))
    end
    -- nhan nam tren, thanh truot chiem het chieu ngang
    local function slider(key, lo, hi, fmt)
        local style = imgui.GetStyle()
        if held == key then style.Alpha = 0.85 end     -- thanh dang keo van ro
        imgui.TextWrapped(I18N.ui(key))
        imgui.PushItemWidth(-1)
        imgui.SliderFloat("##" .. key, ui[key], lo, hi, fmt)
        if imgui.IsItemActive() and tab ~= "theme" then heldNow = key end   -- muc giao dien: khong mo
        imgui.PopItemWidth()
        style.Alpha = fade
    end
    -- cong tac gat; cham vao chu cung bat/tat duoc
    local function check(key)
        local p, w, h = imgui.GetCursorScreenPos(), 66, 36
        if imgui.InvisibleButton("##" .. key, imgui.ImVec2(w, h)) then ui[key][0] = not ui[key][0] end
        local on, a = ui[key][0], imgui.GetStyle().Alpha
        local dl = imgui.GetWindowDrawList()
        local fill = on and BLUE or { 0.66, 0.69, 0.76 }
        dl:AddRectFilled(p, imgui.ImVec2(p.x + w, p.y + h), C(fill[1], fill[2], fill[3], a), h / 2)
        local knob = on and YELLOW or WHITE
        dl:AddCircleFilled(imgui.ImVec2(p.x + (on and w - h / 2 or h / 2), p.y + h / 2), h / 2 - 4, C(knob[1], knob[2], knob[3], a), 20)
        imgui.SameLine()
        imgui.TextWrapped(I18N.ui(key))
        if imgui.IsItemClicked() then ui[key][0] = not ui[key][0] end
    end
    local function wide(key) return imgui.Button(I18N.lbl(key), imgui.ImVec2(-1, 52)) end

    local PAGES = {}
    function PAGES.general()
        check("enabled"); check("hud"); check("collision"); check("debug")
    end
    function PAGES.tilt()
        check("tilt_on")
        if ui.tilt_on[0] then
            slider("tilt_range", 30.0, 120.0, "%.0f")
            slider("tilt_curve", 1.0, 3.0, "%.1f")
            slider("tilt_power", 0.1, 1.0, "%.2f")
            slider("tilt_dead", 0.0, 10.0, "%.0f")
            check("tilt_inv")
                if wide("tilt_center") then hud.tilt.recenter() end
        end
    end
    function PAGES.camera()
        check("look_on")
        if ui.look_on[0] then
            slider("look_sens", 0.3, 3.0, "%.1f")
            slider("look_back", 0.5, 10.0, "%.1f")
        end
        imgui.Separator()
        check("fpv")
        if ui.fpv[0] then
            slider("fp_x", -1.5, 1.5, "%.2f")
            slider("fp_y", -2.0, 3.0, "%.2f")
            slider("fp_z", -0.5, 2.5, "%.2f")
            slider("fp_pitch", -30.0, 30.0, "%.0f")
            slider("fp_drift", 0.0, 1.0, "%.2f")
            slider("roll", -30.0, 30.0, "%.0f")
            return
        end
        slider("dist", 3.0, 15.0, "%.1f")
        slider("height", 0.5, 6.0, "%.1f")
        slider("speeddist", 0.0, 5.0, "%.1f")
        slider("offx", -4.0, 4.0, "%.1f")
        slider("yaw", -180.0, 180.0, "%.0f")
        slider("roll", -30.0, 30.0, "%.0f")
        slider("driftroll", -0.5, 0.5, "%.2f")
        check("tvehicle")
    end
    function PAGES.flycam()
        if wide(FlyCam.on and "fly_stop" or "fly_start") then
            FlyCam.want = not FlyCam.on
            menuOpen[0] = false
            saveCfg()
        end
        imgui.TextWrapped(I18N.ui("fly_hint"))
        imgui.Separator()
        slider("fly_speed", 1.0, 150.0, "%.0f")
        slider("fly_smooth", 0.0, 1.0, "%.2f")
        slider("fly_looksmooth", 0.0, 1.0, "%.2f")
        slider("fly_updownsmooth", 0.0, 1.0, "%.2f")
        slider("fly_sens", 0.2, 3.0, "%.1f")
        slider("fly_fov", 20.0, 120.0, "%.0f")
        slider("fly_fovsmooth", 0.0, 1.0, "%.2f")
        check("fly_gyro")
        if ui.fly_gyro[0] then
            slider("fly_gyrosens", 0.2, 3.0, "%.1f")
            slider("fly_stab", 0.0, 1.0, "%.2f")
            slider("fly_gyrosmooth_v", 0.0, 1.0, "%.2f")
            check("fly_gyroinvx"); check("fly_gyroinvy")
            check("fly_gyromove")
            if ui.fly_gyromove[0] then slider("fly_stride", 0.3, 2.0, "%.2f") end
            check("fly_gyrotilt")
            if ui.fly_gyrotilt[0] then check("fly_gyroinvz") end
        end
        slider("fly_roll", -45.0, 45.0, "%.0f")
        check("fly_freeze"); check("fly_hidehud")
        imgui.Separator()
        check("fly_lock")
        if ui.fly_lock[0] then
            check("fly_lockrot")
            slider("fly_ox", -30.0, 30.0, "%.1f")
            slider("fly_oy", -30.0, 30.0, "%.1f")
            slider("fly_oz", -3.0, 20.0, "%.1f")
            slider("fly_tx", -10.0, 10.0, "%.1f")
            slider("fly_ty", -10.0, 10.0, "%.1f")
            slider("fly_tz", -10.0, 10.0, "%.1f")
        end
    end
    function PAGES.slope()
        imgui.TextWrapped(I18N.ui("preset_shock"))
        if wide("soft") then
            applyKeys({ pitchgain = 0.25, pitchrate = 1.8, rollgain = 0.15, rollrate = 1.8, zrate = 3.0, zmax = 1.5, lag = 1.5 })
        end
        if wide("mid") then
            applyKeys({ pitchgain = 0.5, pitchrate = 3.0, rollgain = 0.3, rollrate = 3.0, zrate = 5.0, zmax = 1.0, lag = 1.0 })
        end
        if wide("hard") then
            applyKeys({ pitchgain = 0.8, pitchrate = 6.0, rollgain = 0.6, rollrate = 6.0, zrate = 10.0, zmax = 0.5, lag = 1.0 })
        end
        imgui.Separator()
        slider("pitchgain", 0.0, 1.0, "%.2f")
        slider("pitchrate", 0.5, 15.0, "%.1f")
        slider("rollgain", 0.0, 1.0, "%.2f")
        slider("rollrate", 0.5, 15.0, "%.1f")
        slider("zrate", 1.0, 20.0, "%.1f")
        slider("zmax", 0.0, 3.0, "%.1f")
        slider("lag", 0.5, 4.0, "%.1f")
    end
    function PAGES.reverse()
        check("reversecam")
        slider("revrate", 1.0, 12.0, "%.1f")
        slider("revdelay", 0.0, 1.0, "%.2f")
    end
    function PAGES.drift()
        slider("follow", 0.5, 10.0, "%.1f")
        slider("drift", 0.0, 1.0, "%.2f")
        slider("slipfilter", 2.0, 25.0, "%.1f")
        slider("minspeed", 5.0, 60.0, "%.0f")
    end
    function PAGES.hud()
        slider("hudscale", 0.3, 3.0, "%.2f")
        if imgui.Button(I18N.lbl("smaller"), imgui.ImVec2(imgui.GetContentRegionAvail().x * 0.5 - 6, 52)) then
            ui.hudscale[0] = clamp(ui.hudscale[0] - 0.1, 0.3, 3.0)
        end
        imgui.SameLine()
        if wide("bigger") then ui.hudscale[0] = clamp(ui.hudscale[0] + 0.1, 0.3, 3.0) end
        imgui.TextWrapped(I18N.ui("hud_tip"))
        imgui.Separator()
        check("hudlock")
        for _, k in ipairs({ "hud_alpha", "hud_fga", "hud_tr", "hud_tg", "hud_tb", "bd_r", "bd_g", "bd_b" }) do slider(k, 0.0, 1.0, "%.2f") end
        imgui.Separator()
        for _, p in ipairs({ "hg", "hs", "ha", "ht", "hb", "hm" }) do
            slider(p .. "_x", -400, 400, "%.0f"); slider(p .. "_y", -200, 200, "%.0f")
        end
        imgui.Separator()
        check("reactshow"); check("reactbox"); check("reactlock")
        if wide("react_move") then hud.reactMove, menuOpen[0] = true, false; saveCfg() end
        slider("react_size", 0.4, 4.0, "%.2f")
        if wide("reset_hudpos") then
            local t = { hudx = -1, hudy = -1, reactx = -1, reacty = -1 }
            for _, p in ipairs({ "hg", "hs", "ha", "ht", "hb", "hm" }) do t[p .. "_x"], t[p .. "_y"] = 0, 0 end
            applyKeys(t)
            hud.resetPos = true
        end
    end
    function PAGES.skin()
        local ok, err = pcall(drawSkinList)
        if not ok then imgui.SetWindowFontScale(1.0); imgui.TextWrapped("! " .. tostring(err)) end
        imgui.TextWrapped(I18N.ui("skin_tap"))
        imgui.TextWrapped(I18N.ui("skin_using", skin.name, tostring(skin.count)))
        imgui.TextWrapped(I18N.ui("skin_dir", skinBase()))
        if skin.msg then imgui.TextWrapped("! " .. tostring(skin.msg)) end
        if wide("skin_reload") then skin.reload, skin.rescan, skin.force = true, true, true end
    end
    function PAGES.fab()
        imgui.TextWrapped(I18N.ui("fab_tip"))
        slider("fabsize", 0.5, 2.0, "%.2f")
        slider("fabalpha", 0.1, 1.0, "%.2f")
        slider("menu_x", 0, 100, "%.0f"); slider("menu_y", 0, 100, "%.0f")
        slider("cam_x", 0, 100, "%.0f"); slider("cam_y", 0, 100, "%.0f")
        slider("cam_alpha", 0.1, 1.0, "%.2f")
        slider("emo_x", 0, 100, "%.0f"); slider("emo_y", 0, 100, "%.0f")
        slider("emo_alpha", 0.1, 1.0, "%.2f")
        check("fabhidecar")
        if wide("reset_fab") then
            applyKeys({ menu_x = 1, menu_y = 35, emo_x = 1, emo_y = 48, cam_x = 66, cam_y = 3, fpv_x = 80, fpv_y = 3, emo_alpha = 0.6, cam_alpha = 0.6 })
        end
    end
    local function title(str)
        local p = imgui.GetCursorScreenPos()
        imgui.PushStyleColor(imgui.Col.Text, imgui.ImVec4(BLUE[1], BLUE[2], BLUE[3], 1))
        imgui.TextWrapped(I18N.vn and str or I18N.strip(str))
        imgui.PopStyleColor(1)
        local q = imgui.GetCursorScreenPos()
        imgui.GetWindowDrawList():AddRectFilled(imgui.ImVec2(p.x, q.y), imgui.ImVec2(p.x + 90, q.y + 4),
            C(YELLOW[1], YELLOW[2], YELLOW[3], imgui.GetStyle().Alpha), 2)
        imgui.Dummy(imgui.ImVec2(1, 10))
    end
    function PAGES.music()
        local L = Race.L
        title(L("NHẠC TRẬN ĐẤU"))
        check("race_music")
        slider("race_musicvol", 0, 1, "%.2f")
        local tip = L("Chép nhạc vào: gforce_music/wait (chờ trận) và gforce_music/race (đang đấu)")
        imgui.TextWrapped(I18N.vn and tip or I18N.strip(tip))
        imgui.Dummy(imgui.ImVec2(1, 18))
        title(L("NHẠC MENU"))
        check("music")
        slider("musicvol", 0.0, 1.0, "%.2f")
        slider("musicfade", 0.2, 5.0, "%.1f")
        imgui.TextWrapped(I18N.ui("music_tip"))
        imgui.Dummy(imgui.ImVec2(1, 18))
        title(L("NHẠC INTRO"))
        check("intro_music")
        slider("intro_musicvol", 0.0, 1.0, "%.2f")
        imgui.Dummy(imgui.ImVec2(1, 18))
        title(L("ÂM THANH PHỐ / AFK"))
        slider("amb_city", 0.0, 1.0, "%.2f")
        slider("amb_effects", 0.0, 1.0, "%.2f")
        slider("amb_music", 0.0, 1.0, "%.2f")
    end
    function PAGES.intro()
        check("intro_on")
        check("intro_sfx")
        slider("intro_slide", 2.0, 15.0, "%.1f")
        slider("intro_dim", 0.0, 1.0, "%.2f")
        if wide("intro_replay") then menuOpen[0] = false; saveCfg(); hud.playIntro = true end
        imgui.TextWrapped(I18N.ui("intro_tip"))
    end
    function PAGES.street()
        check("amb_on")
        slider("amb_afk", 0, 300, "%.0f")
        slider("amb_gapmin", 3, 60, "%.0f")
        slider("amb_gapmax", 5, 120, "%.0f")
        slider("amb_delay", 0, 120, "%.0f")
        slider("amb_fade", 0.0, 5.0, "%.1f")
        if wide("amb_test") then Street.wantSfx = true end
        if wide("amb_now") then menuOpen[0] = false; saveCfg(); Street.wantAfk = true end
        imgui.TextWrapped(I18N.ui("amb_tip"))
    end
    function PAGES.timecyc()
        if hud.timecyc.page() then heldNow = "tc" end
    end

    function PAGES.fx()
        check("fx_on")
        slider("fx_bloom", 0.0, 5.0, "%.2f")
        slider("fx_warm", 0.0, 1.0, "%.2f")
        slider("fx_vignette", 0.0, 1.0, "%.2f")
        slider("fx_bars", 0.0, 1.0, "%.2f")
        imgui.Separator()
        imgui.TextWrapped(I18N.ui("cc_title"))
        local cur = math.floor(ui.cc_filter[0] + 0.5)
        local half = (imgui.GetContentRegionAvail().x - imgui.GetStyle().ItemSpacing.x) / 2
        for i = 0, #Fx.filters do
            if i % 2 == 1 then imgui.SameLine() end
            local name = I18N.ui(i == 0 and "cc_none" or "cc_f" .. i)
            if imgui.Button((cur == i and "> " or "") .. name .. "##cc" .. i, imgui.ImVec2(half, 48)) then
                applyKeys({ cc_filter = i })
            end
        end
        imgui.TextWrapped(I18N.ui("cc_bright"))
        imgui.PushItemWidth(-1)
        imgui.SliderFloat("##cc_b", ui["cc_b" .. cur], -1.0, 1.0, "%.2f")
        if imgui.IsItemActive() then heldNow = "cc_b" end     -- mo bang de xem truoc
        if cur > 0 then
            imgui.TextWrapped(I18N.ui("cc_color"))
            imgui.SliderFloat("##cc_c", ui["cc_c" .. cur], 0.0, 1.0, "%.2f")
            if imgui.IsItemActive() then heldNow = "cc_c" end
        end
        imgui.PopItemWidth()
        if wide("reset_fx") then
            applyKeys({ fx_on = true, fx_bloom = 0.50, fx_warm = 0.25, fx_vignette = 0.45, fx_bars = 0.0 })
            applyKeys({ cc_filter = 0, cc_b0 = 0.0, cc_c0 = 0.5, cc_b1 = 0.0, cc_c1 = 0.5, cc_b2 = 0.0, cc_c2 = 0.5, cc_b3 = 0.0, cc_c3 = 0.5, cc_b4 = 0.0, cc_c4 = 0.5, cc_b5 = 0.0, cc_c5 = 0.5, cc_b6 = 0.0, cc_c6 = 0.5, cc_b7 = 0.0, cc_c7 = 0.5, cc_b8 = 0.0, cc_c8 = 0.5 })
        end
    end
    -- ---------- tab Tro giup (thu tu ngon ngu: ID, EN, VI, FIL) ----------
    function PAGES.help()
        local lang = I18N.cur()
        local function tr(t)
            local s = t[lang] or t[2]
            if not I18N.vn then s = I18N.strip(s) end
            return s
        end
        local function section(id, title, body)
            if imgui.CollapsingHeader(tr(title) .. "###help_" .. id) then
                imgui.PushTextWrapPos(0)
                imgui.TextUnformatted(tr(body))
                imgui.PopTextWrapPos()
            end
        end

        section("start", { "Cara pakai", "How to use", "Hướng dẫn sử dụng", "Paano gamitin" }, {
            "- /gf membuka atau menutup menu.\n- Semua fitur ada di panel utama; pengaturan ada di tab Settings. Menutup dengan X menyimpan pengaturan.\n- D1 race: buka panel, pilih mode, cari atau undang lawan.\n- Mobil macet: ketik /d1 unstuck.",
            "- /gf opens or closes the menu.\n- Everything is on the main panel; options are under the settings tab. Closing with X saves your settings.\n- D1 race: open the panel, pick a mode, find or invite an opponent.\n- Car stuck: type /d1 unstuck.",
            "- Gõ /gf để mở hoặc đóng menu.\n- Mọi tính năng nằm ở panel chính; tuỳ chỉnh nằm trong tab CÀI ĐẶT. Bấm X để đóng và lưu cài đặt.\n- Đua D1: mở panel, chọn chế độ, tìm hoặc mời đối thủ.\n- Xe bị kẹt: gõ /d1 unstuck.",
            "- /gf para buksan o isara ang menu.\n- Nasa main panel ang lahat; ang settings ay nasa settings tab. Sine-save ng X ang settings.\n- D1 race: buksan ang panel, pumili ng mode, maghanap o mag-imbita ng kalaban.\n- Naipit ang kotse: i-type ang /d1 unstuck." })

        section("cmd", { "Perintah umum", "General commands", "Lệnh chung", "Mga pangunahing command" }, {
            "/gf (atau /dcam): menu\n/gf help: bantuan ini\n/gf toggle: kamera on/off\n/gf hud: HUD on/off\n/gf size 1.2: ukuran HUD (0.3 - 3)\n/gf reset: pengaturan awal\n/gf skin list | /gf skin <nama>\n/gf lang id|en|vi|fil\n/intro: putar intro\n/amb: menu Jalanan / AFK\n/afkmode: mode AFK\n/fx: menu efek",
            "/gf (or /dcam): menu\n/gf help: this help\n/gf toggle: camera on/off\n/gf hud: HUD on/off\n/gf size 1.2: HUD size (0.3 - 3)\n/gf reset: default settings\n/gf skin list | /gf skin <name>\n/gf lang id|en|vi|fil\n/intro: play the intro\n/amb: Street / AFK menu\n/afkmode: AFK mode\n/fx: PostFX menu",
            "/gf (hoặc /dcam): mở menu\n/gf help: mở trợ giúp này\n/gf toggle: bật/tắt camera\n/gf hud: bật/tắt HUD\n/gf size 1.2: cỡ HUD (0.3 - 3)\n/gf reset: về cài đặt gốc\n/gf skin list | /gf skin <tên>\n/gf lang id|en|vi|fil\n/intro: phát intro\n/amb: mục Phố / AFK\n/afkmode: vào chế độ AFK\n/fx: mục hiệu ứng",
            "/gf (o /dcam): menu\n/gf help: tulong na ito\n/gf toggle: camera on/off\n/gf hud: HUD on/off\n/gf size 1.2: laki ng HUD (0.3 - 3)\n/gf reset: default na settings\n/gf skin list | /gf skin <pangalan>\n/gf lang id|en|vi|fil\n/intro: i-play ang intro\n/amb: menu ng Kalye / AFK\n/afkmode: AFK mode\n/fx: menu ng efekto" })

        section("d1", { "Perintah D1", "D1 commands", "Lệnh đua D1", "Mga command ng D1" }, {
            "/d1: panel\n/d1 find: cari lawan\n/d1 vs <id>: undang\n/d1 ok | no: terima / tolak\n/d1 ready: siap\n/d1 solo: latihan\n/d1 stop | quit: berhenti / keluar\n/d1 report: kirim hasil ke chat\n\nBuat track:\n/d1 new <nama>, add, clip, undo, bend <derajat>, save, load <nama>, list",
            "/d1: panel\n/d1 find: find an opponent\n/d1 vs <id>: invite\n/d1 ok | no: accept / decline\n/d1 ready: ready up\n/d1 solo: practice run\n/d1 stop | quit: stop / leave\n/d1 report: post your result to chat\n\nTrack building:\n/d1 new <name>, add, clip, undo, bend <degrees>, save, load <name>, list",
            "/d1: mở panel\n/d1 find: tìm đối thủ\n/d1 vs <id>: mời đấu\n/d1 ok | no: nhận / từ chối\n/d1 ready: sẵn sàng\n/d1 solo: chạy một mình\n/d1 stop | quit: dừng / thoát\n/d1 report: gửi kết quả lên chat\n\nTạo track:\n/d1 new <tên>, add, clip, undo, bend <độ>, save, load <tên>, list",
            "/d1: panel\n/d1 find: maghanap ng kalaban\n/d1 vs <id>: mag-imbita\n/d1 ok | no: tanggapin / tanggihan\n/d1 ready: handa na\n/d1 solo: ensayo\n/d1 stop | quit: huminto / umalis\n/d1 report: i-post ang resulta sa chat\n\nPaggawa ng track:\n/d1 new <pangalan>, add, clip, undo, bend <degrees>, save, load <pangalan>, list" })

        section("login", { "Masuk Discord", "Discord sign-in", "Đăng nhập Discord", "Pag-sign in sa Discord" }, {
            "1. /gflogin (link disalin)\n2. Buka link di browser dan masuk\n3. /gfcode <kode 8 karakter>",
            "1. /gflogin (copies the link)\n2. Open the link in a browser and sign in\n3. /gfcode <8-character code>",
            "1. Gõ /gflogin (link được chép sẵn)\n2. Dán vào trình duyệt và đăng nhập\n3. Gõ /gfcode <mã 8 ký tự>",
            "1. /gflogin (kinokopya ang link)\n2. Buksan sa browser at mag-sign in\n3. /gfcode <8 character na code>" })

        section("data", { "Data Discord", "Discord data", "Dữ liệu Discord thu thập", "Data ng Discord" }, {
            "Skrip menerima: User ID, nama, avatar.\nSkrip tidak meminta password atau token Discord.\n\nDisimpan di perangkat (folder gforce_match): ID, data profil, gambar avatar, daftar pemain terbaru.\n\nDikirim: kode dan ID ke web GForce; ID Anda ke pemain GForce lain lewat /pm (undangan, balapan, berbagi kartu). Server bisa melihat /pm.\n\nBaca izin di halaman Discord sebelum menyetujui.\nKeluar: hapus gforce_match/discord_id.txt lalu muat ulang skrip.",
            "The script receives: User ID, name, avatar.\nIt never asks for your Discord password or token.\n\nStored on your device (gforce_match folder): ID, profile data, avatar image, recent players list.\n\nSent out: the code and ID to the GForce web server; your ID to other GForce players by /pm (invites, races, card sharing). The game server can see /pm.\n\nCheck the permissions on the Discord page before approving.\nSign out: delete gforce_match/discord_id.txt and reload the script.",
            "Script nhận: User ID, tên, avatar.\nScript không hỏi mật khẩu hay token Discord.\n\nLưu trên máy (thư mục gforce_match): ID, thông tin hồ sơ, ảnh avatar, danh sách người chơi gần đây.\n\nGửi đi: mã và ID tới web GForce; ID của bạn tới người chơi GForce khác qua /pm (mời đấu, đua, chia sẻ thẻ). Máy chủ game có thể đọc /pm.\n\nXem kỹ quyền trên trang Discord trước khi đồng ý.\nĐăng xuất: xoá gforce_match/discord_id.txt rồi nạp lại script.",
            "Natatanggap ng script: User ID, pangalan, avatar.\nHindi nito hinihingi ang password o token ng Discord.\n\nNaka-save sa device (folder na gforce_match): ID, profile, avatar, listahan ng recent na player.\n\nIpinapadala: code at ID sa web ng GForce; ang ID mo sa ibang GForce player sa /pm (imbita, karera, share ng card). Nakikita ng server ang /pm.\n\nBasahin ang permissions sa Discord page bago pumayag.\nMag-sign out: burahin ang gforce_match/discord_id.txt at i-reload ang script." })

        section("update", { "Cara memperbarui", "How to update", "Cách cập nhật GForce", "Paano mag-update" }, {
            "1. Keluar dari pertandingan.\n2. Muat ulang skrip atau masuk game lagi, lalu tekan Perbarui sekarang saat ditanya.\n3. Tunggu, skrip memuat ulang sendiri.\n\nFile lama disimpan sebagai .bak. Tertinggal 3 versi: battle dikunci.",
            "1. Leave any match.\n2. Reload the script or rejoin, then press Update now when asked.\n3. Wait; the script reloads itself.\n\nReplaced files are kept as .bak. 3 versions behind: battle is locked.",
            "1. Thoát trận đang đua.\n2. Nạp lại script hoặc vào lại game, bấm Cập nhật ngay khi được hỏi.\n3. Chờ tải xong, script tự nạp lại.\n\nFile cũ được giữ lại dạng .bak. Chậm 3 bản trở lên sẽ bị khoá battle.",
            "1. Umalis sa laban.\n2. I-reload ang script o pumasok ulit, tapos pindutin ang I-update ngayon kapag tinanong.\n3. Maghintay; kusang magre-reload ang script.\n\nNaka-save ang lumang file bilang .bak. 3 bersyon na huli: naka-lock ang battle." })

        imgui.Separator()
        if imgui.Button(tr({ "BUKA PEMBARUAN", "OPEN UPDATE TAB", "MỞ TAB CẬP NHẬT", "BUKSAN ANG UPDATE" }) .. "###help_goupdate", imgui.ImVec2(-1, 56)) then
            tab = "update"
        end
    end

    function PAGES.update()
        local U = Race.up
        imgui.TextWrapped(I18N.ui("update_version", U.BUILD, U.latest))
        if U.locked() then imgui.TextWrapped(I18N.ui("update_locked")) end
        if U.status ~= "" then imgui.TextWrapped(U.status) end
        local label = ({ "PERBARUI / PERBAIKI", "UPDATE / REPAIR", "CẬP NHẬT / SỬA LỖI", "I-UPDATE / AYUSIN" })[I18N.cur()]
        if not I18N.vn then label = I18N.strip(label) end
        if not U.busy and imgui.Button(label .. "###up_retry", imgui.ImVec2(-1, 56)) then U.check(true) end
        if U.log ~= "" then
            imgui.Separator()
            imgui.TextUnformatted(I18N.ui("update_news"))
            for line in (U.log .. "\n"):gmatch("(.-)\r?\n") do
                imgui.PushTextWrapPos(0)
                imgui.TextUnformatted(line)
                imgui.PopTextWrapPos()
            end
        end
    end

    function PAGES.race()
        local L = Race.L
        local name, n, c = Race.info()
        ui.race_width[0] = cfg.race_width
        Race.open = Race.open or {}
        local function T(s) if not I18N.vn then s = I18N.strip(s) end return s end
        -- nut: on = dang chon / nut chinh (to mau nhan)
        local function btn(label, id, w, h, on)
            if on then
                imgui.PushStyleColor(imgui.Col.Button, imgui.ImVec4(BLUE[1], BLUE[2], BLUE[3], 1))
                imgui.PushStyleColor(imgui.Col.Text, imgui.ImVec4(1, 1, 1, 1))
            end
            local hit = imgui.Button(label .. "###" .. id, imgui.ImVec2(w or -1, h or 52))
            if on then imgui.PopStyleColor(2) end
            return hit
        end
        local function half() return (imgui.GetContentRegionAvail().x - 8) / 2 end
        local function B(s, a, v, close, on, w, h)
            if btn(T(L(s)), "race_" .. a .. tostring(v), w, h, on) then
                Race.push(a, v)
                if close then menuOpen[0] = false; saveCfg() end
            end
        end
        local function head(s) imgui.Separator(); imgui.TextWrapped(T(L(s))) end
        -- muc dong / mo
        local function fold(key, title)
            imgui.Separator()
            if btn((Race.open[key] and "-  " or "+  ") .. T(L(title)), "fold_" .. key) then Race.open[key] = not Race.open[key] end
            return Race.open[key]
        end

        local sr = Race.srState()

        head("TRACK")
        imgui.TextWrapped(T(string.format(L("%s: %d điểm, %d clipping"), name, n, c)) .. "  [" .. (Race.isRaceTrack() and "RACE" or "DRIFT") .. "]")
        B("ĐỔI TRACK", "next", nil)
        local w = half()
        B("BÁO KẾT QUẢ", "report", nil, false, false, w)
        imgui.SameLine()
        B("DỪNG / XOÁ", "stop", "clear", false, false, w)
        if sr then B("RỜI CUỘC ĐUA", "srleave") end

        if fold("score", "CÀI ĐẶT CHẤM ĐIỂM") then
            slider("race_width", 4, 20, "%.0f"); slider("race_speed", 40, 160, "%.0f"); slider("race_angle", 25, 70, "%.0f")
            check("race_line"); check("race_prox")
        end
        if fold("room", "TUỲ CHỌN PHÒNG") then
            slider("sr_laps", 1, 10, "%.0f"); slider("sr_max", 2, 4, "%.0f"); check("sr_public"); check("sr_ghost")
        end

        imgui.Separator()
        if btn(T(L("NHẠC TRẬN ĐẤU")) .. "  >", "to_music") then hud.openTab = "music" end
        if fold("card", "THẺ VÀ NAMETAG") then
            Race.preview()          -- xem thu the doi thu trong luc chinh
            check("race_me"); check("race_opp")
            slider("race_mesize", 0.5, 1.6, "%.2f"); slider("race_fosize", 0.5, 1.6, "%.2f")
            check("race_tag"); check("race_others")
            if ui.race_tag[0] or ui.race_others[0] then
                slider("race_tagh", -0.8, 3.0, "%.2f"); slider("race_tagx", -20, 20, "%.0f")
            end
            if not ui.race_tag[0] then B("KÉO THẢ VỊ TRÍ THẺ", "layout", nil, true) end
        end
        if fold("discord", "AVATAR DISCORD") then
            imgui.TextWrapped(T(L(Race.discordId() and "Discord: đã đăng nhập" or "Discord: chưa đăng nhập")))
            if btn(T(L("ĐĂNG NHẬP DISCORD")), "dclogin") then Race.dcLogin() end
            check("race_share")
            B("CHIA SẺ THẺ", "share")
        end
        if fold("lb", "BẢNG XẾP HẠNG") then
            local st = Race.lbStats()
            local function fmt(sec)
                sec = sec or 0
                return string.format("%dh%02d", math.floor(sec / 3600), math.floor(sec % 3600 / 60))
            end
            imgui.TextWrapped(T(string.format(L("Của bạn  -  Drift %d/%d   Đua %d/%d   Highway %d/%d   |   Giờ chơi: %s"),
                st.dw or 0, (st.dw or 0) + (st.dl or 0) + (st.dd or 0),
                st.rw or 0, (st.rw or 0) + (st.rl or 0) + (st.rd or 0),
                st.hw or 0, (st.hw or 0) + (st.hl or 0) + (st.hd or 0), fmt(st.playtime))))
            if not Race.discordId() then
                imgui.TextWrapped(T(L("Đăng nhập Discord để thành tích được tính vào bảng xếp hạng chung")))
            end
            if btn(T(L("LÀM MỚI BẢNG XẾP HẠNG")), "lbrefresh") then Race.lbRefresh() end
            local top = Race.lbTop()
            if top.status ~= "" then imgui.TextWrapped(T(top.status)) end
            if top.rows then
                for i, r in ipairs(top.rows) do
                    imgui.TextWrapped(T(string.format(L("%d. %s  -  %d thắng  (%s)"), i, r.name,
                        (r.dw or 0) + (r.rw or 0) + (r.hw or 0), fmt(r.sec))))
                end
            end
        end
        imgui.Separator()
        B("GỠ KẸT XE", "unstuck", nil, true)
    end
    function PAGES.preset()
        if wide("p_gta4") then applyPreset({}) end
        if wide("p_center") then applyPreset({ tvehicle = true, height = 2.4, dist = 6.5 }) end
        if wide("p_high") then applyPreset({ tvehicle = true, height = 4.2, dist = 7.5 }) end
        if wide("p_low") then applyPreset({ tvehicle = true, height = 1.1, dist = 5.0, driftroll = 0.1 }) end
    end
    local ACCENTS = {
        { "Champagne", 0.79, 0.65, 0.40 }, { "GT Red", 0.80, 0.12, 0.14 },
        { "Racing Green", 0.16, 0.55, 0.34 }, { "Silver", 0.76, 0.78, 0.80 },
        { "Orange", 0.93, 0.48, 0.10 }, { "Purple", 0.52, 0.34, 0.76 },
    }
    local function swatches(list, kr, kg, kb, id)
        local w = (imgui.GetContentRegionAvail().x - 10) / 2
        for i, c in ipairs(list) do
            if i % 2 == 0 then imgui.SameLine() end
            if imgui.Button(c[1] .. "###" .. id .. i, imgui.ImVec2(w, 52)) then
                applyKeys({ [kr] = c[2], [kg] = c[3], [kb] = c[4] })
            end
        end
    end
    function PAGES.theme()
        imgui.TextDisabled(I18N.ui("hdr_accent"))
        swatches(ACCENTS, "accr", "accg", "accb", "acc")
        slider("accr", 0.0, 1.0, "%.2f")
        slider("accg", 0.0, 1.0, "%.2f")
        slider("accb", 0.0, 1.0, "%.2f")
    end
    function PAGES.language(dp)
        for i = 1, #I18N.langs do
            if button(I18N.langName(i) .. "###lang" .. i, -1, 56, i == I18N.cur(), dp) then
                cfg.lang = i
                ui.lang[0] = i
                saveCfg()
            end
        end
    end

    imgui.OnFrame(function() return menuOpen[0] end, guard("menu", function(self, dp)
        if fonts.menu then imgui.PushFont(fonts.menu); dp.font = true end
        if hud.openTab then tab = hud.openTab; hud.openTab = nil end
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local F = imgui.WindowFlags
        local dt = clamp(io.DeltaTime, 0, 0.1)
        if os.clock() - lastDraw > 0.25 then fade, held = 0, nil end   -- vua mo: hien dan nhu bang chinh
        lastDraw = os.clock()
        fade = fade + ((held and 0.25 or 1.0) - fade) * smooth(10.0, dt)
        heldNow = nil
        refreshUi()
        imgui.GetStyle().Alpha = fade
        for name, c in pairs(SHEET) do color(name, c, dp) end

        imgui.SetNextWindowPos(imgui.ImVec2(0, 0), imgui.Cond.Always)
        imgui.SetNextWindowSize(imgui.ImVec2(sw, sh), imgui.Cond.Always)
        imgui.Begin("##gf_sheet", menuOpen, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground + F.NoSavedSettings)
        dp.win = true
        local dl = imgui.GetWindowDrawList()
        local function V(x, y) return imgui.ImVec2(x, y) end
        local function fillRect(x, y, w, h, c, round)
            dl:AddRectFilled(V(x, y), V(x + w, y + h), C(c[1], c[2], c[3], (c[4] or 1) * fade), round)
        end
        fillRect(0, 0, sw, sh, { 0, 0, 0, 0.2 }, 0)

        local sub = Race.hubOk()       -- false = dang trong tran: hien them cot danh muc
        local x0 = sw * 0.045
        local W = sw * (sub and 0.68 or 0.8)     -- chua ben phai de xem xe / HUD
        local ty, th = sh * 0.04, sh * 0.1

        -- thanh tren
        fillRect(x0, ty, W, th, BAR, 10)
        local head = Race.art("driftcam_skins/menu_bg")     -- anh nen menu cu: lam dai tieu de
        if head then
            local keep = math.min(1, (th / W) / (414 / 736))
            dl:AddImage(head, V(x0, ty), V(x0 + W, ty + th), V(0, 0.55 - keep / 2), V(1, 0.55 + keep / 2), C(1, 1, 1, 0.38 * fade))
        end
        local tx = x0 + th * 0.35
        if sub then
            imgui.SetCursorScreenPos(V(x0 + 6, ty + 6))
            if tinted("<###back", th * 1.1, th - 12, BLUE, WHITE, dp) then
                menuOpen[0] = false; saveCfg(); Race.openHub(1)
            end
            tx = x0 + th * 1.4
        end
        local title = "G-FORCE"
        for _, t in ipairs(TABS) do
            if t[1] == tab then title = tabName(t) end
        end
        imgui.SetWindowFontScale(1.35)
        imgui.SetCursorScreenPos(V(tx, ty + (th - imgui.CalcTextSize(title).y) / 2))
        color("Text", WHITE, dp); imgui.TextUnformatted(title); popColors(1, dp)
        imgui.SetWindowFontScale(1.0)
        fillRect(tx, ty + th - 5, math.min(W * 0.3, th * 2), 5, YELLOW, 2)
        imgui.SetCursorScreenPos(V(x0 + W - th - 6, ty + 6))
        if tinted("X###close", th, th - 12, { 1, 1, 1, 0.1 }, WHITE, dp) then menuOpen[0] = false; saveCfg() end

        local by, bh = sh * 0.165, sh * 0.7
        local gap = sh * 0.014
        local group = 1
        for i, g in ipairs(GROUPS) do
            for _, id in ipairs(g[2]) do if id == tab then group = i end end
        end
        lastOf[group] = tab

        local function pick(id)
            if id == "maps" then menuOpen[0] = false; saveCfg(); MapSel.open()
            elseif id == "tune" then menuOpen[0] = false; saveCfg(); hud.tune.open()
            else tab = id end
        end

        -- cot trai: nhom
        local leftW = math.max(170, W * 0.24)
        imgui.SetCursorScreenPos(V(x0, by))
        color("ChildBg", BAR, dp)
        imgui.BeginChild("##gf_tabs", V(leftW, bh), true)
        dp.child = true
        for i, g in ipairs(GROUPS) do
            local on = i == group
            local iw = imgui.GetContentRegionAvail().x
            local h = math.min(72, (imgui.GetWindowHeight() - 24) / #GROUPS - imgui.GetStyle().ItemSpacing.y)
            if tinted(tabName({ "", g[1] }) .. "###grp" .. i, iw, h, on and YELLOW or PAPER, NAVY, dp) and not on then
                tab = lastOf[i] or g[2][1]
                if tab == "maps" or tab == "tune" then tab = g[2][1] end
            end
        end
        dp.child = false
        imgui.EndChild()
        popColors(1, dp)

        -- ben phai tren: cac muc trong nhom (toi da 3 nut moi hang)
        local px, pw = x0 + leftW + gap, W - leftW - gap
        local ids = GROUPS[group][2]
        local per = math.min(#ids, 3)
        local rows = math.ceil(#ids / per)
        local chipW, chipH = (pw - gap * (per - 1)) / per, sh * 0.072
        for i, id in ipairs(ids) do
            local col_, row = (i - 1) % per, math.floor((i - 1) / per)
            imgui.SetCursorScreenPos(V(px + col_ * (chipW + gap), by + row * (chipH + gap)))
            local on = id == tab
            if BY_ID[id] and tinted(tabName(BY_ID[id]) .. "###tab_" .. id, chipW, chipH, on and BLUE or PAPER, on and WHITE or NAVY, dp) then
                pick(id)
            end
        end
        local used = rows * (chipH + gap)
        by, bh = by + used, bh - used

        -- than trang: the giay (moi muc co vi tri cuon rieng)
        imgui.SetCursorScreenPos(V(px, by))
        imgui.BeginChild("##gf_page_" .. tab, V(pw, bh), true)
        dp.child = true
        PAGES[tab](dp)
        dp.child = false
        imgui.EndChild()
        readUi()

        -- thanh duoi
        local fy, fh = sh * 0.885, sh * 0.08
        fillRect(x0, fy, W, fh, BAR, 10)
        imgui.SetCursorScreenPos(V(x0 + 5, fy + 5))
        if tinted(I18N.lbl("reset_all"), W * 0.4, fh - 10, { 1, 1, 1, 0.1 }, WHITE, dp) then
            local keepLang = cfg.lang
            for k, v in pairs(DEFAULT) do cfg[k] = v end
            cfg.lang = keepLang
            syncUi()
        end
        imgui.SetCursorScreenPos(V(x0 + W * 0.6 - 5, fy + 5))
        if tinted(I18N.lbl("save_close"), W * 0.4, fh - 10, YELLOW, NAVY, dp) then
            menuOpen[0] = false
            saveCfg()
        end

        dp.win = false
        imgui.End()
        imgui.GetStyle().Alpha = 1.0      -- khong lam mo HUD / nut noi
        held = heldNow
        imgui.PopStyleColor(dp.col); dp.col = 0
        if dp.font then imgui.PopFont(); dp.font = false end
    end))
    end

    -- ===== nut menu noi (cho nguoi choi offline khong co khung chat) =====
    -- nho, trong suot, keo di cho khac duoc; cham 1 cai de mo menu. Luon hien ke ca khi di bo.
    -- nut FLYCAM noi: phia tren, giua khung chat va so tien
    local function moveBtn(b, key, px, py, d, sw, sh)
        local what, x, y = hud.drag(b, px, py, d, sw, sh)
        if x then
            cfg[key .. "_x"], cfg[key .. "_y"] = x, y
            if ui then ui[key .. "_x"][0], ui[key .. "_y"][0] = x, y end
            if what == "drop" then saveCfg() end
        end
        return what
    end
    local camfab = { held = false }
    imgui.OnFrame(function()
        return not menuOpen[0] and not Race.hubOpen() and not FlyCam.on and not hud.tune.isOpen() and not Intro.active() and not Street.isAfk()
    end, guard("camfab", function(self, dp)
        self.HideCursor = true
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local d = 64 * clamp(cfg.fabsize, 0.4, 2.5)
        -- co dinh, khong keo: cham tren dien thoai lam nut nhay ve goc (0,0) de len nut cua SA-MP
        local px, py = (sw - d) * clamp(cfg.cam_x, 0, 100) / 100, (sh - d) * clamp(cfg.cam_y, 0, 100) / 100
        imgui.SetNextWindowPos(imgui.ImVec2(px, py), imgui.Cond.Always, imgui.ImVec2(0, 0))
        imgui.SetNextWindowSize(imgui.ImVec2(d, d), imgui.Cond.Always)
        local flags = imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoScrollbar
            + imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoBackground
            + imgui.WindowFlags.NoFocusOnAppearing + imgui.WindowFlags.NoMove
        imgui.Begin("##gf_camfab", nil, flags)
        dp.win = true
        imgui.SetCursorPos(imgui.ImVec2(0, 0))
        imgui.InvisibleButton("##camfab", imgui.ImVec2(d, d))
        local active = imgui.IsItemActive()
        if moveBtn(camfab, "cam", px, py, d, sw, sh) == "click" then FlyCam.want = true end
        local wp = imgui.GetWindowPos()
        local dl = imgui.GetWindowDrawList()
        local a = active and 0.95 or clamp(cfg.cam_alpha, 0.1, 1.0)
        local cx, cy = wp.x + d / 2, wp.y + d / 2
        local white = C(1, 1, 1, math.min(1.0, a + 0.25))
        dl:AddCircleFilled(imgui.ImVec2(cx, cy), d / 2 - 2, C(cfg.accr * 0.78, cfg.accg * 0.78, cfg.accb * 0.78, a), 32)
        -- hinh may quay
        dl:AddRectFilled(imgui.ImVec2(cx - d * 0.24, cy - d * 0.13), imgui.ImVec2(cx + d * 0.08, cy + d * 0.15), white)
        dl:AddTriangleFilled(imgui.ImVec2(cx + d * 0.08, cy + d * 0.01), imgui.ImVec2(cx + d * 0.26, cy - d * 0.13), imgui.ImVec2(cx + d * 0.26, cy + d * 0.15), white)
        dp.win = false
        imgui.End()
    end))

    local fpfab = {}
    imgui.OnFrame(function()
        return st.inCar and not menuOpen[0] and not Race.hubOpen() and not FlyCam.on and not Intro.active() and not Street.isAfk()
    end, guard("fpfab", function(self, dp)
        self.HideCursor = true
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local d = 64 * clamp(cfg.fabsize, 0.4, 2.5)
        local px, py = (sw - d) * clamp(cfg.fpv_x, 0, 100) / 100, (sh - d) * clamp(cfg.fpv_y, 0, 100) / 100
        imgui.SetNextWindowPos(imgui.ImVec2(px, py), imgui.Cond.Always)
        imgui.SetNextWindowSize(imgui.ImVec2(d, d), imgui.Cond.Always)
        local W = imgui.WindowFlags
        imgui.Begin("##gf_fpfab", nil, W.NoTitleBar + W.NoResize + W.NoScrollbar + W.NoSavedSettings + W.NoBackground + W.NoFocusOnAppearing + W.NoMove)
        dp.win = true
        imgui.SetCursorPos(imgui.ImVec2(0, 0))
        imgui.InvisibleButton("##fpfab", imgui.ImVec2(d, d))
        local active = imgui.IsItemActive()
        if moveBtn(fpfab, "fpv", px, py, d, sw, sh) == "click" then
            cfg.fpv = not cfg.fpv
            if ui then ui.fpv[0] = cfg.fpv end
            saveCfg()
        end
        local wp, dl = imgui.GetWindowPos(), imgui.GetWindowDrawList()
        local a = active and 0.95 or clamp(cfg.cam_alpha, 0.1, 1.0)
        local cx, cy = wp.x + d / 2, wp.y + d / 2
        local on = cfg.fpv
        dl:AddCircleFilled(imgui.ImVec2(cx, cy), d / 2 - 2, on and C(1, 0.62, 0.1, a) or C(cfg.accr * 0.78, cfg.accg * 0.78, cfg.accb * 0.78, a), 32)
        local white = C(1, 1, 1, math.min(1.0, a + 0.25))     -- hinh vo lang
        dl:AddCircle(imgui.ImVec2(cx, cy), d * 0.25, white, 32, math.max(2, d * 0.06))
        dl:AddCircleFilled(imgui.ImVec2(cx, cy), d * 0.07, white)
        for _, v in ipairs({ { -0.25, 0 }, { 0.25, 0 }, { 0, 0.25 } }) do
            dl:AddLine(imgui.ImVec2(cx, cy), imgui.ImVec2(cx + d * v[1], cy + d * v[2]), white, math.max(2, d * 0.05))
        end
        dp.win = false
        imgui.End()
    end))

    local fab = {}
    imgui.OnFrame(function()
        return not menuOpen[0] and not Race.hubOpen() and not FlyCam.on and not (st.inCar and cfg.hud and cfg.fabhidecar) and not Intro.active() and not Street.isAfk()
    end, guard("fab", function(self, dp)
        self.HideCursor = true
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local d = 64 * clamp(cfg.fabsize, 0.4, 2.5)
        local px, py = (sw - d) * clamp(cfg.menu_x, 0, 100) / 100, (sh - d) * clamp(cfg.menu_y, 0, 100) / 100
        imgui.SetNextWindowPos(imgui.ImVec2(px, py), imgui.Cond.Always, imgui.ImVec2(0, 0))
        imgui.SetNextWindowSize(imgui.ImVec2(d, d), imgui.Cond.Always)
        local flags = imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoScrollbar
            + imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoBackground
            + imgui.WindowFlags.NoFocusOnAppearing + imgui.WindowFlags.NoMove
        imgui.Begin("##driftcam_fab", nil, flags)
        dp.win = true

        imgui.SetCursorPos(imgui.ImVec2(0, 0))
        imgui.InvisibleButton("##dcfab", imgui.ImVec2(d, d))
        local active = imgui.IsItemActive()
        if moveBtn(fab, "menu", px, py, d, sw, sh) == "click" then hud.openMain() end

        local wp = imgui.GetWindowPos()
        local dl = imgui.GetWindowDrawList()
        local a = active and 0.95 or clamp(cfg.fabalpha, 0.1, 1.0)
        local cx, cy = wp.x + d / 2, wp.y + d / 2
        dl:AddCircleFilled(imgui.ImVec2(cx, cy), d / 2 - 2, C(cfg.accr * 0.78, cfg.accg * 0.78, cfg.accb * 0.78, a), 32)
        local la = math.min(1.0, a + 0.25)
        local th = math.max(2, d * 0.065)
        local lx0, lx1 = cx - d * 0.2, cx + d * 0.2
        for _, k in ipairs({ -0.15, 0, 0.15 }) do
            dl:AddLine(imgui.ImVec2(lx0, cy + d * k), imgui.ImVec2(lx1, cy + d * k), C(1, 1, 1, la), th)
        end

        dp.win = false
        imgui.End()
    end))

    -- ===== nut emote noi + vong chon =====
    do
        local LIST = {
            { "DANCE 1", "DANCING", "dance_loop" },
            { "DANCE 2", "DANCING", "DAN_Loop_A" },
            { "DANCE 3", "DANCING", "dnce_M_a" },
            { "DANCE 4", "DANCING", "dnce_M_b" },
            { "DANCE 5", "DANCING", "dnce_M_c" },
            { "DANCE 6", "DANCING", "dnce_M_d" },
            { "DANCE 7", "DANCING", "dnce_M_e" },
            { "WAVE", "ON_LOOKERS", "wave_loop" },
            { "RAP 1", "RAPPING", "RAP_A_Loop" },
            { "RAP 2", "RAPPING", "RAP_B_Loop" },
            { "RAP 3", "RAPPING", "RAP_C_Loop" },
            { "CHANT", "RIOT", "RIOT_CHANT" },
            { "ANGRY", "RIOT", "RIOT_ANGRY" },
            { "PUNCH AIR", "RIOT", "RIOT_PUNCHES" },
            { "POINT", "ON_LOOKERS", "point_loop" },
            { "SHOUT", "ON_LOOKERS", "shout_01" },
            { "SIT", "BEACH", "ParkSit_M_loop" },
            { "LAY BACK", "BEACH", "Lay_Bac_Loop" },
            { "SUNBATHE", "BEACH", "bather" },
            { "LEAN", "SMOKING", "M_smklean_loop" },
            { "LOOK", "COP_AMBIENT", "Coplook_loop" },
            { "TAI CHI", "PARK", "Tai_Chi_Loop" },
            { "BOXING", "GYMNASIUM", "gym_shadowbox" },
            { "GANG SIGN", "GHANDS", "gsign1" },
            { "HANDS UP", "PED", "handsup" },
            { "LOOK UP", "ON_LOOKERS", "lkup_loop" },
            { "LOOK AROUND", "ON_LOOKERS", "lkaround_loop" },
            { "DEALER", "DEALER", "DEALER_IDLE" },
            { "SIT WAIT", "BEACH", "SitnWait_loop_W" },
            { "SIT CHAIR", "PED", "SEAT_idle" },
            { "CONSOLE", "CRIB", "PED_Console_Loop" },
            { "SOFA", "INT_HOUSE", "LOU_Loop" },
            { "RIOT SHOUT", "RIOT", "RIOT_shout" },
            { "THINK", "COP_AMBIENT", "Coplook_think" },
            { "SMOKE", "SMOKING", "M_smkstnd_loop" },
            { "INJURED", "SWEET", "Sweet_injuredloop" },
            { "GANG 2", "GHANDS", "gsign2" },
            { "GANG 3", "GHANDS", "gsign3" },
            { "GANG 4", "GHANDS", "gsign4" },
            { "GANG 5", "GHANDS", "gsign5" },
        }
        local E = { page = 0, open = false, t = 0, held = false, moved = 0, now = nil, req = 0 }

        local function onFoot() return not isCharInAnyCar(PLAYER_PED) end
        local function stop()
            E.req, E.now = E.req + 1, nil
            if onFoot() then clearCharTasks(PLAYER_PED) end
        end
        local function play(i)
            local em = LIST[i]
            E.req, E.now = E.req + 1, i
            local req = E.req
            lua_thread.create(function()
                requestAnimation(em[2])
                local tries = 0
                while not hasAnimationLoaded(em[2]) and tries < 100 do wait(20); tries = tries + 1 end
                if req ~= E.req then return end          -- da bam emote khac
                if tries >= 100 or not onFoot() then E.now = nil; return end
                taskPlayAnim(PLAYER_PED, em[3], em[2], 4.0, true, false, false, false, -1)
            end)
        end

        local function label(dl, x, y, str, a)
            local sz = imgui.CalcTextSize(str)
            dl:AddText(imgui.ImVec2(x - sz.x / 2, y - sz.y / 2), C(1, 1, 1, a), str)
        end
        -- mat cuoi nhay mat
        local function face(dl, cx, cy, r, a)
            local blink = (imgui.GetTime() % 3) < 0.15
            local white = C(1, 1, 1, a)
            for _, sx in ipairs({ -1, 1 }) do
                local ex, ey = cx + sx * r * 0.34, cy - r * 0.2
                if blink and sx == 1 then
                    dl:AddLine(imgui.ImVec2(ex - r * 0.13, ey), imgui.ImVec2(ex + r * 0.13, ey), white, r * 0.1)
                else
                    dl:AddCircleFilled(imgui.ImVec2(ex, ey), r * 0.11, white, 12)
                end
            end
            for i = 0, 7 do
                local a1, a2 = math.rad(25 + i * 16.25), math.rad(25 + (i + 1) * 16.25)
                dl:AddLine(imgui.ImVec2(cx + math.cos(a1) * r * 0.55, cy + math.sin(a1) * r * 0.55),
                    imgui.ImVec2(cx + math.cos(a2) * r * 0.55, cy + math.sin(a2) * r * 0.55), white, r * 0.11)
            end
        end
        local flags = function()
            return imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoScrollbar
                + imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoBackground
                + imgui.WindowFlags.NoFocusOnAppearing + imgui.WindowFlags.NoMove
        end

        imgui.OnFrame(function()
            local show = not menuOpen[0] and not Race.hubOpen() and not FlyCam.on and not st.inCar and not Intro.active() and not Street.isAfk()
            if not show then E.open = false end
            return show
        end, guard("emote", function(self, dp)
            self.HideCursor = true
            local io = imgui.GetIO()
            local sw, sh, t = io.DisplaySize.x, io.DisplaySize.y, imgui.GetTime()
            local d = 64 * clamp(cfg.fabsize, 0.4, 2.5)
            local px, py = (sw - d) * clamp(cfg.emo_x, 0, 100) / 100, (sh - d) * clamp(cfg.emo_y, 0, 100) / 100

            if E.open then
                imgui.SetNextWindowPos(imgui.ImVec2(0, 0), imgui.Cond.Always)
                imgui.SetNextWindowSize(imgui.ImVec2(sw, sh), imgui.Cond.Always)
                imgui.Begin("##gf_emotewheel", nil, flags())
                dp.win = true
                local dl = imgui.GetWindowDrawList()
                local k = clamp((t - E.t) / 0.25, 0, 1)
                dl:AddRectFilled(imgui.ImVec2(0, 0), imgui.ImVec2(sw, sh), C(0, 0, 0, 0.35 * k))
                local cx, cy, R, br = sw / 2, sh / 2, sh * 0.32, sh * 0.095
                local picked = false
                local function circle(id, x, y, r, text, on, a)
                    imgui.SetCursorScreenPos(imgui.ImVec2(x - r, y - r))
                    local click = imgui.InvisibleButton("##em" .. id, imgui.ImVec2(r * 2, r * 2))
                    if imgui.IsItemActive() then r = r * 0.92 end
                    local col = on and C(1, 0.76, 0.2, 0.95 * a) or C(0.08, 0.1, 0.16, 0.92 * a)
                    dl:AddCircleFilled(imgui.ImVec2(x, y), r, col, 40)
                    if on then dl:AddCircleFilled(imgui.ImVec2(x, y), r * (1.12 + 0.08 * math.sin(t * 5)), C(1, 0.76, 0.2, 0.2 * a), 40) end
                    label(dl, x, y, text, a)
                    return click
                end
                local pages = math.ceil(#LIST / 8)
                for slot = 1, 8 do
                    local i = E.page * 8 + slot
                    if not LIST[i] then break end
                    local u = clamp((t - E.t - (slot - 1) * 0.03) / 0.35, 0, 1) - 1
                    local pop = 1 + u * u * (2.4 * u + 1.4)
                    local ang = (slot - 1) / 8 * math.pi * 2 - math.pi / 2
                    if circle(i, cx + math.cos(ang) * R * pop, cy + math.sin(ang) * R * pop, br * pop + 1, LIST[i][1], E.now == i, k) then
                        play(i); picked = true
                    end
                end
                if circle("stop", cx, cy, br, "STOP", false, k) then stop(); picked = true end
                local turn = 0
                if circle("prev", cx - R - br * 2.4, cy, br * 0.8, "<", false, k) then turn = -1 end
                if circle("next", cx + R + br * 2.4, cy, br * 0.8, ">", false, k) then turn = 1 end
                if turn ~= 0 then E.page, E.t = (E.page + turn) % pages, t end
                label(dl, cx, cy + br * 1.45, (E.page + 1) .. "/" .. pages, k)
                -- cham ra ngoai thi dong
                if picked or (t - E.t > 0.2 and imgui.IsMouseClicked(0) and not imgui.IsAnyItemHovered()) then E.open = false end
                dp.win = false
                imgui.End()
                return
            end

            imgui.SetNextWindowPos(imgui.ImVec2(px, py), imgui.Cond.Always)
            imgui.SetNextWindowSize(imgui.ImVec2(d, d), imgui.Cond.Always)
            imgui.Begin("##gf_emote", nil, flags())
            dp.win = true
            imgui.SetCursorPos(imgui.ImVec2(0, 0))
            imgui.InvisibleButton("##gfemobtn", imgui.ImVec2(d, d))
            local active = imgui.IsItemActive()
            if moveBtn(E, "emo", px, py, d, sw, sh) == "click" then E.open, E.t = true, t end
            local wp = imgui.GetWindowPos()
            local dl = imgui.GetWindowDrawList()
            local cx, cy = wp.x + d / 2, wp.y + d / 2
            local a = (active or E.now) and 0.95 or clamp(cfg.emo_alpha, 0.1, 1.0)
            local r = d * (active and 0.36 or 0.39 + 0.012 * math.sin(t * 3))
            local wave = (t * (E.now and 1.4 or 0.6)) % 1          -- vong song lan ra
            dl:AddCircleFilled(imgui.ImVec2(cx, cy), r + (d / 2 - r) * wave, C(1, 0.76, 0.2, 0.35 * (1 - wave) * a), 40)
            dl:AddCircleFilled(imgui.ImVec2(cx, cy), r, C(0.95, 0.6, 0.1, a), 40)
            face(dl, cx, cy + (E.now and math.sin(t * 8) * d * 0.03 or 0), r, a)
            dp.win = false
            imgui.End()
        end))
    end

    local REACT = { "boring", "nice", "great", "awesome", "insane" }   -- 5 muc phan ung, tu thap den cao
    local IMG_NAMES = { "wheel", "indicator", "angle_bg", "angle_fill", "boring", "nice", "great", "awesome", "insane", "hud_bg" }
    -- ten file chap nhan (khong phan biet hoa thuong, bo dau _ - cach, duoi png/jpg/jpeg/webp)
    local IMG_ALIASES = {
        wheel      = { "wheel", "steering", "steeringwheel", "steer", "volang" },
        indicator  = { "indicator", "needle", "pointer", "marker", "kim" },
        angle_bg   = { "anglebg", "barbg", "angleback", "bar" },
        angle_fill = { "anglefill", "barfill", "fill" },
        boring = { "boring" }, nice = { "nice" }, great = { "great" },
        awesome = { "awesome" }, insane = { "insane" },
        hud_bg = { "hudbg", "hudbackground" },
    }
    local function normName(n)
        n = n:lower():gsub("%.[%w]+$", ""):gsub("[%s_%-]", "")
        return n
    end
    local function listDir(dir)
        local names = {}
        local ok, lfs = pcall(require, "lfs")
        if ok and lfs then
            pcall(function()
                for e in lfs.dir(dir) do
                    if e ~= "." and e ~= ".." then names[#names + 1] = e end
                end
            end)
        end
        return names
    end
    local function fileExists(path)
        local f = io.open(path, "rb")
        if f then f:close(); return true end
        return false
    end
    -- doc kich thuoc PNG tu header (khong can API cua mimgui)
    local function pngSize(path)
        local f = io.open(path, "rb")
        if not f then return nil end
        local d = f:read(24); f:close()
        if not d or #d < 24 or d:sub(2, 4) ~= "PNG" then return nil end
        local b = { d:byte(17, 24) }
        return b[1] * 16777216 + b[2] * 65536 + b[3] * 256 + b[4],
               b[5] * 16777216 + b[6] * 65536 + b[7] * 256 + b[8]
    end
    -- Bo nho dem: moi file anh chi nap 1 lan, doi skin qua lai dung lai texture cu.
    -- Khong goi ReleaseTexture (giai phong nham lam HUD hien anh rac).
    local texCache, oldTex = {}, {}
    local function fileSig(path)      -- kich thuoc + dau/cuoi file: anh bi thay thi nap lai
        local f = io.open(path, "rb")
        if not f then return "" end
        local head = f:read(64) or ""
        local size = f:seek("end") or 0
        f:seek("set", math.max(0, size - 64))
        local tail = f:read(64) or ""
        f:close()
        return size .. head .. tail
    end
    local function forgetTextures()   -- chi khi bam nut tai lai (texture bi hong)
        for _, e in pairs(texCache) do oldTex[#oldTex + 1] = e.tex end
        texCache = {}
    end
    local function newTex(path)
        if imgui.CreateTextureFromFile then
            return pcall(imgui.CreateTextureFromFile, path)
        elseif imgui.CreateTextureFromFileInMemory then
            local f = io.open(path, "rb")
            if not f then return false, "khong mo duoc file" end
            local data = f:read("*a"); f:close()
            return pcall(imgui.CreateTextureFromFileInMemory, data, #data)
        end
        return false, "mimgui khong co CreateTextureFromFile"
    end

    local function createTex(path)
        local sig, e = fileSig(path), texCache[path]
        if e and e.sig == sig then return true, e.tex end
        local ok, tex = newTex(path)
        if ok and tex then
            if e then oldTex[#oldTex + 1] = e.tex end
            texCache[path] = { sig = sig, tex = tex }
        end
        return ok, tex
    end

    -- phai goi trong OnFrame (luong render). Anh thieu -> tu dong dung ban ve vector.
    local function loadTextures()
        for _, n in ipairs(IMG_NAMES) do
            skin.tex[n] = nil
        end
        skin.msg, skin.count, skin.report = nil, 0, nil
        skin.size = {}
        if skin.name == "default" then return end

        local dir = skinDir(skin.name)
        local files = listDir(dir)
        local rep_ = {}
        local loaded, missing, failed = {}, {}, {}

        if #files == 0 then
            -- khong liet ke duoc (thieu lfs hoac sai thu muc): thu doan ten file
            for _, n in ipairs(IMG_NAMES) do
                for _, ext in ipairs({ ".png", ".PNG", ".jpg", ".jpeg" }) do
                    if fileExists(dir .. n .. ext) then files[#files + 1] = n .. ext end
                end
            end
        end

        for _, n in ipairs(IMG_NAMES) do
            local found
            for _, alias in ipairs(IMG_ALIASES[n]) do
                for _, fn in ipairs(files) do
                    if normName(fn) == alias and fn:lower():match("%.(%w+)$") ~= "cfg" then found = fn; break end
                end
                if found then break end
            end
            if not found then
                missing[#missing + 1] = n
            else
                local ok, tex = createTex(dir .. found)
                if ok and tex then
                    skin.tex[n] = tex
                    skin.count = skin.count + 1
                    local iw, ih = pngSize(dir .. found)
                    if iw and ih and iw > 0 and ih > 0 then skin.size[n] = { iw, ih } end
                    loaded[#loaded + 1] = n .. "=" .. found
                else
                    failed[#failed + 1] = n .. " (" .. found .. "): " .. tostring(tex)
                end
            end
        end

        rep_[#rep_ + 1] = I18N.chat("sk_loaded", skin.name, skin.count, #IMG_NAMES)
        if #files == 0 then
            rep_[#rep_ + 1] = I18N.chat("sk_nodir", dir)
        else
            rep_[#rep_ + 1] = I18N.chat("sk_files", table.concat(files, ", "))
        end
        if #failed > 0 then rep_[#rep_ + 1] = I18N.chat("sk_err", table.concat(failed, "; ")) end
        if #missing > 0 and #files > 0 then
            rep_[#rep_ + 1] = I18N.chat("sk_missing", table.concat(missing, ", "))
            rep_[#rep_ + 1] = I18N.chat("sk_names")
        end
        if skin.count == 0 then skin.msg = rep_[2] or rep_[1] end
        if #failed > 0 then skin.msg = failed[1] end
        skin.report = rep_
        skin.L = loadLayout(skin.name)
    end

    local function doReload()
        skin.reload = false
        if skin.force then skin.force = false; forgetTextures() end
        skin.L = loadLayout(skin.name)
        loadTextures()
    end

    -- ===== danh sach skin: banner + logo + ten/tac gia (skin_banner, skin_logo, skin.cfg) =====
    local skinList = { items = {}, dirty = true }

    local function dispText(s)
        s = tostring(s or "")
        if not I18N.vn then s = I18N.strip(s) end
        if not s:find("[\128-\255]") then s = s:upper() end
        return s
    end
    local function isDir(path)
        local ok, lfs = pcall(require, "lfs")
        if ok and lfs and lfs.attributes then
            local okk, m = pcall(lfs.attributes, path, "mode")
            if okk and m then return m == "directory" end
        end
        return true
    end
    local function releaseItem(it)
        it.logo, it.banner = nil, nil
    end
    local function scanSkins()
        skinList.dirty = false
        for _, it in ipairs(skinList.items) do releaseItem(it) end
        local items = { { name = "default", title = "Default", author = "G-FORCE", loaded = true } }
        local names = {}
        for _, e in ipairs(listDir(skinBase())) do
            if e:match("^[%w_%-]+$") and e ~= "default" and isDir(skinBase() .. e) then names[#names + 1] = e end
        end
        if #names == 0 then      -- khong co lfs: doc danh sach tu driftcam_skins/list.txt (moi dong 1 ten folder)
            pcall(function()
                local f = io.open(skinBase() .. "list.txt", "r")
                if not f then return end
                for line in f:lines() do
                    local n = line:match("^%s*([%w_%-]+)%s*$")
                    if n and n ~= "default" then names[#names + 1] = n end
                end
                f:close()
            end)
        end
        table.sort(names, function(x, y) return x:lower() < y:lower() end)
        for _, n in ipairs(names) do items[#items + 1] = { name = n, loaded = false } end
        skinList.items = items
    end
    local function loadSkinItem(it)
        it.loaded = true
        local meta = readMeta(it.name)
        it.title = meta.name or it.name
        it.author = meta.author or ""
        local dir = skinDir(it.name)
        local files = listDir(dir)
        local function pick(aliases, guess)
            for _, al in ipairs(aliases) do
                for _, fn in ipairs(files) do
                    if normName(fn) == al and fn:lower():match("%.(%w+)$") ~= "cfg" then return fn end
                end
            end
            if #files == 0 then
                for _, ext in ipairs({ ".png", ".PNG", ".jpg", ".jpeg", ".webp" }) do
                    if fileExists(dir .. guess .. ext) then return guess .. ext end
                end
            end
        end
        local lf = pick({ "skinlogo", "logo", "thumbnail", "thumb" }, "skin_logo")
        local bf = pick({ "skinbanner", "banner" }, "skin_banner")
        if lf then
            local ok, t = createTex(dir .. lf)
            if ok and t then
                it.logo = t
                local w, h = pngSize(dir .. lf)
                if w and h and h > 0 then it.lsz = { w, h } end
            end
        end
        if bf then
            local ok, t = createTex(dir .. bf)
            if ok and t then
                it.banner = t
                local w, h = pngSize(dir .. bf)
                if w and h and h > 0 then it.bsz = { w, h } end
            end
        end
    end

    -- crop kieu "cover": lap day khung ti le `target` ma khong meo anh
    local function coverUV(sz, target)
        if not sz then return 0, 0, 1, 1 end
        local ar = sz[1] / sz[2]
        if ar > target then
            local k = target / ar
            return (1 - k) / 2, 0, (1 + k) / 2, 1
        end
        local k = ar / target
        return 0, (1 - k) / 2, 1, (1 + k) / 2
    end

    -- chu trang vien den (nhu mau banner)
    local OUT8 = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 }, { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } }
    local function outlineText(dl, txt, x, y, size, ot, maxw)
        if txt == "" then return end
        imgui.SetWindowFontScale(1.0)
        local base = imgui.GetFontSize()
        if base <= 0 then base = 24 end
        local scale = size / base
        imgui.SetWindowFontScale(scale)
        if maxw then
            local tw = imgui.CalcTextSize(txt).x
            if tw > maxw and tw > 0 then
                scale = scale * maxw / tw
                imgui.SetWindowFontScale(scale)
            end
        end
        local black, white = C(0, 0, 0, 1), C(1, 1, 1, 1)
        for _, o in ipairs(OUT8) do
            dl:AddText(imgui.ImVec2(x + o[1] * ot, y + o[2] * ot), black, txt)
        end
        dl:AddText(imgui.ImVec2(x, y), white, txt)
        imgui.SetWindowFontScale(1.0)
    end

    -- 1 muc skin: banner ti le 4:1, logo vuong ben trai, ten + "BY tac gia" ben phai
    local function drawSkinItem(it, w)
        local h = w / 4
        local pos = imgui.GetCursorScreenPos()
        local clicked = imgui.InvisibleButton("##skin_" .. it.name, imgui.ImVec2(w, h))
        local pressed = imgui.IsItemActive()
        local dl = imgui.GetWindowDrawList()
        local a = pos
        local b = imgui.ImVec2(pos.x + w, pos.y + h)
        local WH = C(1, 1, 1, 1)

        if it.banner then
            local u0, v0, u1, v1 = coverUV(it.bsz, 4)
            pcall(dl.AddImage, dl, it.banner, a, b, imgui.ImVec2(u0, v0), imgui.ImVec2(u1, v1), WH)
        else
            dl:AddRectFilled(a, b, C(0.11, 0.11, 0.12, 1), 6)
        end

        local ls = h * 0.8125
        local la = imgui.ImVec2(pos.x + w * 0.0258, pos.y + h * 0.072)
        local lb = imgui.ImVec2(la.x + ls, la.y + ls)
        local title = dispText(it.title or it.name)
        if it.logo then
            local u0, v0, u1, v1 = coverUV(it.lsz, 1)
            pcall(dl.AddImage, dl, it.logo, la, lb, imgui.ImVec2(u0, v0), imgui.ImVec2(u1, v1), WH)
        else
            dl:AddRectFilled(la, lb, C(0, 0, 0, 1))
            local ch = title:match("^[%z\1-\127\194-\244][\128-\191]*") or "?"
            outlineText(dl, ch, la.x + ls * 0.32, la.y + ls * 0.18, ls * 0.6, math.max(1, h * 0.008))
        end

        local tx = pos.x + w * 0.246
        local maxw = (pos.x + w) - tx - w * 0.02
        local ot = math.max(1, h * 0.008)
        outlineText(dl, title, tx, pos.y + h * 0.094, h * 0.24, ot, maxw)
        if it.author and it.author ~= "" then
            outlineText(dl, "BY " .. dispText(it.author), tx + w * 0.004, pos.y + h * 0.35, h * 0.21, ot, maxw)
        end

        if pressed then dl:AddRectFilled(a, b, C(1, 1, 1, 0.15)) end
        if it.name == skin.name then
            pcall(dl.AddRect, dl, imgui.ImVec2(a.x + 2, a.y + 2), imgui.ImVec2(b.x - 2, b.y - 2), C(cfg.accr, cfg.accg, cfg.accb, 1), 0, 0, 5)
        end
        return clicked
    end

    drawSkinList = function()
        if skinList.dirty or skin.rescan then
            skin.rescan = false
            scanSkins()
        end
        for _, it in ipairs(skinList.items) do      -- nap thumbnail dan dan: 1 skin / frame
            if not it.loaded then loadSkinItem(it); break end
        end
        local w = imgui.GetContentRegionAvail().x
        for _, it in ipairs(skinList.items) do
            if drawSkinItem(it, w) and skin.name ~= it.name then
                skin.name = it.name
                skin.reload = true
                saveCfg()
            end
        end
        if #skinList.items <= 1 then
            imgui.TextWrapped(I18N.ui("skin_empty"))
            imgui.TextWrapped(skinBase())
        end
    end

    -- nap skin ke ca khi dang di bo (HUD chi ve khi ngoi trong xe)
    imgui.OnFrame(function() return skin.reload end, guard("skin", function(self, dp)
        self.HideCursor = true
        doReload()
    end))

    imgui.OnFrame(function() return (hud.reactMove or (hud.visible and cfg.hud and cfg.reactshow)) and not Intro.active() and not Street.isAfk() end, guard("react", function(self, dp)
        self.HideCursor = not (menuOpen[0] or hud.reactMove)
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local L = skin.L or LAYOUT_DEFAULT
        local ang, lvl = math.abs(st.slip), 5
        if ang < L.t1 then lvl = 1 elseif ang < L.t2 then lvl = 2
        elseif ang < L.t3 then lvl = 3 elseif ang < L.t4 then lvl = 4 end
        st.reactLvl = lvl
        local name = REACT[lvl]
        local side = 220 * clamp(cfg.react_size, 0.4, 4.0)
        local x, y = cfg.reactx, cfg.reacty
        if x < 0 or y < 0 then x, y = sw * 0.03, sh * 0.42 end
        x, y = clamp(x, 0, math.max(0, sw - side)), clamp(y, 0, math.max(0, sh - side))
        local F = imgui.WindowFlags
        local flags = F.NoTitleBar + F.NoResize + F.NoScrollbar + F.NoMove + F.NoSavedSettings + F.NoBackground + F.NoFocusOnAppearing
        if cfg.reactlock and not hud.reactMove then flags = flags + F.NoInputs end
        imgui.SetNextWindowPos(imgui.ImVec2(x, y), imgui.Cond.Always)
        imgui.SetNextWindowSize(imgui.ImVec2(side, side), imgui.Cond.Always)
        imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, imgui.ImVec2(0, 0))
        imgui.Begin("##gf_react", nil, flags)
        dp.win = true
        local dl = imgui.GetWindowDrawList()
        local a, b = imgui.ImVec2(x, y), imgui.ImVec2(x + side, y + side)
        if cfg.reactbox then
            dl:AddRectFilled(a, b, C(0.02, 0.03, 0.05, cfg.hud_alpha), 8)
            dl:AddRect(a, b, C(cfg.bd_r, cfg.bd_g, cfg.bd_b, 1), 8, 15, 3)
        end
        if skin.tex[name] then
            local sz, dw, dh = skin.size and skin.size[name], side - 12, side - 12
            if sz then
                local k = math.min(dw / sz[1], dh / sz[2])
                dw, dh = sz[1] * k, sz[2] * k
            end
            local ix, iy = x + (side - dw) / 2, y + (side - dh) / 2
            pcall(dl.AddImage, dl, skin.tex[name], imgui.ImVec2(ix, iy), imgui.ImVec2(ix + dw, iy + dh))
        else
            imgui.SetCursorPos(imgui.ImVec2(12, side / 2 - 10))
            imgui.Text(name:upper())          -- skin chua co anh
        end
        if hud.reactMove or not cfg.reactlock then
            if hud.reactMove then dl:AddRect(a, b, C(cfg.bd_r, cfg.bd_g, cfg.bd_b, 1), 8, 15, 4) end
            imgui.SetCursorPos(imgui.ImVec2(0, 0))
            imgui.InvisibleButton("##react_drag", imgui.ImVec2(side, side))
            if imgui.IsItemActive() then
                local m = io.MousePos   -- keo theo vi tri ngon tay, khong bi nhay
                if not hud.grab then hud.grab = { x = m.x - x, y = m.y - y } end
                cfg.reactx = clamp(m.x - hud.grab.x, 0, math.max(0, sw - side))
                cfg.reacty = clamp(m.y - hud.grab.y, 0, math.max(0, sh - side))
                hud.dirty = true
            else
                hud.grab = nil
            end
        end
        dp.win = false
        imgui.End()
        if hud.reactMove then
            imgui.SetNextWindowPos(imgui.ImVec2(sw * 0.4, sh * 0.8), imgui.Cond.Always)
            imgui.SetNextWindowSize(imgui.ImVec2(sw * 0.2, sh * 0.1), imgui.Cond.Always)
            imgui.Begin("##gf_react_done", nil, F.NoTitleBar + F.NoResize + F.NoScrollbar + F.NoMove + F.NoSavedSettings + F.NoBackground)
            dp.win = true
            if imgui.Button(I18N.lbl("react_done"), imgui.ImVec2(sw * 0.2, sh * 0.1)) then
                hud.reactMove, hud.grab, hud.dirty = false, nil, true
            end
            dp.win = false
            imgui.End()
        end
        imgui.PopStyleVar()
    end))

    imgui.OnFrame(function() return hud.visible and cfg.hud and not Race.hubOpen() and not Intro.active() and not Street.isAfk() end, guard("hud", function(self, dp)
        if skin.reload then doReload() end
        local tex = skin.tex
        local L = { w = 460, h = 150, btn_x = 8 + cfg.hm_x, btn_y = 34 + cfg.hm_y, btn_w = 36, btn_h = 28 }
        local fa = cfg.hud_fga
        local TXT = imgui.ImVec4(cfg.hud_tr, cfg.hud_tg, cfg.hud_tb, fa)
        local DK = imgui.ImVec4(cfg.hud_tr, cfg.hud_tg, cfg.hud_tb, 0.65 * fa)
        -- doi sang cum dong ho: dat lai vi tri cu mot lan
        if cfg.hudv ~= 3 then cfg.hudx, cfg.hudy, cfg.hudv, hud.dirty, hud.resetPos = -1, -1, 3, true, true end
        self.HideCursor = not menuOpen[0]
        local io = imgui.GetIO()
        local sw, sh = io.DisplaySize.x, io.DisplaySize.y
        local sc = clamp(cfg.hudscale, 0.3, 3.0)
        local W, H = L.w * sc, L.h * sc
        local dbgLines = cfg.debug and 5 or 0
        local winH = H + dbgLines * 20 * sc

        local cond = imgui.Cond.FirstUseEver
        local px, py = cfg.hudx, cfg.hudy
        if px < 0 or py < 0 then px, py = sw * 0.73 - W, sh - H - 12 end
        if hud.resetPos then cond = imgui.Cond.Always; hud.resetPos = false end
        imgui.SetNextWindowPos(imgui.ImVec2(px, py), cond, imgui.ImVec2(0, 0))
        imgui.SetNextWindowSize(imgui.ImVec2(W, winH), imgui.Cond.Always)

        local flags = imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoScrollbar
            + imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoBackground + imgui.WindowFlags.NoFocusOnAppearing
        if cfg.hudlock then flags = flags + imgui.WindowFlags.NoMove end

        imgui.Begin("##driftcam_hud", nil, flags)
        dp.win = true

        local wp = imgui.GetWindowPos()
        if math.abs(wp.x - cfg.hudx) > 0.5 or math.abs(wp.y - cfg.hudy) > 0.5 then
            cfg.hudx, cfg.hudy = wp.x, wp.y
            hud.dirty = true
        end
        local dl = imgui.GetWindowDrawList()
        pcall(dl.PushClipRectFullScreen, dl)
        local function P(x, y) return imgui.ImVec2(wp.x + x * sc, wp.y + y * sc) end
        -- Chu: font TTF 128px, thu nho bang SetWindowFontScale -> sac net moi kich thuoc
        local hudFont = fonts.hud
        local function T(txt, x, y, px_, color, center)
            local size = px_ * sc
            if hudFont then imgui.PushFont(hudFont) end
            imgui.SetWindowFontScale(1.0)
            local base = imgui.GetFontSize()
            imgui.SetWindowFontScale(size / base)
            local x0 = x * sc
            if center then x0 = x0 - imgui.CalcTextSize(txt).x / 2 end
            imgui.SetCursorPos(imgui.ImVec2(x0, y * sc))
            imgui.PushStyleColor(imgui.Col.Text, color)
            dp.col = dp.col + 1
            imgui.Text(txt)
            imgui.PopStyleColor()
            dp.col = dp.col - 1
            imgui.SetWindowFontScale(1.0)
            if hudFont then imgui.PopFont() end
        end

        local WHITE32 = C(1, 1, 1, 1)
        local function skinFail(name, err)
            tex[name] = nil
            skin.msg = name .. ": " .. tostring(err)
            print("[G-FORCE] skin loi " .. skin.msg)
        end
        -- ve anh (toa do thiet ke), uv tuy chon
        local function drawImage(name, ax, ay, bx, by, u0, v0, u1, v1, col)
            local ok, err = pcall(dl.AddImage, dl, tex[name], P(ax, ay), P(bx, by),
                imgui.ImVec2(u0, v0), imgui.ImVec2(u1, v1), col)
            if not ok then skinFail(name, err) end
        end
        -- ve anh quay quanh (cx, cy); hinh chu nhat (x0,y0)-(x1,y1) tinh tu tam
        local function drawRotated(name, cx_, cy_, x0, y0, x1, y1, ang, col)
            local ca, sa = math.cos(ang), math.sin(ang)
            local c = { { x0, y0 }, { x1, y0 }, { x1, y1 }, { x0, y1 } }
            local q = {}
            for i, pt in ipairs(c) do
                q[i] = P(cx_ + pt[1] * ca - pt[2] * sa, cy_ + pt[1] * sa + pt[2] * ca)
            end
            local ok, err = pcall(dl.AddImageQuad, dl, tex[name], q[1], q[2], q[3], q[4],
                imgui.ImVec2(0, 0), imgui.ImVec2(1, 0), imgui.ImVec2(1, 1), imgui.ImVec2(0, 1), col)
            if not ok then skinFail(name, err) end
        end

        -- bang dong ho chu nhat (toa do thiet ke 460 x 150)
        do
            local bg = cfg.hud_alpha
            local drawn = tex.hud_bg and pcall(dl.AddImage, dl, tex.hud_bg, P(0, 0), P(460, 150),
                imgui.ImVec2(0, 0), imgui.ImVec2(1, 1), C(1, 1, 1, bg))
            if not drawn then
                dl:AddRectFilled(P(0, 0), P(460, 150), C(0.02, 0.03, 0.05, bg), 6 * sc)
                dl:AddRectFilled(P(0, 0), P(460, 3), C(cfg.bd_r, cfg.bd_g, cfg.bd_b, bg), 2 * sc)
            end
            local function box(x0, y0, x1, y1, r, g, b, a) dl:AddRectFilled(P(x0, y0), P(x1, y1), C(r, g, b, a * fa), 2 * sc) end
            local N, frac = 32, clamp(hud.kmh / 240, 0, 1)
            for i = 0, N - 1 do
                local x, y = 14 + i * 13.6 + cfg.ht_x, 11 + cfg.ht_y
                local on, red = i / N < frac, i >= N * 0.8
                if red then box(x, y, x + 10, y + 14, 1, 0.2, 0.2, on and 1 or 0.3)
                elseif on then box(x, y, x + 10, y + 14, 0.2, 1, 0.65, 1)
                else box(x, y, x + 10, y + 14, 1, 1, 1, 0.16) end
            end
            T(tostring(hud.gear), 90 + cfg.hg_x, 40 + cfg.hg_y, 64, TXT, true)
            T("GEAR", 90 + cfg.hg_x, 104 + cfg.hg_y, 14, DK, true)
            T(string.format("%d", math.floor(hud.kmh + 0.5)), 230 + cfg.hs_x, 32 + cfg.hs_y, 76, TXT, true)
            T("KM/H", 230 + cfg.hs_x, 108 + cfg.hs_y, 16, DK, true)
            T(string.format("%d", math.floor(math.abs(st.slip))), 382 + cfg.ha_x, 46 + cfg.ha_y, 50, TXT, true)
            T("ANGLE", 382 + cfg.ha_x, 104 + cfg.ha_y, 14, DK, true)
            local mx, my = 230 + cfg.hb_x, 132 + cfg.hb_y
            local fill = clamp(st.slip / 90, -1, 1) * 210
            box(mx - 210, my, mx + 210, my + 7, 1, 1, 1, 0.18)
            box(mx + math.min(0, fill), my, mx + math.max(0, fill), my + 7, 1, 0.6, 0.15, 1)
            box(mx - 1, my - 3, mx + 1, my + 10, 1, 1, 1, 0.9)
        end

        -- 5. nut mo cai dat (tu ve, khong dung font scale)
        do
            local bw, bh = L.btn_w * sc, L.btn_h * sc
            imgui.SetCursorPos(imgui.ImVec2(L.btn_x * sc, L.btn_y * sc))
            if imgui.InvisibleButton("##dcmenu", imgui.ImVec2(bw, bh)) then hud.openMain() end
            local a0 = imgui.ImVec2(wp.x + L.btn_x * sc, wp.y + L.btn_y * sc)
            local a1 = imgui.ImVec2(a0.x + bw, a0.y + bh)
            local pressed = imgui.IsItemActive()
            dl:AddRectFilled(a0, a1, C(cfg.accr * 0.78, cfg.accg * 0.78, cfg.accb * 0.78, pressed and 1.0 or 0.85), 4 * sc)
            local lx0, lx1 = a0.x + bw * 0.25, a0.x + bw * 0.75
            local my = a0.y + bh / 2
            local th = math.max(2, 3 * sc)
            dl:AddLine(imgui.ImVec2(lx0, my - bh * 0.14), imgui.ImVec2(lx1, my - bh * 0.14), C(1, 1, 1, 1), th)
            dl:AddLine(imgui.ImVec2(lx0, my + bh * 0.14), imgui.ImVec2(lx1, my + bh * 0.14), C(1, 1, 1, 1), th)
        end

        -- 5b. tay nam doi kich thuoc (goc duoi-phai): keo de phong to / thu nho ca HUD + texture
        if not cfg.hudlock then
            local g = 64
            imgui.SetCursorPos(imgui.ImVec2(W - g, H - g))
            imgui.InvisibleButton("##dcgrip", imgui.ImVec2(g, g))
            local active = imgui.IsItemActive()
            if active then
                local d = imgui.GetIO().MouseDelta
                local dd = (d.x + d.y * (L.w / L.h)) / 2
                if dd ~= 0 then
                    cfg.hudscale = clamp(cfg.hudscale + dd / L.w, 0.3, 3.0)
                    if ui and ui.hudscale then ui.hudscale[0] = cfg.hudscale end
                    hud.dirty = true
                end
            end
            local ex, ey = wp.x + W, wp.y + H
            dl:AddTriangleFilled(imgui.ImVec2(ex - 6, ey - 40), imgui.ImVec2(ex - 6, ey - 6),
                imgui.ImVec2(ex - 40, ey - 6), C(1, 1, 1, active and 0.9 or 0.5))
        end

        -- 6. debug
        if cfg.debug then
            local dy = L.h + 4
            T("CAM " .. (st.useAttach and "ENGINE" or "FIXED") .. (st.revMode and " REV" or "") ..
              "  SLOPE " .. tostring(st.dbg), 8, dy, 15, TXT)
            T(string.format("P %.0f>%.0f  R %.0f>%.0f  Z %.1f", math.deg(st.dpc), math.deg(st.ps),
              math.deg(st.drc), math.deg(st.rs), st.ddz), 8, dy + 20, 15, TXT)
            T(string.format("STEER %.2f (%s)  cos %.2f", st.steer, st.src, st.cosA), 8, dy + 40, 15, TXT)
            T("REACT " .. tostring(st.reactLvl) .. "  SKIN " .. skin.name .. " img:" .. tostring(skin.count), 8, dy + 60, 15, TXT)
            if skin.msg then T(tostring(skin.msg):sub(1, 60), 8, dy + 80, 13, imgui.ImVec4(1, 0.5, 0.4, 1)) end
        end

        pcall(dl.PopClipRect, dl)
        dp.win = false
        imgui.End()
    end))
end

-- ===================== camera =====================
local function hitFraction(ax, ay, az, cx, cy, cz)
    local ok, res, cp = pcall(processLineOfSight, ax, ay, az, cx, cy, cz,
        true, false, false, true, false, false, false, false)
    if ok and res and type(cp) == "table" and cp.pos then
        local p = cp.pos
        local hx, hy, hz = p[1] or p.x, p[2] or p.y, p[3] or p.z
        if hx and hy and hz then
            local total = math.sqrt((cx-ax)^2 + (cy-ay)^2 + (cz-az)^2)
            local hd = math.sqrt((hx-ax)^2 + (hy-ay)^2 + (hz-az)^2)
            if total > 0.01 then return clamp((hd - 0.6) / total, 0.25, 1.0) end
        end
    end
    return 1.0
end

local function camRelease()
    if st.active then
        st.active = false
        pcall(restoreCameraJumpcut)
        pcall(setCameraBehindPlayer)
    end
end

-- ===================== giam chan doc/nghieng =====================
local hasOffsetFn = (type(getOffsetFromCarInWorldCoords) == "function")

-- Nhan vec-to V (x phai, y truoc, z tren) trong he "xe da loc doc/nghieng",
-- tra ve toa do cuc bo cua xe that. Engine se ap ma tran xe that len ket qua nay,
-- nen camera thuc te nam o vi tri theo he da loc (mem), khong cung theo xe.
local function slopeOffset(car, dt, vX, vY, vZ)
    if not hasOffsetFn then st.dbg = "NO-API"; return vX, vY, vZ end
    local o0x, o0y, o0z = getOffsetFromCarInWorldCoords(car, 0, 0, 0)
    local ax, ay, az = getOffsetFromCarInWorldCoords(car, 1, 0, 0)
    local bx, by, bz = getOffsetFromCarInWorldCoords(car, 0, 1, 0)
    local cx, cy, cz = getOffsetFromCarInWorldCoords(car, 0, 0, 1)
    if not (o0x and ax and bx and cx) then st.dbg = "NO-DATA"; return vX, vY, vZ end
    local Rx, Ry, Rz = ax - o0x, ay - o0y, az - o0z
    local Fx, Fy, Fz = bx - o0x, by - o0y, bz - o0z
    local Ux, Uy, Uz = cx - o0x, cy - o0y, cz - o0z

    local hl = math.sqrt(Fx * Fx + Fy * Fy)
    if hl < 0.25 or Uz < 0.2 then st.dbg = "SKIP"; return vX, vY, vZ end   -- xe dung dau/lat

    local fhx, fhy = Fx / hl, Fy / hl
    local r0x, r0y = fhy, -fhx
    local u0x, u0y, u0z = r0y * Fz, -r0x * Fz, r0x * Fy - r0y * Fx
    local pc = math.asin(clamp(Fz, -1, 1))
    local rc = math.atan2(Rx * u0x + Ry * u0y + Rz * u0z, Rx * r0x + Ry * r0y)

    local tp, tr = pc * cfg.pitchgain, rc * cfg.rollgain
    if not st.psInit or math.abs(o0z - st.zs) > 10 then          -- khoi tao / teleport
        st.p1, st.ps, st.r1, st.rs, st.z1, st.zs = tp, tp, tr, tr, o0z, o0z
        st.psInit = true
    end

    -- loc 2 tang (cascade): chan nhun nhanh tot hon loc 1 tang, do tre tong = 2/rate
    local lag = math.max(cfg.lag, 0.1)
    local kp = smooth(cfg.pitchrate / lag, dt)
    st.p1 = st.p1 + (tp - st.p1) * kp
    st.ps = st.ps + (st.p1 - st.ps) * kp
    local kr = smooth(cfg.rollrate / lag, dt)
    st.r1 = st.r1 + (tr - st.r1) * kr
    st.rs = st.rs + (st.r1 - st.rs) * kr
    local kz = smooth(cfg.zrate / lag, dt)
    st.z1 = st.z1 + (o0z - st.z1) * kz
    st.zs = st.zs + (st.z1 - st.zs) * kz
    local dz = clamp(st.zs - o0z, -cfg.zmax, cfg.zmax)

    st.dbg, st.dpc, st.drc, st.ddz = "ON", pc, rc, dz

    local cp, sp = math.cos(st.ps), math.sin(st.ps)
    local fsx, fsy, fsz = fhx * cp, fhy * cp, sp
    local v0x, v0y, v0z = r0y * fsz, -r0x * fsz, r0x * fsy - r0y * fsx
    local cr, sr = math.cos(st.rs), math.sin(st.rs)
    local rsx, rsy, rsz = r0x * cr + v0x * sr, r0y * cr + v0y * sr, v0z * sr
    local usx = rsy * fsz - rsz * fsy
    local usy = rsz * fsx - rsx * fsz
    local usz = rsx * fsy - rsy * fsx

    local Wx = vX * rsx + vY * fsx + vZ * usx
    local Wy = vX * rsy + vY * fsy + vZ * usy
    local Wz = vX * rsz + vY * fsz + vZ * usz + dz      -- dz: camera troi len/xuong cham hon xe
    return Wx * Rx + Wy * Ry + Wz * Rz,
           Wx * Fx + Wy * Fy + Wz * Fz,
           Wx * Ux + Wy * Uy + Wz * Uz
end

-- ===================== vo lang / so =====================
local function readStick()
    if type(getPositionOfAnalogueSticks) == "function" then
        local ok, lx = pcall(getPositionOfAnalogueSticks, 0)
        if ok and type(lx) == "number" then return clamp(lx / 127, -1, 1) end
    end
    return nil
end

local GEAR_UP = { 20, 45, 75, 110, 150 }               -- uoc luong so tu toc do (km/h)
local function estGear(kmh, reversing)
    if reversing then return "R" end
    if kmh < 3 then return "N" end
    for i, th in ipairs(GEAR_UP) do if kmh < th then return tostring(i) end end
    return "6"
end

-- ===================== lenh chat =====================
local function cmd(arg)
    arg = arg or ""
    local k, v = arg:match("^(%S+)%s*(%S*)")
    if k == "intro" then hud.playIntro = true; return
    elseif k == "fly" then FlyCam.want = not FlyCam.on; return
    elseif k == "tilt" then
        cfg.tilt_on = not cfg.tilt_on
        if ui then ui.tilt_on[0] = cfg.tilt_on end
        saveCfg(); return
    elseif k == "tune" then hud.tune.open(); if menuOpen then menuOpen[0] = false end; return
    elseif k == "afk" then Street.wantAfk = true; return
    elseif k == "help" then
        if menuOpen then hud.openTab = "help"; menuOpen[0] = true else say(I18N.chat("msg_nomimgui")) end
        return
    end
    if not k then
        if menuOpen then hud.openMain()
        else say(I18N.chat("msg_nomimgui")) end
        return
    elseif k == "toggle" then
        cfg.enabled = not cfg.enabled
        if ui then ui.enabled[0] = cfg.enabled end
        say(I18N.chat("msg_cam", I18N.chat(cfg.enabled and "on" or "off")))
    elseif k == "hud" then
        cfg.hud = not cfg.hud
        if ui then ui.hud[0] = cfg.hud end
        say(I18N.chat("msg_panel", I18N.chat(cfg.hud and "on" or "off")))
    elseif k == "size" and tonumber(v) then
        cfg.hudscale = clamp(tonumber(v), 0.3, 3.0)
        if ui then ui.hudscale[0] = cfg.hudscale end
        say(I18N.chat("msg_size", tostring(cfg.hudscale)))
    elseif k == "reset" then
        local keepLang = cfg.lang
        for key, val in pairs(DEFAULT) do cfg[key] = val end
        cfg.lang = keepLang
        if ui then for key, val in pairs(cfg) do ui[key][0] = val end end
        say(I18N.chat("msg_reset"))
    elseif k == "skin" then
        if v == "" then
            say(I18N.chat("msg_skin_cur", skin.name, skinBase()))
        elseif v == "list" then
            local ok, lfs = pcall(require, "lfs")
            if ok and lfs then
                local names = {}
                pcall(function()
                    for e in lfs.dir(skinBase()) do
                        if e ~= "." and e ~= ".." then names[#names + 1] = e end
                    end
                end)
                say(I18N.chat("msg_skin_list", "default" .. (#names > 0 and (", " .. table.concat(names, ", ")) or "")))
            else
                say(I18N.chat("msg_skin_nolist", skinBase()))
            end
        elseif v:match("^[%w_%-]+$") then
            skin.name = v
            skin.reload = true
            say(I18N.chat("msg_skin_loading", v))
        else
            say(I18N.chat("msg_skin_badname"))
            return
        end
    elseif k == "lang" then
        local map = { id = 1, indo = 1, indonesia = 1, en = 2, english = 2, vi = 3, vn = 3, vietnam = 3,
                      fil = 4, ph = 4, tl = 4, filipino = 4, philippines = 4 }
        local n = map[v:lower()] or tonumber(v)
        if n and n >= 1 and n <= 4 then
            cfg.lang = math.floor(n)
            if ui then ui.lang[0] = cfg.lang end
            say(I18N.chat("msg_lang"))
        else
            say(I18N.chat("msg_lang_help"))
            return
        end
    elseif k == "mode" then
        -- /dcam mode engine | fixed : ep che do camera de so sanh
        if v == "fixed" then st.useAttach = false; say("Mode: FIXED")
        elseif v == "engine" and type(attachCameraToVehicleLookAtChar) == "function" then
            st.useAttach = true; say("Mode: ENGINE")
        else say("/dcam mode engine | fixed") end
        return
    elseif type(cfg[k]) == "number" and tonumber(v) then
        cfg[k] = tonumber(v)
        if ui then ui[k][0] = cfg[k] end
        say(k .. " = " .. v)
    else
        say(I18N.chat("msg_help"))
        return
    end
    saveCfg()
end

-- ===================== nhac nen =====================
-- Mo panel -> nhac fade in. Dong panel -> fade out roi TAM DUNG (khong dung han),
-- mo lai se chay tiep dung giay dang dung (khong quay ve dau bai).
local mus = { stream = nil, started = false, playing = false, v = 0, tried = false, errShown = false }

local function musicDir()
    return Asset.root("driftcam_music") .. "driftcam_music/"
end

local function findMusic()
    local dir = musicDir()
    local best
    local ok, lfs = pcall(require, "lfs")
    if ok and lfs then
        pcall(function()
            local names = {}
            for e in lfs.dir(dir) do
                local ext = e:lower():match("%.(%w+)$")
                if ext == "mp3" or ext == "ogg" or ext == "wav" then names[#names + 1] = e end
            end
            table.sort(names, function(a, b) return a:lower() < b:lower() end)
            best = names[1]
        end)
    end
    if best then return dir .. best end
    local f = io.open(dir .. "music.mp3", "rb")
    if f then f:close(); return dir .. "music.mp3" end
    return nil
end

local function musicLoad()
    mus.tried = true
    local path = findMusic()
    if type(loadAudioStream) ~= "function" then return end
    if not path then return end
    local ok, h = pcall(loadAudioStream, path)
    if ok and h then
        mus.stream = h
        pcall(function() if setAudioStreamLooped then setAudioStreamLooped(h, true) end end)
    end
end

local function musicUpdate(dt, panelOpen)
    local want = (cfg.music and panelOpen) and 1 or 0
    local step = dt / math.max(cfg.musicfade, 0.1)
    if mus.v < want then mus.v = math.min(want, mus.v + step)
    elseif mus.v > want then mus.v = math.max(want, mus.v - step) end

    if want > 0 and not mus.playing then
        if not mus.tried then musicLoad() end
        if mus.stream then
            pcall(setAudioStreamVolume, mus.stream, mus.v * mus.v * cfg.musicvol)
            pcall(setAudioStreamState, mus.stream, mus.started and 3 or 1)   -- 1 = play lan dau, 3 = resume
            mus.started, mus.playing = true, true
        elseif not mus.errShown then
            mus.errShown = true
            print("[G-FORCE] khong thay nhac: " .. musicDir())
            say(I18N.chat("msg_music_none", musicDir()))
        end
    end

    if mus.playing and mus.stream then
        pcall(setAudioStreamVolume, mus.stream, mus.v * mus.v * cfg.musicvol)
        if want == 0 and mus.v <= 0 then
            pcall(setAudioStreamState, mus.stream, 2)                        -- 2 = pause, giu nguyen vi tri
            mus.playing = false
        elseif type(getAudioStreamState) == "function" then
            local ok, s = pcall(getAudioStreamState, mus.stream)
            if ok and s == 0 then pcall(setAudioStreamState, mus.stream, 1) end   -- het bai -> lap lai
        end
    end
end

-- ===================== main =====================
-- loi cua 1 module khong lam dung ca script
local modErr = {}
local function safe(name, fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok and not modErr[name] then
        modErr[name] = true
        print("[G-FORCE] loi " .. name .. ": " .. tostring(err))
        say(name .. ": " .. tostring(err):sub(1, 150))
    end
end

-- vuot nua tren man hinh de xoay camera; khong chan cham nen game van nhan binh thuong
function st.lookTouch(kind, id, x, y)
    local L = st.look
    local okMl, ml = pcall(require, "monetloader")
    local ev = okMl and ml.touch_events or {}
    local PUSH, POP, MOVE = ev.PUSH or ev.TOUCH_PUSH or 2, ev.POP or ev.TOUCH_POP or 1, ev.MOVE or ev.TOUCH_MOVE or 3
    if kind == POP then
        if L.id == id then L.id, L.drag = nil, false end
        return
    end
    if not (x and y and cfg.look_on and cfg.enabled and st.inCar) or FlyCam.on or gamePaused()
        or (menuOpen and menuOpen[0]) then return end
    local sw, sh = getScreenResolution()
    if kind == PUSH then
        if L.id == id then L.id, L.drag = nil, false end
        if L.id or y > sh * 0.62 or hud.tune.hit(x, y) or (hud.chat and hud.chat.hit(x, y)) then return end      -- phia duoi la nut lai / ga
        local sc = clamp(cfg.hudscale, 0.3, 3.0)
        if cfg.hud and x >= cfg.hudx and x <= cfg.hudx + 460 * sc and y >= cfg.hudy and y <= cfg.hudy + 150 * sc then return end
        L.id, L.x, L.y, L.drag = id, x, y, false
    elseif kind == MOVE and L.id == id then
        if not L.drag then
            if imgui and imgui.GetIO().WantCaptureMouse then L.id = nil; return end
            if math.abs(x - L.x) + math.abs(y - L.y) < sh * 0.02 then return end
            L.drag, L.x, L.y = true, x, y
            return
        end
        L.yaw = normAngle(L.yaw + (x - L.x) / sw * 270 * cfg.look_sens)
        L.x, L.y = x, y
    end
end

-- keo tha nut noi: tra ve "drag"/"drop" + vi tri (%), hoac "click". Goi ngay sau InvisibleButton.
function hud.drag(b, px, py, d, sw, sh)
    local m = imgui.GetIO().MousePos
    local mx, my = m.x, m.y
    local valid = mx >= 0 and my >= 0 and mx <= sw and my <= sh   -- bo toa do rac khi nhac tay (nut nhay ve goc)
    local function pos()
        return clamp(b.x, 0, sw - d) / (sw - d) * 100, clamp(b.y, 0, sh - d) / (sh - d) * 100
    end
    if imgui.IsItemActive() then
        if not b.held then
            if valid then b.held, b.moved, b.mx, b.my, b.px, b.py = true, false, mx, my, px, py end
        elseif valid then
            local dx, dy = mx - b.mx, my - b.my
            if b.moved or math.abs(dx) + math.abs(dy) > sh * 0.025 then
                b.moved, b.x, b.y = true, b.px + dx, b.py + dy
                return "drag", pos()
            end
        end
    elseif b.held then
        b.held = false
        if b.moved then b.moved = false; return "drop", pos() end
        return "click"
    end
end

-- ===================== G-FORCE CHAT (gop tu gforce_chat.lua) =====================
-- gan vao hud.chat de khong ton them local cua LuaJIT
hud.chat = (function()
local M = {}
if not imgui then
    M.run, M.touch, M.hit = function() end, function() end, function() return false end
    return M
end
local CHAT_TR = {
    ["DO NOT REPEAT - bạn đã gửi câu này quá "] = { "JANGAN SPAM - kamu mengirim ini lebih dari ", "DO NOT REPEAT - you sent this more than ", "HUWAG ULITIN - naipadala mo ito nang higit sa " },
    [" lần"] = { " kali", " times", " beses" },
    ["Bạn"] = { "Kamu", "You", "Ikaw" },
    ["Đã copy link"] = { "Link disalin", "Link copied", "Nakopya ang link" },
    ["Không gọi được lệnh, hãy gõ "] = { "Perintah gagal, ketik ", "Command failed, type ", "Hindi tumakbo, i-type ang " },
    ["HỒ SƠ"] = { "PROFIL", "PROFILE", "PROFILE" },
    ["Điểm: %d    Ping: %d"] = { "Skor: %d    Ping: %d", "Score: %d    Ping: %d", "Puntos: %d    Ping: %d" },
    ["Cách bạn %.0f m  -  %s"] = { "%.0f m darimu  -  %s", "%.0f m away  -  %s", "%.0f m ang layo  -  %s" },
    ["đang lái xe"] = { "sedang menyetir", "driving", "nagmamaneho" },
    ["đang đi bộ"] = { "berjalan kaki", "on foot", "naglalakad" },
    ["Không ở gần bạn"] = { "Tidak di dekatmu", "Not near you", "Wala sa malapit" },
    ["  (bấm để copy)"] = { "  (ketuk untuk salin)", "  (tap to copy)", "  (i-tap para kopyahin)" },
    ["THÁCH DRIFT"] = { "TANTANG DRIFT", "DRIFT CHALLENGE", "HAMON SA DRIFT" },
    ["MỜI ĐUA"] = { "AJAK BALAP", "INVITE TO RACE", "YAYAIN SA KARERA" },
    ["VẪY CHÀO"] = { "LAMBAI", "WAVE", "KUMAWAY" },
    ["BỎ CHẶN CHAT"] = { "BUKA BLOKIR CHAT", "UNBLOCK CHAT", "I-UNBLOCK ANG CHAT" },
    ["CHẶN CHAT"] = { "BLOKIR CHAT", "BLOCK CHAT", "I-BLOCK ANG CHAT" },
    ["Ghi chú riêng (chỉ bạn thấy):"] = { "Catatan pribadi (hanya kamu):", "Private note (only you see it):", "Pribadong tala (ikaw lang):" },
    ["Chung"] = { "Umum", "Global", "Lahat" },
    ["Riêng"] = { "Pribadi", "Private", "Pribado" },
    ["Mua bán"] = { "Jual beli", "Trade", "Bentahan" },
    ["Gần"] = { "Dekat", "Nearby", "Malapit" },
    ["Thông báo"] = { "Notifikasi", "News", "Balita" },
    ["Điểm"] = { "Skor", "Score", "Puntos" },
    ["MÀU NHẤN"] = { "WARNA AKSEN", "ACCENT COLOR", "KULAY" },
    ["KHUNG"] = { "KOTAK", "BOX", "KAHON" },
    ["Cỡ chữ"] = { "Ukuran teks", "Text size", "Laki ng teks" },
    ["Bề ngang"] = { "Lebar", "Width", "Lapad" },
    ["Chiều cao"] = { "Tinggi", "Height", "Taas" },
    ["Dời ngang"] = { "Geser X", "Move X", "Ilipat X" },
    ["Dời dọc"] = { "Geser Y", "Move Y", "Ilipat Y" },
    ["Độ đậm nền"] = { "Latar", "Background", "Background" },
    ["HIỂN THỊ"] = { "TAMPILAN", "DISPLAY", "DISPLAY" },
    ["Số tin"] = { "Jumlah pesan", "Messages", "Bilang ng mensahe" },
    ["Ẩn nền (s)"] = { "Sembunyikan latar (s)", "Hide background (s)", "Itago ang background (s)" },
    ["Ẩn chữ (s)"] = { "Sembunyikan teks (s)", "Hide text (s)", "Itago ang teks (s)" },
    ["Chữ trên đầu"] = { "Teks di atas kepala", "Text above head", "Teks sa ulo" },
    ["Gửi không dấu"] = { "Kirim tanpa diakritik", "Send without accents", "Ipadala nang walang tuldik" },
    ["Dọn chat gốc"] = { "Bersihkan chat asli", "Clear original chat", "Linisin ang orihinal na chat" },
    ["KHÁC"] = { "LAINNYA", "OTHER", "IBA PA" },
    ["Mở lại tab "] = { "Buka lagi tab ", "Reopen tab ", "Buksan muli ang tab " },
    ["Xoá tin của tab này"] = { "Hapus pesan tab ini", "Clear this tab", "Burahin ang tab na ito" },
    ["Đóng"] = { "Tutup", "Close", "Isara" },
    ["XEM HỒ SƠ "] = { "LIHAT PROFIL ", "VIEW PROFILE ", "TINGNAN ANG PROFILE " },
    ["GỬI"] = { "KIRIM", "SEND", "IPADALA" },
    ["Đang nhắn riêng: "] = { "Pesan pribadi ke: ", "Private message to: ", "Pribadong mensahe kay: " },
    ["Chạm để nhắn tin..."] = { "Ketuk untuk mengetik...", "Tap to type...", "I-tap para mag-type..." },
}
local function T(s)
    local e, n = CHAT_TR[s], I18N.cur()
    if e and n ~= 3 then s = e[n == 4 and 3 or n] end
    if not I18N.vn then s = I18N.strip(s) end
    return s
end
local pbtn = {}
-- an chat khi dang mo menu / intro / AFK / bang D1 / fly cam
local function hidden()
    return (menuOpen and menuOpen[0]) or Intro.active() or Street.isAfk() or Race.hubOpen() or FlyCam.on
end
local imgui = require("mimgui")
local ffi = require("ffi")
local hasEv, ev = pcall(require, "samp.events")
if not hasEv then hasEv, ev = pcall(require, "lib.samp.events") end

local DIR = getWorkingDirectory() .. "/gforce_chat/"
local CFG = {
    hide_original = true,    -- an chat goc cua SAMP
    scale = 1.0,             -- co chu / co khung (0.6 - 1.8)
    width = 0.52,            -- be ngang khung, theo man hinh
    posx = 0.19,             -- mep trai khung (chua cho ban do)
    posy = 0.01,
    lines = 6,               -- so tin hien luc thuong
    bg = 0.45,               -- do dam nen
    height = 0.3,            -- chieu cao toi da khung tin, theo man hinh
    barfade = 0,             -- sau may giay khong cham thi an nen va thanh tab (0 = khong an)
    msgfade = 0,             -- sau may giay thi an ca chu (0 = giu chu)
    visible = true,          -- bat / tat chat
    btnx = -1, btny = -1,    -- vi tri nut bat / tat (%), -1 = canh khung chat
    bubble = true,           -- chu noi tren dau nguoi dang noi
    wipe_original = false,   -- day dong chat goc ra khoi khung
    accent = 1,              -- mau nhan giao dien (1-4)
    no_accent = true,        -- gui khong dau de nguoi khong dung script van doc duoc
    pm_cmd = "/pm %d %s",    -- lenh nhan rieng cua server
}
local MAX_REPEAT, REPEAT_WINDOW, KEEP = 6, 300, 120

local function now()
    if type(getGameTimer) == "function" then return getGameTimer() / 1000 end
    return os.clock()
end
local function loadCfg()
    local f = io.open(DIR .. "config.txt", "r")
    if not f then return end
    for line in f:lines() do
        local k, v = line:gsub("\r", ""):match("^([%w_]+)=(.*)$")
        if k and CFG[k] ~= nil then
            if type(CFG[k]) == "boolean" then CFG[k] = v == "true"
            elseif type(CFG[k]) == "number" then CFG[k] = tonumber(v) or CFG[k]
            else CFG[k] = v end
        end
    end
    f:close()
end
local function saveCfg()
    if createDirectory then createDirectory(DIR) end
    local f = io.open(DIR .. "config.txt", "w")
    if not f then return end
    for k, v in pairs(CFG) do f:write(k, "=", tostring(v), "\n") end
    f:close()
end

-- ================= chu =================
local function isUtf8(s)
    local i, n = 1, #s
    while i <= n do
        local c = s:byte(i)
        local len = c < 128 and 1 or (c >= 194 and c < 224) and 2 or (c >= 224 and c < 240) and 3 or (c >= 240 and c < 245) and 4
        if not len then return false end
        for k = i + 1, i + len - 1 do
            local d = s:byte(k)
            if not d or d < 128 or d > 191 then return false end
        end
        i = i + len
    end
    return true
end
local function toUtf8(s)       -- chi doi byte le (Latin-1), giu nguyen chu UTF-8 dung; bo ky tu bi cat cuoi tin
    local out, i, n, utf = {}, 1, #s, false
    while i <= n do
        local c = s:byte(i)
        local len = c < 128 and 1 or (c >= 194 and c <= 223) and 2 or (c >= 224 and c <= 239) and 3 or (c >= 240 and c <= 244) and 4 or 0
        local k = 1
        while k < len and i + k <= n and s:byte(i + k) >= 128 and s:byte(i + k) < 192 do k = k + 1 end
        if len > 0 and k == len then
            out[#out + 1], i, utf = s:sub(i, i + len - 1), i + len, utf or len > 1
        elseif len > 1 and (k > 1 or utf) and i + k > n then
            break
        else
            out[#out + 1], i = string.char(192 + math.floor(c / 64), 128 + c % 64), i + 1
        end
    end
    return table.concat(out)
end
local ACCENTS = {
    a = "àáảãạăằắẳẵặâầấẩẫậ", e = "èéẻẽẹêềếểễệ", i = "ìíỉĩị", o = "òóỏõọôồốổỗộơờớởỡợ", u = "ùúủũụưừứửữự", y = "ỳýỷỹỵ", d = "đ",
    A = "ÀÁẢÃẠĂẰẮẲẴẶÂẦẤẨẪẬ", E = "ÈÉẺẼẸÊỀẾỂỄỆ", I = "ÌÍỈĨỊ", O = "ÒÓỎÕỌÔỒỐỔỖỘƠỜỚỞỠỢ", U = "ÙÚỦŨỤƯỪỨỬỮỰ", Y = "ỲÝỶỸỴ", D = "Đ",
}
local PLAIN = {}
for base, list in pairs(ACCENTS) do
    for ch in list:gmatch("[\194-\244][\128-\191]+") do PLAIN[ch] = base end
end
local function strip(s) return (s:gsub("[\194-\244][\128-\191]+", PLAIN)) end

local function findLink(word)
    local s = word:match("https?://%S+") or word:match("www%.%S+") or word:match("discord%.gg/%S+")
    return s and (s:gsub("[%.,%)%]!]+$", ""))
end

-- ================= kho tin nhan =================
local chat = { main = {}, trade = {}, dm = {}, near = {}, news = {} }
local unread = { main = 0, trade = 0, dm = 0, near = 0, news = 0 }
local names = {}                       -- id -> ten (de hien DM)
local open = imgui.new.bool(false)
local lastUse, lastMsg = 0, 0
local tab, peer, scrollDown = "main", nil, true

local function add(list, kind, m)
    if not m.out then lastMsg = now() end
    local last = list[#list]
    if last and last.who == m.who and last.text == m.text and last.out == m.out then
        last.times = (last.times or 1) + 1          -- gop tin lap: hien xN
    else
        list[#list + 1] = { who = m.who, text = m.text, color = m.color, out = m.out, time = os.date("%H:%M"), id = m.id, tr = m.tr }
        if #list > KEEP then table.remove(list, 1) end
    end
    if tab ~= kind and not m.out then unread[kind] = unread[kind] + 1 end
    if tab == kind then scrollDown = true end
end
local function thread(id)
    chat.dm[id] = chat.dm[id] or {}
    return chat.dm[id]
end

local function isTrade(text)
    local s = " " .. strip(text):lower() .. " "
    for _, k in ipairs({ "[trade]", " wts ", " wtb ", " wtt ", " trade ", " mua ", " ban xe", " ban nha", " ban acc", " doi xe" }) do
        if s:find(k, 1, true) then return true end
    end
    return false
end
local function myName()
    local ok, found, id = pcall(sampGetPlayerIdByCharHandle, PLAYER_PED)
    if ok and found then return sampGetPlayerNickname(id), id end
end

-- ================= ho so: ghi chu + chan chat (luu theo ten) =================
local info, infoLoaded = {}, false          -- ten -> { mute, note }
local function infoOf(name)
    if not infoLoaded then
        infoLoaded = true
        local f = io.open(DIR .. "notes.txt", "r")
        if f then
            for line in f:lines() do
                local n, m, t = line:gsub("\r", ""):match("^(%S+)\t([01])\t(.*)$")
                if n then info[n] = { mute = m == "1", note = t } end
            end
            f:close()
        end
    end
    info[name] = info[name] or { mute = false, note = "" }
    return info[name]
end
local function saveInfo()
    if createDirectory then createDirectory(DIR) end
    local f = io.open(DIR .. "notes.txt", "w")
    if not f then return end
    for n, v in pairs(info) do
        if v.mute or v.note ~= "" then f:write(n, "\t", v.mute and "1" or "0", "\t", v.note, "\n") end
    end
    f:close()
end

local bubble = { list = {} }                -- id -> { text, at, life }
function bubble.add(id, text)
    local life = 5 + #text * 0.06
    if life > 10 then life = 10 end
    bubble.list[id] = { text = text, at = now(), life = life }
end

local function receive(who, id, text, color)
    if not text:find("[%w\128-\255]") then return end
    if who ~= "" and infoOf(who).mute then return end
    local m = { who = who, id = id, text = text, color = color }
    if id then bubble.add(id, text) end
    add(chat.main, "main", m)
    if who == "" then add(chat.news, "news", m) end      -- log cua server
    if isTrade(text) then add(chat.trade, "trade", m) end
    local me, myId = myName()
    if id and myId then
        local okn, found, ped = pcall(sampGetCharHandleBySampPlayerId, id)
        if id == myId then add(chat.near, "near", m)
        elseif okn and found and doesCharExist(ped) then
            local x, y, z = getCharCoordinates(ped)
            local a, b, c = getCharCoordinates(PLAYER_PED)
            if (x - a) ^ 2 + (y - b) ^ 2 + (z - c) ^ 2 < 30 * 30 then add(chat.near, "near", m) end
        end
    end
end

-- "PM from Ten(12): ..." / "PM to Ten (ID 12): ..."; tra ve id, ten, noi dung, la tin minh gui
local function parsePm(text)
    local head = text:match("^(.-):")
    if not head or not (head:match("%f[%a][Pp][Mm]%f[%A]") or head:lower():match("whisper")) then return nil end
    local name, id, body = text:match("([%w_%[%]%.%$@=]+)%s*%(%s*I?D?%s*:?%s*(%d+)%s*%)%s*:%s*(.*)$")
    if not id then return nil end
    local low = head:lower()
    local out = low:match("%f[%a]to%f[%A]") or low:match("sent") or low:match("gui toi") or low:match("den%f[%A]")
    return tonumber(id), name, body, out ~= nil
end

if hasEv then
    function ev.onServerMessage(color, text)
        if text:find("#GF1 ", 1, true) then return end          -- tin ngam cua GForce: de mod xu ly
        if text == " " then return end
        local raw = toUtf8(text)
        local tag = raw:match("^{(%x%x%x%x%x%x)}")
        local rgb = tag and tonumber(tag, 16) or math.floor((color % 4294967296) / 256)
        local clean = raw:gsub("{%x%x%x%x%x%x}", "")
        local id, name, body, out = parsePm(clean)
        if id then
            names[id] = name
            if not out and not infoOf(name).mute then add(thread(id), "dm", { who = name, id = id, text = body }) end  -- tin di da them luc bam gui
        else
            receive("", nil, clean, rgb)
            -- server gui chat dang "Ten(12): noi dung": van hien chu tren dau
            local who, pid, said = clean:match("^([%w_%[%]%.%$@=]+)%s*%((%d+)%)%s*:%s*(.+)$")
            pid = tonumber(pid)
            if pid then
                local ok, real = pcall(sampGetPlayerNickname, pid)
                if ok and real == who and not infoOf(who).mute then bubble.add(pid, said) end
            end
        end
        if CFG.hide_original and CFG.visible then return false end
    end
    function ev.onChatMessage(playerId, text)
        if text:find("#GF1 ", 1, true) then return end
        local ok, name = pcall(sampGetPlayerNickname, playerId)
        local okc, c = pcall(sampGetPlayerColor, playerId)
        receive(ok and name or ("ID " .. playerId), playerId, (toUtf8(text):gsub("{%x%x%x%x%x%x}", "")),
            okc and c % 16777216 or 0xFFFFFF)
        if CFG.hide_original and CFG.visible then return false end
    end
end

-- ================= gui =================
local sent = {}
local function allowed(text)
    local key = strip(text):lower():gsub("%s+", " "):match("^ ?(.-) ?$")
    local now, e = os.time(), sent[key]
    if not e or now - e.at > REPEAT_WINDOW then e = { n = 0 }; sent[key] = e end
    e.n, e.at = e.n + 1, now
    return e.n <= MAX_REPEAT
end
local warn, warnUntil = "", 0
local function send(text)
    text = text:match("^%s*(.-)%s*$")
    if text == "" then return false end
    local command = text:sub(1, 1) == "/"
    if not command and not allowed(text) then
        warn, warnUntil = T("DO NOT REPEAT - bạn đã gửi câu này quá ") .. MAX_REPEAT .. T(" lần"), now() + 4
        return false
    end
    local out = CFG.no_accent and strip(text) or text
    if command then sampSendChat(out)
    elseif tab == "dm" then
        if not peer then return false end
        sampSendChat(string.format(CFG.pm_cmd, peer, out):sub(1, 128))
        add(thread(peer), "dm", { who = T("Bạn"), text = text, out = true })
    else
        if tab == "trade" and not isTrade(out) then out = "[TRADE] " .. out end
        sampSendChat(out:sub(1, 128))
    end
    scrollDown = true
    return true
end

-- ================= icon ve bang net (khong can font emoji) =================
local FADE = 1
local function col(r, g, b, a) return imgui.ColorConvertFloat4ToU32(imgui.ImVec4(r / 255, g / 255, b / 255, (a or 255) / 255 * FADE)) end
local V = imgui.ImVec2
local function face(d, x, y, s, mouth)
    local c, r = V(x + s / 2, y + s / 2), s / 2
    local ink = col(60, 40, 10)
    d:AddCircleFilled(c, r, col(255, 204, 50), 24)
    d:AddCircleFilled(V(x + s * 0.34, y + s * 0.38), s * 0.07, ink, 8)
    d:AddCircleFilled(V(x + s * 0.66, y + s * 0.38), s * 0.07, ink, 8)
    if mouth == "smile" then
        d:AddLine(V(x + s * 0.28, y + s * 0.62), V(x + s * 0.5, y + s * 0.76), ink, s * 0.08)
        d:AddLine(V(x + s * 0.5, y + s * 0.76), V(x + s * 0.72, y + s * 0.62), ink, s * 0.08)
    elseif mouth == "sad" then
        d:AddLine(V(x + s * 0.3, y + s * 0.76), V(x + s * 0.5, y + s * 0.64), ink, s * 0.08)
        d:AddLine(V(x + s * 0.5, y + s * 0.64), V(x + s * 0.7, y + s * 0.76), ink, s * 0.08)
    else
        d:AddCircleFilled(V(x + s * 0.5, y + s * 0.7), s * 0.16, ink, 12)
    end
end
local ICONS = {
    smile = function(d, x, y, s) face(d, x, y, s, "smile") end,
    sad   = function(d, x, y, s) face(d, x, y, s, "sad") end,
    wow   = function(d, x, y, s) face(d, x, y, s, "wow") end,
    heart = function(d, x, y, s)
        local red = col(235, 60, 90)
        d:AddCircleFilled(V(x + s * 0.32, y + s * 0.36), s * 0.23, red, 16)
        d:AddCircleFilled(V(x + s * 0.68, y + s * 0.36), s * 0.23, red, 16)
        d:AddTriangleFilled(V(x + s * 0.1, y + s * 0.44), V(x + s * 0.9, y + s * 0.44), V(x + s * 0.5, y + s * 0.92), red)
    end,
    fire = function(d, x, y, s)
        d:AddCircleFilled(V(x + s * 0.5, y + s * 0.66), s * 0.3, col(255, 110, 30), 20)
        d:AddTriangleFilled(V(x + s * 0.22, y + s * 0.58), V(x + s * 0.78, y + s * 0.58), V(x + s * 0.56, y + s * 0.04), col(255, 110, 30))
        d:AddCircleFilled(V(x + s * 0.5, y + s * 0.74), s * 0.16, col(255, 220, 60), 16)
    end,
    like = function(d, x, y, s)
        local c = col(80, 170, 255)
        d:AddRectFilled(V(x + s * 0.1, y + s * 0.46), V(x + s * 0.26, y + s * 0.9), c, 2)
        d:AddRectFilled(V(x + s * 0.32, y + s * 0.44), V(x + s * 0.88, y + s * 0.9), c, s * 0.12)
        d:AddRectFilled(V(x + s * 0.4, y + s * 0.08), V(x + s * 0.58, y + s * 0.5), c, s * 0.08)
    end,
}
local ICON_ORDER = { "smile", "sad", "wow", "heart", "fire", "like" }

-- ================= sticker dong =================
local gifs, gifNames, gifsLoaded = {}, {}, false
local function loadGifs()
    if gifsLoaded then return end
    gifsLoaded = true
    local ok, lfs = pcall(require, "lfs")
    if not ok then return end
    pcall(function()
        for name in lfs.dir(DIR .. "gifs/") do
            if name:match("^[%w_]+$") then
                local frames = {}
                for i = 1, 60 do
                    local path = DIR .. "gifs/" .. name .. "/" .. i .. ".png"
                    local f = io.open(path, "rb")
                    if not f then break end
                    f:close()
                    local okt, tex = pcall(imgui.CreateTextureFromFile, path)
                    if okt and tex then frames[#frames + 1] = tex end
                end
                if #frames > 0 then gifs[name] = frames; gifNames[#gifNames + 1] = name end
            end
        end
    end)
    table.sort(gifNames)
end
local function frameOf(name) local f = gifs[name]; return f[math.floor(now() * 10) % #f + 1] end

-- ================= ve =================
local font
local function rgbVec(rgb)
    local r, g, b = math.floor(rgb / 65536) % 256, math.floor(rgb / 256) % 256, rgb % 256
    if r + g + b < 150 then r, g, b = 170, 170, 170 end
    return imgui.ImVec4(r / 255, g / 255, b / 255, 1)
end
-- xep tung tu, tu xuong dong; link bam de copy; :ten: thanh icon / sticker
local function drawMessage(i, m)
    local line = imgui.GetTextLineHeight()
    local space = imgui.CalcTextSize(" ").x
    local right = imgui.GetWindowWidth() - 24
    local used = 0
    local function place(w)
        if used > 0 and used + space + w <= right then imgui.SameLine(0, space); used = used + space + w
        else used = w end
    end
    local function word(s, color)
        place(imgui.CalcTextSize(s).x)
        imgui.PushStyleColor(imgui.Col.Text, color)
        imgui.TextUnformatted(s)
        imgui.PopStyleColor()
    end
    local white = imgui.ImVec4(0.95, 0.96, 1, 1)
    word(m.time, imgui.ImVec4(0.55, 0.58, 0.68, 1))
    if m.who ~= "" then
        word(m.who .. (m.id and ("(" .. m.id .. ")") or "") .. ":", rgbVec(m.color or 0x7FD0FF))
    end
    local base = m.who == "" and rgbVec(m.color or 0xFFFFFF) or white
    local n = 0
    for token in m.text:gmatch("%S+") do
        n = n + 1
        local code = token:match("^:([%w_]+):$")
        local link = findLink(token)
        if code and ICONS[code] then
            place(line)
            local p = imgui.GetCursorScreenPos()
            ICONS[code](imgui.GetWindowDrawList(), p.x, p.y, line)
            imgui.Dummy(V(line, line))
        elseif code and gifs[code] then
            place(line * 3)
            imgui.Image(frameOf(code), V(line * 3, line * 3))
        elseif link then
            place(imgui.CalcTextSize(token).x + 8)
            imgui.PushStyleColor(imgui.Col.Text, imgui.ImVec4(0.35, 0.72, 1, 1))
            if imgui.SmallButton(token .. "##l" .. i .. "_" .. n) and setClipboardText then
                setClipboardText(link)
                warn, warnUntil = T("Đã copy link"), now() + 2
            end
            imgui.PopStyleColor()
        else
            while imgui.CalcTextSize(token).x > right and #token > 8 do      -- tu qua dai: cat bot
                local cut = math.floor(#token / 2)
                while cut > 1 and (token:byte(cut + 1) or 0) >= 128 and token:byte(cut + 1) < 192 do cut = cut - 1 end
                word(token:sub(1, cut), base)
                token = token:sub(cut + 1)
            end
            word(token, base)
        end
    end
    if m.times then word("x" .. m.times, imgui.ImVec4(1, 0.75, 0.2, 1)) end
end

local input = imgui.new.char[256]()
local picker = false
local players, playersAt = {}, 0

local function playerList()
    if now() - playersAt < 2 then return players end
    playersAt, players = now(), {}
    local _, me = myName()
    for id = 0, 999 do
        if id ~= me and sampIsPlayerConnected(id) then
            names[id] = sampGetPlayerNickname(id)
            players[#players + 1] = id
        end
    end
    return players
end

local function append(s)
    local cur = ffi.string(input)
    local new = cur .. (cur == "" and "" or " ") .. s
    if #new < 250 then ffi.copy(input, new) end
end

-- ================= cham 2 lan vao nguoi choi -> ho so =================
local profile = imgui.new.bool(false)
local shown, noteBuf = nil, imgui.new.char[128]()
local chatRect                                   -- vung khung chat dang mo: khong bat cham o day
local lastTap

local function showProfile(id)
    if not sampIsPlayerConnected(id) then return end
    names[id] = sampGetPlayerNickname(id)
    shown, profile[0] = id, true
    local note = infoOf(names[id]).note
    ffi.fill(noteBuf, 128)
    ffi.copy(noteBuf, note:sub(1, 126))
end

-- nguoi choi dang hien tai diem (x, y) tren man hinh, lay nguoi gan nhat
local function playerAt(x, y)
    if not (convert3DCoordsToScreen and isPointOnScreen and sampGetCharHandleBySampPlayerId) then return nil end
    local mx, my, mz = getCharCoordinates(PLAYER_PED)
    local _, me = myName()
    local best, bd
    for id = 0, 999 do
        if id ~= me and sampIsPlayerConnected(id) then
            local ok, ped = sampGetCharHandleBySampPlayerId(id)
            if ok and doesCharExist(ped) then
                local px, py, pz = getCharCoordinates(ped)
                local d = (px - mx) ^ 2 + (py - my) ^ 2 + (pz - mz) ^ 2
                if d < 60 * 60 and isPointOnScreen(px, py, pz, 1.0) then
                    local hx, hy = convert3DCoordsToScreen(px, py, pz + 1.0)
                    local _, fy = convert3DCoordsToScreen(px, py, pz - 1.0)
                    local h = math.max(math.abs(fy - hy), 60)
                    local half = h * (isCharInAnyCar(ped) and 1.3 or 0.45)
                    if math.abs(x - hx) <= half and y >= hy - h * 0.3 and y <= hy + h * 1.2 and (not bd or d < bd) then
                        best, bd = id, d
                    end
                end
            end
        end
    end
    return best
end

local PUSH = 2
pcall(function()
    local t = require("monetloader").touch_events
    PUSH = t.PUSH or t.TOUCH_PUSH or PUSH
end)
function M.touch(kind, id, x, y)
    if hidden() then return end
    if x and y and hud.tune.hit(x, y) then return end
    if x and y and CFG.visible and chatRect then
        local c = chatRect
        if x >= c[1] and x <= c[1] + c[3] and y >= c[2] and y <= c[2] + c[4] then lastUse = now() end
    end
    if kind ~= PUSH or not x or not y or profile[0] then return end
    if type(isGamePaused) == "function" and isGamePaused() then return end
    local r = chatRect
    if CFG.visible and open[0] and r and x >= r[1] and x <= r[1] + r[3] and y >= r[2] and y <= r[2] + r[4] then return end
    local ok, target = pcall(playerAt, x, y)
    if not ok or not target then lastTap = nil; return end
    local now = now()
    if lastTap and lastTap.id == target and now - lastTap.at < 0.6 then
        lastTap = nil
        showProfile(target)
        return false
    end
    lastTap = { id = target, at = now }
end

function M.hit(x, y)
    local r = chatRect
    return CFG.visible and not hidden() and r ~= nil and x >= r[1] and x <= r[1] + r[3] and y >= r[2] and y <= r[2] + r[4]
end

local function clientCommand(cmd)
    if sampProcessChatInput then sampProcessChatInput(cmd)
    else warn, warnUntil = T("Không gọi được lệnh, hãy gõ ") .. cmd, now() + 4; open[0] = true end
end

do  -- ================= the ho so (co animation) =================
local A = { id = nil, t = 0, last = -9, closing = nil, press = {}, did = nil }
local ACC = { { 0, 190, 255 }, { 235, 55, 80 }, { 160, 110, 255 }, { 40, 205, 130 } }
local function ease(k) k = math.max(0, math.min(1, k)); return 1 - (1 - k) ^ 3 end
local function back(k) k = math.max(0, math.min(1, k)) - 1; return 1 + 2.7 * k * k * k + 1.7 * k * k end

local function txt(d, x, y, c, str, maxw, center, scale)
    scale = scale or A.fs
    imgui.SetWindowFontScale(scale)
    local size = imgui.CalcTextSize(str)
    if maxw and size.x > maxw then
        imgui.SetWindowFontScale(scale * maxw / size.x)
        size = imgui.CalcTextSize(str)
    end
    d:AddText(V(center and x - size.x / 2 or x, y - size.y / 2), c, str)
    imgui.SetWindowFontScale(A.fs)
end

-- nut: truot vao lan luot, lun xuong khi giu, loe sang khi bam
local function btn(d, key, label, x, y, w, h, rgb, order)
    local k = ease((A.age - 0.08 - order * 0.045) / 0.25) * A.out
    local dy = (1 - k) * h * 0.7
    imgui.SetCursorScreenPos(V(x, y))
    local hit = imgui.InvisibleButton("##pf_" .. key, V(w, h))
    local p = A.press[key] or { v = 0, at = -9 }
    A.press[key] = p
    p.v = p.v + ((imgui.IsItemActive() and 1 or 0) - p.v) * math.min(1, A.dt * 18)
    if hit then p.at = now() end
    local sx, sy = w * 0.025 * p.v, h * 0.07 * p.v
    local a, b = V(x + sx, y + sy + dy), V(x + w - sx, y + h - sy + dy)
    d:AddRectFilled(a, b, col(rgb[1], rgb[2], rgb[3], 235 * k), h * 0.24)
    d:AddRectFilled(a, V(b.x, a.y + (b.y - a.y) * 0.48), col(255, 255, 255, 22 * k), h * 0.24, 3)
    local f = (now() - p.at) / 0.35
    if f < 1 then d:AddRectFilled(a, b, col(255, 255, 255, 110 * (1 - f) * k), h * 0.24) end
    txt(d, x + w / 2, y + h / 2 + dy, col(255, 255, 255, 255 * k), label, w * 0.9, true)
    return hit and not A.closing
end

local function close() A.closing = A.closing or now() end

local function discordOf(name)
    local f = io.open(getWorkingDirectory() .. "/gforce_match/known.txt", "r")
    if not f then return nil end
    local found
    for line in f:lines() do
        local n, did = line:match("^(%S+) (%d+)")
        if n == name then found = did; break end
    end
    f:close()
    return found
end

local function header(d, x, y, w, h, id, name, sh)
    local acc = ACC[CFG.accent] or ACC[1]
    local ok, c = pcall(sampGetPlayerColor, id)
    c = ok and c % 16777216 or 0xFFFFFF
    local r, g, b = math.floor(c / 65536), math.floor(c / 256) % 256, c % 256
    local al = A.alpha
    d:AddRectFilled(V(x, y), V(x + w, y + h), col(acc[1] * 0.28, acc[2] * 0.28, acc[3] * 0.34, 255 * al), 18, 3)
    local sweep = (now() * 0.35) % 1.6 - 0.3          -- vet sang chay ngang
    local gx = x + w * sweep
    local x1, x2 = math.max(x, gx), math.min(x + w, gx + w * 0.1)
    if x2 > x1 then d:AddRectFilled(V(x1, y), V(x2, y + h), col(255, 255, 255, 14 * al)) end
    d:AddRectFilled(V(x, y + h - 4), V(x + w * ease(A.age / 0.5), y + h), col(acc[1], acc[2], acc[3], 255 * al))

    local rad = h * 0.32 * back((A.age - 0.05) / 0.35)
    local cx, cy = x + h * 0.52, y + h / 2
    if rad > 1 then
        d:AddCircleFilled(V(cx, cy), rad, col(r * 0.45, g * 0.45, b * 0.45, 255 * al), 40)
        txt(d, cx, cy, col(255, 255, 255, 255 * al), name:gsub("^%[.-%]", ""):sub(1, 1):upper(), nil, true, A.fs * 1.7)
        local spin = now() * 2.2                          -- vong cung xoay quanh avatar
        for k = 0, 1 do
            d:PathArcTo(V(cx, cy), rad + 6, spin + k * math.pi, spin + k * math.pi + 2.0, 20)
            d:PathStroke(col(acc[1], acc[2], acc[3], 255 * al), false, 3)
        end
        local pulse = (now() * 0.9) % 1                   -- cham online nhap nhay
        local dot = V(cx + rad * 0.72, cy + rad * 0.72)
        d:AddCircleFilled(dot, rad * 0.18 + rad * 0.2 * pulse, col(60, 220, 120, 120 * (1 - pulse) * al), 20)
        d:AddCircleFilled(dot, rad * 0.18, col(60, 220, 120, 255 * al), 20)
    end
    local tx = x + h * 1.05 + (1 - ease((A.age - 0.08) / 0.3)) * w * 0.12
    txt(d, tx, y + h * 0.39, col(r, g, b, 255 * al), name, x + w - h * 0.5 - tx, false, A.fs * 1.3)
    txt(d, tx, y + h * 0.68, col(190, 200, 220, 255 * al), "ID " .. id, nil, false, A.fs * 0.85)
end

local function stats(d, x, y, w, h, id)
    local value = T("Không ở gần bạn")
    local state = ""
    if sampGetCharHandleBySampPlayerId then
        local found, ped = sampGetCharHandleBySampPlayerId(id)
        if found and doesCharExist(ped) then
            local px, py, pz = getCharCoordinates(ped)
            local a, b, c = getCharCoordinates(PLAYER_PED)
            value = string.format("%.0f m", math.sqrt((px - a) ^ 2 + (py - b) ^ 2 + (pz - c) ^ 2))
            state = isCharInAnyCar(ped) and T("đang lái xe") or T("đang đi bộ")
        end
    end
    local up = ease((A.age - 0.1) / 0.6)                  -- so chay tu 0 len
    local cards = {
        { tostring(math.floor(sampGetPlayerScore(id) * up + 0.5)), T("Điểm") },
        { tostring(math.floor(sampGetPlayerPing(id) * up + 0.5)), "Ping" },
        { value, state },
    }
    local cw = (w - 16) / 3
    for i, c in ipairs(cards) do
        local k = ease((A.age - 0.06 - i * 0.05) / 0.28) * A.out
        local cx, cy = x + (i - 1) * (cw + 8), y + (1 - k) * h * 0.5
        d:AddRectFilled(V(cx, cy), V(cx + cw, cy + h), col(38, 46, 68, 235 * k), 12)
        txt(d, cx + cw / 2, cy + h * 0.37, col(255, 255, 255, 255 * k), c[1], cw * 0.9, true, A.fs * 1.15)
        txt(d, cx + cw / 2, cy + h * 0.76, col(150, 162, 190, 255 * k), c[2], cw * 0.9, true, A.fs * 0.75)
    end
end

imgui.OnFrame(function() return profile[0] and not hidden() end, function(self)
    self.HideCursor = true
    local io_ = imgui.GetIO()
    local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
    local id = shown
    if not id or not sampIsPlayerConnected(id) or sampGetPlayerNickname(id) ~= names[id] then profile[0] = false; return end
    local name, t = names[id], now()
    if A.id ~= id or t - A.last > 0.25 then           -- vua mo / doi nguoi: chay lai tu dau
        A.id, A.t, A.closing, A.press, A.did = id, t, nil, {}, discordOf(name)
    end
    A.last, A.age, A.dt = t, t - A.t, math.min(io_.DeltaTime, 0.1)
    A.out = A.closing and 1 - ease((t - A.closing) / 0.2) or 1
    if A.closing and t - A.closing >= 0.2 then profile[0], A.closing, A.last = false, nil, -9; return end
    A.alpha = ease(A.age / 0.22) * A.out

    local keepFade = FADE
    FADE = 1                                          -- khong mo theo khung chat
    local font = hud.fonts and hud.fonts.menu
    if font then imgui.PushFont(font) end
    A.fs = sh * 0.04 / imgui.GetFontSize()
    local w, h = math.max(sw * 0.4, sh * 0.72), sh * 0.88
    local x = (sw - w) / 2
    local y = sh * 0.06 + (1 - back(A.age / 0.35)) * sh * 0.12 + (1 - A.out) * sh * 0.08
    imgui.SetNextWindowPos(V(x - 10, y - 10), imgui.Cond.Always)
    imgui.SetNextWindowSize(V(w + 20, h + 20), imgui.Cond.Always)
    local F = imgui.WindowFlags
    imgui.Begin("##gfprofile", nil, F.NoTitleBar + F.NoResize + F.NoMove + F.NoScrollbar + F.NoBackground + F.NoSavedSettings)
    imgui.SetWindowFontScale(A.fs)
    local d = imgui.GetWindowDrawList()
    d:AddRectFilled(V(x, y), V(x + w, y + h), col(17, 21, 33, 246 * A.alpha), 18)

    local hh = sh * 0.17
    header(d, x, y, w, hh, id, name, sh)
    local pad, gap = sh * 0.022, sh * 0.014
    local ix, iw = x + pad, w - pad * 2
    local cy = y + hh + gap
    stats(d, ix, cy, iw, sh * 0.11, id)
    cy = cy + sh * 0.11 + gap

    local bh = sh * 0.08
    if A.did then
        local copied = A.copied and t - A.copied < 1.5
        if btn(d, "dc", copied and T("Đã copy link") or ("Discord: " .. A.did .. T("  (bấm để copy)")), ix, cy, iw, sh * 0.065, { 88, 101, 242 }, 0)
            and setClipboardText then setClipboardText(A.did); A.copied = t end
        cy = cy + sh * 0.065 + gap
    end
    local acc = ACC[CFG.accent] or ACC[1]
    local half = (iw - gap) / 2
    if btn(d, "dm", "DMs TO " .. name, ix, cy, iw, bh, { acc[1] * 0.7, acc[2] * 0.7, acc[3] * 0.7 }, 1) then
        open[0], tab, peer, scrollDown = true, "dm", id, true
        close()
    end
    cy = cy + bh + gap
    if btn(d, "drift", T("THÁCH DRIFT"), ix, cy, half, bh, { 214, 96, 32 }, 2) then clientCommand("/d1 vs " .. id); close() end
    if btn(d, "race", T("MỜI ĐUA"), ix + half + gap, cy, half, bh, { 38, 150, 100 }, 3) then
        clientCommand("/d1 srroom")
        clientCommand("/d1 srinv " .. id)
        close()
    end
    cy = cy + bh + gap
    if btn(d, "wave", T("VẪY CHÀO"), ix, cy, half, bh, { 58, 72, 108 }, 4) then
        local before = tab
        tab, peer = "dm", id
        send("hi " .. name .. " :smile:")
        tab = before
        close()
    end
    local v = infoOf(name)
    if btn(d, "mute", v.mute and T("BỎ CHẶN CHAT") or T("CHẶN CHAT"), ix + half + gap, cy, half, bh,
        v.mute and { 190, 50, 70 } or { 58, 72, 108 }, 5) then v.mute = not v.mute; saveInfo() end
    cy = cy + bh + gap

    txt(d, ix, cy + sh * 0.02, col(150, 162, 190, 255 * A.alpha), T("Ghi chú riêng (chỉ bạn thấy):"), iw, false, A.fs * 0.85)
    imgui.SetCursorScreenPos(V(ix, cy + sh * 0.045))
    local style = imgui.GetStyle()
    local old = style.Alpha
    style.Alpha = math.max(0.01, A.alpha)
    imgui.PushItemWidth(iw)
    if imgui.InputText("##note", noteBuf, 128) then v.note = (ffi.string(noteBuf):gsub("[\t\r\n]", " ")); saveInfo() end
    imgui.PopItemWidth()
    style.Alpha = old

    local cs = sh * 0.065                                 -- nut dong
    if btn(d, "x", "X", x + w - cs - 10, y + 10, cs, cs, { 60, 30, 44 }, 0) then close() end
    imgui.SetWindowFontScale(1)
    imgui.End()
    if font then imgui.PopFont() end
    FADE = keepFade
end)
end

-- ================= giao dien =================
local TABS = { { "main", "Chung" }, { "dm", "Riêng" }, { "trade", "Mua bán" }, { "near", "Gần" }, { "news", "Thông báo" } }
local closed, menu = {}, false
local FLAGS = imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoMove + imgui.WindowFlags.NoSavedSettings
local V4 = imgui.ImVec4
local K = 1                                        -- ti le chu hien tai
local ACCENTS_UI = { { 0, 190, 255 }, { 235, 55, 80 }, { 160, 110, 255 }, { 40, 205, 130 } }
local depth, drawErr = 0, nil
local function accent(a)
    local c = ACCENTS_UI[CFG.accent] or ACCENTS_UI[1]
    return col(c[1], c[2], c[3], a)
end
local function accentVec(a)
    local c = ACCENTS_UI[CFG.accent] or ACCENTS_UI[1]
    return V4(c[1] / 255, c[2] / 255, c[3] / 255, a or 1)
end

local function selectTab(key)
    tab, peer, scrollDown, unread[key] = key, nil, true, 0
end

local function textAt(d, x, y, color, str)
    d:AddText(V(x + 1, y + 1), col(0, 0, 0, 180), str)
    d:AddText(V(x, y), color, str)
end

-- khung kinh toi, vien mau nhan
local function window(name, x, y, w, h, alpha, extra)
    imgui.SetNextWindowPos(V(x, y), imgui.Cond.Always)
    imgui.SetNextWindowSize(V(w, h), imgui.Cond.Always)
    imgui.PushStyleColor(imgui.Col.WindowBg, V4(0.035, 0.045, 0.07, alpha))
    imgui.PushStyleColor(imgui.Col.Button, V4(0.13, 0.16, 0.23, 0.95))
    imgui.PushStyleColor(imgui.Col.ButtonHovered, V4(0.18, 0.22, 0.31, 1))
    imgui.PushStyleColor(imgui.Col.ButtonActive, accentVec(0.85))
    imgui.PushStyleColor(imgui.Col.FrameBg, V4(0.09, 0.11, 0.17, 0.98))
    imgui.PushStyleColor(imgui.Col.Border, accentVec(0.35 * math.min(1, alpha * 2)))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding, 18 * K)
    imgui.PushStyleVarFloat(imgui.StyleVar.FrameRounding, 12 * K)
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, alpha > 0.1 and 1.5 or 0)
    imgui.PushStyleVarFloat(imgui.StyleVar.Alpha, FADE)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowMinSize, V(1, 1))
    imgui.Begin(name, nil, FLAGS + (extra or 0))
    depth = depth + 1
    imgui.SetWindowFontScale(K)
end
local function done()
    depth = depth - 1
    imgui.End()
    imgui.PopStyleVar(5)
    imgui.PopStyleColor(6)
end

local function pickTr(tr)
    local n = I18N.cur()
    local s = tr[n] or tr[2]
    if not I18N.vn then s = I18N.strip(s) end
    return s
end

Race.onLog = function(text)
    add(chat.news, "news", { who = "", text = "[G-FORCE] " .. text, color = 0x9AD0FF })
end

local lastWin, lastWinAt = nil, -999
Race.onResult = function(rs)
    local rows = rs.rows
    if not rows then return end          -- chay mot minh: khong co nguoi thang
    local track = rs.sub or ""
    local w, tr = rows[1], nil
    if rs.tone == "draw" and not rs.race then
        tr = { "Seri  -  " .. track, "Draw  -  " .. track, "Hoà  -  " .. track, "Tabla  -  " .. track }
    elseif w and w.value ~= "DNF" and w.value ~= "KO" then
        local who = tostring(w.name) .. " (" .. tostring(w.value) .. ")"
        tr = { who .. " menang  -  " .. track, who .. " won  -  " .. track,
               who .. " đã thắng  -  " .. track, "Nanalo si " .. who .. "  -  " .. track }
    else
        return
    end
    if tr[2] == lastWin and now() - lastWinAt < 120 then return end
    lastWin, lastWinAt = tr[2], now()
    add(chat.news, "news", { who = "", text = pickTr(tr), tr = tr, color = 0xFFD23C })
end

local function topBar(x, y, w, h)
    for _, m in ipairs(chat.news) do          -- doi ngon ngu thi doi theo
        if m.tr then m.text = pickTr(m.tr) end
    end
    window("##gfc_bar", x, y, w, h, math.min(CFG.bg + 0.35, 0.94), imgui.WindowFlags.NoScrollbar)
    local d, o = imgui.GetWindowDrawList(), imgui.GetWindowPos()
    local list = {}
    for _, t in ipairs(TABS) do if not closed[t[1]] then list[#list + 1] = t end end
    local line = imgui.GetTextLineHeight()
    local more = line * 2.1
    local widths, total = {}, 0
    for i, t in ipairs(list) do
        widths[i] = imgui.CalcTextSize(T(t[2])).x + line * ((tab == t[1] and t[1] ~= "main") and 1.7 or 0.8)
        total = total + widths[i]
    end
    local room = w - more - 12
    local fit = room / total
    local tabScale = K                          -- mot co chu duy nhat cho moi tab (khong dung math.max / math.min)
    if fit < 0.65 then tabScale = K * 0.65 elseif fit < 1 then tabScale = K * fit end
    imgui.SetWindowFontScale(tabScale)
    local th = imgui.GetTextLineHeight()
    local cx = 6
    for i, t in ipairs(list) do
        local key, tw = t[1], widths[i] * fit
        local on = tab == key
        imgui.SetCursorPos(V(cx, 0))
        if imgui.InvisibleButton("##tab" .. key, V(tw, h)) then
            if on and key ~= "main" then closed[key] = true; selectTab("main") else selectTab(key) end
        end
        if on then
            d:AddRectFilled(V(o.x + cx + 2, o.y + 6), V(o.x + cx + tw - 2, o.y + h - 6), accent(60), h / 2)
            d:AddRectFilled(V(o.x + cx + tw * 0.28, o.y + h - 9), V(o.x + cx + tw * 0.72, o.y + h - 5), accent(255), 2)
        end
        local label = T(t[2]) .. ((on and key ~= "main") and " ×" or "")
        local size = imgui.CalcTextSize(label).x
        textAt(d, o.x + cx + (tw - size) / 2, o.y + (h - th) / 2, on and col(255, 255, 255) or col(160, 172, 196), label)
        if unread[key] > 0 then
            local c = V(o.x + cx + tw - th * 0.3, o.y + h * 0.22)
            d:AddCircleFilled(c, th * 0.38, col(245, 60, 75), 16)
            local n = unread[key] > 9 and "9+" or tostring(unread[key])
            imgui.SetWindowFontScale(K * 0.6)
            local s = imgui.CalcTextSize(n)
            d:AddText(V(c.x - s.x / 2, c.y - s.y / 2), col(255, 255, 255), n)
            imgui.SetWindowFontScale(tabScale)
        end
        cx = cx + tw
    end
    imgui.SetWindowFontScale(K)
    imgui.SetCursorPos(V(w - more, 0))
    if imgui.InvisibleButton("##gfc_more", V(more, h)) then menu = not menu end
    for k = -1, 1 do d:AddCircleFilled(V(o.x + w - more / 2 + k * line * 0.42, o.y + h / 2), line * 0.12, col(255, 255, 255), 10) end
    done()
end

local function menuWindow(x, y, w, sh)
    window("##gfc_menu", x, y, w, sh * 0.88, 0.97)
    local bh = imgui.GetTextLineHeight() * 1.9
    local function title(s) imgui.Spacing(); imgui.TextColored(accentVec(1), s); imgui.Separator() end
    local function step(label, key, by, lo, hi, fmt)
        local avail = imgui.GetContentRegionAvail().x
        imgui.Text(label)
        imgui.SameLine(avail - bh * 3.2)
        if imgui.Button("-##" .. key, V(bh, bh * 0.85)) then CFG[key] = math.max(lo, CFG[key] - by); saveCfg() end
        imgui.SameLine()
        imgui.Text(string.format(fmt, CFG[key]))
        imgui.SameLine(avail - bh + 8)
        if imgui.Button("+##" .. key, V(bh, bh * 0.85)) then CFG[key] = math.min(hi, CFG[key] + by); saveCfg() end
    end
    local function check(label, key)
        local b = imgui.new.bool(CFG[key])
        if imgui.Checkbox(label, b) then CFG[key] = b[0]; saveCfg() end
    end
    title(T("MÀU NHẤN"))
    local s = (imgui.GetContentRegionAvail().x - 24) / 4
    for i, c in ipairs(ACCENTS_UI) do
        if i > 1 then imgui.SameLine() end
        imgui.PushStyleColor(imgui.Col.Button, V4(c[1] / 255, c[2] / 255, c[3] / 255, 1))
        if imgui.Button((CFG.accent == i and "✓" or " ") .. "##ac" .. i, V(s, bh)) then CFG.accent = i; saveCfg() end
        imgui.PopStyleColor()
    end
    title(T("KHUNG"))
    step(T("Cỡ chữ"), "scale", 0.1, 0.6, 1.8, "%.1f")
    step(T("Bề ngang"), "width", 0.04, 0.3, 0.8, "%.2f")
    step(T("Chiều cao"), "height", 0.04, 0.12, 0.6, "%.2f")
    step(T("Dời ngang"), "posx", 0.02, 0, 0.6, "%.2f")
    step(T("Dời dọc"), "posy", 0.02, 0, 0.4, "%.2f")
    step(T("Độ đậm nền"), "bg", 0.1, 0, 0.9, "%.1f")
    title(T("HIỂN THỊ"))
    step(T("Số tin"), "lines", 1, 2, 12, "%d")
    step(T("Ẩn nền (s)"), "barfade", 5, 0, 60, "%d")
    step(T("Ẩn chữ (s)"), "msgfade", 5, 0, 60, "%d")
    check(T("Gửi không dấu"), "no_accent")
    check(T("Chữ trên đầu"), "bubble")
    check(T("Dọn chat gốc"), "wipe_original")
    title(T("KHÁC"))
    for _, t in ipairs(TABS) do
        if closed[t[1]] and imgui.Button(T("Mở lại tab ") .. T(t[2]), V(-1, bh)) then closed[t[1]] = nil end
    end
    if imgui.Button(T("Xoá tin của tab này"), V(-1, bh)) then
        if tab == "dm" then chat.dm = {} else chat[tab] = {} end
        menu = false
    end
    if imgui.Button(T("Đóng"), V(-1, bh)) then menu = false end
    if imgui.IsWindowHovered() and imgui.IsMouseDragging(0) then imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y) end
    done()
end

-- tra ve chieu cao da ve
local contentH = 0
local function messages(x, y, w, sh, bg)
    local typing = open[0]
    local dmList = tab == "dm" and not peer
    local interactive = typing or dmList
    local list = tab == "dm" and (peer and thread(peer) or {}) or chat[tab]
    if not interactive and #list == 0 then return 0 end
    local maxH = sh * CFG.height
    local h = (interactive or contentH > maxH) and maxH or 0
    window("##gfc_list", x, y, w, h, typing and math.max(CFG.bg, 0.75) or bg,
        interactive and 0 or imgui.WindowFlags.NoInputs + imgui.WindowFlags.NoScrollbar)
    if dmList then
        for _, id in ipairs(playerList()) do
            local n = chat.dm[id] and #chat.dm[id] or 0
            if imgui.Button(string.format("%s (%d)%s##p%d", names[id], id, n > 0 and "  -  " .. n .. " tin" or "", id), V(-1, imgui.GetTextLineHeight() * 2)) then
                peer, scrollDown = id, true
            end
        end
    else
        if tab == "dm" and typing and imgui.Button(T("XEM HỒ SƠ ") .. (names[peer] or peer), V(-1, imgui.GetTextLineHeight() * 1.7)) then showProfile(peer) end
        local d, o = imgui.GetWindowDrawList(), imgui.GetWindowPos()
        local from = typing and 1 or math.max(#list - CFG.lines + 1, 1)
        for i = from, #list do
            local m = list[i]
            local top = imgui.GetCursorScreenPos().y
            drawMessage(i, m)
            local bottom = imgui.GetCursorScreenPos().y - 6
            local c = rgbVec(m.color or 0x7FD0FF)        -- vach mau theo nguoi gui
            d:AddRectFilled(V(o.x + 3, top + 2), V(o.x + 7, bottom), col(c.x * 255, c.y * 255, c.z * 255, 210), 2)
        end
    end
    contentH = imgui.GetCursorPosY() + 8
    local drawn = imgui.GetWindowHeight()
    if typing and imgui.IsWindowHovered() and imgui.IsMouseDragging(0) then imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y) end
    if scrollDown or not interactive then imgui.SetScrollHereY(1.0); scrollDown = false end
    done()
    return drawn
end

local function inputBar(x, y, w, sh)
    window("##gfc_input", x, y, w, 0, 0.94)
    local line = imgui.GetTextLineHeight()
    local avail, bh = imgui.GetContentRegionAvail().x, line * 1.8
    imgui.PushItemWidth(avail - line * 10)
    local enter = imgui.InputText("##msg", input, 256, imgui.InputTextFlags.EnterReturnsTrue)
    imgui.PopItemWidth()
    imgui.SameLine()
    if imgui.Button(":)", V(line * 2.4, bh)) then picker = not picker end
    imgui.SameLine()
    imgui.PushStyleColor(imgui.Col.Button, accentVec(0.9))
    local tap = imgui.Button(T("GỬI"), V(line * 3.6, bh))
    imgui.PopStyleColor()
    if tap or enter then
        if send(ffi.string(input)) then ffi.fill(input, 256); open[0] = false end
    end
    imgui.SameLine()
    if imgui.Button("×", V(-1, bh)) then open[0], picker = false, false end
    if picker then
        local s = line * 2
        for _, name in ipairs(ICON_ORDER) do
            local p = imgui.GetCursorScreenPos()
            if imgui.Button("##i" .. name, V(s, s)) then append(":" .. name .. ":") end
            ICONS[name](imgui.GetWindowDrawList(), p.x + s * 0.15, p.y + s * 0.15, s * 0.7)
            imgui.SameLine()
        end
        for _, name in ipairs(gifNames) do
            local p = imgui.GetCursorScreenPos()
            if imgui.Button("##g" .. name, V(s, s)) then append(":" .. name .. ":") end
            imgui.GetWindowDrawList():AddImage(frameOf(name), p, V(p.x + s, p.y + s))
            imgui.SameLine()
        end
        imgui.NewLine()
    end
    if now() < warnUntil then imgui.TextColored(V4(1, 0.45, 0.35, 1), warn)
    elseif tab == "dm" and peer then imgui.TextColored(accentVec(1), T("Đang nhắn riêng: ") .. (names[peer] or peer)) end
    done()
end

local function typeHint(x, y, sh)
    window("##gfc_hint", x, y, sh * 0.6 * K, 0, math.max(CFG.bg, 0.5))
    if imgui.InvisibleButton("##gfc_type", V(-1, imgui.GetTextLineHeight() * 1.2)) then
        if tab == "news" then selectTab("main") end
        if not (tab == "dm" and not peer) then open[0], scrollDown = true, true end
    end
    local p = imgui.GetItemRectMin()
    textAt(imgui.GetWindowDrawList(), p.x + 6, p.y + 2, col(180, 190, 212), T("Chạm để nhắn tin..."))
    done()
end

local function drawChat(self)
    font = hud.fonts and hud.fonts.menu
    self.HideCursor = true
    local io_ = imgui.GetIO()
    local sw, sh = io_.DisplaySize.x, io_.DisplaySize.y
    loadGifs()
    if font then imgui.PushFont(font) end
    K = CFG.scale * 0.7 * math.max(28, sh * 0.048) / 24      -- font menu co 24px
    local x, y, w = sw * CFG.posx, sh * CFG.posy, sw * CFG.width
    if hud.tune.isOpen() then          -- bang tune ben phai: thu khung chat de khong de len
        local left = sw - math.max(360, math.min(sw * 0.34, sw * 0.5)) - 16
        w = math.max(math.min(w, left - x), sw * 0.3)
        menu = false
    end
    local barH = sh * 0.075 * math.max(CFG.scale, 0.8)
    -- nut bat / tat chat, luon o cung mot cho ben trai khung
    local side = sh * 0.07
    local bx, by = math.max(x - side - 8, 0), y
    local total = unread.main + unread.dm + unread.trade
    FADE = 1
    if CFG.btnx >= 0 then bx, by = (sw - side) * CFG.btnx / 100, (sh - side) * CFG.btny / 100 end
    -- chat dang khong nhin thay (da tat, hoac tu an): bam nut luon luon hien lai
    local gone = not CFG.visible or (CFG.barfade > 0 and now() - lastUse > CFG.barfade)
    window("##gfc_power", bx, by, side, side, gone and 0.75 or 0.6, imgui.WindowFlags.NoScrollbar)
    local d, o = imgui.GetWindowDrawList(), imgui.GetWindowPos()
    imgui.InvisibleButton("##gfc_toggle", V(side - 12, side - 12))
    local what, nx, ny = hud.drag(pbtn, bx, by, side, sw, sh)
    if nx then
        CFG.btnx, CFG.btny = nx, ny
        if what == "drop" then saveCfg() end
    elseif what == "click" then
        CFG.visible = gone
        open[0], menu, lastUse = false, false, now()
        saveCfg()
    end
    local c = col(255, 255, 255, gone and 140 or 230)                  -- bong bong chat
    d:AddRectFilled(V(o.x + side * 0.22, o.y + side * 0.26), V(o.x + side * 0.78, o.y + side * 0.62), c, side * 0.1)
    d:AddTriangleFilled(V(o.x + side * 0.32, o.y + side * 0.6), V(o.x + side * 0.48, o.y + side * 0.6), V(o.x + side * 0.3, o.y + side * 0.78), c)
    if gone then
        d:AddLine(V(o.x + side * 0.2, o.y + side * 0.8), V(o.x + side * 0.8, o.y + side * 0.2), col(235, 60, 70), 5)
        if total > 0 then d:AddCircleFilled(V(o.x + side * 0.78, o.y + side * 0.22), side * 0.11, col(255, 200, 40), 12) end
    end
    done()
    if CFG.visible then
        if open[0] or menu or (tab == "dm" and not peer) then lastUse = now() end
        local function fadeAfter(since, wait_)
            if wait_ <= 0 then return 1 end
            return math.max(0, math.min(1, 1 - (now() - since - wait_) / 0.8))
        end
        local chrome = fadeAfter(lastUse, CFG.barfade)                       -- nen, thanh tab, nut go
        local text = CFG.barfade <= 0 and 1 or fadeAfter(math.max(lastUse, lastMsg), CFG.msgfade)
        if chrome > 0.02 then
            FADE = chrome
            topBar(x, y, w, barH)
            unread[tab] = 0
        end
        local top = y + barH + 6
        local h = 0
        if math.max(chrome, text) > 0.02 then
            FADE = math.max(chrome, text)
            h = messages(x, top, w, sh, CFG.bg * chrome / FADE)
        end
        local below = top + (h > 0 and h + 6 or 0)
        if open[0] then FADE = 1; inputBar(x, below, w, sh)
        elseif chrome > 0.02 then FADE = chrome; typeHint(x, below, sh) end
        FADE = 1
        if menu then menuWindow(x + w + 8 < sw * 0.68 and x + w + 8 or sw * 0.68, y, sw * 0.3, sh) end
        -- vung cham de hien lai chat / khong bat cham 2 lan vao nguoi choi
        local full = open[0] or menu or (tab == "dm" and not peer)
        chatRect = { x, y, w, full and sh * 0.85 or barH + math.max(h, sh * 0.1) }
    else
        chatRect = nil
    end
    if font then imgui.PopFont() end
end

imgui.OnFrame(function()
    if type(isGamePaused) == "function" and isGamePaused() then return false end
    if hidden() then return false end
    return type(isSampAvailable) ~= "function" or isSampAvailable()
end, function(self)
    local ok, err = pcall(drawChat, self)
    if ok then return end
    while depth > 0 do done() end
    FADE = 1
    if drawErr ~= tostring(err) then
        drawErr = tostring(err)
        print("[G-FORCE] loi chat: " .. drawErr)
        say("chat: " .. drawErr:sub(-120))
    end
end)

-- ================= chu noi tren dau =================
do
local function clip(v) if v < 0 then return 0 elseif v > 1 then return 1 end return v end

-- chia tin thanh cac dong: chu, icon :smile:, sticker dong
local function layout(text, font, size, maxw)
    imgui.PushFont(font)
    local k = size / imgui.GetFontSize()
    local function width(s) return imgui.CalcTextSize(s).x * k end
    local space = width(" ")
    local lines = { { w = 0, h = size } }
    local function push(item)
        local l = lines[#lines]
        if #l > 0 and l.w + space + item.w > maxw then
            if #lines >= 4 then return false end
            l = { w = 0, h = size }
            lines[#lines + 1] = l
        end
        if #l > 0 then l.w = l.w + space end
        item.x = l.w
        l[#l + 1] = item
        l.w = l.w + item.w
        if item.h > l.h then l.h = item.h end
        return true
    end
    for token in text:gmatch("%S+") do
        local code = token:match("^:([%w_]+):$")
        if code and gifs[code] then
            if not push({ gif = code, w = size * 3, h = size * 3 }) then break end
        elseif code and ICONS[code] then
            if not push({ icon = code, w = size, h = size }) then break end
        else
            if not I18N.vn then token = I18N.strip(token) end
            local part, full = "", false
            for ch in token:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
                if part ~= "" and width(part .. ch) > maxw then
                    if not push({ s = part, w = width(part), h = size }) then full = true; break end
                    part = ""
                end
                part = part .. ch
            end
            if full or not push({ s = part, w = width(part), h = size }) then break end
        end
    end
    imgui.PopFont()
    return lines
end

local function draw()
    local font = hud.fonts and hud.fonts.menu
    if not font then return end
    local io_ = imgui.GetIO()
    local sh = io_.DisplaySize.y
    local mx, my, mz = getCharCoordinates(PLAYER_PED)
    local _, me = myName()
    local d = imgui.GetBackgroundDrawList()
    local t = now()
    for id, b in pairs(bubble.list) do
        local age = t - b.at
        if age > b.life then
            bubble.list[id] = nil
        else
            local ped
            if id == me then ped = PLAYER_PED
            elseif sampIsPlayerConnected(id) then
                local ok, h = sampGetCharHandleBySampPlayerId(id)
                if ok and doesCharExist(h) then ped = h end
            end
            if ped then
                local x, y, z = getCharCoordinates(ped)
                local far = math.sqrt((x - mx) ^ 2 + (y - my) ^ 2 + (z - mz) ^ 2)
                if far < 30 and isPointOnScreen(x, y, z + 1.2, 0.5) then
                    local sx, sy = convert3DCoordsToScreen(x, y, z + 1.2)
                    local size = sh * 0.034 * (1 - 0.25 * far / 30)
                    local lines = layout(b.text, font, size, sh * 0.5)
                    local w, h = 0, 0
                    for _, l in ipairs(lines) do
                        if l.w > w then w = l.w end
                        h = h + l.h
                    end
                    local alpha = clip(age / 0.15)
                    local left = clip((b.life - age) / 0.5)
                    if left < alpha then alpha = left end
                    local padx, pady, tail = size * 0.55, size * 0.35, size * 0.4
                    local rise = (1 - clip(age / 0.2)) * size * 0.6
                    local bottom = sy - sh * 0.045 + rise          -- chua cho ten nhan vat
                    local x1, x2 = sx - w / 2 - padx, sx + w / 2 + padx
                    local y2 = bottom - tail
                    local y1 = y2 - h - pady * 2
                    local a = ACCENTS_UI[CFG.accent] or ACCENTS_UI[1]
                    local function c(r, g, bl, al)
                        return imgui.ColorConvertFloat4ToU32(imgui.ImVec4(r / 255, g / 255, bl / 255, al / 255 * alpha))
                    end
                    local back = c(14, 18, 30, 220)
                    d:AddRectFilled(V(x1, y1), V(x2, y2), back, size * 0.55)
                    d:AddRect(V(x1, y1), V(x2, y2), c(a[1], a[2], a[3], 200), size * 0.55, 15, 2)
                    d:AddTriangleFilled(V(sx - tail, y2), V(sx + tail, y2), V(sx, bottom), back)
                    local cy = y1 + pady
                    for _, l in ipairs(lines) do
                        local cx = sx - l.w / 2
                        for _, it in ipairs(l) do
                            local px, py = cx + it.x, cy + (l.h - it.h) / 2
                            if it.s then
                                d:AddTextFontPtr(font, size, V(px + 1, py + 1), c(0, 0, 0, 180), it.s)
                                d:AddTextFontPtr(font, size, V(px, py), c(255, 255, 255, 255), it.s)
                            elseif it.gif then
                                d:AddImage(frameOf(it.gif), V(px, py), V(px + it.w, py + it.h), V(0, 0), V(1, 1), c(255, 255, 255, 255))
                            else
                                local keep = FADE
                                FADE = alpha
                                ICONS[it.icon](d, px, py, size)
                                FADE = keep
                            end
                        end
                        cy = cy + l.h
                    end
                end
            end
        end
    end
end

local lastErr
local frame = imgui.OnFrame(function()
    if not CFG.bubble or not CFG.visible or next(bubble.list) == nil then return false end
    if type(isGamePaused) == "function" and isGamePaused() then return false end
    if hidden() then return false end
    return convert3DCoordsToScreen ~= nil and isPointOnScreen ~= nil
end, function(self)
    self.HideCursor = true
    loadGifs()
    local ok, err = pcall(draw)
    if not ok and lastErr ~= tostring(err) then
        lastErr = tostring(err)
        print("[G-FORCE] loi chu tren dau: " .. lastErr)
    end
end)
frame.HideCursor = true
end

-- ================= don chat SAMP goc =================
-- MonetLoader khong co ham an / doc khung chat. Tin tu server da bi chan o tren; con lai la tin cua client va
-- cua script khac, nen dinh ky day chung ra khoi khung bang cac dong trong.
local function hideSampChat()
    if not CFG.wipe_original then return end
    for _ = 1, 20 do sampAddChatMessage(" ", 0) end
end

function M.run()
    while not isSampAvailable() do wait(200) end
    loadCfg()
    saveCfg()          -- de config.txt co san cac dong can sua
    if (CFG.barfade > 0 and CFG.barfade < 5) or (CFG.msgfade > 0 and CFG.msgfade < 5) then   -- cuu cau hinh an qua nhanh
        CFG.visible, CFG.barfade, CFG.msgfade = true, 0, 0
        saveCfg()
    end
    sampRegisterChatCommand("gfchat", function() CFG.visible = not CFG.visible; open[0], lastUse = false, now(); saveCfg() end)
    sampRegisterChatCommand("gfchatreset", function()
        CFG.visible, CFG.barfade, CFG.msgfade, CFG.btnx, CFG.btny = true, 0, 0, -1, -1
        open[0], lastUse = false, now(); saveCfg()
    end)
    sampRegisterChatCommand("gfpro", function(a) if tonumber(a) then showProfile(tonumber(a)) end end)
    if not hasEv then
        sampAddChatMessage("[gfchat] thieu thu vien samp.events", -1)
        CFG.hide_original = false
    end
    local wipeAt = 0
    while true do
        -- 6 giay mot lan: kip doc thong bao cua mod khac truoc khi bi day di
        if now() >= wipeAt then wipeAt = now() + 6; hideSampChat() end
        wait(300)
    end
end

return M
end)()

function onTouch(kind, id, x, y)
    if Intro.active() then return end      -- intro tu nhan cham qua imgui
    local r = Street.onTouch(kind, id)          -- van tinh la co thao tac (chong AFK)
    if r == false then return false end
    if hud.chat then
        local ok, used = pcall(hud.chat.touch, kind, id, x, y)
        if ok and used == false then return false end     -- cham 2 lan vao nguoi choi
    end
    pcall(st.lookTouch, kind, id, x, y)
    return FlyCam.onTouch(kind, id, x, y)
end

function main()
    -- chong chay 2 ban G-FORCE (vd: gforce.lua + gforce_1.lua): giu BUILD cao nhat, bang nhau thi giu gforce.lua
    wait(1000)
    local stop = false
    pcall(function()
        local function info(s)
            local f = io.open(s.path, "rb"); if not f then return nil end
            local code = f:read("*a"); f:close()
            if not code:find('script_name("G-FORCE PROJECT")', 1, true) then return nil end
            local build = tonumber(code:match("local U = { BUILD = (%d+)")) or 0
            local main = s.path:lower():match("[/\\]gforce%.lua$") and 1 or 0
            return build * 2 + main
        end
        local me = thisScript()
        local mine = info(me)
        if not mine then return end
        for _, s in ipairs(script.list()) do
            if s.path ~= me.path then
                local other = info(s)
                if other then
                    local lose = other > mine and me or s
                    local path = lose.path
                    os.remove(path .. ".bak")
                    os.rename(path, path .. ".bak")     -- doi ten de lan sau khong nap nua
                    print("[G-FORCE] tat ban trung: " .. path)
                    if lose == me then stop = true; return end
                    s:unload()
                end
            end
        end
    end)
    if stop then thisScript():unload(); return end

    if type(isSampLoaded) ~= "function" or isSampLoaded() then
        while not sampReady() do wait(100) end
    end

    math.randomseed(os.time())
    safe("intro", Intro.seed)
    loadCfg()
    if ui then for k, v in pairs(cfg) do ui[k][0] = v end end

    if type(sampRegisterChatCommand) == "function" then
        if type(isSampLoaded) ~= "function" or isSampLoaded() then
            local function openTab(t) if menuOpen then hud.openTab = t; menuOpen[0] = true end end
            sampRegisterChatCommand("gf", cmd)
            sampRegisterChatCommand("gftune", function() cmd("tune") end)
            safe("map", MapSel.init)
            sampRegisterChatCommand("gflogin", function() Race.dcLogin() end)
            sampRegisterChatCommand("gfcode", function(a) Race.dcCode(a) end)
            sampRegisterChatCommand("d1", Race.command)
            safe("race hook", Race.hook)
            sampRegisterChatCommand("dcam", cmd)
            sampRegisterChatCommand("flycam", function() FlyCam.want = not FlyCam.on end)
            sampRegisterChatCommand("intro", function() hud.playIntro = true end)
            sampRegisterChatCommand("amb", function() openTab("street") end)
            sampRegisterChatCommand("afkmode", function() Street.wantAfk = true end)
            sampRegisterChatCommand("fx", function() openTab("fx") end)
            sampRegisterChatCommand("tc", function() openTab("timecyc") end)
            say(I18N.chat("msg_loaded"))
        end
    else
        print("[G-FORCE] khong co sampRegisterChatCommand")
    end

    safe("tune init", hud.tune.init)
    if hud.chat and type(isSampLoaded) ~= "function" or hud.chat and isSampLoaded() then
        lua_thread.create(function()
            local ok, err = pcall(hud.chat.run)
            if not ok then print("[G-FORCE] loi chat: " .. tostring(err)) end
        end)
    end

    st.useAttach = (type(attachCameraToVehicleLookAtChar) == "function")
    if not st.useAttach then
        print("[G-FORCE] khong co attachCameraToVehicleLookAtChar -> dung camera FIXED (co the con giat)")
    end

    local ped = PLAYER_PED or playerPed
    local last = clockNow()
    local wasOpen = false

    while true do
        wait(0)

        local now = clockNow()
        local dt = clamp(now - last, 0.001, 0.05)
        last = now

        -- intro
        if imgui then
            if not Intro.done then safe("intro", Intro.autoStart, now) end
            if hud.playIntro then
                hud.playIntro = false
                Intro.done = true
                Street.exitAfk()
                menuOpen[0] = false
                safe("intro", Intro.start)
            end
            safe("intro", Intro.update, dt)
        end
        if Race.wantSettings and menuOpen then                -- nut CAI DAT trong panel D1
            hud.openTab, menuOpen[0] = Race.wantSettings, true
            Race.wantSettings = nil
        end
        if Race.wantTune then Race.wantTune = nil; hud.tune.open() end
        if Race.wantFly then Race.wantFly = nil; FlyCam.want = true end
        local panelOpen = menuOpen ~= nil and menuOpen[0]
        local introBusy = Intro.active()
        if introBusy and panelOpen then menuOpen[0] = false; panelOpen = false end
        safe("race", Race.update, dt, (panelOpen and cfg.music) or introBusy or Street.isAfk())
        safe("timecyc", hud.timecyc.update)
        safe("tune", hud.tune.update)
        safe("ambient", Street.update, dt, introBusy, panelOpen or Race.running() or FlyCam.on)
        safe("lb", Race.lbTick, dt)
        if Street.isAfk() and panelOpen then menuOpen[0] = false; panelOpen = false end
        if imgui then imgui.DisableInput = Street.isAfk() end

        musicUpdate(dt, panelOpen or Race.hubOpen())

        if FlyCam.wantMenu then
            FlyCam.wantMenu = false
            if menuOpen then hud.openTab, menuOpen[0] = "flycam", true; panelOpen = true end
        end
        for key in pairs(FlyCam.changed) do          -- chinh bang nut / vuot: dong bo lai bang cai dat
            if ui then ui[key][0] = cfg[key] end
            FlyCam.changed[key] = nil
            hud.dirty = true
        end

        if skin.report then
            local r = skin.report
            skin.report = nil
            for _, line in ipairs(r) do say(line:sub(1, 200)) end
        end
        if hud.err and hud.err ~= hud.errShown then
            hud.errShown = hud.err
            print("[G-FORCE] LOI UI: " .. hud.err)
            say(I18N.chat("msg_ui_err", hud.err:sub(1, 150)))
        end
        if hud.dirty and now - (st.lastSave or 0) > 2.5 then saveCfg(); hud.dirty = false; st.lastSave = now end
        if menuOpen then
            if wasOpen and not menuOpen[0] then saveCfg() end
            wasOpen = menuOpen[0]
        end

        local car = nil
        if not gamePaused() and isCharInAnyCar(ped)
           and not isCharInAnyHeli(ped)
           and not isCharInAnyPlane(ped)
           and not isCharInAnyBoat(ped) then
            car = storeCarCharIsInNoSave(ped)
        end

        if Race.botCam ~= nil then FlyCam.want, Race.botCam = Race.botCam, nil end   -- nut FREE CAM cua bot editor
        Race.camOn = FlyCam.on
        safe("flycam", FlyCam.update, dt, panelOpen, introBusy or Street.isAfk() or Race.running())

        safe("tilt", hud.tilt.update, dt, car, panelOpen or FlyCam.on or introBusy)

        if FlyCam.on then
            st.active, st.inCar, hud.visible = false, false, false   -- fly cam giu quyen camera
        elseif not car then
            st.inCar = false
            hud.visible = false
            camRelease()
        else
            local px, py, pz = getCarCoordinates(car)
            local h = getCarHeading(car)
            local vx, vy = getCarSpeedVector(car)
            local kmh = getCarSpeed(car) * 3.6
            hud.kmh = kmh
            hud.visible = true

            local hr = math.rad(h)
            local fx, fy = -math.sin(hr), math.cos(hr)
            local dot = vx * fx + vy * fy

            local rawSlip = 0
            local weight = clamp((kmh - cfg.minspeed) / 25, 0, 1)
            local vlen = math.sqrt(vx * vx + vy * vy)
            local cosA = (vlen > 0.001) and (dot / vlen) or 1
            st.cosA = cosA

            if not st.inCar then
                st.inCar = true; st.slip = 0; st.kmhS = kmh
                st.revMode = false; st.rev = 0; st.revT = 0; st.stopT = 0
                st.revV = 0; st.sinceSlow = 0
                st.steer = 0; st.lastH = nil
                st.look.yaw, st.look.id, st.look.drag = 0, nil, false
            end

            -- goc danh lai: tu nut/analog, neu khong co thi uoc luong tu toc do xoay cua xe
            do
                local yawRate = 0
                if st.lastH then yawRate = normAngle(h - st.lastH) / dt end   -- do/giay, duong = quay trai
                st.lastH = h
                st.yawRate = yawRate
                local src = math.floor(cfg.steersrc + 0.5)
                local stick = (src ~= 2) and readStick() or nil      -- native: chi goi khi duoc chon
                if stick and math.abs(stick) > 0.02 then st.stickT = now end
                local useStick = stick ~= nil and (src == 1 or (src == 0 and (now - st.stickT) < 3.0))
                local steer = 0
                if useStick then
                    steer = stick; st.src = "stick"
                else
                    local vs = (kmh / 3.6) * ((dot >= 0) and 1 or -1)
                    if math.abs(vs) > 2 then
                        steer = clamp(-math.atan(2.7 * math.rad(yawRate) / vs) / 0.6, -1, 1)
                    end
                    st.src = "est"
                end
                st.steer = st.steer + (steer - st.steer) * smooth(cfg.wheelrate, dt)
                hud.wheelDeg = st.steer * cfg.wheellock / 2
                hud.gear = estGear(kmh, dot < 0 and kmh > 2)
            end

            -- phat hien di lui (co tre + hysteresis de khong nhay khi drift ngang)
            if not cfg.reversecam then
                st.revMode = false
            else
                -- lui that = vua di cham / dung roi moi lui. Xe dang chay nhanh ma quay dau
                -- (spin, drift qua goc) thi phai lui thang va on dinh mot luc moi tinh.
                if kmh <= 8 then st.sinceSlow = 0 else st.sinceSlow = st.sinceSlow + dt end
                if kmh > 8 then
                    local want, wait = st.revMode, cfg.revdelay
                    if not st.revMode then
                        if st.sinceSlow < 2.5 and cosA < -0.6 then
                            want = true
                        elseif cosA < -0.9 and math.abs(st.yawRate) < 35 then
                            want, wait = true, cfg.revdelay + 0.9
                        end
                    elseif cosA > 0.35 then
                        want = false
                    end
                    if want ~= st.revMode then
                        st.revT = st.revT + dt
                        if st.revT > wait then st.revMode = want; st.revT = 0 end
                    else
                        st.revT = 0
                    end
                    st.stopT = 0
                elseif kmh < 2 and st.revMode then
                    st.stopT = st.stopT + dt          -- dung han -> tra camera ve phia sau
                    if st.stopT > 1.2 then st.revMode = false; st.stopT = 0 end
                end
            end

            -- goc truot: so voi huong dau xe (tien) hoac huong duoi xe (lui)
            if kmh > cfg.minspeed and vlen > 0.001 then
                local vh = math.deg(math.atan2(-vx, vy))
                if st.revMode then
                    rawSlip = clamp(normAngle(vh - (h + 180)), -90, 90)
                elseif dot > 0 then
                    rawSlip = clamp(normAngle(vh - h), -90, 90)
                end
            end
            st.slip = st.slip + (rawSlip * weight - st.slip) * smooth(cfg.slipfilter, dt)

            -- diem drift
            local ang = math.abs(st.slip)
            if ang > 12 and kmh > math.max(30, cfg.minspeed) then
                drift.cur = drift.cur + ang * kmh * dt * 0.02
                drift.timer = 1.2
            elseif drift.cur > 0 then
                drift.timer = drift.timer - dt
                if drift.timer <= 0 then
                    drift.total = drift.total + math.floor(drift.cur)
                    drift.best = math.max(drift.best, math.floor(drift.cur))
                    drift.cur = 0
                end
            end

            -- camera
            if not cfg.enabled then
                camRelease()
            else
                if not st.active then
                    st.active = true
                    st.rev = st.revMode and 1 or 0
                    st.revV = 0
                    st.ch = h
                    st.psInit = false
                    st.dist, st.collf = cfg.dist, 1.0
                end

                -- huong camera (the gioi) lam muot theo thoi gian: cam xoay cham hon xe
                -- st.ch chi bam theo xe / goc drift; vong xoay lui 180 do tinh rieng bang lo xo
                -- giam chan nen bat dau em, dung em, doi y giua chung cung khong giat
                local goal = st.revMode and 1 or 0
                if goal == 1 and st.rev < 0.02 then
                    -- vong ve phia dang danh lai de cam khong quet nguoc
                    if math.abs(st.steer) > 0.1 then st.revSide = st.steer > 0 and 1 or -1 end
                end
                local w, step = cfg.revrate * 1.2, math.min(dt, 0.05)
                st.revV = (st.revV + w * w * (goal - st.rev) * step) / (1 + 2 * w * step + w * w * step * step)
                st.rev = st.rev + st.revV * step
                local target = h + st.slip * cfg.drift
                local rate = cfg.follow + (1 - weight) * 3.0
                st.ch = lerpAngle(st.ch, target, smooth(rate, dt))
                local view = st.ch + 180 * st.rev * st.revSide
                -- nhin quanh: xe chay va da nha tay thi tu quay ve goc
                local L = st.look
                if not cfg.look_on then L.yaw = 0
                elseif kmh > 5 and not L.drag then
                    local k = smooth(cfg.look_back, dt)
                    L.yaw = L.yaw - L.yaw * k
                end
                view = view - L.yaw
                local off = view - h     -- co the ~180 khi di lui; sin/cos khong can chuan hoa

                st.kmhS = st.kmhS + (kmh - st.kmhS) * smooth(3, dt)
                local sp = clamp(st.kmhS / 150, 0, 1)
                st.dist = st.dist + ((cfg.dist + sp * cfg.speeddist) - st.dist) * smooth(4, dt)

                local d = st.dist
                if cfg.collision then
                    local cr = math.rad(view)
                    local f = hitFraction(px, py, pz + 1.0,
                        px + math.sin(cr) * d, py - math.cos(cr) * d, pz + cfg.height)
                    if f < st.collf then st.collf = f
                    else st.collf = st.collf + (f - st.collf) * smooth(3, dt) end
                    d = d * st.collf
                end

                if cfg.fpv then
                    -- camera gan theo xe, chi doi vi tri mat va diem nhin
                    local a = math.rad((st.revMode and 0 or st.slip * cfg.fp_drift) - L.yaw)
                    local lx = cfg.fp_x - 10 * math.sin(a)
                    local ly = cfg.fp_y + 10 * math.cos(a)
                    local lz = cfg.fp_z + 10 * math.tan(math.rad(cfg.fp_pitch))
                    local roll = cfg.roll + st.slip * cfg.driftroll
                    local done = type(attachCameraToVehicle) == "function"
                        and pcall(attachCameraToVehicle, car, cfg.fp_x, cfg.fp_y, cfg.fp_z, lx, ly, lz, roll, 2)
                    if not done and hasOffsetFn then
                        local cx, cy, cz = getOffsetFromCarInWorldCoords(car, cfg.fp_x, cfg.fp_y, cfg.fp_z)
                        local tx, ty, tz = getOffsetFromCarInWorldCoords(car, lx, ly, lz)
                        setFixedCameraPosition(cx, cy, cz, 0.0, 0.0, 0.0)
                        pointCameraAtPoint(tx, ty, tz, 2)
                    end
                end

                if not cfg.fpv and st.useAttach then
                    -- vi tri camera tinh theo he toa do CUA XE; engine tu cap nhat theo xe moi frame
                    local o = math.rad(off + cfg.yaw)
                    local ox, oy, oz = slopeOffset(car, dt,
                        d * math.sin(o) + cfg.offx, -d * math.cos(o), cfg.height)
                    local roll = cfg.roll + st.slip * cfg.driftroll
                    local ok, err
                    if cfg.tvehicle and type(attachCameraToVehicleLookAtVehicle) == "function" then
                        ok, err = pcall(attachCameraToVehicleLookAtVehicle, car, ox, oy, oz, car, roll, 2)
                    else
                        ok, err = pcall(attachCameraToVehicleLookAtChar, car, ox, oy, oz, ped, roll, 2)
                    end
                    if not ok then
                        print("[G-FORCE] attach loi: " .. tostring(err) .. " -> chuyen sang FIXED")
                        st.useAttach = false
                    end
                end

                if not cfg.fpv and not st.useAttach then
                    local cr = math.rad(view + cfg.yaw)
                    local bx, by = math.sin(cr), -math.cos(cr)
                    local rx, ry = math.cos(cr), math.sin(cr)
                    setFixedCameraPosition(px + bx * d + rx * cfg.offx, py + by * d + ry * cfg.offx,
                        pz + cfg.height, 0.0, 0.0, 0.0)
                    pointCameraAtPoint(px - bx * 6.0, py - by * 6.0, pz + 0.9, 2)
                end
            end
        end
    end
end

function onScriptTerminate(s, quit)
    if s == thisScript() then
        pcall(FlyCam.stop)
        pcall(Street.shutdown)
        pcall(Race.shutdown)
        pcall(MapSel.shutdown)
        pcall(Intro.shutdown)
        pcall(hud.timecyc.shutdown)
        pcall(hud.tune.shutdown)
        pcall(hud.tilt.shutdown)
        if mus.stream then
            pcall(setAudioStreamState, mus.stream, 0)
            pcall(releaseAudioStream, mus.stream)
        end
        pcall(restoreCameraJumpcut)
    end
end
