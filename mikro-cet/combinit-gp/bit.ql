.bit.mikro_cet[=] {
    slot = 27;
    role = structural_frame;
    field = structural_bit;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.mikro_cet.form[=](frame) { require bit(frame); yield frame; };
