.bit.v[=] {
    slot = 21;
    role = cooperation;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.v.form[=](consent,independent_state) { yield (consent,independent_state); };
