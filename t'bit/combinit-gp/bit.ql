.bit.t[=] {
    slot = 19;
    role = base_time;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.t.form[=](event_index,revision,ordered_record) { yield (event_index,revision,ordered_record); };
