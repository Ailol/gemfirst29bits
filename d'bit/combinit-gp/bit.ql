.bit.d[=] {
    slot = 3;
    role = terminology_drawing;
    field = signed_nibble;
    admission = explicit;
    halo = bounded;
    base_time = event_index;
    release = verified & downstream_available;
};

.bit.d.form[=](X,Y,Z,cx,cy,f) { require Z > 0; yield (cx+f*X/Z,cy+f*Y/Z); };
