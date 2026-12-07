.bit.e[=] {
    slot = 4;
    role = encoding;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.e.form[=](value,encoding_id) { yield (encode(value,encoding_id),encoding_id); };
