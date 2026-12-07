.bit.c[=] {
    slot = 2;
    role = preparation;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.c.form[=](data) { require admitted & bounded(data) & schema_match(data); yield data; };
