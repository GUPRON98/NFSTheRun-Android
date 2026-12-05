.class public interface abstract Lq;
.super Ljava/lang/Object;


# static fields
.field public static final a_:[I

.field public static final b_:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 113

    const/16 v0, 0x70

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lq;->a_:[I

    const-string v111, "/hdr"

    const-string v112, "/moregames"

    const-string v1, "/anim3d.bin"

    const-string v2, "/animdata.bin"

    const-string v3, "/animrig_camera.m3g"

    const-string v4, "/animrig_car.m3g"

    const-string v5, "/background0.png"

    const-string v6, "/cars.bin"

    const-string v7, "/car_bmw_m3_gts.m3g"

    const-string v8, "/car_boss302.m3g"

    const-string v9, "/car_camaroz28.m3g"

    const-string v10, "/car_cop_standard.m3g"

    const-string v11, "/car_lamborghini_murcielago.m3g"

    const-string v12, "/car_nissan_gtr.m3g"

    const-string v13, "/car_sedan.m3g"

    const-string v14, "/car_taurus_sho.m3g"

    const-string v15, "/cinematics.bin"

    const-string v16, "/city.m3g"

    const-string v17, "/city_10.bin"

    const-string v18, "/city_14.bin"

    const-string v19, "/city_16.bin"

    const-string v20, "/city_17.bin"

    const-string v21, "/city_20.bin"

    const-string v22, "/city_22.bin"

    const-string v23, "/city_26.bin"

    const-string v24, "/city_27.bin"

    const-string v25, "/city_28.bin"

    const-string v26, "/city_30.bin"

    const-string v27, "/city_32.bin"

    const-string v28, "/city_36.bin"

    const-string v29, "/city_37.bin"

    const-string v30, "/city_38.bin"

    const-string v31, "/city_40.bin"

    const-string v32, "/city_42.bin"

    const-string v33, "/city_44.bin"

    const-string v34, "/city_46.bin"

    const-string v35, "/city_48.bin"

    const-string v36, "/color.bin"

    const-string v37, "/Com.png"

    const-string v38, "/cop_light_blue.png"

    const-string v39, "/cop_light_red.png"

    const-string v40, "/ea_logo.png"

    const-string v41, "/events.bin"

    const-string v42, "/flow.bin"

    const-string v43, "/fx.m3g"

    const-string v44, "/hud.png"

    const-string v45, "/hud_cop.png"

    const-string v46, "/hud_touch.png"

    const-string v47, "/image.bin"

    const-string v48, "/keyframes.bin"

    const-string v49, "/layouts2.bin"

    const-string v50, "/layout_common.png"

    const-string v51, "/loading.png"

    const-string v52, "/master_layout.png"

    const-string v53, "/mountain.m3g"

    const-string v54, "/mountain_10.bin"

    const-string v55, "/mountain_14.bin"

    const-string v56, "/mountain_16.bin"

    const-string v57, "/mountain_18.bin"

    const-string v58, "/mountain_20.bin"

    const-string v59, "/mountain_22.bin"

    const-string v60, "/mountain_26.bin"

    const-string v61, "/mountain_27.bin"

    const-string v62, "/mountain_28.bin"

    const-string v63, "/mountain_30.bin"

    const-string v64, "/mountain_32.bin"

    const-string v65, "/mountain_36.bin"

    const-string v66, "/mountain_37.bin"

    const-string v67, "/mountain_38.bin"

    const-string v68, "/objects.bin"

    const-string v69, "/objects.m3g"

    const-string v70, "/pause_icon.png"

    const-string v71, "/skydomes.m3g"

    const-string v72, "/splines.bin"

    const-string v73, "/texture_civilian_and_cop_mastertexture.m3g"

    const-string v74, "/texture_common_cars.m3g"

    const-string v75, "/texture_multicartex_01.m3g"

    const-string v76, "/texture_multicartex_02.m3g"

    const-string v77, "/texture_skydome_01.m3g"

    const-string v78, "/texture_skydome_02.m3g"

    const-string v79, "/texture_skydome_03.m3g"

    const-string v80, "/texture_tracktex_chicago.m3g"

    const-string v81, "/texture_tracktex_city.m3g"

    const-string v82, "/texture_tracktex_death_valley.m3g"

    const-string v83, "/texture_tracktex_mountain.m3g"

    const-string v84, "/texture_tracktex_NY.m3g"

    const-string v85, "/texture_tracktex_route12.m3g"

    const-string v86, "/texture_tracktex_sanfransisco.m3g"

    const-string v87, "/texture_tracktex_vegas.m3g"

    const-string v88, "/touch_icon.png"

    const-string v89, "/tracks.bin"

    const-string v90, "/ui.png"

    const-string v91, "/ui_bg.png"

    const-string v92, "/ui_garage_mag.m3g"

    const-string v93, "/ui_garage_qr_mag.m3g"

    const-string v94, "/0font_digital.png"

    const-string v95, "/0font_digital.rff"

    const-string v96, "/0font_shift_large.png"

    const-string v97, "/0font_shift_large.rff"

    const-string v98, "/0font_shift_small2.png"

    const-string v99, "/0font_shift_small2.rff"

    const-string v100, "/0font_shift_small3.png"

    const-string v101, "/0font_shift_small3.rff"

    const-string v102, "/accept.amr"

    const-string v103, "/camera_shutter.mid"

    const-string v104, "/cancel.amr"

    const-string v105, "/crash1.amr"

    const-string v106, "/helicopter_shoot.amr"

    const-string v107, "/horn.mid"

    const-string v108, "/scroll.amr"

    const-string v109, "/tires_squeal.amr"

    const-string v110, "/two_fingers.mid"

    filled-new-array/range {v1 .. v112}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lq;->b_:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x1b2
        0x2d31
        0x5167
        0xc01a
        0x6179
        0x821
        0x519c
        0x35a5
        0x2ed2
        0x37b8
        0x4d55
        0x54da
        0x28be
        0x3db3
        0x2ab8
        0x4dc73
        0x51c
        0x440
        0x56e
        0x516
        0x446
        0x4d8
        0x446
        0x4ae
        0x476
        0x458
        0x488
        0x4c2
        0x51a
        0x4d0
        0x59e
        0x600
        0x4c4
        0x5b6
        0x504
        0xed
        0x21b0
        0xb36
        0xa5a
        0x7bd
        0x10fe
        0x250
        0x313af
        0x877
        0x622
        0xeef
        0x5b2
        0x72
        0x6897
        0x675
        0x847
        0x846
        0x50a44
        0x346
        0x34e
        0x30a
        0x32e
        0x450
        0x512
        0x4d8
        0x466
        0x4ce
        0x348
        0x42a
        0x31e
        0x308
        0x3ea
        0x182
        0xcd84
        0x9d
        0x662e
        0x185
        0x1045a
        0x1045a
        0x1035a
        0x1035a
        0x1035a
        0x1035a
        0x1035a
        0x1045a
        0x1045a
        0x1045a
        0x1045a
        0x1045a
        0x1045a
        0x1045a
        0x1045a
        0x785
        0x211
        0x81da
        0x213d
        0x258c
        0x2956
        0x1a4
        0x84
        0xbab
        0x6f0
        0xb98
        0x6f0
        0x392
        0x648
        0x326
        0x92
        0x7e
        0xa06
        0x2e6
        0x110
        0x92
        0x2fe
        0x35f6
        0xf1
        0xa4
    .end array-data
.end method
