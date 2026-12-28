(* ::Package:: *)

(* ::Title:: *)
(*Examples for PFcanonical*)


(* ::Input::Initialization:: *)
SetDirectory[NotebookDirectory[]];
Get["PFcanonical.m"];


(* ::Input:: *)
(*SetOptions[EvaluationNotebook[],ShowGroupOpener->True]*)


(* ::Chapter:: *)
(*1 Maximal Cut*)


(* ::Section:: *)
(*1.1 Univariate*)


(* ::Subsection::Closed:: *)
(*1.1.1 All (12 examples)*)


(* ::Input::Initialization:: *)
AsFiles={"4PM_K3","4PM_nosqrt","4PM_sqrt","5PM_1SF_CY3","5PM_2SF_CY3","5PM_2SF_K3","banana_2L","banana_3L","banana_4L","box3p","icecone_3L","ttj_mt2Slice"};
AsFiles="examples/Max_Cut/"<>#<>".m"&/@AsFiles;
As=Get/@AsFiles;


(* ::Input::Initialization:: *)
allTimes=Array[0,Length[As]];
Ts=Table[startTime=SessionTime[];
Print[ii1,": ",AsFiles[[ii1]]];
ClearSystemCache[];
temp=PFCanonicalize[As[[ii1]],x,ep];
Print[SessionTime[]-startTime];
allTimes[[ii1]]=SessionTime[]-startTime;
temp
,{ii1,Length[As]}];


(* ::Input::Initialization:: *)
{Range[Length[AsFiles]],AsFiles,Length/@As,allTimes}//Transpose//TableForm


(* ::Input:: *)
(*\!\(\**)
(*TagBox[GridBox[{*)
(*{"1", "\"\<examples/Max_Cut/4PM_K3.m\>\"", "3", "9.120436"},*)
(*{"2", "\"\<examples/Max_Cut/4PM_nosqrt.m\>\"", "6", "117.976222"},*)
(*{"3", "\"\<examples/Max_Cut/4PM_sqrt.m\>\"", "6", "222.252593"},*)
(*{"4", "\"\<examples/Max_Cut/5PM_1SF_CY3.m\>\"", "4", "118.121983"},*)
(*{"5", "\"\<examples/Max_Cut/5PM_2SF_CY3.m\>\"", "5", "2196.994563"},*)
(*{"6", "\"\<examples/Max_Cut/5PM_2SF_K3.m\>\"", "9", "47.784234"},*)
(*{"7", "\"\<examples/Max_Cut/banana_2L.m\>\"", "2", "0.79156"},*)
(*{"8", "\"\<examples/Max_Cut/banana_3L.m\>\"", "3", "12.784969"},*)
(*{"9", "\"\<examples/Max_Cut/banana_4L.m\>\"", "4", "89.520285"},*)
(*{"10", "\"\<examples/Max_Cut/box3p.m\>\"", "4", "6.857958"},*)
(*{"11", "\"\<examples/Max_Cut/icecone_3L.m\>\"", "5", "6.73816"},*)
(*{"12", "\"\<examples/Max_Cut/ttj_mt2Slice.m\>\"", "3", "4.756916"}*)
(*},*)
(*GridBoxAlignment->{"Columns" -> {{Left}}, "Rows" -> {{Baseline}}},*)
(*GridBoxSpacings->{"Columns" -> {Offset[0.27999999999999997`], {Offset[2.0999999999999996`]}, Offset[0.27999999999999997`]}, "Rows" -> {Offset[0.2], {Offset[0.4]}, Offset[0.2]}}],*)
(*Function[BoxForm`e$, TableForm[BoxForm`e$]]]\)  *)


(* ::Input::Initialization:: *)
Bs=Table[PFTransform[As[[ii1]],Ts[[ii1,1]],x,"SquareRoots"->Ts[[ii1,3]],"DerivativeRules"->Ts[[ii1,4]]]
,{ii1,Length[As]}]//Factor;


(* ::Input::Initialization:: *)
FreeQ[Bs/ep//Cancel,ep,Infinity]


(* ::Input::Initialization:: *)
Bs-Ts[[All,2]]//Simplify//Flatten//Union


(* ::Input::Initialization:: *)
(*Put[Ts,"examples/Max_Cut/Ts.m"];
Put[Bs,"examples/Max_Cut/Bs.m"];*)


(* ::Input::Initialization:: *)
TsComp=Get["examples/Max_Cut/Ts.m"];
BsComp=Get["examples/Max_Cut/Bs.m"];


(* ::Input::Initialization:: *)
Ts===TsComp
Bs===BsComp


(* ::Section:: *)
(*1.2 Multivariate*)


(* ::Subsection::Closed:: *)
(*1.2.1 ttj elliptic*)


(* ::Input::Initialization:: *)
AtstAllVars=Get["examples/Max_Cut/ttj.m"];


(* ::Input::Initialization:: *)
vars={d12,d23,d34,d45,d15,mt2};


(* ::Input::Initialization:: *)
AtstAllVars//Variables
AtstAllVars//Dimensions


(* ::Input::Initialization:: *)
Atstmt2=AtstAllVars[[-1]];


(* ::Input::Initialization:: *)
time=SessionTime[];
Tout=PFCanonicalize[Atstmt2,mt2,eps];
time=SessionTime[]-time;


(* ::Input::Initialization:: *)
time


(* ::Input:: *)
(*1919.382087*)


(* ::Input::Initialization:: *)
{TCan,ACan,fromSqrts,dervRls,{singsAll,LOListAll},canGs}=Tout;


(* ::Input::Initialization:: *)
dervRls//PFCollectFunctions//TableForm


(* ::Input::Initialization:: *)
ACanComp=PFTransform[Atstmt2,TCan,mt2,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts];


(* ::Input::Initialization:: *)
ACan-ACanComp//Simplify//Flatten//Union


(* ::Input::Initialization:: *)
FreeQ[ACan/eps//Cancel,eps,Infinity]


(* ::Chapter:: *)
(*2 Full Matrix*)


(* ::Section:: *)
(*2.1 Univariate*)


(* ::Subsection::Closed:: *)
(*2.1.1 4PM K3*)


(* ::Input::Initialization:: *)
Atstx=Get["examples/Full_Matrix/4PM_K3_full.m"];


(* ::Input::Initialization:: *)
Atstx//Dimensions
indices=Atstx//BlockIndices
indices//Length


(* ::Input::Initialization:: *)
time=SessionTime[];
TdiagL=PFCanonicalizeDiagonalBlocks[Atstx,x,ep];
time=SessionTime[]-time;


(* ::Input::Initialization:: *)
time


(* ::Input:: *)
(*348.838352*)


(* ::Input::Initialization:: *)
{Tdiag,Adiag,fromSqrts,dervRls,{singsAll,LOListAll},canGs}=TdiagL;


(* ::Input::Initialization:: *)
fromSqrts//TableForm
dervRls//PFCollectFunctions//TableForm


(* ::Text:: *)
(*Adiag here only gives the diagonal blocks, so we need to compute the full matrix after the diagonal transformation.*)


(* ::Input::Initialization:: *)
AdiagF=PFTransform[Atstx,Tdiag,x,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts];


(* ::Input::Initialization:: *)
Position[AdiagF[[#,#]]/ep&/@indices//Cancel,ep][[All,1]]//Union


(* ::Input::Initialization:: *)
timeOD=SessionTime[];
TFuchsL=PFFuchsifyOffDiagonalBlocks[AdiagF,x,ep,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts,"LOInfo"->{singsAll,LOListAll},"CanonicalGs"->canGs];
timeOD=SessionTime[]-timeOD;


(* ::Input::Initialization:: *)
timeOD


(* ::Input:: *)
(*366.389883*)


349+366


(* ::Input::Initialization:: *)
{TFuchs,AFuchs,fromSqrtsOD,dervRlsOD,{singsAllOD,LOListAllOD},canGsOD}=TFuchsL;


(* ::Input::Initialization:: *)
AFuchsComp=PFTransform[AdiagF,TFuchs,x,"DerivativeRules"->dervRlsOD,"SquareRoots"->fromSqrtsOD];


(* ::Input::Initialization:: *)
AFuchs-AFuchsComp//Simplify//Flatten//Union


(* ::Input::Initialization:: *)
PFFuchsianQ[AFuchs,x,"SquareRoots"->fromSqrtsOD,"DerivativeRules"->dervRlsOD,"LOInfo"->{singsAllOD,LOListAllOD}]


(* ::Input::Initialization:: *)
tF=PFFactorizeEpsilon[AFuchs,x,ep];


(* ::Input::Initialization:: *)
tF//Variables


(* ::Input::Initialization:: *)
tFfix=tF/.{PFcanonical`Private`tc[a_,a_]->1}/.{PFcanonical`Private`tc[_,_]->0};


(* ::Input::Initialization:: *)
Length[tFfix]-MatrixRank[tFfix]


(* ::Input::Initialization:: *)
ACan=PFTransform[AFuchs,tFfix,x,"SquareRoots"->fromSqrtsOD,"DerivativeRules"->dervRlsOD];


(* ::Input::Initialization:: *)
FreeQ[ACan/ep//Cancel,ep,Infinity]


(* ::Input::Initialization:: *)
(*Put[{TdiagL,TFuchsL,tFfix},"examples/Full_Matrix/4PM_K3_full_Ts.m"];
Put[{AdiagF,AFuchs,ACan},"examples/Full_Matrix/4PM_K3_full_As.m"];*)


(* ::Input::Initialization:: *)
{TdiagLComp,TFuchsLComp,tFfixComp}=Get["examples/Full_Matrix/4PM_K3_full_Ts.m"];
{AdiagFComp,AFuchsComp,ACanComp}=Get["examples/Full_Matrix/4PM_K3_full_As.m"];


(* ::Input::Initialization:: *)
{TdiagL,TFuchsL,tFfix}==={TdiagLComp,TFuchsLComp,tFfixComp}
{AdiagF,AFuchs,ACan}==={AdiagFComp,AFuchsComp,ACanComp}


(* ::Subsection::Closed:: *)
(*2.1.2 ttj elliptic + square-roots, univariate slice*)


(* ::Input::Initialization:: *)
Atstx=Get["examples/Full_Matrix/ttj_mt2Slice.m"];


(* ::Input::Initialization:: *)
Atstx//Dimensions
indices=Atstx//BlockIndices
indices//Length


(* ::Input::Initialization:: *)
time=SessionTime[];
TdiagL=PFCanonicalizeDiagonalBlocks[Atstx,x,ep];
time=SessionTime[]-time;


(* ::Input::Initialization:: *)
time


(* ::Input:: *)
(*224.694769*)


(* ::Input::Initialization:: *)
{Tdiag,Adiag,fromSqrts,dervRls,{singsAll,LOListAll},canGs}=TdiagL;


(* ::Input::Initialization:: *)
fromSqrts//TableForm
dervRls//PFCollectFunctions//TableForm


(* ::Text:: *)
(*Adiag here only gives the diagonal blocks, so we need to compute the full matrix after the diagonal transformation.*)


(* ::Input::Initialization:: *)
AdiagF=PFTransform[Atstx,Tdiag,x,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts];


(* ::Input::Initialization:: *)
Position[AdiagF[[#,#]]/ep&/@indices//Cancel,ep][[All,1]]//Union


(* ::Input::Initialization:: *)
timeOD=SessionTime[];
TFuchsL=PFFuchsifyOffDiagonalBlocks[AdiagF,x,ep,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts,"LOInfo"->{singsAll,LOListAll},"CanonicalGs"->canGs];
timeOD=SessionTime[]-timeOD;


(* ::Input::Initialization:: *)
timeOD


(* ::Input:: *)
(*1992.543359*)


(* ::Input::Initialization:: *)
{TFuchs,AFuchs,fromSqrtsOD,dervRlsOD,{singsAllOD,LOListAllOD},canGsOD}=TFuchsL;


(* ::Input::Initialization:: *)
AFuchsComp=PFTransform[AdiagF,TFuchs,x,"DerivativeRules"->dervRlsOD,"SquareRoots"->fromSqrtsOD];


(* ::Input::Initialization:: *)
AFuchs-AFuchsComp//Simplify//Flatten//Union


(* ::Input::Initialization:: *)
PFFuchsianQ[AFuchs,x,"SquareRoots"->fromSqrtsOD,"DerivativeRules"->dervRlsOD,"LOInfo"->{singsAllOD,LOListAllOD}]


(* ::Input::Initialization:: *)
ACan=AFuchs;


(* ::Input::Initialization:: *)
FreeQ[ACan/ep//Cancel,ep,Infinity]


(* ::Input::Initialization:: *)
(*Put[{TdiagL,TFuchsL},"examples/Full_Matrix/ttj_mt2Slice_full_Ts.m"];
Put[{AdiagF,ACan},"examples/Full_Matrix/ttj_mt2Slice_full_As.m"];*)


(* ::Input::Initialization:: *)
{TdiagLComp,TFuchsLComp}=Get["examples/Full_Matrix/ttj_mt2Slice_full_Ts.m"];
{AdiagFComp,ACanComp}=Get["examples/Full_Matrix/ttj_mt2Slice_full_As.m"];


(* ::Input::Initialization:: *)
{TdiagL,TFuchsL}==={TdiagLComp,TFuchsLComp}
{AdiagF,ACan}==={AdiagFComp,ACanComp}
