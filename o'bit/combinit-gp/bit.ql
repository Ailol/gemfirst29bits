.bit.o[=] {
    slot = 14;
    role = home_context;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.o.form[=](context_id,formation) { yield (context_id,formation); };
