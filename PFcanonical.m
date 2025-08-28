(* ::Package:: *)

(* ::Title:: *)
(*Package for finding a canonical form by factorizing the PF operator at eps=0*)


(* ::Input::Initialization:: *)
BeginPackage["PFcanonical`",{"FiniteFlow`"}];


(* ::Input::Initialization:: *)
(*Print["Package for finding a canonical form by factorizing the PF operator at eps=0"]
Print["Author: Christoph Dlapa"];*)


(* ::Input:: *)
(*SetOptions[EvaluationNotebook[],ShowGroupOpener->True]*)


(* ::Subsection::Closed:: *)
(*Descriptions*)


(* ::Input::Initialization:: *)
functionNames={"BlockIndices","PFTransform","PFpsiCalc","PFfindLinearDependence","PFfindIndependentFunctions","PFmapleRead","PFDFactor","PFdecoupleFromPFFactor","PFdecoupleA0","PFdenominators","PFSampleSolve","PFpolyAnsatz","FindPrimitive","PFFuchsify0","RemoveRestA0","RemoveSubLeading","SquareRootToNumerator","ReduceSquareRoot","PFInvMatMul","PFSumMatMul"};


(* ::Input::Initialization:: *)
Unprotect@@functionNames//Quiet;

Clear@@functionNames;

Remove@@functionNames//Quiet;


(* ::Input::Initialization:: *)
BlockIndices::usage="\
BlockIndices[AMatrix] finds the indices of the coupled blocks of the differential equations matrix.";


(* ::Input::Initialization:: *)
PFTransform::usage="\
PFTransform[AMatrix,TMatrix,x]=FFInverse[TMatrix].(AMatrix.TMatrix-D[TMatrix,x])";


(* ::Input::Initialization:: *)
PFfindLinearDependence::usage="\
PFfindLinearDependence[m] finds linear relations between the rows of the matrix \"m\".
PFfindLinearDependence[m,r] uses the \"r[i]\" to represent the row i.";


(* ::Input::Initialization:: *)
PFpsiCalc::usage="\
PFpsiCalc[AMatrix,x] calculates the psi-matrix.";


(* ::Input::Initialization:: *)
PFmapleRead::usage="\
PFmapleRead[fileName] imports the Maple output given in the file \"fileName\".";


(* ::Input::Initialization:: *)
PFDFactor::usage="\
PFDFactor[bs,x] tries to factorize the univariate higher-order differential equation given by the coefficients \"bs\" (as in \!\(\*SuperscriptBox[SubscriptBox[\(\[CapitalSigma]\), \(i = 0\)], \(n\)]\)\!\(\*SubscriptBox[\(b\), \(i\)]\)\!\(\*SuperscriptBox[SubscriptBox[\(\[PartialD]\), \(x\)], \(i\)]\)).";


(* ::Input::Initialization:: *)
PFdecoupleFromPFFactor::usage="\
PFdecoupleFromPFFactor[factoredPF0bs,x] computes the basis change that makes the factorization of the PF-operator given through \"factoredPF0bs\" manifest in the DE-matrix.";


(* ::Input::Initialization:: *)
PFdecoupleA0::usage="\
PFdecoupleA0[A0,x] computes the basis change that makes the factorization of the PF-operators of the diagonal blocks manifest in the DE-matrix.";


(* ::Input::Initialization:: *)
PFdenominators::usage="\
PFdenominators[AMatrix] returns all unique denominator factors in \"AMatrix\".
PFdenominators[AMatrix,x] returns all unique denominator factors in \"AMatrix\" that depend on \"x\".
PFdenominators[AMatrix,x,eps] returns all unique denominator factors in \"AMatrix\" that depend on \"x\" and not on \"eps\"."


(* ::Input::Initialization:: *)
PFSampleSolve::usage="\
PFSampleSolve[Equations,AllVariables,EliminateVariables] solves \"Equations\"==0 for \"AllVariables\" while making sure the solution is independent of \"EliminateVariables\" by the method of sampling.";


(* ::Input::Initialization:: *)
PFpolyAnsatz::usage="\
PFpolyAnsatz[x,order] makes a polynomial ansatz in the variable \"x\" to order \"order\".
PFpolyAnsatz[x,order,a] uses \"a\" as the unknown constants.";


(* ::Input::Initialization:: *)
FindPrimitive::usage="\
FindPrimitive[in,x,CFunctions] attempts to find a function depending on \"x\" and \"AnsatzFunctions\" whose derivative in \"x\" equals \"in\" up to a linear combination in \"CFunctions\".";


(* ::Input::Initialization:: *)
PFFuchsify0::usage="\
PFFuchsify0[A0,x,CFunctions] Fuchsifies the eps-independent matrix A0.";


(* ::Input::Initialization:: *)
EliminatePoleDependence::usage="\
EliminatePoleDependence[A0,x,AnsatzFunctions] eliminates linearly dependent functions in matrix A0.";


(* ::Input::Initialization:: *)
RemoveRestA0::usage="\
RemoveRestA0[AMatrix,x,eps,CFunctions] integrates out the remaining leading terms in \"eps\".";


(* ::Input::Initialization:: *)
RemoveSubLeading::usage="\
RemoveSubLeading[AMatrix,x,eps,CFunctions] integrates out the remaining sub-leading terms in \"eps\".";


(* ::Input::Initialization:: *)
PFfindIndependentFunctions::usage="\
PFfindIndependentFunctions[Functions,Variables] uses PFSampleSolve to find a set of linarly independent functions.";


(* ::Input::Initialization:: *)
SquareRootToNumerator::usage="\
SquareRootToNumerator[in,sqrt] moves the square root to the numerator by multiplying numerator and denominator with the parity conjugate of the denominator.";


(* ::Input::Initialization:: *)
ReduceSquareRoot::usage="\
ReduceSquareRoot[in,sqrt] reduces higher powers of the square root in the expression \"in\".";


(* ::Input::Initialization:: *)
PFInvMatMul::usage="\
PFInvMatMul[mat1,mat2,...] uses FiniteFlow to evaluate and reconstruct mat1.mat2...\n\
PFInvMatMul[mat1,mat2,...,\"InvertInput\"->n] inverts \"matn\" before the multiplication.
PFInvMatMul[mat1,mat2,...,\"LaurentExpand\"->{eps,order}] laurent expands the result around \"eps\"=0 to order \"order\"."


(* ::Input::Initialization:: *)
PFSumMatMul::usage="\
PFSumMatMul[{mat1,mat2},{mat3,mat4},...] uses FiniteFlow to evaluate and reconstruct mat1.mat2+mat3.mat4+...\n\
PFSumMatMul[{mat1,mat2},{mat3,mat4},...,\"LaurentExpand\"->{eps,order}] laurent expands the result around \"eps\"=0 to order \"order\"."


(* ::Input::Initialization:: *)
PFc::badmatrix1 = "The argument must be a square matrix.";
PFc::singmatrix = "The matrix is not invertible.";
PFc::badlist="The first argument must be a list of length n.";
PFc::badvars="Not enough variables.";


(* ::Subsection:: *)
(*Context lifting*)


(* ::Input::Initialization:: *)
Begin["`Private`"]


(* ::Input::Initialization:: *)
(*x=Global`x;*)


(* ::Chapter:: *)
(*1 General functions*)


(* ::Section:: *)
(*1.1 New definitions*)


(* ::Subsection::Closed:: *)
(*1.1.1 BlockIndices*)


(* ::Input::Initialization:: *)
Options[BlockIndices]:={"GatherIndependentSectors"->False};
BlockIndices[AMatrix_?(((Length[Dimensions[#]]===2)&&(Dimensions[#][[1]]===Dimensions[#][[2]]))&),OptionsPattern[]]:=Module[{opt,M01,M01Sectors,inds,sectors,sectorsmerged,subinds,ii1,ii2,temp,sectorsDone,indsSectors,sectorsRemaining,sectorsSorted,gatherQ,intsremaining,nn,currentInt,coupledInts,coupledSectors,sectorinds,test,s1,s2},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[BlockIndices];
gatherQ=OptionValue["GatherIndependentSectors"];

nn=Length[AMatrix];
M01=Map[If[PossibleZeroQ[#],0,1]&,AMatrix,{2}];
Do[M01[[ii1,ii1]]=0,{ii1,nn}];
inds=Position[#,1][[All,1]]&/@M01;
sectors={#}&/@Range[nn];
Do[
sectorinds=Table[
Position[sectors,#][[1,1]]&/@Union[Flatten[inds[[sectors[[ii1]]]]]]
,{ii1,Length[sectors]}];
sectorinds=Table[DeleteCases[sectorinds[[ii1]],ii1],{ii1,Length[sectorinds]}];
If[sectorinds==={{}},test=False;Break[]];
Do[test=MemberQ[sectorinds[[sectorinds[[ii1,ii2]]]],ii1];
If[test,
s1=sectors[[ii1]];
s2=sectors[[sectorinds[[ii1,ii2]]]];
sectors=Union[Complement[sectors,{s1,s2}],
{Union[s1,s2]}];
Break[]
];
,{ii1,Length[sectors]},{ii2,Length[sectorinds[[ii1]]]}];
If[!test,Break[]];
,nn+1];
If[test===True,Print["error 1: "],{s1,s2}];

sectorsmerged=sectors//Union;

M01Sectors=Table[If[Union[Flatten[M01[[ii1,ii2]]]]==={0},0,1],{ii1,sectorsmerged},{ii2,sectorsmerged}];
indsSectors=Position[#,1][[All,1]]&/@M01Sectors;
indsSectors=Table[DeleteCases[indsSectors[[ii1]],ii1],{ii1,Length[indsSectors]}];

sectorsSorted={};
sectorsRemaining=Range[Length[sectorsmerged]];
Do[sectorsDone=Flatten[sectorsSorted];
temp=Select[sectorsRemaining,SubsetQ[sectorsDone,indsSectors[[#]]]&];
sectorsSorted=Append[sectorsSorted,temp];
sectorsRemaining=Complement[sectorsRemaining,temp];
If[sectorsRemaining==={},Break[]];
,Length[sectorsmerged]];
If[sectorsRemaining=!={},Print["error 2: ",sectorsRemaining]];

sectorsSorted=Map[sectorsmerged[[#]]&,sectorsSorted,{2}];
sectorsSorted=SortBy[#,#[[1]]&]&/@sectorsSorted;
If[gatherQ=!=True,sectorsSorted=Flatten[sectorsSorted,1]];
sectorsSorted
];


(* ::Subsection::Closed:: *)
(*1.1.2 PFmakePsiInvGraph (Private, needed for FFTransform)*)


(* ::Input::Initialization:: *)
Options[PFmakePsiInvGraph]={"Variables"->Automatic};
PFmakePsiInvGraph[psi1_,psiInvGraph_,OptionsPattern[]]:=Module[{graphvars,t1,xt,yt,m,t,id,sz,solverlearn,singularTest},
If[!SquareMatrixQ[psi1],Message[PFc::badmatrix1];Return[$Failed]];
sz=Length[psi1];
graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[psi1]];
(*If[Length[graphvars]<2,Message[uLE::badvars];Return[$Failed]];*)

FFDeleteGraph[psiInvGraph];
FFNewGraph[psiInvGraph,input,graphvars];

(*Build equation system for inverting psi*)
FFAlgRatFunEval[psiInvGraph,psinode,{input},graphvars,Flatten[psi1]];
FFAlgRatNumEval[psiInvGraph,id,Flatten[Append[#,0]&/@(-IdentityMatrix[sz])]];
FFAlgTake[psiInvGraph,t1,{psinode,id},{Flatten[Table[m[i,j],{i,sz},{j,sz}]],Flatten[Table[t[i,j],{i,sz},{j,sz+1}]]}->Flatten[Table[Join[Table[m[i,j],{j,sz}],Table[t[i,j],{j,sz+1}]],{i,sz}]]];
(*Create and learn solver*)
FFAlgNodeDenseSolver[psiInvGraph,psiInvnode,{t1},sz,
Join[Array[xt,sz],Array[yt,sz]]];
FFSolverOnlyHomogeneous[psiInvGraph,psiInvnode];
FFGraphOutput[psiInvGraph,psiInvnode];
solverlearn = FFDenseSolverLearn[psiInvGraph,Join[Array[xt,sz],Array[yt,sz]]];
singularTest={"DepVars","IndepVars","ZeroVars"}/.solverlearn;
If[singularTest=!={Array[xt,sz],Array[yt,sz],{}},Return[FFImpossible]];
(*We only need the first row*)
FFAlgTake[psiInvGraph,bsnode,{psiInvnode},{Flatten[Table[t[i,j],{i,sz},{j,sz}]]}->Table[t[1,j],{j,sz}]];
FFGraphOutput[psiInvGraph,bsnode];

solverlearn
];


(* ::Subsection::Closed:: *)
(*1.1.3 PFTransform*)


(* ::Input::Initialization:: *)
Options[PFTransform]:=Join[{"DerivativeRules"->{},"SquareRoots"->{},"MaxDegree"->1000,"MaxPrimes"->150},Options[PFmakePsiInvGraph],DeleteCases[Options[FFReconstructFunction],("MaxDegree"->_)|("MaxPrimes"->_)]];
PFTransform[amatrix_,Tmatrix_,xv_:None,OptionsPattern[]]:=Module[{graphvars,sz,Tgraph,Anode,TAnode,AddNode,outnode,opt,learn,
pA,qA,der1,derNode,derNode1,derNode21,derNode22,derNode23,derNode2,atest,amatrixS,TmatrixS,der2,xdummy,dervRl,fromSqrts,sqrtDervRl,sqrtRedRl,ii1},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFTransform];
(*testing input*)
If[!SquareMatrixQ[amatrix],Message[PFc::badmatrix1];Return[$Failed]];
If[!SquareMatrixQ[Tmatrix],Message[PFc::badmatrix1];Return[$Failed]];
amatrixS=amatrix;
TmatrixS=Tmatrix;
dervRl=OptionValue["DerivativeRules"];
fromSqrts=OptionValue["SquareRoots"];
graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[{amatrixS,TmatrixS}]];
(*graphvars=DeleteDuplicates[Join[DeleteCases[graphvars,Alternatives@@fromSqrts[[All,1]]],fromSqrts[[All,1]]]];*)
If[graphvars==={},graphvars={xdummy}];
sqrtRedRl=Table[With[{sq=fromSqrts[[ii1,1]],sq2=fromSqrts[[ii1,2,1]]},sq^a_:>sq^If[EvenQ[a],0,1] sq2^((a-If[EvenQ[a],0,1])/2)],{ii1,Length[fromSqrts]}];
sqrtDervRl=Thread[D[fromSqrts[[All,1]],xv]->(D[fromSqrts[[All,2,1]],xv]fromSqrts[[All,1]])/(2fromSqrts[[All,2,1]])];
dervRl=Join[dervRl,sqrtDervRl];
sz=Length[amatrix];
(*make graph for computing Tinv*)
learn=PFmakePsiInvGraph[TmatrixS,Tgraph,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFmakePsiInvGraph]],"Variables"->_],{"Variables"->graphvars}]];
If[learn===FFImpossible,Message[PFc::singmatrix];Return[$Failed]];
FFAlgRatFunEval[Tgraph,Anode,{input},graphvars,Flatten[amatrixS]];
(*Now compute the derivatives*)
If[xv===None,
FFAlgMatMul[Tgraph,AddNode,{Anode,psinode},sz,sz,sz];
,
{pA,qA}=Transpose[NumeratorDenominator[Flatten[Tmatrix]]];
der1=D[pA,xv];
der2=D[qA,xv];
If[dervRl=!={},
{der1,der2}={der1,der2}/.dervRl//Together;
];
{pA,qA}={pA,qA};
FFAlgRatFunEval[Tgraph,derNode1,{input},graphvars,-der1/qA];
(*time=SessionTime[];*)
FFAlgRatFunEval[Tgraph,derNode21,{input},graphvars,1/qA];
FFAlgRatFunEval[Tgraph,derNode22,{input},graphvars,pA];
FFAlgRatFunEval[Tgraph,derNode23,{input},graphvars,der2];
FFAlgMul[Tgraph,derNode2,{derNode21,derNode21,derNode22,derNode23}];
FFAlgAdd[Tgraph,derNode,{derNode1,derNode2}];

FFAlgMatMul[Tgraph,TAnode,{Anode,psinode},sz,sz,sz];
FFAlgAdd[Tgraph,AddNode,{TAnode,derNode}];
];

(*Now do the matrix multiplication and add with the derivative*)
FFAlgMatMul[Tgraph,outnode,{psiInvnode,AddNode},sz,sz,sz];

FFGraphOutput[Tgraph,outnode];
atest=FFReconstructFunction[Tgraph,graphvars,Sequence@@FilterRules[opt,Options[FFReconstructFunction]]];
If[atest===$Failed,Print["Reconstruction failed. Try increasing MaxDegree."];FFDeleteGraph[Tgraph];Return[$Failed]];
If[atest===FFMissingPrimes,Print["Reconstruction failed. Try increasing MaxPrimes."];FFDeleteGraph[Tgraph];Return[$Failed]];
atest=ArrayReshape[atest,{sz,sz}];

FFDeleteGraph[Tgraph];

Do[atest=SquareRootToNumerator[atest,fromSqrts[[ii1]]],{ii1,Length[fromSqrts]}];

atest];


(* ::Subsection::Closed:: *)
(*1.1.4 PFfindLinearDependence*)


(* ::Input::Initialization:: *)
Options[PFfindLinearDependence]:=DeleteDuplicates[Join[{},Options[FFSparseSolve]]];
PFfindLinearDependence[ain_,w_:Global`r,OptionsPattern[]]:=Module[{opt,cs,ceqs,c,csol,ws,weqs,wsol,wind},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFfindLinearDependence];
cs=Array[c,Length[ain]];
ceqs=cs . ain;
ceqs=Collect[ceqs,c[_],Together];
ceqs=Thread[DeleteCases[ceqs,0]==0];
(*csol=Quiet[Solve[ceqs,cs][[1]],{Solve::svars}];*)
csol=FFSparseSolve[ceqs,cs//Reverse,Sequence@@FilterRules[opt,Options[FFSparseSolve]]];
ws=cs/.c->w;
weqs=Coefficient[cs . ws/.csol,#]&/@cs;
weqs=Collect[weqs,w[_],Together];
weqs=Thread[DeleteCases[weqs,0]==0];
(*wsol=Quiet[Solve[weqs,ws],{Solve::svars}][[1]];*)
wsol=FFSparseSolve[weqs,ws//Reverse,Sequence@@FilterRules[opt,Options[FFSparseSolve]]];
(*wind=UCases[ws/.wsol,w[_]][[All,1]];*)
wsol
];


(* ::Subsection::Closed:: *)
(*1.1.5 PFfindIndependentFunctions*)


(* ::Input::Initialization:: *)
Options[PFfindIndependentFunctions]:=Join[{},Options[PFSampleSolve]];
PFfindIndependentFunctions[funsSort_,varsIn_,OptionsPattern[]]:=Module[{opt,vars,cs,eqsc,solc,fs,fsn,eqsf,solf,indepPos,f,c,nb,nbtst,nbRed,indepPosn,indepfs},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFfindIndependentFunctions];
vars=Flatten[{varsIn}];
cs=Array[c,Length[funsSort]];
eqsc=funsSort . cs;
solc=PFSampleSolve[eqsc,cs,vars,Sequence@@FilterRules[opt,Options[PFSampleSolve]]][[1]];
(*solc=Quiet[Solve[eqsc==0,cs//Reverse][[1]],Solve::svars];*)
fs=Array[f,Length[funsSort]];
eqsf=fs . (cs/.solc);
eqsf=Coefficient[eqsf,#]&/@cs;
fsn=Union[Cases[eqsf,f[_],Infinity]];
solf=Quiet[Solve[eqsf==0,fsn][[1]],Solve::svars];
indepPos=Complement[Range[Length[funsSort]],solf[[All,1,1]]];

indepfs=f/@indepPos;
nb={};
Do[
nbtst=Append[nb,f[ii1]];
nbRed=CoefficientArrays[nbtst/.solf,indepfs]//Normal;
If[Union[nbRed[[1]]]=!={0},Print["f error"]];
nbRed=nbRed[[-1]];
If[Length[nbRed]==MatrixRank[nbRed],nb=Append[nb,f[ii1]]];
,{ii1,Length[funsSort]}];
indepPosn=nb[[All,1]];
If[Length[indepPos]=!=Length[indepPosn],Print["indep error"]];

funsSort[[indepPosn]]
];


(* ::Subsection::Closed:: *)
(*1.1.6 PFSampleSolve*)


(* ::Text:: *)
(*"MaxDegree" -> 1000, "MaxPrimes" -> 150*)


(* ::Input::Initialization:: *)
Options[PFSampleSolve]:=Join[{"Samples"->20,"FiniteFlow"->True,"MaxDegree"->Automatic,"MaxPrimes"->Automatic,"Verbose"->1,"TakePolynomialCoefficients"->True},DeleteCases[Options[FFSparseSolve],("MaxDegree"->_)|("MaxPrimes"->_)]];
PFSampleSolve[eqs_,varsIn_,elimvarsIn_,OptionsPattern[]]:=Module[{opt,eq,vars,elimvars,out,solvars,sol,elimvarsString,eqN,setTemp,tempout,i,ffQ,sampleSize,verb,takePCQ,variableRemainTest},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSampleSolve];
verb=OptionValue["Verbose"];
sampleSize=OptionValue["Samples"];
takePCQ=OptionValue["TakePolynomialCoefficients"];
vars={varsIn}//Flatten;
elimvars={elimvarsIn}//Flatten;
ffQ=OptionValue["FiniteFlow"];
solvars=DeleteCases[vars,Alternatives@@elimvars];
eq=Union[Flatten[{eqs}]];
If[ffQ,eq=eq/.{HoldPattern[Complex[a_,b_]]:>a+i b}];
If[takePCQ,
eq=If[PolynomialQ[#,elimvars],CoefficientRules[#,elimvars][[All,2]],#]&/@eq;
];
If[FreeQ[eq,Alternatives@@elimvars,Infinity]&&takePCQ,
eqN=eq;
,
MessagePrint[(verb>1)&&takePCQ,"Not a polynomial -> sampling"];
elimvarsString=ToString[If[Head[#]===Symbol,#,Head[#]]]&/@elimvars//Union;
eqN=Quiet[Table[Label["newrand"];
(*Clear@@elimvarsString;*)
setTemp=Thread[elimvars->RandomChoice[{-1,1},Length[elimvars]]RandomInteger[{10,100},Length[elimvars]]/RandomInteger[{10,100},Length[elimvars]]];
(*Set@@@setTemp;*)
Check[eq/.Dispatch[setTemp],Goto["newrand"],{Power::infy,Infinity::indet}],sampleSize],{Power::infy,Infinity::indet}];
(*Clear@@elimvarsString;*)
];
variableRemainTest=Complement[Variables[eqN],solvars];
If[variableRemainTest=!={},Print["Warning: variables remaining: ",variableRemainTest[[1;;UpTo[10]]]]];
eqN=DeleteCases[Collect[Union[Flatten[eqN]],Alternatives@@solvars,Together],0]//Union;
If[eqN==={},Return[{{}}]];
eqN=Thread[eqN==0];
If[MemberQ[eqN,False]||FreeQ[eqN,Alternatives@@solvars,Infinity],
sol={},
If[ffQ,
sol=FFSparseSolve[eqN,solvars,Sequence@@FilterRules[opt,Options[FFSparseSolve]]];
If[sol===FFImpossible,Return[{}]];
If[sol===$Failed,Return[$Failed]];
sol={sol}/.{i->I};
,
sol=Solve[eqN,solvars//Reverse];
];
];

sol

];


(* ::Subsection::Closed:: *)
(*1.1.7 PFpolyAnsatz*)


(* ::Input::Initialization:: *)
PFpolyAnsatz[var_,or_,a_:a]:=Sum[a[ii1]var^ii1,{ii1,0,or}];


(* ::Subsection:: *)
(*1.1.8 FindPrimitive*)


(* ::Input::Initialization:: *)
Options[FindPrimitive]:=DeleteDuplicates[Join[{"Functions"->{},"DerivativeRules"->{},"SquareRoots"->{},"ExtraUnknowns"->False,"Parallel"->False,"Verbose"->1},Options[PFSampleSolve]]];


(* ::Input::Initialization:: *)
FindPrimitive[in_List,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,out,verb,parallelQ,inF,inFS,inFSI,inFRl,kernels,ii1,tempMapF,temp},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitive];
verb=OptionValue["Verbose"];
parallelQ=OptionValue["Parallel"];
If[(parallelQ===Automatic)||(parallelQ===True),parallelQ=$ProcessorCount];

inF=in//Flatten//Union;
inFS=inF//Factor;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

If[parallelQ=!=False,
kernels=parallelQ-$KernelCount;
If[kernels>0,LaunchKernels[kernels]];
(*distributeParallel[opt,x];*)
(*DistributeDefinitions["PFcanonical`"];
DistributeDefinitions["PFcanonical`Private`"];
DistributeDefinitions["FiniteFlow`"];
DistributeDefinitions["FiniteFlow`Private`"];*)
inFSI=ParallelMap[FindPrimitive[#,x,BFunctionsIn,opt]&,
inFS,DistributedContexts->{"Global`","PFcanonical`","PFcanonical`Private`","FiniteFlow`","FiniteFlow`Private`"}];
,
If[verb>1,
Catch[Monitor[inFSI=Table[temp=FindPrimitive[inFS[[ii1]],x,BFunctionsIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
,Overlay[{ProgressIndicator[ii1,{1,Length[inFS]}],Style[ToString[ii1]<>"/"<>ToString[Length[inFS]],Black]},Alignment->Center]]];
,
Catch[inFSI=Table[temp=FindPrimitive[inFS[[ii1]],x,BFunctionsIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}]];
];
];
inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out
];


(* ::Input::Initialization:: *)
FindPrimitive[in_,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,tst,ansatzEK,num,den,t,exp,order,sampleOrder,ansatzF,ansatz,a,BFunctions,KAnsatz,as,asm1,eqs,dervRls,sola,res,extraas,extraasQ,denExtra,ansatzDerv,denDerv,scaleRl,denNoK,denKAnsatzNoK,fromSqrts,sqrtDervRl},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitive];
tst=in//Factor;
If[PossibleZeroQ[tst],Return[0]];
dervRls={OptionValue["DerivativeRules"]}//Flatten;
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
ansatzEK=OptionValue["Functions"];
extraas=OptionValue["ExtraUnknowns"];
extraasQ=(extraas=!=False);
If[!extraasQ,extraas={}];
BFunctions=Flatten[{BFunctionsIn}];
fromSqrts=Select[fromSqrts,MemberQ[{tst},#[[1]],Infinity]&];
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2,1]],x]fromSqrts[[All,1]])/(2fromSqrts[[All,2,1]])]];
dervRls=Join[dervRls,sqrtDervRl];

(*If[ansatzEK==={},Return[Integrate[tst,x]/.{Log[_]->0}]];*)
{num,den}=NumeratorDenominator[tst];
scaleRl=Thread[ansatzEK->(t ansatzEK)];
exp=Exponent[num/.scaleRl,t];
ansatzF=Times@@@Tuples[ansatzEK,exp]//Union;
ansatzF=ansatzF (Times@@fromSqrts[[All,1]]);
exp=exp-Exponent[den/.scaleRl,t];
BFunctions=Select[BFunctions,Exponent[#/.scaleRl,t]===exp&];
BFunctions=Select[BFunctions,And@@Table[MemberQ[{#},fromSqrts[[ii1,1]],Infinity],{ii1,Length[fromSqrts]}]&];
BFunctions=Select[BFunctions,SubsetQ[Join[ansatzEK,fromSqrts[[All,1]],{x}],Variables[#]]&];
denExtra=PolynomialLCM[den,Sequence@@Denominator[Join[dervRls[[All,2]],BFunctions]]];
denExtra=denExtra/den;

order=FactorList[den denExtra];
order=Times@@order[[All,1]];
order=Exponent[order,x];
order=Exponent[num,x]+1+order;

scaleRl=Join[{x->t x},scaleRl];
sampleOrder=FactorList[den denExtra];
sampleOrder=Times@@sampleOrder[[All,1]];
sampleOrder=Exponent[sampleOrder/.scaleRl,t];
sampleOrder=Exponent[num/.scaleRl,t]+1+sampleOrder;
sampleOrder=sampleOrder(Length[scaleRl]+1);

ansatz=Table[(PFpolyAnsatz[x,order,a]/.{a->a[ii1]}),{ii1,Length[ansatzF]}];
ansatzDerv=(If[Head[#]===Plus,((denExtra den #)&)/@#,denExtra den #]&/@ D[ansatzF,x])/.dervRls;
ansatzDerv=denExtra den D[ansatz,x] . ansatzF+ansatz . ansatzDerv;
ansatz=ansatz . ansatzF;
denDerv=D[den,x];
denDerv=(If[Head[denDerv]===Plus,((denExtra #)&)/@denDerv,denExtra denDerv])/.dervRls;
KAnsatz=BFunctions;

denNoK=den/.Thread[ansatzEK->1];
denKAnsatzNoK=(PolynomialLCM[denNoK,#]===denNoK)&/@(Denominator[KAnsatz]/.Thread[ansatzEK->1]);
(*KAnsatz=Pick[KAnsatz,denKAnsatzNoK];*)(*Might have to remove this restriction*)

KAnsatz=denExtra den^2 KAnsatz;
KAnsatz=Array[a[-1][#]&,Length[KAnsatz]] . KAnsatz;
asm1=Cases[KAnsatz,a[_][_],Infinity]//Union;
as=Cases[ansatz,a[_][_],Infinity]//Union;
as=Join[asm1//Reverse,as,extraas//Reverse];
eqs={ansatzDerv,-ansatz denDerv,-denExtra den^2 tst,-KAnsatz};
Global`tstout=eqs;
eqs=eqs//Total;

sola=PFSampleSolve[eqs,as,Join[ansatzEK,fromSqrts[[All,1]],{x}],Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("Samples"->_)|("Verbose"->_)],"Samples"->sampleOrder,"Verbose"->2];
If[sola===$Failed,MessagePrint[True,"Solver failed: ",ToString[tst,InputForm]];Return[$Failed]];
If[sola==={},MessagePrint[True,"no solution: ",ToString[tst,InputForm]];Return[$Failed]];
sola=sola[[1]];
res=ansatz/.sola/.{a[_][_]->0};
res=res/den;
(*res=res/.{a[_][_]->0}//Simplify;*)
(*res=res/.{a[-1][_]->0}//Simplify;*)
If[extraasQ,res={res,Thread[extraas->(extraas/.sola/.{a[_][_]->0})]}];
res];


(* ::Subsection::Closed:: *)
(*1.1.9 MessagePrint & TimePrint*)


(* ::Input::Initialization:: *)
(*MessagePrint[verbQ_,Message__]:=If[verbQ,Print[Message];time=SessionTime[]];
TimePrint[verbQ_,prec_:1]:=If[verbQ,Print[SetPrecision[SessionTime[]-time,prec]," s"]];*)


(* ::Input::Initialization:: *)
MessagePrint[verbQ_,Message__]:=If[verbQ,WriteString["stdout",Message,"\n"]];
MessagePrintTime[verbQ_,Message__]:=If[verbQ,WriteString["stdout",Message," "];time=SessionTime[]];
TimePrint[verbQ_,prec_:2]:=If[verbQ,WriteString["stdout",ToString[SetPrecision[SessionTime[]-time,prec],InputForm,NumberMarks->False]," s","\n"]];


(* ::Subsection::Closed:: *)
(*1.1.10 distributeParallel*)


(* ::Input::Initialization:: *)
distributeParallel[funs___]:=DistributeDefinitions[FindPrimitive,PFpolyAnsatz,PFSampleSolve,FFSparseSolve,funs];


(* ::Subsection::Closed:: *)
(*1.1.11 PFInvMatMul*)


(* ::Input::Initialization:: *)
Options[PFInvMatMul] := FilterRules[Join[{"Sparse"->False,"InvertInput"->0,"LaurentExpand"->False},Union[Options[FFDenseSolve],Options[FFAlgLaurent]]], Except["NeededVars"|"IndepVarsOnly"]];
PFInvMatMul[matricesIn__, OptionsPattern[]]:=Module[
    {eqs, len,leninv, varx, vary, varsx, varsy, sol, params,res,graph,in,learn,sparse,opt,dim,m,matmul,inv,matrices,i,test,minv,eps,epsOrder,LaurentGraph,outgraph,LEQ,expandvars,laurent,laurentlearn,outvars},
    opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFInvMatMul];
inv=OptionValue["InvertInput"];
sparse=OptionValue["Sparse"];

matrices={matricesIn};
    len=Length[matrices];
If[(inv<0)||(inv>len),Print["Wrong \"InvertInput\" "];Return[$Failed]];
(*If[len===1,Return[matricesIn]];*)

Do[dim[i]=Dimensions[matrices[[i]]],{i,len}];

test=Table[dim[i][[2]]===dim[i+1][[1]],{i,len-1}];
    If[!(And@@test), Print["Matrices have wrong dimensions for multiplication"]; Return[$Failed]];

FFNewGraph[graph];

    res = Catch[
      params = OptionValue["Parameters"];
      params = If[params===Automatic,
                  Variables[matrices],
                  params];
LEQ=OptionValue["LaurentExpand"];
If[LEQ=!=False,
{eps,epsOrder}=LEQ;
LEQ=(LEQ=!=False);
expandvars=DeleteCases[params,eps];
params=Join[{eps},expandvars];
];

      If[params =!= {}, FiniteFlow`Private`CheckVariables[params]];
      FFGraphInputVars[graph,in,params];

(*Inverting the first matrix*)
If[inv=!=0,

minv=matrices[[inv]];
If[dim[inv][[1]]=!=dim[inv][[2]],Print["Matrix for inverse not a square matrix"];Return[$Failed]];

    leninv= Length[minv];
    
    varsx = varx/@Range[leninv];
    varsy = vary/@Range[leninv];
    
    eqs = Table[minv[[ii]] . varsx-vary[ii]==0,{ii,leninv}];
    
      res = If[sparse,
               FFAlgSparseSolver[graph,m[inv],{in},params,eqs,Join[varsx,varsy],
                                    "VarsPattern"->(DeleteDuplicates[Cases[{#},(_varx|_vary),Infinity]]&),
                                     Sequence@@FilterRules[{opt}, Options[FFAlgSparseSolver]]],
               FFAlgDenseSolver[graph,m[inv],{in},params,eqs,Join[varsx,varsy],
                                   Sequence@@FilterRules[{opt}, Options[FFAlgDenseSolver]]]];
      If[res==$Failed,Throw[$Failed]];
      FFSolverOnlyHomogeneous[graph,m[inv]];
     
      FFGraphOutput[graph,m[inv]];
      learn = If[sparse,
                 FFSparseSolverLearn[graph,Join[varsx,varsy]],
                 FFDenseSolverLearn[graph,Join[varsx,varsy]]];
      If[TrueQ[learn==FFImpossible],Throw[FFSingularMatrix]];
      If[!TrueQ[learn[[0]]==List],Throw[learn]];
      If[!TrueQ[("DepVars"/.learn) == varsx && ("IndepVars"/.learn) == varsy],Throw[FFSingularMatrix]];
];
(*Do the matrix multiplication *)

Do[If[params==={},
FFAlgRatNumEval[graph,m[i], Join@@(matrices[[i]])],
FFAlgRatFunEval[graph,m[i],{in},params, Join@@(matrices[[i]])]
],
{i,DeleteCases[Range[len],inv]}];

If[len===1,
matmul[1]=m[1],
FFAlgMatMul[graph,matmul[2],{m[1],m[2]},dim[1][[1]],dim[1][[2]],dim[2][[2]]]
];

Do[
FFAlgMatMul[graph,matmul[i+1],{matmul[i],m[i+1]},dim[1][[1]],dim[i][[2]],dim[i+1][[2]]],
{i,2,len-1}];
      
      FFGraphOutput[graph,matmul[len]];

If[LEQ,
FFNewGraph[LaurentGraph,in,expandvars];
FFAlgLaurent[LaurentGraph,laurent,{in},graph,epsOrder,Sequence@@FilterRules[opt,Options[FFAlgLaurent]]];
FFGraphOutput[LaurentGraph,laurent];

laurentlearn=FFLaurentLearn[LaurentGraph];
If[laurentlearn===$Failed,Print["FFLaurentLearn failed. Try increasing MaxDegree."];FFDeleteGraph[graph];FFDeleteGraph[LaurentGraph];Return[$Failed]];
outgraph=LaurentGraph;
outvars=expandvars;
,
outgraph=graph;
outvars=params;
];
      
       res = If[TrueQ[outvars == {}],
               FFReconstructNumeric[outgraph, Sequence@@FilterRules[{opt}, Options[FFReconstructNumeric]]],
               If[TrueQ[Length[outvars]==1],
FFParallelReconstructUnivariate[outgraph,outvars, Sequence@@FilterRules[{opt}, Options[FFParallelReconstructUnivariate]]],
FFReconstructFunction[outgraph,outvars, Sequence@@FilterRules[{opt}, Options[FFReconstructFunction]]]
]
             ];
If[LEQ,
res=FFLaurentSol[res,eps,laurentlearn];
];
       If[!TrueQ[res[[0]]==List],Throw[res]];
       ArrayReshape[res,{dim[1][[1]],dim[len][[2]]}]
    ];
    FFDeleteGraph[graph];
If[LEQ,FFDeleteGraph[LaurentGraph]];
    res
];


(* ::Subsection::Closed:: *)
(*1.1.12 PFSumMatMul*)


(* ::Input::Initialization:: *)
Options[PFSumMatMul] := FilterRules[Join[{"LaurentExpand"->False},Union[Options[FFDenseSolve],Options[FFAlgLaurent]]], Except["NeededVars"|"IndepVarsOnly"]];
PFSumMatMul[matricesIn__, OptionsPattern[]]:=Module[
    {eqs, len, params,res,graph,in,opt,dim,m,matmul,matrices,i,test,eps,epsOrder,LaurentGraph,outgraph,LEQ,expandvars,laurent,laurentlearn,outvars,addnode},
    opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSumMatMul];

matrices={matricesIn};
    len=Length[matrices];

Do[dim[i]=Dimensions/@matrices[[i]],{i,len}];

test=Table[dim[i][[1,2]]===dim[i][[2,1]],{i,len}];
    If[!(And@@test), Print["Matrices have wrong dimensions for multiplication"]; Return[$Failed]];
test=Table[{dim[i][[1,1]],dim[i][[2,2]]},{i,len}]//Union;
If[Length[test]>1, Print["Matrices have wrong dimensions for addition"]; Return[$Failed]];

FFNewGraph[graph];

    res = Catch[
      params = OptionValue["Parameters"];
      params = If[params===Automatic,
                  Variables[matrices],
                  params];
LEQ=OptionValue["LaurentExpand"];
If[LEQ=!=False,
{eps,epsOrder}=LEQ;
LEQ=(LEQ=!=False);
expandvars=DeleteCases[params,eps];
params=Join[{eps},expandvars];
];

      If[params =!= {}, FiniteFlow`Private`CheckVariables[params]];
      FFGraphInputVars[graph,in,params];

(*Evaluate the matrices *)

Do[If[params==={},
FFAlgRatNumEval[graph,m[i,1], Join@@(matrices[[i,1]])];
FFAlgRatNumEval[graph,m[i,2], Join@@(matrices[[i,2]])];
,
FFAlgRatFunEval[graph,m[i,1],{in},params, Join@@(matrices[[i,1]])];
FFAlgRatFunEval[graph,m[i,2],{in},params, Join@@(matrices[[i,2]])];
],
{i,DeleteCases[Range[len],inv]}];

(*Do the matrix multiplications *)

Do[
FFAlgMatMul[graph,matmul[i],{m[i,1],m[i,2]},dim[i][[1,1]],dim[i][[1,2]],dim[i][[2,2]]],
{i,1,len}];

(*Sum the matrices *)

FFAlgAdd[graph,addnode,Array[matmul,len]];
      
      FFGraphOutput[graph,addnode];

If[LEQ,
FFNewGraph[LaurentGraph,in,expandvars];
FFAlgLaurent[LaurentGraph,laurent,{in},graph,epsOrder,Sequence@@FilterRules[opt,Options[FFAlgLaurent]]];
FFGraphOutput[LaurentGraph,laurent];

laurentlearn=FFLaurentLearn[LaurentGraph];
If[laurentlearn===$Failed,Print["FFLaurentLearn failed. Try increasing MaxDegree."];FFDeleteGraph[graph];FFDeleteGraph[LaurentGraph];Return[$Failed]];
outgraph=LaurentGraph;
outvars=expandvars;
,
outgraph=graph;
outvars=params;
];
      
       res = If[TrueQ[outvars == {}],
               FFReconstructNumeric[outgraph, Sequence@@FilterRules[{opt}, Options[FFReconstructNumeric]]],
               If[TrueQ[Length[outvars]==1],
FFParallelReconstructUnivariate[outgraph,outvars, Sequence@@FilterRules[{opt}, Options[FFParallelReconstructUnivariate]]],
FFReconstructFunction[outgraph,outvars, Sequence@@FilterRules[{opt}, Options[FFReconstructFunction]]]
]
             ];
If[LEQ,
res=FFLaurentSol[res,eps,laurentlearn];
];
       If[!TrueQ[res[[0]]===List],Throw[res]];
       ArrayReshape[res,{dim[1][[1,1]],dim[1][[2,2]]}]
    ];
    FFDeleteGraph[graph];
If[LEQ,FFDeleteGraph[LaurentGraph]];
    res
];


(* ::Subsection::Closed:: *)
(*1.1.13 ReduceSquareRoot*)


(* ::Input::Initialization:: *)
Options[ReduceSquareRoot]:=Join[{}];
ReduceSquareRoot[in_List,fromSqrtIn_,opt:OptionsPattern[]]:=ReduceSquareRoot[#,fromSqrtIn,opt]&/@in;

ReduceSquareRoot[in_,fromSqrtIn_,OptionsPattern[]]:=Module[{opt,out,sqrtRedRl,fromSqrt,sq,sq2,exp,cs,sqList},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[ReduceSquareRoot];
fromSqrt=fromSqrtIn;
If[Head[fromSqrt]===List,fromSqrt=fromSqrt[[1]]];
sq=fromSqrt[[1]];
sq2=fromSqrt[[2,1]];
If[FreeQ[{in},sq,Infinity],Return[in]];
sqrtRedRl={sq^a_:>sq^If[EvenQ[a],0,1] sq2^((a-If[EvenQ[a],0,1])/2)};
exp=Exponent[in,sq];
cs=CoefficientRules[in,sq];
sqList=sq^cs[[All,1,1]]/.sqrtRedRl;
cs=cs[[All,2]]//Together;
(*out=sqList.cs;*)
(*out=PFInvMatMul[{sqList},Transpose[{cs}]][[1,1]];*)
out=PFSumMatMul[{{sqList},Transpose[{cs}]}][[1,1]];
out
];


(* ::Subsection::Closed:: *)
(*1.1.14 SquareRootToNumerator*)


(* ::Input::Initialization:: *)
Options[SquareRootToNumerator]:=Join[{},Options[ReduceSquareRoot]];
SquareRootToNumerator[in_List,fromSqrtIn_,opt:OptionsPattern[]]:=SquareRootToNumerator[#,fromSqrtIn,opt]&/@in;

SquareRootToNumerator[in_,fromSqrtIn_,OptionsPattern[]]:=Module[{opt,out,sqrtRedRl,num,den,denFacs,fromSqrt,sq,sq2,fac},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[SquareRootToNumerator];
fromSqrt=fromSqrtIn;
If[Head[fromSqrt]===List,fromSqrt=fromSqrt[[1]]];
sq=fromSqrt[[1]];
sq2=fromSqrt[[2,1]];
If[FreeQ[{in},sq,Infinity],Return[in]];
sqrtRedRl={sq^a_:>sq^If[EvenQ[a],0,1] sq2^((a-If[EvenQ[a],0,1])/2)};
{num,den}=NumeratorDenominator[in];
denFacs=FactorList[den];
den=Times@@Power@@@denFacs;
fac=Times@@Power@@@Select[denFacs,MemberQ[#,sq,Infinity]&];
fac=fac/.{sq->(-sq)};
{num,den}={num,den}fac;
{num,den}=ReduceSquareRoot[{num,den},fromSqrt,Sequence@@FilterRules[opt,Options[ReduceSquareRoot]]];
out=num/den;
out
];


(* ::Section:: *)
(*1.2 Functions from INITIAL*)


(* ::Subsection::Closed:: *)
(*1.1.1 PFpsiStep*)


(* ::Input::Initialization:: *)
Options[PFpsiStep]:={"Variables"->Automatic,"DerivativeRules"->{},Method->Automatic};
PFpsiStep[startA_,stepA_,xv_,OptionsPattern[]]:=Module[{opt,sz,graphvars,outA,Dreps},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFpsiStep];
(*testing some things*)

If[!SquareMatrixQ[startA],Message[PFc::badmatrix1];Return[$Failed]];

sz=Length[startA];

If[Dimensions[stepA]=!={sz},Message[PFc::badlist];Return[$Failed]];
Dreps=Flatten[{OptionValue["DerivativeRules"]}];

graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[startA]];
If[Length[graphvars]<1,Message[PFc::badvars];Return[$Failed]];
(*xv=graphvars[[2]];*)

outA=D[stepA,xv]/.Dreps;
outA=outA+stepA . startA;

If[$KernelCount>0,
outA=ParallelMap[Together,outA,Sequence@@FilterRules[opt,Options[ParallelMap]]];
,
outA=Together[outA];
];

outA];


(* ::Subsection::Closed:: *)
(*1.1.2 PFFFpsiStep*)


(* ::Input::Initialization:: *)
Options[PFFFpsiStep]:=Join[{"Variables"->Automatic,"MaxDegree"->1000,"MaxPrimes"->150,"DerivativeRules"->{}},DeleteCases[Options[FFReconstructFunction],("MaxDegree"->_)|("MaxPrimes"->_)]];
PFFFpsiStep[startAIn_,stepAIn_,xv_,OptionsPattern[]]:=Module[{outA,pA,qA,psiGraph,input,starANode,stepANode,derNode1,derNode2,graphvars,mulNode,addNode,sz,startA,stepA,
der1,der2,time,derNode21,derNode22,derNode23,opt,Dreps},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFFpsiStep];
(*testing some things*)

If[!SquareMatrixQ[startAIn],Message[PFc::badmatrix1];Return[$Failed]];

sz=Length[startAIn];

If[Dimensions[stepAIn]=!={sz},Message[PFc::badlist];Return[$Failed]];

Dreps=Flatten[{OptionValue["DerivativeRules"]}];

graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[startAIn]];
If[Length[graphvars]<1,Message[PFc::badvars];Return[$Failed]];
(*xv=graphvars[[2]];*)
graphvars=Union[graphvars,Dreps[[All,1]]];

startA=Flatten[startAIn];
stepA=Flatten[stepAIn];

(*Computing the derivative*)

{pA,qA}=Transpose[NumeratorDenominator[stepA]];
time=SessionTime[];
der1=D[pA,xv]/qA;
(*der2=-((pA D[qA,xv])/qA^2);*)
(*Second derivative not computed explicitely because faster*);

FFDeleteGraph[psiGraph];
FFNewGraph[psiGraph,input,graphvars];
FFAlgRatFunEval[psiGraph,starANode,{input},graphvars,startA];
FFAlgRatFunEval[psiGraph,stepANode,{input},graphvars,stepA];
FFAlgRatFunEval[psiGraph,derNode1,{input},graphvars,der1];
(*time=SessionTime[];*)
FFAlgRatFunEval[psiGraph,derNode21,{input},graphvars,1/qA];
FFAlgRatFunEval[psiGraph,derNode22,{input},graphvars,-pA];
FFAlgRatFunEval[psiGraph,derNode23,{input},graphvars,D[qA,xv]];
FFAlgMul[psiGraph,derNode2,{derNode21,derNode21,derNode22,derNode23}];

(*Now do the matrix multiplication and add with the derivative*)
FFAlgMatMul[psiGraph,mulNode,{stepANode,starANode},1,sz,sz];
FFAlgAdd[psiGraph,addNode,{derNode1,derNode2,mulNode}];
FFGraphOutput[psiGraph,addNode];

(*Print["Reconstructing: "];*)
outA=FFReconstructFunction[psiGraph,graphvars,
Sequence@@FilterRules[opt,Options[FFReconstructFunction]]];

FFDeleteGraph[psiGraph];
If[outA===$Failed,Print["Reconstruction failed. Try increasing MaxDegree."];Return[$Failed]];
If[outA===FFMissingPrimes,Print["Reconstruction failed. Try increasing MaxPrimes."];Return[$Failed]];

outA/.Dreps];


(* ::Subsection::Closed:: *)
(*1.1.3 PFpsiCalc*)


(* ::Input::Initialization:: *)
Options[PFpsiCalc]:=Join[{"Verbose"->1,"FiniteFlow"->False,"MaxDerivatives"->Automatic,"TakeRow"->1,"SquareRoots"->{}},Options[PFFFpsiStep]];
PFpsiCalc[Am_,xv_,OptionsPattern[]]:=Module[{Aco,sz,psi1,time,graphvars,i,opt,FFQ,nthreads,tr,sqrRtRls,sqrRts,dervRls,sqrRtDRls,a,verb},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFpsiCalc];

tr=OptionValue["TakeRow"];
verb=OptionValue["Verbose"];
If[Head[tr]===List,
psi1=Join@@Table[
PFpsiCalc[Am,xv,Sequence@@DeleteCases[opt,("TakeRow"->_)|("MaxDerivatives"->_)],"TakeRow"->tr[[i,1]],"MaxDerivatives"->tr[[i,2]]]
,{i,Length[tr]}];
Return[psi1];
];

(*Checking things*)
If[!SquareMatrixQ[Am],Message[PFc::badmatrix1];Return[$Failed]];

sz=OptionValue["MaxDerivatives"];
If[sz===Automatic,
sz=Length[Am]];
graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[Am]];
If[Length[graphvars]<1,Message[PFc::badvars];Return[$Failed]];
(*xv=graphvars[[2]];*)

dervRls=Flatten[{OptionValue["DerivativeRules"]}];
sqrRtRls=Flatten[{OptionValue["SquareRoots"]}];
sqrRts=Variables[sqrRtRls[[All,1]]];
sqrRtRls=Solve[Equal@@@Flatten[sqrRtRls],sqrRts]//Flatten;
sqrRts=If[FreeQ[{#},xv,Infinity],#[xv],#]&/@sqrRts;
sqrRtDRls=Thread[D[sqrRts,xv]->D[sqrRtRls[[All,2]],xv]/sqrRtRls[[All,2]]sqrRts];
dervRls=Union[dervRls,sqrRtDRls];

sqrRtRls=(#[[1]]^a_->#[[2]]^(2Floor[a/2]) #[[1]]^(a-2Floor[a/2]))&/@sqrRtRls;
sqrRtRls=RuleDelayed@@@sqrRtRls;

nthreads=OptionValue["NThreads"];
If[nthreads===Automatic,nthreads=FFAutomaticNThreads[]];
FFQ=OptionValue["FiniteFlow"];
If[FFQ===Automatic,
If[((sz>20)&&(nthreads>20))||(Length[graphvars]>2),
FFQ=True,FFQ=False];
];

(*Computing psi step-by-step*)
MessagePrintTime[verb>0,"Computing psi-Matrix..."];
Aco[1]=Am[[tr]]//Together;
Catch[
If[verb>0,
Monitor[
Do[
If[FFQ,
Aco[i]=PFFFpsiStep[Am,Aco[i-1],xv,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFFFpsiStep]],"DerivativeRules"->_],{"DerivativeRules"->dervRls}]],
Aco[i]=PFpsiStep[Am,Aco[i-1],xv,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFpsiStep]],"DerivativeRules"->_],{"DerivativeRules"->dervRls}]];
];
If[Aco[i]===$Failed,Throw[Return[$Failed]]];
Aco[i]=Aco[i]/.sqrRtRls;
,{i,2,sz}];
,{i,sz}];
,
Do[
If[FFQ,
Aco[i]=PFFFpsiStep[Am,Aco[i-1],xv,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFFFpsiStep]],"DerivativeRules"->_],{"DerivativeRules"->dervRls}]],
Aco[i]=PFpsiStep[Am,Aco[i-1],xv,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFpsiStep]],"DerivativeRules"->_],{"DerivativeRules"->dervRls}]];
];
If[Aco[i]===$Failed,Throw[Return[$Failed]]];
Aco[i]=Aco[i]/.sqrRtRls;
,{i,2,sz}];
];
];
(*Assembling the result*)
psi1=Table[Aco[i],{i,sz}];
TimePrint[verb>0];

psi1];


(* ::Subsection::Closed:: *)
(*1.1.4 PFdenominators*)


(* ::Input::Initialization:: *)
PFgetDenomFacs[in_List]:=PFgetDenomFacs/@in;
PFgetDenomFacs[in_Plus]:=PFgetDenomFacs/@(List@@in);
PFgetDenomFacs[in:Except[_List|_Plus]]:=Union[FactorList[Denominator[in]][[All,1]]];


(* ::Input::Initialization:: *)
PFdenominators[amatrix_]:=Select[Union[Flatten[PFgetDenomFacs[amatrix]]],Variables[#]=!={}&];
PFdenominators[amatrix_,xv_]:=Factor[#/CoefficientList[#,xv][[-1]]]&/@Select[PFdenominators[amatrix],MemberQ[{#},xv,Infinity]&];
PFdenominators[amatrix_,xv_,eps_]:=Select[PFdenominators[amatrix,xv],FreeQ[{#},eps,Infinity]&];


(* ::Chapter:: *)
(*2 Maple Interface*)


(* ::Section:: *)
(*2.1 Input/Output*)


(* ::Subsection::Closed:: *)
(*2.1.1 PFmapleRead*)


(* ::Input::Initialization:: *)
Options[PFmapleRead]:={};
PFmapleRead[file_String,OptionsPattern[]]:=Module[{comp,spos,opt},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFmapleRead];
comp=ReadString[file];
spos=StringPosition[comp,":="][[1,2]];
(*comp=StringTake[comp,{spos+3,-4}];*)
comp=StringTake[comp,{spos+1,-1}];
comp=StringReplace[comp,{HoldPattern["\n"]->"",HoldPattern["\\"]->""}];
comp=StringReplace[comp,{"zeta"->"Zeta","Root("->"root[","Complex(-1)"->"-I","Complex(1)"->"I","{["->"{","]}"->"}",";"->""}];
comp=StringDelete[comp," "];
If[StringTake[comp,{{1},{-1}}]==={"[","]"},comp="{"<>StringTake[comp,{2,-2}]<>"}"];
comp=ToExpression[comp];
comp=comp/.Global`F21[a__]:>Hypergeometric2F1[a];
(*Sequence@@FilterRules[opt,Options[mapleRead]]*)
comp];


(* ::Section:: *)
(*2.2 Use-functions*)


(* ::Subsection::Closed:: *)
(*2.2.1 PFDFactor*)


(* ::Input::Initialization:: *)
Options[PFDFactor]:={"Debug"->False,"Executable"->"maple2021","InputFile"->"dfactortempin.txt","OutputFile"->"dfactortempout.txt"};
PFDFactor[bs_,x_,OptionsPattern[]]:=Module[{string,st,out,DF,ii,infile,outfile},
infile=OptionValue["InputFile"];
outfile=OptionValue["OutputFile"];
DF=Unique["DF"];
(*string=Table[DF^ii,{ii,0,Length[bs]-1}] . bs;
string=ToString[InputForm[string]];*)
string=Table["("<>ToString[InputForm[bs[[ii]]]]<>")*"<>ToString[InputForm[DF^(ii-1)]]<>"+",{ii,Length[bs]}];
string=StringTake[StringJoin@@string,{1,-2}];
string=StringReplace[string,{"I"->"Complex(1)"}];
string="mplinput := "<>string<>":";
string="with(DEtools):
"<>string<>"
mploutput := DFactor(mplinput,["<>ToString[DF]<>","<>ToString[x]<>"]);
save mploutput, \""<>outfile<>"\":
";
st=OpenWrite[infile];
WriteString[st,string];
Close[st];
Run[OptionValue["Executable"]<>" "<>infile];
out=PFmapleRead[outfile];
out=CoefficientList[#,DF]&/@out;
If[!OptionValue["Debug"],
DeleteFile[{infile,outfile}];
];
out];


(* ::Chapter:: *)
(*3 Diagonal blocks*)


(* ::Section:: *)
(*3.1 Removing A0*)


(* ::Subsection::Closed:: *)
(*3.1.1 PFdecoupleFromPFFactor*)


(* ::Input::Initialization:: *)
Options[PFdecoupleFromPFFactor]:={};
PFdecoupleFromPFFactor[dfacep0_,x_,OptionsPattern[]]:=Module[{opt,basisJ,temp,ii1,basisJF,basisJT,f},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFdecoupleFromPFFactor];
basisJ={{f[x]}};
Do[
basisJ=Append[basisJ,
temp={basisJ[[-1,-1]]};
Do[temp=Append[temp,D[temp[[-1]],x]],Length[dfacep0[[ii1]]]-1];
temp[[-1]]=temp . dfacep0[[ii1]];
temp]
,{ii1,Length[dfacep0],1,-1}];
basisJ=Most/@basisJ//Rest;
(*Length/@basisJ*)
basisJF=basisJ//Flatten;
basisJT=CoefficientArrays[basisJF,Table[D[f[x],{x,ii1-1}],{ii1,Total[(Length/@dfacep0)-1]}]]//Normal;
If[Union[Flatten[basisJT[[1]]]]=!={0},Print["error"]];
basisJT=basisJT[[-1]]//Inverse//Factor;
basisJT
];


(* ::Subsection::Closed:: *)
(*3.1.2 PFdecoupleA0*)


(* ::Input::Initialization:: *)
Options[PFdecoupleA0]:=DeleteDuplicates[Join[Options[PFDFactor],Options[PFpsiCalc],Options[PFdecoupleFromPFFactor],{}]];
PFdecoupleA0[A0_,x_,OptionsPattern[]]:=Module[{opt,out,inds,psiM,psiMDecoupleFull,ii1,r,indPos,psiMDecouple,A0psiDec,bs0,dfac,T0dec},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFdecoupleA0];

inds=BlockIndices[A0];
If[Length[inds]>1,
out=IdentityMatrix[Length[A0]];
Do[out[[inds[[ii1]],inds[[ii1]]]]=PFdecoupleA0[A0[[inds[[ii1]],inds[[ii1]]]],x,Sequence@@opt],{ii1,Length[inds]}];
Return[out];
];

If[A0[[1;;-2]]=!=IdentityMatrix[Length[A0]][[2;;-1]],

psiM=PFpsiCalc[A0,x,Sequence@@FilterRules[opt,Options[PFpsiCalc]]];
psiMDecoupleFull=Join[IdentityMatrix[Length[A0]][[{1}]],psiM,IdentityMatrix[Length[A0]][[2;;-1]]];
indPos=PFfindLinearDependence[psiMDecoupleFull,r,Sequence@@FilterRules[opt,Options[PFfindLinearDependence]]];
indPos=Cases[Array[r,Length[psiMDecoupleFull]]/.indPos,r[_],Infinity]//Union;
indPos=indPos[[All,1]];
psiMDecouple=FFInverse[psiMDecoupleFull[[indPos]],Sequence@@FilterRules[opt,Options[FFInverse]]];
A0psiDec=PFTransform[A0,psiMDecouple,x,Sequence@@FilterRules[opt,Options[PFTransform]]];
inds=BlockIndices[A0psiDec];
If[(Length[inds]===1)&&(A0psiDec[[1;;-2]]=!=IdentityMatrix[Length[A0psiDec]][[2;;-1]]),
Print["error"];
Return[$Failed];
,
psiMDecouple=psiMDecouple . PFdecoupleA0[A0psiDec,x,Sequence@@opt]//Together;
Return[psiMDecouple];
];
];

bs0=Append[-A0[[-1]],1];
dfac=PFDFactor[bs0,x,Sequence@@FilterRules[opt,Options[PFDFactor]]];
T0dec=PFdecoupleFromPFFactor[dfac,x,Sequence@@FilterRules[opt,Options[PFdecoupleFromPFFactor]]];
Return[T0dec];
];


(* ::Subsection::Closed:: *)
(*3.1.3 PFFuchsify0*)


(* ::Input::Initialization:: *)
Options[PFFuchsify0]:=Join[{},Options[FindPrimitive]];
PFFuchsify0[A0_,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,out,nn,Atemp,Ttemp,ii1,ii2,ind1,ind2,inds0,BFunctions,BFunctionsTemp,dervRl},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFuchsify0];
BFunctions=BFunctionsIn;
dervRl=OptionValue["DerivativeRules"];
nn=Length[A0];
inds0=BlockIndices[A0]//Flatten;
(*TSort0=IdentityMatrix[nn][[inds0]]//Inverse;
Atemp=Inverse[TSort0] . A0 . TSort0;*)
Atemp=A0;
out=IdentityMatrix[nn];
Catch[
Do[(*Print[{ii1,ii2,Atemp[[ii1,ii2]]}];*)
ind1=inds0[[ii1]];
ind2=inds0[[ii2]];
Ttemp=IdentityMatrix[nn];
BFunctionsTemp=BFunctions;
(*If[(BFunctionsTemp=!={})&&(Head[BFunctionsTemp[[1]]]===List),
BFunctionsTemp=BFunctionsTemp[[nn+ind1-ind2]]];*)
Ttemp[[ind1,ind2]]=FindPrimitive[Atemp[[ind1,ind2]],x,BFunctionsTemp,Sequence@@FilterRules[opt,Options[FindPrimitive]]];
If[Ttemp[[ind1,ind2]]===$Failed,Throw[Return[$Failed]]];
out=out . Ttemp;
Atemp=PFTransform[Atemp,Ttemp,x,Sequence@@FilterRules[opt,Options[PFTransform]]];
(*Atemp=Inverse[Ttemp].(Atemp.Ttemp-(D[Ttemp,x]/.dervRl))//Together;*)
,{ii1,nn},{ii2,ii1-1,1,-1}]];
out=out;
{out,Atemp}
];


(* ::Subsection::Closed:: *)
(*3.1.4 RemoveRestA0*)


(* ::Input::Initialization:: *)
Options[RemoveRestA0]:=DeleteDuplicates[Join[{"MaxIterations"->20,"Verbose"->1},Options[PFFuchsify0]]];
RemoveRestA0[A_,x_,ep_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,out,nn,Atemp,TFuchs,Atemp0,fs,fsol,fT,f,tst,Ttemp,nmax,verb,ii3,dervRl,BFunctions,ansatzFunctions,loopTest,fromSqrts},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[RemoveRestA0];
nmax=OptionValue["MaxIterations"];
verb=OptionValue["Verbose"];
dervRl=OptionValue["DerivativeRules"];
ansatzFunctions=OptionValue["Functions"];
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
BFunctions=BFunctionsIn;
loopTest={};
Atemp=A;
nn=Length[Atemp];
out=IdentityMatrix[nn];
Catch[Do[
tst=Map[If[FreeQ[{#},ep,Infinity],0,#]&,Atemp,{2}];
tst=Series[tst,{ep,0,-1}]//Normal;
tst=AllTrue[Flatten[tst],PossibleZeroQ];
If[!tst,Print["Error: poles in ",ep];tst=True;Break[];Throw[Return[$Failed]]];
Atemp0=SeriesCoefficient[Atemp,{ep,0,0}];
tst=AllTrue[Flatten[Atemp0],PossibleZeroQ];
If[tst,Break[]];
MessagePrintTime[verb>0,"Starting iteration ",ii3,":"];
TFuchs=PFFuchsify0[Atemp0,x,BFunctions,Sequence@@FilterRules[opt,Options[PFFuchsify0]]]//Factor;
If[TFuchs===$Failed,Print["Error: cannot Fuchsify"];Throw[Return[$Failed]]];
{TFuchs,Atemp0}=TFuchs;
fs=Array[f,nn];
fsol=PFSampleSolve[Atemp0 . fs,fs,Join[{x},ansatzFunctions,fromSqrts[[All,1]]]];
If[fsol===$Failed,Throw[Return[$Failed]]];
fsol=fsol[[1]];
fT=fs/.Thread[fsol[[All,1]]->(ep^-1 (fsol[[All,1]]-fsol[[All,2]]))];
fT=CoefficientArrays[fT,fs][[2]]//Normal//Inverse;
Ttemp=TFuchs . fT//Together;
Atemp=PFTransform[Atemp,Ttemp,x,Sequence@@FilterRules[opt,Options[PFTransform]]];
If[Atemp===$Failed,Throw[Return[$Failed]]];
(*Atemp=Inverse[Ttemp].(Atemp.Ttemp-(D[Ttemp,x]/.dervRl))//Together;*)
AppendTo[loopTest,Atemp];
If[!DuplicateFreeQ[loopTest],Print["Infinite loop. Try changing the first integral."];Throw[Return[$Failed]]];
out=out . Ttemp;
TimePrint[verb>0];
,{ii3,nmax}]];
(*TimePrint[verb>0];*)
If[!tst,Print["Warning: maximum iterations reached"]];
{out,Atemp}
];


(* ::Subsection::Closed:: *)
(*3.1.4 EliminatePoleDependence (old)*)


(* ::Input:: *)
(*Options[EliminatePoleDependence]:=Union[{}];*)
(*EliminatePoleDependence[A0_,x_,ansatzFunctions_,OptionsPattern[]]:=Module[{opt,out,nn,Atemp,Ttemp,t,eqs,ts,sola,inds0,TSort0,soltemp,inds1,TSort1},*)
(*opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[EliminatePoleDependence];*)
(*nn=Length[A0];*)
(*inds0=BlockIndices[A0];*)
(*TSort0=IdentityMatrix[nn][[Flatten[inds0]]]//Inverse;*)
(*Atemp=Inverse[TSort0] . A0 . TSort0;*)
(*Ttemp=Array[t,{nn,nn}];*)
(*Ttemp=Ttemp/.{t[a_,a_]:>1}/.{t[a_,b_]:>0/;(b>a)};*)
(*ts=Union[Cases[Ttemp,t[_,_],Infinity]];*)
(*Atemp=Inverse[Ttemp] . Atemp . Ttemp;*)
(*(*Global`tstout={eqs,ts};*)*)
(*sola={};*)
(*Do[*)
(*soltemp=PFSampleSolve[Atemp[[ii1,ii2]],ts,Prepend[ansatzFunctions,x]];*)
(*soltemp=Flatten[soltemp];*)
(*sola=Join[sola,soltemp];*)
(*sola[[All,2]]=sola[[All,2]]/.soltemp;*)
(*Atemp=Atemp/.soltemp;*)
(*,{ii2,nn},{ii1,ii2+1,nn}];*)
(*(*If[sola==={},Print["no solution"];Return[$Failed]];*)*)
(*out=Ttemp/.sola;*)
(*out=out/.{t[_,_]->0};*)
(*Atemp=Atemp/.{t[_,_]->0};*)
(*inds1=BlockIndices[Atemp];*)
(*TSort1=IdentityMatrix[nn][[Flatten[inds1]]]//Inverse;*)
(*Atemp=Inverse[TSort1] . Atemp . TSort1;*)
(*out=TSort0 . out . TSort1;*)
(*{out,Atemp}*)
(*];*)


(* ::Subsection::Closed:: *)
(*3.1.5 RemoveRestA0 (old)*)


(* ::Input:: *)
(*Options[RemoveRestA0]:=Union[{},DeleteCases[Options[PFFuchsify0],"BFunctions"->_]];*)
(*RemoveRestA0[A_,x_,ep_,ansatzFunctions_,OptionsPattern[]]:=Module[{opt,out,nn,Atemp,leadEpOrder,Ttemp,ii1,inds0,TSort0},*)
(*opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[RemoveRestA0];*)
(*Atemp=A;*)
(*nn=Length[Atemp];*)
(*out=IdentityMatrix[nn];*)
(*leadEpOrder=If[PossibleZeroQ[#],Infinity,If[Head[#]=!=SeriesData,0,#[[4]]/#[[6]]]]&/@Series[Flatten[Atemp],ep->0]//Min;*)
(*Catch[Do[Ttemp=SeriesCoefficient[Atemp,{ep,0,ii1}];*)
(*inds0=BlockIndices[Ttemp];*)
(*TSort0=IdentityMatrix[nn][[Flatten[inds0]]]//Inverse;*)
(*Ttemp=Inverse[TSort0] . Ttemp . TSort0;*)
(*Ttemp=PFFuchsify0[Ttemp,x,ansatzFunctions,Sequence@@FilterRules[opt,DeleteCases[Options[PFFuchsify0],"BFunctions"->_]]];*)
(*If[Ttemp===$Failed,Throw[Return[$Failed]]];*)
(*Ttemp=ep^ii1 (Ttemp[[1]]-IdentityMatrix[nn])+IdentityMatrix[nn];*)
(*Ttemp=TSort0 . Ttemp//Together;*)
(*Atemp=PFTransform[Atemp,Ttemp,x];*)
(*out=out . Ttemp;*)
(*,{ii1,leadEpOrder,0}]];*)
(*{out,Atemp}*)
(*];*)


(* ::Section:: *)
(*4.1 Higher-order terms*)


(* ::Subsection::Closed:: *)
(*4.1.1 RemoveSubLeading*)


(* ::Input::Initialization:: *)
Options[RemoveSubLeading]:=DeleteDuplicates[Join[{"Verbose"->1,"MaxEpsOrder"->20,"Parallel"->False},Options[FindPrimitive]]];
RemoveSubLeading[Ain_,x_,ep_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,verb,ACs,TCs,Ac,nn,An,cs,termCheck,termCheck2,eqcs,eqlcs,csol,TCan,c,Anp1,maxEpsOrder,TCsCheck,ii1,kernels,dervRls,BFunctions,ansatzFunctions,fromSqrts,sqrtDervRl,Ancs,Anpcs,TCscs,TCsCheckcs},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[RemoveSubLeading];
verb=OptionValue["Verbose"];
maxEpsOrder=OptionValue["MaxEpsOrder"];
dervRls={OptionValue["DerivativeRules"]}//Flatten;
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
ansatzFunctions=OptionValue["Functions"];
BFunctions=BFunctionsIn;
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2,1]],x]fromSqrts[[All,1]])/(2fromSqrts[[All,2,1]])]];
dervRls=Join[dervRls,sqrtDervRl];
nn=Length[Ain];
MessagePrint[verb>0,"Starting order ",1];
ACs=SeriesCoefficient[Ain,{ep,0,1}];
MessagePrintTime[verb>0,"Integrating..."];
(*TCs=FindPrimitive[ACs,x,{},Sequence@@FilterRules[opt,Options[FindPrimitive]]];*)
TCs=FindPrimitive[ACs,x,BFunctions,Sequence@@FilterRules[opt,Options[FindPrimitive]]];
TimePrint[verb>0];
Global`tstout1={ACs,TCs};
If[TCs===$Failed,Return[$Failed]];
Ac=ACs-(D[TCs,x]/.dervRls)//Factor;
ACs=ACs-Ac;
ACs={ACs}//Together;
TCs={IdentityMatrix[nn],TCs+Array[c[1,#1,#2]&,{nn,nn}]};
termCheck=termCheck2={{}};
(*k=2;*)
Catch[Do[MessagePrint[verb>0,"Starting order ",k];
If[Length[ACs]<k,ACs=Append[ACs,SeriesCoefficient[Ain,{ep,0,k}]//Together]];
cs=Union[Cases[TCs,c[_,_,_],Infinity]];
TCscs=Append[Coefficient[TCs,#]&/@cs,TCs/.{c[_,_,_]->0}];
TCscs=TCscs//Together;
(*Ancs=Table[Ac . TCscs[[ii1,k-1+1]]-TCscs[[ii1,k-1+1]] . Ac+Sum[ACs[[n]] . TCscs[[ii1,k-n+1]],{n,1,k}],{ii1,Length[TCscs]}];*)

Ancs=Table[
PFSumMatMul@@Join[{{Ac , TCscs[[ii1,k-1+1]]},{TCscs[[ii1,k-1+1]] , -Ac}},Table[{ACs[[n]] , TCscs[[ii1,k-n+1]]},{n,1,k}]]
,{ii1,Length[TCscs]}];

(*An=Ac . TCs[[k-1+1]]-TCs[[k-1+1]] . Ac+Sum[ACs[[n]] . TCs[[k-n+1]],{n,1,k}];*)
If[fromSqrts=!={},
Do[Ancs=ReduceSquareRoot[Ancs,fromSqrts[[ii1]]],{ii1,Length[fromSqrts]}];
];
An=Append[cs,1] . Ancs;

MessagePrintTime[verb>0,"Checking if series terminates..."];
termCheck=PFSampleSolve[Flatten[An],cs,Join[{x},ansatzFunctions,fromSqrts[[All,1]]]];
TimePrint[verb>0];
(*If[Length[termCheck]>0,
Print["Done at ",k];Break[]];*)
If[Length[termCheck]>0,
MessagePrintTime[verb>0,"Possibly finished, checking next order..."];
If[Length[ACs]<(k+1),ACs=Append[ACs,SeriesCoefficient[Ain,{ep,0,k+1}]//Together]];
TCsCheck=TCs/.termCheck[[1]];
TCsCheck=Append[TCsCheck,ConstantArray[0,{nn,nn}]];
TCsCheckcs=Append[Coefficient[TCsCheck,#]&/@cs,TCsCheck/.{c[_,_,_]->0}];
TCsCheckcs=TCsCheckcs//Together;
(*Anpcs=Table[Sum[ACs[[n]] . TCsCheckcs[[ii1,k+1-n+1]],{n,1,k+1}],{ii1,Length[TCsCheckcs]}];*)
Anpcs=Table[
PFSumMatMul@@Table[{ACs[[n]] , TCsCheckcs[[ii1,k+1-n+1]]},{n,1,k+1}]
,{ii1,Length[TCsCheckcs]}];
(*Anp1=Sum[ACs[[n]] . TCsCheck[[k+1-n+1]],{n,1,k+1}];*)

If[fromSqrts=!={},
Do[Anpcs=ReduceSquareRoot[Anpcs,fromSqrts[[ii1]]],{ii1,Length[fromSqrts]}];
];
Anp1=Append[cs,1] . Anpcs;

termCheck2=PFSampleSolve[Flatten[Anp1],cs,Join[{x},ansatzFunctions,fromSqrts[[All,1]]]];
TimePrint[verb>0];
If[termCheck2===$Failed,Throw[Return[$Failed]]];
If[Length[termCheck2]>0,
MessagePrint[verb>0,"Done at ",k];Break[];
];
];
(*cs=UCases[An,c[k-1,_,_]];*)
eqcs=Append[Coefficient[An,#]&/@cs,An/.{c[_,_,_]->0}];
MessagePrintTime[verb>0,"Integrating..."];
eqcs=FindPrimitive[eqcs,x,BFunctions,Sequence@@FilterRules[opt,Options[FindPrimitive]]];
TimePrint[verb>0];
If[eqcs===$Failed,Throw[Return[$Failed]]];
eqcs=Append[cs,1] . eqcs;
eqlcs=An-(D[eqcs,x]/.dervRls);
MessagePrintTime[verb>0,"Removing simple poles..."];
csol=PFSampleSolve[Flatten[eqlcs],cs//Reverse,Join[{x},ansatzFunctions,fromSqrts[[All,1]]]];
TimePrint[verb>0];
If[csol===$Failed,Throw[Return[$Failed]]];
If[csol==={},Print["Error: Cannot remove simple poles"];Throw[Return[$Failed]],csol=csol[[1]]];
eqcs=eqcs/.csol;
eqcs=eqcs+Array[c[k,#1,#2]&,{nn,nn}];
TCs=Append[TCs/.csol,eqcs];
If[k===maxEpsOrder,Print["MaxEpsOrder reached"];termCheck=termCheck2={{}};];
,{k,2,maxEpsOrder}]];
TCan=Sum[ep^k TCs[[k+1]],{k,0,Length[TCs]-1}]/.termCheck[[1]]/.termCheck2[[1]];
TCan=TCan/.{c[__]->0};
TCan=TCan//Factor;
TCan
];


(* ::Chapter:: *)
(*End*)


(* ::Input::Initialization:: *)
End[];


(* ::Input::Initialization:: *)
Protect@@functionNames;
Clear[functionNames];
Remove[functionNames];


(* ::Input::Initialization:: *)
EndPackage[];
