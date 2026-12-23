// Needs JS Lach's microtonal extensions to SC:
Quarks.install("DissonanceLib");


// The code uses SC as a calculator, so evaluate each line separately


// fundamental freq:
~f = 38.midicps; // D2


// First try (July 2023)
// generate a ratio array from harmonics 16 to 28
a = (16..28).harmonicsToRatios;

// written explicitly:
//-> [[1, 1], [17, 16], [9, 8], [19, 16], [5, 4], [21, 16], [11, 8], [23, 16], [3, 2], [25, 16], [13, 8], [27, 16], [7, 4]];

// show which intervals in the Huygens-Fokker list of intervals fall close to this tuning:
a.ratioSort.ratioToName;

// adjacency intervals in cents:
a.cents.differentiate;


// (if server is turned off):
s.boot;

// play scale:
Pbind(\freq, Pseq(a.ratioToFreq(440*2/3), inf)).play

// Second try:
// ratios derived from harmonics 33 to 45:
b = (33..45).harmonicsToRatios;

// explicitly:
//-> [[1, 1], [34, 33], [35, 33], [12, 11], [37, 33], [38, 33], [13, 11], [40, 33], [41, 33], [14, 11], [43, 33], [4, 3], [15, 11]];

b.ratioSort.ratioToName;

b.cents.differentiate;

// play
Pbind(\freq, Pseq(b.ratioToFreq(440*2/3), inf)).play


// Thrid try with subharmonics:
c = (42..53).subharmonicsToRatios;
//-> [[53, 42], [53, 43], [53, 44], [53, 45], [53, 46], [53, 47], [53, 48], [53, 49], [53, 50], [53, 51], [53, 52], [1, 1]]

c.ratioSort.cents;
// show names of notes from fundamental f
c.ratioSort.ratioToFreq(~f).asNote;
// play
Pbind(\freq, Pseq(c.ratioSort.ratioToFreq(440*2/3), inf)).play

// 4th try:
d = (48..60).harmonicsToRatios.ratioSort;
//-> [[1, 1], [49, 48], [25, 24], [17, 16], [13, 12], [53, 48], [9, 8], [55, 48], [7, 6], [19, 16], [29, 24], [59, 48], [5, 4]]

d.ratioToName;
d.cents.differentiate;

// play
Pbind(\freq, Pseq(d.ratioToFreq(440*2/3), inf)).play


// another try:
e = (16..28).subharmonicsToRatios;
//-> [[7, 4], [28, 17], [14, 9], [28, 19], [7, 5], [4, 3], [14, 11], [28, 23], [7, 6], [28, 25], [14, 13], [28, 27], [1, 1]]


e.ratioSort.ratioToName;
Pbind(\freq, Pseq(e.ratioSort.ratioToFreq(440*2/3), inf)).play


// frequencies and notes:
~h = e.ratioSort.ratioToFreq(~f).round(0.01);
~h.do(_.postln);
e.cents.differentiate.round(0.01).do(_.postln);
z = e.ratioSort.ratioToFreq(~f).asNote;

y = e.ratioSort;
y.do{|x,i| postf("ratio: %\t\tnote:%\n", x.ratioPost, z[i])}
y.cents.round(0.01).do(_.postln);



Pbind(\freq, Pseq(e.ratioToFreq(440*2/3), inf)).play


/*

Next round of tryouts from which the tuning was selected

*/

// límites: 7, 3, 11, 13, 23
a = [42, 45, 48, 51, 54, 57];
a.harmonicsToRatios.ratioToFreq(~f).asNote;
a.subharmonicsToRatios.ratioToFreq(~f).asNote;



(23..34).subharmonicsToRatios.ratioToFreq(~f).asNote
h = (23..34).subharmonicsToRatios
i = (23..34).harmonicsToRatios
j = (34..45).harmonicsToRatios
46-12
p = PitchSet.with(j)
w = p.separateIntoPrimes

w[0].ratioToFreq(~f).asNote

w[5]

m = (48..60).harmonicsToRatios.ratioSort
l = (48..60).harmonicsToRatios.ratioToFreq(~f).asNote

~parciales = [48, 50, 52, 54, 55, 56, 57];
~parciales.harmonicsToRatios

~segunIArtic = [48, 50, 52, 54, 55, 56, 57, 62]
~segunIArtic.harmonicsToRatios


~hipotesis = (29..37).subharmonicsToRatios; // se me hace que no
~h2 = (22..29).subharmonicsToRatios
~h3 = (22..29).harmonicsToRatios

Array.primes(37)


[[74, 60].cents].centsToName
[[23, 18].cents].centsToName
[[31, 24].cents].centsToName
[[29, 22].cents].centsToName
[[34, 25].cents].centsToName
~raros = [[23,18],[29, 22], [31, 24], [37,30], [34,25]]
~raros.ratioToHarmonics
~raros.ratioToSubharmonics

~raros.ratioSort.harmonicDistance
~raros.ratioSort.ratioToName
~raros.harmonicity
[37,30].harmonicity
[21, 17].harmonicity

~rarosClean = [[37,30], [23,18], [29,22], [34,25]]
~rarosClean.ratioToHarmonics
~rarosClean.ratioToHarmonics.differentiate
~rarosClean.ratioToSubharmonics


[74,60].ratioToHarmonics
[74,60].ratioToSubharmonics

[[4,3], [6,5],[10,7]].ratioToSubharmonics
[2,3,5,11].subharmonicsToRatios

74.lcm(60).div(60)
60.lcm(74).div(74)

34.lcm(25).div(25)
25.lcm(34).div(34)

k = PitchSet.with((48..60).harmonicsToRatios, PitchSet.unisons.dim3.et53[1]);
x = k.separateIntoPrimes

x.do(_.postln)

w = (48..60).harmonicsToRatios.ratioSort;

Array.primes(37)
~tun = [[1,1], [9,8], [25,24], [7,6],[55,48], [13,12], [34,25], [19,16], [23,18],[29, 22], [31, 24], [74,60]];


~tun.ratioSort.ratioDifferentiate
~tun.ratioSort.ratioToName

[19,16].katapykne
[74,60].katapykne

[37,30].cents
[37,30].gradusSuavitatis
[21,17].gradusSuavitatis


r = ~tun.ratioSort
h = ~tun.ratioSort.ratioToFreq(~f).round(0.01)
j = ~tun.ratioSort.ratioToFreq(~f).round(0.0001)

j.differentiate.do(_.postln)
t = ~tun.ratioSort.ratioToFreq(~f).asNote

~tun.ratioToHarmonics
~tun.ratioToSubharmonics

12*11*10
h.do(_.postln)

r.do{|x,i| postf("ratio: %\t\tnote:%\n", x.ratioPost, t[i])}

Pdup
[60].harmonicsToRatios

o = Recorder.new(s);
o.recHeaderFormat = "wav";
o.recSampleFormat = "int24";
o.filePrefix = "tuning_";
o.record(numChannels: 2)
Pbind(\freq, Pseq(r.ratioToFreq(~f*4) ++ [\r], 3), \dur, Pdup(13, Pseq([2, 1.5, 1], 1))).play
o.stopRecording

74.factors

r.cents.centsToName
r.cents.differentiate.round(0.01).do(_.postln)



// nueva propuesta 2026:


~parts = [48, 50, 52, 54, 55, 56, 57];
q = ~parts.collect(_.factors).collect{|x| x.removeDuplicates.reject{|y| y < 3}};

// factores: 3, 5, 13, 3 (54), 11(5), 7, 19(3)

~parts2 = [48, 50, 52, 54, 55, 56, 57];

~tun1 = ~parts2.harmonicsToRatios.ratioSort;// quitamos 9/8 de la ecuación
//~tun2 = ~parts2.subharmonicsToRatios.ratioSort

~tun1.cents.differentiate.mean;
~dif1 = ~tun1.ratioDifferentiate[1..];

~hyp1 = ~tun1.collect{|x, i| x.ratioMul(~dif1.wrapAt(i+1))};

~hyp1.cents.differentiate.mean;


~hypo = ~tun1 ++ ~hyp1[1..5];

~hypo.ratioDifferentiate; // mmmh, no

~secondTunPart2 = [[28,23], [14,11], [4,3], [7,5], [28,19]];

~hypo2 = ~tun1 ++ ~secondTunPart2;

~hypo2.ratioDifferentiate
~hypo2.cents.differentiate.mean

Pbind(\freq, Pseq(~hypo2.ratioToFreq(~f*4) ++ [\r], 3), \dur, Pdup(13, Pseq([1, 0.75, 0.25], 1))).play








