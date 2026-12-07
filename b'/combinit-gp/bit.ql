.bit.b[=] {
    slot = 1;
    role = biochain_working_paths;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.b.form[=](graph,source,target) { require admitted & bounded(graph); yield reachable(graph,source,target); };
