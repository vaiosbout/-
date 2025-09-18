(
//////////////////////////////////////////////////////////////////////////////
// ---------------- Ολοκληρωμένο Project SuperCollider ---------------------//
//////////////////////////////////////////////////////////////////////////////

s.boot; // Εκκίνηση server

// ---------- SynthDefs ----------
SynthDef(\simpleTone, { |freq = 440, amp = 0.1, dur = 1|
    var env = EnvGen.kr(Env.perc(0.01, dur), doneAction:2);
    var sig = SinOsc.ar(freq) * env * amp;
    Out.ar(0, [sig, sig]);
}).add;

SynthDef(\bass, { |freq = 110, amp = 0.2, dur = 0.5|
    var env = EnvGen.kr(Env.perc(0.01, dur), doneAction:2);
    var sig = Saw.ar(freq) * env * amp;
    Out.ar(0, [sig, sig]);
}).add;

SynthDef(\drum, { |freq = 60, amp = 0.5, noiseAmp = 0.0, dur = 0.2|
    var env = EnvGen.kr(Env.perc(0.001, dur), doneAction:2);
    var osc = SinOsc.ar(freq) * env * amp;
    var noise = WhiteNoise.ar(noiseAmp) * env;
    Out.ar(0, [osc+noise, osc+noise]);
}).add;

// ---------- Κλίμακα ----------
~scale = Scale.minor;

// ---------- Patterns ----------

// Μελωδία
Pdef(\melody,
    Pbind(
        \instrument, \simpleTone,
        \scale, ~scale,
        \root, 60,
        \degree, Pseq([
            Pshuf([0, 2, 4, 5, 7], 4),
            Prand([0, 3, 5, 7], 2)
        ], inf),
        \octave, Prand([4, 5, 6], inf),
        \dur, Prand([0.25, 0.25, 0.5, 0.75, 1], inf),
        \legato, 0.9,
        \amp, Pwhite(0.05, 0.15, inf)
    )
);

// Μπάσο
Pdef(\bassline,
    Pbind(
        \instrument, \bass,
        \scale, ~scale,
        \root, 60,
        \degree, Pseq([0, 3, 5, 7], inf),
        \octave, 2,
        \dur, 0.5,
        \amp, 0.2
    )
);

// Kick
Pdef(\kick,
    Pbind(
        \instrument, \drum,
        \freq, 60,
        \amp, 0.8,
        \noiseAmp, 0.0,
        \dur, 1
    )
);

// Snare
Pdef(\snare,
    Pbind(
        \instrument, \drum,
        \freq, 180,
        \amp, 0.3,
        \noiseAmp, 0.5,
        \dur, 2,
        \legato, 0.5,
        \delta, Pseq([1, 1], inf)
    )
);

// Hihat
Pdef(\hihat,
    Pbind(
        \instrument, \drum,
        \freq, 4000,
        \amp, 0.1,
        \noiseAmp, 0.3,
        \dur, 0.25,
        \legato, 0.3
    )
);

// ---------- Flag για έναρξη/σταμάτημα ----------
~play = true; // true = play, false = stop

if (~play, {
    Pdef(\melody).play;
    Pdef(\bassline).play;
    Pdef(\kick).play;
    Pdef(\snare).play;
    Pdef(\hihat).play;
}, {
    Pdef(\melody).stop;
    Pdef(\bassline).stop;
    Pdef(\kick).stop;
    Pdef(\snare).stop;
    Pdef(\hihat).stop;
});
//////////////////////////////////////////////////////////////////////////////
)
