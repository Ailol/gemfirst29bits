.bit.j[=] {
    slot = 9;
    role = joules_ledger;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.j.form[=](measured_energy) { yield sum(measured_energy); };
