.bit.i[=] {
    slot = 8;
    role = internal_observation;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.i.form[=](known,value) { yield select(known,value,unknown); };
