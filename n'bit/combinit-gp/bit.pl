.bit.n[=] {
    slot = 13;
    role = nucleus;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.n.form[=](retained,residual) { yield (retained,residual); };
