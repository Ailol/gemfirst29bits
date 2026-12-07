.pheds[=] {
    slots = 29;
    active_letters = 26;
    frame_slots = 3;
    witness_slots = 3;
    word_width = 32;
    topology = ordered_chain;
    queue_capacity = 2;
    barrier = 0;
    states = (idle,receive,iterate,verify,release,rest);
    tolerance = 0.0000001;
    drift_limit = 0.25;
    admit = valid_revision & expected_hop & fresh_key & explicit_permission;
    release = admitted & verified & downstream_available;
    convergence = all_jobs_acknowledged & no_active_work & all_queues_empty;
};

.hbit.compose[=](a,b) {
    yield (a.sum+b.sum,min(a.minimum,a.sum+b.minimum),a.abs_w+b.abs_w);
};

.hbit.leaf[=](w) { yield (w,min(0,w),abs(w)); };
.hbit.identity[=]() { yield (0,0,0); };
.witness[=](fold) { yield (fold.sum==0 & fold.abs_w>0,fold.abs_w-abs(fold.sum)); };

.supercell.mask[=](w,v,f,width) {
    require width > 0;
    mask = (1<<width)-1;
    yield (w ^ ((w ^ ((v & mask)*(f & -f))) & f)) & mask;
};

.decay.gaussian[=](d,sigma) {
    require sigma > 0;
    yield exp(-(d*d)/(2*sigma*sigma));
};

.decay.gem[=](r,lambda) { yield exp(-lambda*r); };
.decay.rational[=](r,lambda) { yield 1/(1+lambda*r); };

.mikro.step[=](x,halo,w) {
    candidate = tanh(0.6*x+0.3*halo+0.1*w);
    residual = candidate-x;
    yield x+sign(residual)*min(0.25,abs(residual)/(1+0.85*abs(residual)));
};

.mikro.verify[≡](x,halo,w) { yield abs(tanh(0.6*x+0.3*halo+0.1*w)-x)<=0.0000001; };

.phase.gf2[=](a,b,c,d) { yield ((a&c)^(b&d),(a&d)^(b&c)); };
.phase.real[=](a,b,c,d) { yield (a*c-b*d,a*d+b*c); };
.phase.givens[=](a,b) {
    r = hypot(a,b);
    yield select(r==0,(1,0,0),(a/r,b/r,r));
};

.tensorik[=](h,p,t) { yield (h,p,t); };
