s.waitForBoot({

    SynthDef(\melodicCreature, {
        var amp = \amp.kr(0.3);
        var freq = \freq.kr(440);
        var modFreq = \modFreq.kr(150);
        var env = Env.perc(0.2, 2.0).ar(doneAction: 2);
        var body = Saw.ar(freq) * 0.4;
        var soul = SinOsc.ar(modFreq);
        var ring = body * soul;
        Out.ar(0, ring * env * amp ! 2);
    }).add;

    Pdef(\melody).stop;
    Pdef(\melody).clear;

    Pdef(\melody,
        Pbind(
            \instrument, \melodicCreature,
            \freq, Pseq([
                440, 494, 523, 587, 659, 698, 784, 659, 587, 523, 494, 440,
                523, 587, 659, 698, 784, 880, 784, 698, 659, 587, 523
            ], inf).collect({ |n| n * (1 + (rrand(-0.02,0.02))) }),
            \dur, Pseq([0.8, 0.6, 1.0, 0.5, 0.7, 0.6, 1.2, 0.8, 0.5], inf),
            \modFreq, Pwhite(100, 400),
            \amp, 0.3
        )
    ).play;
});