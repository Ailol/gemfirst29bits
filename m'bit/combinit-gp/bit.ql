.bit.m[=] {
    slot = 12;
    role = motif;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.m.form[=](pattern,source) { yield (pattern,count_occurrences(pattern,source)); };
