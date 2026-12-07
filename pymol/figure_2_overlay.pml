# Figure 2. Overlay the two poses in the receptor coordinate frame.
reinitialize
viewport 1200, 900
bg_color white
set ray_opaque_background, on
set orthoscopic, on
set antialias, 2
set ambient, 0.45
set specular, 0.2
set ray_shadows, off
set depth_cue, off
set_color crystal_teal, [0.025, 0.43, 0.48]
set_color vina_orange, [0.79, 0.30, 0.10]
set stick_ball, off
set valence, off
load BEN_crystal.pdb, crystal_ben
load BEN_mode1.pdb, predicted_ben
hide everything
show sticks, crystal_ben or predicted_ben
color crystal_teal, crystal_ben
color vina_orange, predicted_ben
set stick_radius, 0.18, crystal_ben
set stick_radius, 0.15, predicted_ben
orient crystal_ben
turn y, -16
turn z, -12
zoom crystal_ben or predicted_ben, 1.6
png figure_2_overlay.png, 2400, 1800, 300, 1
