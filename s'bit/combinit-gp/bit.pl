.bit.s[=] {
    slot = 18;
    role = suga_spicy;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.s.form[=](evidence,correction) { yield (evidence,correction); };
