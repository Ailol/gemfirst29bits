.bit.l[=] {
    slot = 11;
    role = language;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.l.form[=](tokens) { require compatible_delimiter_identity; yield ordered_fold(tokens); };
