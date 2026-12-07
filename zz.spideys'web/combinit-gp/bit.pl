.bit.spideys_web[=] {
    slot = 28;
    role = structural_frame;
    field = structural_bit;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.spideys_web.form[=](frame) { require bit(frame); yield frame; };
