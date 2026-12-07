.bit.z[=] {
    slot = 25;
    role = zet_difference;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.z.form[=](before,after) { yield (before ^ after,after); };
