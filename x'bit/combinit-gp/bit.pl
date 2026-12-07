.bit.x[=] {
    slot = 23;
    role = xet_weight;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.x.form[=](w) { require -8 <= w & w <= 7; yield w; };
