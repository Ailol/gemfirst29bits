.bit.f[=] {
    slot = 5;
    role = fibres;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.f.form[=](trace) { yield (trace,ordered_fold(trace)); };
