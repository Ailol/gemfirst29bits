.bit.k[=] {
    slot = 10;
    role = kante_revision;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.k.form[=](revision) { require verified & fresh_revision; yield revision; };
