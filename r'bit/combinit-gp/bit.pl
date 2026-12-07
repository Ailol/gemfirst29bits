.bit.r[=] {
    slot = 17;
    role = residual;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.r.form[=](original,retained,abs_w,total) { yield (original-retained,abs_w-abs(total)); };
