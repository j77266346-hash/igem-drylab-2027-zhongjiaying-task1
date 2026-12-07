# Figure 3. Hydrogen-bond contacts in the crystal structure.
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
set_color contact_ink, [0.26, 0.18, 0.38]
set_color oxygen_red, [0.73, 0.23, 0.25]
set_color nitrogen_blue, [0.20, 0.38, 0.67]
set stick_ball, off
set valence, off
load receptor.pdb, trypsin
load BEN_crystal.pdb, crystal_ben
hide everything
select key_residues, trypsin and chain A and resi 189+190+219
select nearby_residues, byres (trypsin within 4.0 of crystal_ben)
show cartoon, nearby_residues
set cartoon_transparency, 0.58, trypsin
color protein_gray, trypsin
show sticks, key_residues or crystal_ben
set stick_radius, 0.16, key_residues
set stick_radius, 0.22, crystal_ben
color pocket_blue, key_residues
color crystal_teal, crystal_ben
color oxygen_red, key_residues and elem O
color nitrogen_blue, crystal_ben and elem N
distance asp_contact_1, (crystal_ben and name N1), (key_residues and resi 189 and name OD1), label=0
distance asp_contact_2, (crystal_ben and name N2), (key_residues and resi 189 and name OD2), label=0
distance gly_contact, (crystal_ben and name N1), (key_residues and resi 219 and name O), label=0
distance ser_contact, (crystal_ben and name N2), (key_residues and resi 190 and name OG), label=0
set dash_color, contact_ink
set dash_length, 0.20
set dash_gap, 0.14
set dash_radius, 0.05
set label_color, contact_ink
set label_font_id, 7
set label_size, 28
set label_outline_color, white
label key_residues and resi 189 and name CB, "Asp189"
label key_residues and resi 190 and name CA, "Ser190"
label key_residues and resi 219 and name CA, "Gly219"
set label_position, (-2.15, 0.65, 0), key_residues and resi 189 and name CB
set label_position, (-2.1, -2.5, 0), key_residues and resi 190 and name CA
set label_position, (1.3, 1.55, 0), key_residues and resi 219 and name CA
orient crystal_ben or key_residues
turn z, 20
zoom crystal_ben or key_residues, 2.85
png figure_3_contacts.png, 2400, 1800, 300, 1
