.bit.ya_byte[=] {
    slot = 26;
    role = structural_frame;
    field = structural_bit;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.ya_byte.form[=](frame) { require bit(frame); yield frame; };
