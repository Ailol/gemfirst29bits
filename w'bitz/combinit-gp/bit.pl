.bit.w[=] {
    slot = 22;
    role = source_graph;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.w.form[=](source_id,edges) { yield (source_id,edges); };
