.bit.h[=] {
    slot = 7;
    role = happy_fold;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.h.form[=](a,b) { yield (a.sum+b.sum,min(a.minimum,a.sum+b.minimum),a.abs_w+b.abs_w); };
