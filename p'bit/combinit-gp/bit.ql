.bit.p[=] {
    slot = 15;
    role = phase_witness;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.p.form[=](word32,witness,phase_domain) { yield (word32,witness,phase_domain); };
