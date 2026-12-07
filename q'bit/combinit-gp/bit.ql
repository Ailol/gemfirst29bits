.bit.q[=] {
    slot = 16;
    role = quest;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.q.form[=](request_id,scope) { yield (request_id,scope); };
