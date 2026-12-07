.bit.y[=] {
    slot = 24;
    role = boundary;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.y.form[=](admitted,fresh,bounded) { yield admitted & fresh & bounded; };
