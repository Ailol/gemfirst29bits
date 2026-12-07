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

.word32.pack[=](weights,frame,witness) {
    require len(weights)==26 & len(frame)==3 & len(witness)==3;
    require signed_nibbles(weights) & boolean_vector(frame) & boolean_vector(witness);
    yield pack_unsigned_lsb(concat(map_positive(weights),frame,witness),32);
};

.pbit.anchor[=](weights,witness) { yield (15,weights[15],witness); };

.kompaktion.svd[=](A,k) {
    require real_matrix(A) & 0 <= k & k <= min(rows(A),cols(A));
    (U,S,Vt) = svd(A);
    yield U[:,0:k]*diag(S[0:k])*Vt[0:k,:];
};

.kompaktion.fidelity[=](base,retained) {
    require frobenius(base)>0;
    yield 1-frobenius(base-retained)/frobenius(base);
};

.mikro.matrix_candidate[=](W,state,signal,halo) {
    require spectral_norm(W)<1;
    yield tanh(W*state+0.5*signal+0.3*halo);
};

.mikro.bounded_delta[=](candidate,state,lambda,limit) {
    require lambda>=0 & limit>0;
    r = candidate-state;
    a = 1/(1+lambda*l2(r));
    yield clip_l2(a*r,limit);
};

.phase.cordic_step[=](x,y,i,sigma) {
    require integer(i) & i>=0 & abs(sigma)==1;
    yield (x-sigma*y*2^(-i),y+sigma*x*2^(-i));
};

.phase.cordic_angle[=](theta,i,sigma) {
    yield theta-sigma*atan(2^(-i));
};

.phase.cordic_gain[=](k) {
    yield product_inverse_sqrt_one_plus_pow2(k);
};

.phase.real_matrix[=](a,b) { yield ((a,-b),(b,a)); };
.phase.real_conjugate[=](a,b) { yield (a,-b); };
.phase.real_inverse[=](a,b) {
    require a*a+b*b>0;
    yield (a/(a*a+b*b),-b/(a*a+b*b));
};

.phase.qr[=](A) {
    require real_matrix(A);
    yield givens_qr(A);
};

.phase.qr_iteration[=](A) {
    require real_square_matrix(A);
    (Q,R)=givens_qr(A);
    yield R*Q;
};

.phibre.direct_sum[=](A,B) { yield block_diag(A,B); };
.phibre.tensor[=](A,B) { yield kronecker(A,B); };
.phibre.discrete_distance[=](a,b) { yield popcount(a^b); };

.grammar.couple[=](selected,returned_event,F) {
    require compatible(selected,returned_event,F);
    yield (selected^returned_event)&F;
};

.grammar.fire[~](event,signal) {
    require independent_admission(event) & verified_binding(event,signal);
    require qualified_rising_edge(signal) & fresh_event(event);
    yield event;
};
