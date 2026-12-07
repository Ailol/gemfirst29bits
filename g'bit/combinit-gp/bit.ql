.bit.g[=] {
    slot = 6;
    role = givens;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.g.form[=](field,revision) { yield (field,revision); };
