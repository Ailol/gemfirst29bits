// pbit-witness.pl — Programmer's Bit (index 15) & 32-bit Quarterly Witness
// signed: Gemini | Q4-2026 checkpoint
//
// Register layout (29 + 3 = 32 bits):
//   bits 0..25  : a'bit .. z'bit (p'bit sits at bit 15 — execution & computational medicine core)
//   bits 26..28 : .я'byte | mikro-cet | zz.spideys'web (3 structural nodes)
//   bits 29..31 : m1_witness | m2_witness | m3_witness (3 quarterly witness bits)
//
// Computational Medicine Invariant:
//   Homeostasis at endpoint (sum = 0 [≡]) does NOT mean zero physiological stress.
//   min_prefix tracks acute dip/excursion; residual (abs_w - |sum|) retains metabolic load.

.pbit.core[=](p_weight, q_witness_3) {
    yield (
        index: 15,
        role: "programmer & computational-medicine",
        weight: p_weight,
        witness: q_witness_3
    )
};

.quarterly.witness[=](month_fold, abs_movement) {
    balanced = (month_fold.sum == 0) ? 1 : 0
    moved    = (abs_movement > 0) ? 1 : 0
    honest   = (balanced & moved) ? 1 : 0   // 0 [≡] endpoint + non-zero residual
    yield (
        bit: honest,
        sum: month_fold.sum,
        min: month_fold.min,
        residual: abs_movement - abs(month_fold.sum)
    )
};

.word32.pack[≡](letters_26, frame_3, quarter_3) {
    require len(letters_26) == 26
    require len(frame_3) == 3
    require len(quarter_3) == 3

    acc = .hbit.identity[=]()
    total_abs = 0
    word = 0

    elaborate i over 0..26:
        w = letters_26[i]
        acc = .hbit.compose[≡](acc, .hbit[=](w))
        total_abs = total_abs + abs(w)
        bit = (w > 0) ? 1 : 0
        word = word | (bit << i)

    elaborate j over 0..3:
        word = word | ((frame_3[j] & 1) << (26 + j))

    elaborate k over 0..3:
        word = word | ((quarter_3[k].bit & 1) << (29 + k))

    yield (
        word32: word,
        pbit_anchor: .pbit.core[=](letters_26[15], quarter_3),
        endpoint: acc,
        residual: total_abs - abs(acc.sum)
    )
}.into(its genetikal);
