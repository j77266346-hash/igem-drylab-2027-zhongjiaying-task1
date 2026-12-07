# Figure 1. Protein fold and experimental ligand.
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
set_color protein_gray, [0.62, 0.68, 0.73]
set_color pocket_blue, [0.29, 0.42, 0.54]
set stick_ball, off
set valence, off
load receptor.pdb, trypsin
load BEN_crystal.pdb, crystal_ben
hide everything
show cartoon, trypsin
set cartoon_fancy_helices, on
set cartoon_smooth_loops, on
color protein_gray, trypsin
select pocket_residues, byres (trypsin within 4.0 of crystal_ben)
color pocket_blue, pocket_residues
show sticks, crystal_ben
set stick_radius, 0.36, crystal_ben
color crystal_teal, crystal_ben
# Camera stored by PyMOL get_view after framing the binding pocket.
set_view (\
     0.433698654, -0.202075154, -0.878106534,\
     0.739655614, -0.476720542,  0.475023240,\
    -0.514601886, -0.855513394, -0.057287049,\
     0.000000000,  0.000000000, -152.944747925,\
     2.525083542,  7.564707756,   23.729286194,\
   120.582809448, 185.306686401,  20.000000000 )
png overview_for_layout.png, 2400, 1800, 300, 1
# Pocket inset: same camera direction, sticks for the nearest side chains.
select local_sidechains, byres (trypsin within 4.0 of crystal_ben)
hide cartoon, trypsin
show cartoon, byres (trypsin within 7.0 of crystal_ben)
color protein_gray, trypsin
set cartoon_transparency, 0.55, trypsin
show sticks, local_sidechains and (sidechain or name CA)
set stick_radius, 0.13, trypsin
color pocket_blue, local_sidechains and (sidechain or name CA)
set stick_radius, 0.23, crystal_ben
zoom crystal_ben or local_sidechains, 2.6
png inset_pocket.png, 1800, 1350, 300, 1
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

# Keep a shared camera across the two isolated pose views.
disable predicted_ben
png crystal_only.png, 1600, 1200, 300, 1
enable predicted_ben
disable crystal_ben
png vina_only.png, 1600, 1200, 300, 1

