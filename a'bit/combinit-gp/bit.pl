.bit.a[=] {
    slot = 0;
    role = artificial_expression;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.a.form[=](value,known) { yield (value,known); };
