.bit.u[=] {
    slot = 20;
    role = present_capability;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.u.form[=](known,available) { yield (known,available); };
