"""Fase 7C: etiqueta cada ejercicio del seed con `pattern` (patrón de movimiento)
y `rank` (1 = básico, 2 = variante habitual, 3 = accesorio/raro), y aplica las
correcciones de datos de 7C (equipo, nivel). Idempotente.

Uso:  python tool/tag_patterns.py [--check]
"""
import json, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEED = ROOT / 'assets' / 'seed' / 'seed_v1.json'

# patrón -> {rank: [ids]}
P = {
 'sentadilla': {
   1: 'squat_back squat_goblet leg_press hack_squat bodyweight_squat',
   2: 'squat_front box_squat pause_squat smith_squat pendulum_squat belt_squat v_squat leg_press_horizontal '
      'leg_press_narrow vsquat_machine goblet_squat_heels front_squat_v2 kb_goblet_squat band_squat sumo_squat_db '
      'trap_bar_deadlift',
   3: 'zercher_squat jump_squat leg_press_single leg_press_high_feet',
 },
 'bisagra': {
   1: 'deadlift deadlift_romanian deadlift_romanian_db',
   2: 'good_morning stiff_leg_deadlift kettlebell_swing kb_rdl sumo_deadlift rack_pull cable_pull_through kb_swing_v2',
   3: 'single_leg_rdl_db ghr_machine',
 },
 'unilateral': {
   1: 'lunge_db split_squat_bulgarian reverse_lunge step_up',
   2: 'walking_lunge reverse_lunge_db barbell_lunge goblet_lunge_kb smith_split_squat step_up_high curtsy_lunge '
      'lateral_lunge_db lateral_lunge cossack_squat',
   3: 'pistol_squat',
 },
 'ext_cuadriceps': {
   1: 'leg_extension',
   2: 'leg_extension_single sissy_squat spanish_squat',
   3: 'wall_sit',
 },
 'curl_femoral': {
   1: 'leg_curl leg_curl_seated leg_curl_lying',
   2: 'leg_curl_standing standing_leg_curl nordic_curl slider_leg_curl ball_leg_curl band_leg_curl',
   3: '',
 },
 'gluteo': {
   1: 'hip_thrust glute_bridge hip_thrust_machine',
   2: 'db_hip_thrust hip_thrust_smith single_leg_hip_thrust b_stance_hip_thrust glute_bridge_single band_glute_bridge '
      'glute_kickback_cable glute_kickback_machine hip_abduction cable_hip_abduction band_lateral_walk frog_pump '
      'back_extension_45',
   3: 'hip_abduction_machine_lean reverse_hyper reverse_hyper_floor fire_hydrant donkey_kick clamshell',
 },
 'aductor': {
   1: 'hip_adduction',
   2: 'hip_adduction_cable copenhagen_plank side_lying_adduction',
   3: '',
 },
 'gemelo': {
   1: 'calf_raise_standing calf_raise_seated calf_raise_bodyweight',
   2: 'calf_raise_leg_press calf_raise_machine calf_raise_smith calf_raise_single_db donkey_calf_raise',
   3: 'tibialis_raise',
 },
 'empuje_h': {
   1: 'bench_press bench_press_db push_up chest_press_machine bench_press_incline_db',
   2: 'bench_press_incline incline_chest_press_machine smith_bench_press smith_incline_press decline_bench_press '
      'decline_press_db dips_chest floor_press_db cable_press_standing knee_push_up incline_push_up incline_pushup '
      'band_chest_press band_pushup squeeze_press_db wide_pushup dips',
   3: 'decline_chest_press_machine chest_press_unilateral_machine floor_press_barbell wide_grip_bench decline_push_up '
      'decline_pushup archer_pushup cable_press_single assisted_dip pec_deck_rear_grip',
 },
 'aperturas': {
   1: 'pec_deck chest_fly_cable chest_fly_db',
   2: 'cable_crossover_low cable_crossover_high incline_fly_db band_fly cable_fly_single',
   3: '',
 },
 'empuje_v': {
   1: 'overhead_press shoulder_press_db shoulder_press_machine',
   2: 'arnold_press seated_db_press smith_shoulder_press landmine_press pike_push_up pike_pushup kb_press '
      'shoulder_press_machine_neutral single_arm_db_press band_overhead_press',
   3: 'push_press behind_neck_press handstand_push_up wall_walk',
 },
 'lateral': {
   1: 'lateral_raise lateral_raise_cable lateral_raise_machine',
   2: 'band_lateral_raise lean_away_lateral upright_row upright_row_cable band_upright_row front_raise '
      'front_raise_cable band_front_raise',
   3: 'front_raise_plate cuban_press y_raise_incline kb_halo',
 },
 'deltoide_post': {
   1: 'face_pull rear_delt_fly rear_delt_machine',
   2: 'rear_delt_cable cable_rear_fly rear_delt_fly_db band_pull_apart band_face_pull band_reverse_fly face_pull_rope',
   3: 'band_shoulder_w prone_y_t',
 },
 'tiron_h': {
   1: 'barbell_row db_row seated_cable_row machine_row',
   2: 'inverted_row t_bar_row chest_supported_row_db cable_row_single seal_row seated_row_machine_wide low_row_machine '
      'tbar_row_chest band_row kb_row australian_row_feet_up pendlay_row meadows_row kroc_row cable_row_wide '
      'hammer_row_high',
   3: 'pendlay_row_v2 renegade_row',
 },
 'tiron_v': {
   1: 'pull_up lat_pulldown chin_up assisted_pull_up',
   2: 'lat_pulldown_close lat_pulldown_wide lat_pulldown_underhand lat_pulldown_neutral lat_pulldown_single '
      'assisted_pullup_machine band_pulldown neutral_pullup wide_pullup negative_pullup',
   3: 'straight_arm_pulldown pullover_db pull_over_machine cable_pullover_rope',
 },
 'trapecio': {
   1: 'shrug shrug_db',
   2: 'shrug_machine cable_shrug trap_bar_shrug farmer_walk',
   3: '',
 },
 'biceps': {
   1: 'biceps_curl_bar biceps_curl_db hammer_curl cable_curl band_curl',
   2: 'ez_bar_curl preacher_curl incline_curl_db concentration_curl bayesian_curl machine_curl curl_machine '
      'cable_hammer_curl cable_curl_bar cable_curl_rope cable_curl_single cross_body_hammer spider_curl spider_curl_db '
      'band_hammer_curl band_concentration_curl reverse_curl band_reverse_curl zottman_curl',
   3: 'drag_curl',
 },
 'antebrazo': {
   1: 'wrist_curl',
   2: 'wrist_curl_db reverse_wrist_curl wrist_roller plate_pinch',
   3: 'band_wrist_extension wrist_rotation_db',
 },
 'triceps': {
   1: 'triceps_pushdown skull_crusher overhead_triceps_extension band_pushdown',
   2: 'triceps_pushdown_rope triceps_pushdown_single overhead_cable_extension triceps_extension_machine dip_machine '
      'bench_dip bench_press_close_grip diamond_push_up skull_crusher_db skull_crusher_ez triceps_kickback pushdown_vbar '
      'pushdown_single reverse_grip_pushdown band_overhead_triceps_ext band_triceps_kickback',
   3: 'jm_press tate_press',
 },
 'core': {
   1: 'plank crunch cable_crunch dead_bug hanging_knee_raise side_plank',
   2: 'hanging_leg_raise ab_wheel_rollout hollow_hold russian_twist bicycle_crunch reverse_crunch leg_raise_lying '
      'knee_raise_captain ab_crunch_machine pallof_press band_pallof cable_woodchop mountain_climber plank_shoulder_tap '
      'stability_ball_crunch bird_dog',
   3: 'v_up toes_to_bar l_sit ball_pike rotary_torso_machine cable_woodchop_high cable_woodchop_low bear_crawl '
      'suitcase_carry kb_goblet_carry',
 },
 'lumbar': {
   1: 'back_extension',
   2: 'back_extension_machine hyperextension_45 superman',
   3: '',
 },
 'cardio': {
   1: 'treadmill_walk stationary_bike elliptical rowing_machine jump_rope outdoor_walk',
   2: 'treadmill_run treadmill_incline_walk assault_bike recumbent_bike spin_bike stair_climber ski_erg outdoor_run '
      'jumping_jacks high_knees shadow_boxing',
   3: 'battle_ropes sled_push sled_pull swimming burpee',
 },
 'potencia': {
   2: 'thruster_db thruster power_clean hang_clean db_snatch kb_clean kb_snatch clean_and_press_kb wall_ball '
      'med_ball_slam',
   3: 'man_maker turkish_get_up',
 },
 'rehab': {
   2: 'band_external_rotation external_rotation_cable cable_internal_rotation side_lying_ext_rotation '
      'band_terminal_knee_ext quad_set straight_leg_raise heel_slide band_ankle_dorsiflexion band_ankle_eversion '
      'single_leg_balance eccentric_calf_drop chin_tuck wall_slide pelvic_tilt cat_cow dead_hang scapular_pullup '
      'scapular_pull_up',
   3: '',
 },
}

# Correcciones de datos 7C (propuesta + revisión de nivel).
EQUIPMENT_FIX = {
  'assisted_pullup_machine': ['maquina'],
  'band_pull_apart': ['banda'],
}
# Nivel: el seed 7A marcó casi todo lo de peso corporal/banda como "intermedio".
# Ejercicios sencillos y seguros que un principiante puede hacer desde el día 1.
LEVEL_PRINCIPIANTE = (
  'bodyweight_squat glute_bridge band_squat band_glute_bridge band_lateral_walk band_row band_pulldown band_chest_press '
  'band_fly band_lateral_raise band_curl band_pushdown band_leg_curl band_pull_apart band_external_rotation '
  'knee_push_up incline_push_up incline_pushup wall_sit dead_bug reverse_crunch bird_dog superman clamshell fire_hydrant '
  'donkey_kick frog_pump calf_raise_bodyweight reverse_lunge step_up_high biceps_curl_db hammer_curl '
  'overhead_triceps_extension triceps_kickback shrug_db lateral_raise front_raise rear_delt_fly_db side_lying_adduction '
  'jumping_jacks outdoor_walk jump_rope cat_cow pelvic_tilt glute_bridge_single tibialis_raise leg_raise_lying '
  'bicycle_crunch mountain_climber goblet_squat_heels kb_goblet_squat'
).split()

ROLE_TYPES = None

def build_map():
    m = {}
    for pat, ranks in P.items():
        for r, ids in ranks.items():
            for i in ids.split():
                if i in m:
                    raise SystemExit(f'duplicado: {i} en {m[i]} y {pat}')
                m[i] = (pat, r)
    return m

def main():
    check = '--check' in sys.argv
    seed = json.loads(SEED.read_text(encoding='utf-8'))
    m = build_map()
    ids = [e['id'] for e in seed['exercises']]
    missing = [i for i in ids if i not in m]
    extra = sorted(set(m) - set(ids))
    if missing or extra:
        print('Sin patrón:', missing)
        print('En el mapa pero no en el seed:', extra)
        sys.exit(1)
    if check:
        print('OK', len(ids)); return
    for e in seed['exercises']:
        pat, r = m[e['id']]
        e['pattern'] = pat
        e['rank'] = r
        if e['id'] in EQUIPMENT_FIX:
            e['equipment'] = EQUIPMENT_FIX[e['id']]
        if e['id'] in LEVEL_PRINCIPIANTE:
            e['level'] = 'principiante'
    SEED.write_text(json.dumps(seed, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    from collections import Counter
    print(Counter(e['pattern'] for e in seed['exercises']))

if __name__ == '__main__':
    main()
