(* Exact scalar Fourier-Laplace identity; Wolfram Language source.
   The Fourier convention is Integral[Exp[-2 Pi I J x] f[x],{x,-Infinity,Infinity}].
   s is complex with Re[s]>1. All geometric and frequency parameters are real.
   The positive-frequency canonical Fourier and Laplace integrals are evaluated
   directly. The arbitrary-frequency statement then uses evenness, translation,
   and the explicit separate zero-frequency calculation recorded below.
*)

ClearAll["Global`*"];

resultPath=FileNameJoin[{DirectoryName[$InputFileName],"ScalarFormula.json"}];
records=<|
    "wolframVersion"->$Version,
    "startedAt"->DateString[Now,"ISODateTime"],
    "status"->"running",
    "convention"->"Integral[Exp[-2 Pi I J x] f[x],{x,-Infinity,Infinity}]",
    "fullAssumptions"->"Element[{y,yp,xp,J},Reals] && y>0 && yp>0 && Re[s]>1",
    "targetCoefficient"->"2^(2 s-1) Pi^(2 s)/Gamma[s]^2"
|>;

save[]:=Export[resultPath,records,"RawJSON"];
save[];

record[name_String,expression_]:=Module[{value},
    Print["START ",name];
    value=expression;
    AssociateTo[records,name->ToString[value,InputForm]];
    save[];
    Print[name," = ",ToString[value,InputForm]];
    value
];
SetAttributes[record,HoldRest];

positiveAssumptions=Element[{a,k},Reals]&&a>0&&k>0&&Re[s]>1;
zeroAssumptions=Element[a,Reals]&&a>0&&Re[s]>1;

fourierPositiveExpected=
    2*Pi^s/Gamma[s]*(k/a)^(s-1/2)*BesselK[s-1/2,2*Pi*a*k];
laplacePositiveExpected=
    Gamma[s]/Pi^s*(k/a)^(s-1/2)*BesselK[s-1/2,2*Pi*a*k];
fourierZeroExpected=Sqrt[Pi]*a^(1-2*s)*Gamma[s-1/2]/Gamma[s];
laplaceZeroExpected=Gamma[2*s-1]/(2*Pi*a)^(2*s-1);

record["positiveAssumptions",positiveAssumptions];
record["zeroAssumptions",zeroAssumptions];

fourierPositive=record["fourierPositiveDirect",TimeConstrained[
    Integrate[Exp[-2*Pi*I*k*u]*(u^2+a^2)^(-s),{u,-Infinity,Infinity},
        Assumptions->positiveAssumptions],
    180,$Aborted
]];
record["fourierPositiveExpected",fourierPositiveExpected];
record["fourierPositiveComparison",TimeConstrained[
    FullSimplify[fourierPositive==fourierPositiveExpected,
        Assumptions->positiveAssumptions],
    60,$Aborted
]];

laplacePositive=record["laplacePositiveDirect",TimeConstrained[
    Integrate[(ee^2-k^2)^(s-1)*Exp[-2*Pi*a*ee],{ee,k,Infinity},
        Assumptions->positiveAssumptions],
    180,$Aborted
]];
record["laplacePositiveExpected",laplacePositiveExpected];
record["laplacePositiveComparison",TimeConstrained[
    FullSimplify[laplacePositive==laplacePositiveExpected,
        Assumptions->positiveAssumptions],
    60,$Aborted
]];

fourierZero=record["fourierZeroDirect",TimeConstrained[
    Integrate[(u^2+a^2)^(-s),{u,-Infinity,Infinity},
        Assumptions->zeroAssumptions],
    90,$Aborted
]];
record["fourierZeroComparison",FullSimplify[
    fourierZero==fourierZeroExpected,Assumptions->zeroAssumptions
]];

laplaceZero=record["laplaceZeroDirect",TimeConstrained[
    Integrate[ee^(2*s-2)*Exp[-2*Pi*a*ee],{ee,0,Infinity},
        Assumptions->zeroAssumptions],
    90,$Aborted
]];
record["laplaceZeroComparison",FullSimplify[
    laplaceZero==laplaceZeroExpected,Assumptions->zeroAssumptions
]];

coefficient=2^(2*s-1)*Pi^(2*s)/Gamma[s]^2;
record["positiveScalarComparison",FullSimplify[
    4^(s-1)*fourierPositiveExpected==coefficient*laplacePositiveExpected,
    Assumptions->positiveAssumptions
]];
record["zeroScalarComparison",FullSimplify[
    4^(s-1)*fourierZeroExpected==coefficient*laplaceZeroExpected,
    Assumptions->zeroAssumptions
]];

record["geometricKernelNormalization",FullSimplify[
    1/4*(1+(u^2+(y-yp)^2)/(4*y*yp))^(-s)==
        4^(s-1)*(y*yp)^s*(u^2+(y+yp)^2)^(-s),
    Assumptions->Element[{u,y,yp},Reals]&&y>0&&yp>0&&Re[s]>1
]];
record["translationPhase",FullSimplify[
    Exp[-2*Pi*I*J*(u+xp)]==Exp[-2*Pi*I*J*xp]*Exp[-2*Pi*I*J*u],
    Assumptions->Element[{u,xp,J},Reals]
]];
record["frequencyReflection",FullSimplify[
    Exp[-2*Pi*I*(-k)*(-u)]*((-u)^2+a^2)^(-s)==
        Exp[-2*Pi*I*k*u]*(u^2+a^2)^(-s),
    Assumptions->positiveAssumptions&&Element[u,Reals]
]];

AssociateTo[records,{
    "status"->"complete",
    "finishedAt"->DateString[Now,"ISODateTime"],
    "scopeNote"->StringJoin[
        "Direct CAS integrations are the canonical centered Fourier integral for k>0 ",
        "and k=0 and the canonical Laplace integral for k>0 and k=0. ",
        "The full shifted, geometric formula follows by positive-real power ",
        "normalization, translation x=u+xp, and u reflection for J<0. ",
        "The recorded translation/reflection checks are algebraic only, ",
        "not CAS proofs of integral change of variables or convergence."
    ]
}];
save[];
