(* ::Package:: *)

(* ::Title:: *)
(*Package for finding a canonical form by factorizing the PF operator at eps=0*)


(* ::Input::Initialization:: *)
BeginPackage["PFcanonical`",{"FiniteFlow`"}];


(* ::Input::Initialization:: *)
(*Print["Package for finding a canonical form by factorizing the PF operator at eps=0"]
Print["Author: Christoph Dlapa"];
Print["Version 1.0"]*)


(* ::Input:: *)
(*SetOptions[EvaluationNotebook[],ShowGroupOpener->True]*)


(* ::Subsection::Closed:: *)
(*Descriptions*)


(* ::Input::Initialization:: *)
PFcanonical`Private`functionNames={"BlockIndices","PFTransform","PFpsiCalc","PFfindLinearDependence","PFfindIndependentFunctions","PFmapleRead","PFDFactor","PFdecoupleFromPFFactor","PFdecoupleA0","PFFactorList","PFdenominators","PFSampleSolve","PFpolyAnsatz","FindPrimitiveOld","FindPrimitive","FindPrimitiveNewDE","PFFuchsify0","RemoveRestA0","RemoveSubLeading","SquareRootToNumerator","ReduceSquareRoot","PFInvMatMul","PFSumMatMul","PFCanonicalize","PFFindLO","PFSolveDFactors","FindGTSolution","PFSemiSimple","BFunctionsFromPF","DefinePoleFreeGOld","DefinePoleFreeG","DefinePoleFreeGNewLOA","PFSquareRootParity","PFFrobeniusSolve","EllipticScaling","PFApartSeries","PFApartSeriesCoefficient","PFPolyFrobeniusSolve","PFWeightAlign","PFSeries","PFSeriesLO","PFNeededOrder","PFcMatrices","PFCollectFunctions","PFbsFromRule","logFactorRl","PFFunctionAnsatz","PFCoefficientRules","PFApartSeriesIntegrate","PFHomogeneousG","PFII","PFIntegrateOutDerivativesG","PFIntegrateOutDerivativesGCoeffDEs","PFSolveCoeffDEsAnalytically","PFFindFunctionsAndDerivatives","MergeNonPolSingularities","MonitorDump","ProgressBar","PFRescalePoles","PFCanonicalizeDiagonalBlocks","PFRestrictFunctionsAndDerivatives","PFFuchsianQ","PFFuchsifyOffDiagonalBlocks","PFFactorizeEpsilon","BlockIndicesFromMasters","PFThiele","PFThieleAtFunction","PFThieleEvaluate","PFSeriesDerv","PFSeriesCollect","PFIntegrateOutPolesG","PFSubtractPolesG","PFAddLOListYs"};


(* ::Input::Initialization:: *)
Unprotect@@PFcanonical`Private`functionNames//Quiet;

Clear@@PFcanonical`Private`functionNames;

(*Remove@@functionNames//Quiet;*)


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
PFFactorList::usage="\
PFFactorList[in] is FactorList[in] but without bugs."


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
FindPrimitiveOld::usage="\
FindPrimitiveOld[in,x,CFunctions] attempts to find a function depending on \"x\" and \"AnsatzFunctions\" whose derivative in \"x\" equals \"in\" up to a linear combination in \"CFunctions\".";


(* ::Input::Initialization:: *)
FindPrimitive::usage="\
FindPrimitive[in,x] attempts to find a function depending on \"x\" and given non-polylogarithmic functions whose derivative in \"x\" equals \"in\" up to a linear combination of canonical functions.";


(* ::Input::Initialization:: *)
FindPrimitiveNewDE::usage="\
FindPrimitiveNewDE[in,x,CFunctions] attempts to find a function depending on \"x\" and \"AnsatzFunctions\" whose derivative in \"x\" equals \"in\" up to a linear combination in \"CFunctions\".";


(* ::Input::Initialization:: *)
PFFuchsify0::usage="\
PFFuchsify0[A0,x] Fuchsifies the eps-independent matrix A0.";


(* ::Input::Initialization:: *)
EliminatePoleDependence::usage="\
EliminatePoleDependence[A0,x,AnsatzFunctions] eliminates linearly dependent functions in matrix A0.";


(* ::Input::Initialization:: *)
RemoveRestA0::usage="\
RemoveRestA0[AMatrix,x,eps] integrates out the remaining leading terms in \"eps\".";


(* ::Input::Initialization:: *)
PFWeightAlign::usage="\
PFWeightAlign[AMatrix0,variables,eps] finds a constant transformation that pushes the canonical functions in \"AMatrix0\" to the next order in \"eps\".";


(* ::Input::Initialization:: *)
RemoveSubLeading::usage="\
RemoveSubLeading[AMatrix,x,eps] integrates out the remaining sub-leading terms in \"eps\".";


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
PFCanonicalize::usage="\
PFCanonicalize[AMatrix,x,eps] attempts to transform the differential-equations matrix \"AMatrix\" to canonical form."


(* ::Input::Initialization:: *)
PFFindLO::usage="\
PFFindLO[bs,{x,polynomials}] finds the leading orders of the solutions of the Picard-Fuchs equation given by the coefficients \"bs\". The singular points are given by the vanishing of each polynomial in \"x\" given in the List \"polynomials\"."


(* ::Input::Initialization:: *)
PFSolveDFactors::usage="\
PFSolveDFactors[A0,x] finds the transformation to remove the diagonal elements of \"A0\" and returns additional information like square roots and non-polylogarithmic function definitions."


(* ::Input::Initialization:: *)
FindGTSolution::usage="\
FindGTSolution[bs,x,{singularities,LOList}] find the GT-relations and their solution for the Picard-Fuchs equation given by the coefficients \"bs\". The \"singularities\" and indicials \"LOList\" are needed to bootstrap the GT Matrix."


(* ::Input::Initialization:: *)
PFSemiSimple::usage="\
PFSemiSimple[bs,x,{singularities,LOList}] returns the semi-simple part of the Wronskian matrix for the solutions of the Picard-Fuchs equation given by the coefficients \"bs\". The \"singularities\" and indicials \"LOList\" are needed to bootstrap the GT Matrix."


(* ::Input::Initialization:: *)
BFunctionsFromPF::usage="\
BFunctionsFromPF[x,{singularities,LOList}] determines all possible independent functions that have at most simple poles at the singular points given by the vanishing of the polynomials."


(* ::Input:: *)
(*(*GFunctionsFromA0::usage="\*)
(*GFunctionsFromA0[Adec0,x,BFunctions,{singularities,LOList}] determines neccessary G-functions needed to remove the A0-part of the differential equations."*)*)


(* ::Input::Initialization:: *)
DefinePoleFreeG::usage="\
DefinePoleFreeG[in,x] defines a new G-function through D[G,x]==in and then subsequently makes it free of poles by suitable subtractions."


(* ::Input::Initialization:: *)
DefinePoleFreeGNewLOA::usage="\
DefinePoleFreeGNewLOA[in,x,{singularities,LOList}] defines a new G-function through D[G,x]==in and then subsequently makes it free of poles by suitable subtractions."


(* ::Input::Initialization:: *)
DefinePoleFreeGOld::usage="\
DefinePoleFreeGOld[in,x,{singularities,LOList}] defines a new G-function through D[G,x]==in and then subsequently makes it free of poles by suitable subtractions."


(* ::Input::Initialization:: *)
PFSquareRootParity::usage="\
PFSquareRootParity[in,DerivativeRules] determines the square roots w.r.t. which \"in\" is odd."


(* ::Input::Initialization:: *)
PFFrobeniusSolve::usage="\
PFFrobeniusSolve[bs,{x,x0,order}] solves the Picard-Fuchs equation given by the coefficients \"bs\" in an expansion around the point \"x\"=\"x0\".
PFFrobeniusSolve[bs,{x,poly,order}] uses PFPolyFrobeniusSolve."


(* ::Input::Initialization:: *)
EllipticScaling::usage="\
EllipticScaling[Functions,DerivativeRules,x] gives the elliptic scaling of the functions determined through their derivatives."


(* ::Input::Initialization:: *)
PFApartSeries::usage="\
PFApartSeries[expr,{x,poly,order}] uses partial fraction decomposition to expand the rational expression \"expr\" in the polynomial \"poly\" in \"x\" to the given \"order\"."


(* ::Input::Initialization:: *)
PFApartSeriesCoefficient::usage="\
PFApartSeriesCoefficient[expr,{x,poly,order}] uses partial fraction decomposition to expand the rational expression \"expr\" in the polynomial \"poly\" in \"x\" to the given \"order\" and returns the coefficient of poly^order."


(* ::Input::Initialization:: *)
PFPolyFrobeniusSolve::usage="\
PFPolyFrobeniusSolve[bs,{x,poly,order}] solves the Picard-Fuchs equation given by the coefficients \"bs\" in an expansion in the polynomial \"poly\" in \"x\" to the given \"order\". See PFApartSeries for the definition of the polynomial series expansion."


(* ::Input::Initialization:: *)
PFSeriesLO::usage="\
PFSeriesLO[Expression,{x,x0}] determines what the power of the leading order for the series expansion of \"Expression\" is. Is able to handle non-algebraic expressions when provided with the correct options.
PFSeriesLO[Expression,{x,poly}] uses the series-expansion definition of PFApartSeries."


(* ::Input::Initialization:: *)
PFNeededOrder::usage="\
PFNeededOrder[Expression,{x,x0,order}] determines the orders in all functions that is needed for PFSeries[Expression,{x,x0,order}].
PFNeededOrder[Expression,{x,poly,order}] uses the series-expansion definition of PFApartSeries."


(* ::Input::Initialization:: *)
PFSeries::usage="\
PFSeries[Expression,{x,x0,order}] acts like Series, but is able to expand non-algebraic expressions when provided with the correct options."


(* ::Input::Initialization:: *)
PFcMatrices::usage="\
PFcMatrices[x,x0] gives the matrices of boundary constants that give the correct linear combination of psi's to remove log's and satisfy all necessary GT relations."


(* ::Input::Initialization:: *)
PFCollectFunctions::usage="\
PFCollectFunctions[Expression,functions] collects monomials in the functions."


(* ::Input::Initialization:: *)
PFSeriesStorage::usage="\
PFSeriesStorage[function] returns the stored boundary constants for the function.
PFSeriesStorage[function,{x,x0|poly,order] returns the stored series expansion for the function if it has previously been computed for equal or higher orders.
DownValues[PFSeriesStorage] shows all stored expressions.
Clear[PFSeriesStorage] removes all stored expressions from memory."


(* ::Input::Initialization:: *)
PFbsFromRule::usage="\
PFbsFromRule[DerivativeRule,x] translates a replacement rule for the nth derivative of a function to the coefficients of a higher-order differential equation that can be used in PFFrobeniousSolve."


(* ::Input::Initialization:: *)
PFFunctionAnsatz::usage="\
PFFunctionAnsatz[functions,ellipticScalings,minPowers,maxPoles,x] returns an ansatz in the functions that has the required scaling and at most the poles given in \"maxPoles\"."


(* ::Input::Initialization:: *)
PFCoefficientRules::usage="\
PFCoefficientRules[Expression,functions] a version of CoefficientRules that also works for symbolic powers."


(* ::Input::Initialization:: *)
logFactorRl::usage="\
logFactorRl is a rule that expands Log's into individual factors of the arguments."


(* ::Input::Initialization:: *)
PFApartSeriesIntegrate::usage="\
PFApartSeriesIntegrate[expr,{x,poly,order}] uses partial fraction decomposition to expand the rational expression \"expr\" in the polynomial \"poly\" in \"x\", integrates in \"x\", and expands again up to the given \"order\"."


(* ::Input::Initialization:: *)
PFHomogeneousG::usage="\
PFHomogeneousG[derivativeRule,sqrts,x] writes the derivative-Rule given as G[i]'[x]->G[i][x]h[x]+g[x] in terms of a homogenous G and returns it together with the necessary square-root factor."


(* ::Input::Initialization:: *)
PFIntegrateOutDerivativesGCoeffDEs::usage="\
PFIntegrateOutDerivativesGCoeffDEs[in,x] tries to find a function f such that in-D[f,x] is free of derivatives of psi and Y. Solves the appearing differential equations analytically one by one."


(* ::Input::Initialization:: *)
PFIntegrateOutDerivativesG::usage="\
PFIntegrateOutDerivativesG[in,x] tries to find a function f such that in-D[f,x] is free of derivatives of psi and Y."


(* ::Input::Initialization:: *)
PFReduceCoeffDEs::usage="\
PFReduceCoeffDEs[DEs,as,x] tries to reduce the set of first-order differential equations in the unkowns \"as\" by treating the derivatives a' as independent variables and repeatedly using Solve and differentiating."


(* ::Input::Initialization:: *)
PFFindFunctionsAndDerivatives::usage="\
PFFindFunctionsAndDerivatives[derivativeRules,x] finds all special functions and their independent derivatives from the derivative Rules."


(* ::Input::Initialization:: *)
PFRestrictFunctionsAndDerivatives::usage="\
PFRestrictFunctionsAndDerivatives[expr,derivativeRules,x] finds all special functions and their independent derivatives that are necessary for making an ansatz for the integral of expr."


(* ::Input::Initialization:: *)
MergeNonPolSingularities::usage="\
MergeNonPolSingularities[singsAll,nonPolInfo,x] combines the information about the singularities of the non-polylogarithmic functions with the information on all singularities of the DEs."


(* ::Input::Initialization:: *)
PFAddLOListYs::usage="\
PFAddLOListYs[nonPolInfo,x] adds information about the singularities of the Y's."


(* ::Input::Initialization:: *)
PFRescalePoles::usage="\
PFRescalePoles[AMatrix,eps] tries to remove poles in eps by rescaling the integrals."


(* ::Input::Initialization:: *)
PFCanonicalizeDiagonalBlocks::usage="\
PFCanonicalizeDiagonalBlocks[AMatrix,x,eps] attempts to transform the diagonal blocks of the differential-equations matrix \"AMatrix\" to canonical form."


(* ::Input::Initialization:: *)
PFFuchsianQ::usage="\
PFFuchsianQ[Expression, {x, x0}] checks if the expression is free of double poles at the singular point x0.
PFFuchsianQ[Expression, x] checks if the expression is free of double poles all singular points."


(* ::Input::Initialization:: *)
PFFuchsifyOffDiagonalBlocks::usage="\
PFFuchsifyOffDiagonalBlocks[AMatrix, x, eps] attempts to remove double poles from the off-diagonal blocks of the differential-equations matrix \"AMatrix\"."


(* ::Input::Initialization:: *)
BlockIndicesFromMasters::usage="\
BlockIndicesFromMasters[Masters] deduces the block indices from the sector structure of the master integrals."


(* ::Input::Initialization:: *)
PFFactorizeEpsilon::usage="\
PFFactorizeEpsilon[AMatrix, x, eps] attempts to factorize eps from the differential-equations matrix \"AMatrix\"."


(* ::Input::Initialization:: *)
PFThiele::usage="\
PFThiele[points, evaluations, x] attempts to reconstruct a univariate rational function through the given evaluations at the given points."


(* ::Input::Initialization:: *)
PFThieleAtFunction::usage="\
PFThieleAtFunction[points,evaluations,d] attempts to reconstruct the univariate rational function coefficients in a rational function through the given evaluations at the given points.";


(* ::Input::Initialization:: *)
PFThieleEvaluate::usage="\
PFThieleEvaluate[function, ratfun, vars] attempts to evaluate function[ratfun] by sampling the \"vars\" in \"ratfun\" numerically and reconstructing the resulting rational function.";


(* ::Input::Initialization:: *)
PFSeriesDerv::usage="\
PFSeriesDerv[expr, x]=D[expr,x] but should be faster for very complicated SeriesData objects, especially if there are logarithms.";


(* ::Input::Initialization:: *)
PFSeriesCollect::usage="\
PFSeriesCollect[expr, pattern, f]=Collect[expr, pattern, f] on the elements of a SeriesData object, but does nothing for other objects.";


(* ::Input::Initialization:: *)
PFIntegrateOutPolesG::usage="\
PFIntegrateOutPolesG[expr, x] integrates out double poles for an expression free of derivatives of the elliptic functions.";


(* ::Input::Initialization:: *)
PFSubtractPolesG::usage="\
PFSubtractPolesG[expr,x] removes double poles by using an ansatz and explicit series expansion with Frobenius.";


(* ::Input::Initialization:: *)
PFII::usage="\
PFII[expr,x] a primitive defined through D[PFII[expr,x],x]=expr."


(* ::Input::Initialization:: *)
PFc::badmatrix1 = "The argument must be a square matrix.";
PFc::singmatrix = "The matrix is not invertible.";
PFc::badlist="The first argument must be a list of length n.";
PFc::badvars="Not enough variables.";


(* ::Subsection::Closed:: *)
(*Context lifting*)


(* ::Input::Initialization:: *)
Begin["`Private`"]


(* ::Input::Initialization:: *)
psi=Global`psi;
G=Global`G;
sqrt=Global`sqrt;
Y=Global`Y;
cpsi=Global`cpsi;


(* ::Subsection::Closed:: *)
(*Mathematica 15.0.1.0 Bugfixes*)


(* ::Input::Initialization:: *)
(*To prevent memory leak in Factor*)
If[(($VersionNumber>=14.`)&&($ReleaseNumber>=1))||($VersionNumber>=15.`),
Print["setting mem option"];
Quiet[
SetSystemOptions["PolynomialAlgebraOptions"->{"FLINTInterruptible"->False}];
,{SetSystemOptions::sysname}];
];


(* ::Input::Initialization:: *)
 If[Normal[Series[1/Sqrt[x],{x,0,-1}]]=!=0
,
Label["unprotect-bug"];
Unprotect[Series];
Quiet[
Check[
Options[Series]=Append[DeleteCases[Options[Series],"Math15BugFix"->_],"Math15BugFix"->True];
,Goto["unprotect-bug"]
,{Set::write}];
,{Set::write}];

Series[in_,{x_,x0_,o_},opt:OptionsPattern[]]/;!TrueQ[$inSeries]:=Module[{res},
Block[{$inSeries=True},
res=Series[in,{x,x0,o},Sequence@@FilterRules[{opt},Except["Math15BugFix"]]];
];
If[TrueQ[OptionValue["Math15BugFix"]],
res=res/.{HoldPattern[SeriesData[a_,b_,c_,d_,e_,f_]]:>SeriesData[a,b,c,d,d,f]/;(d/f>o)};
];
res];

Protect[Series];
];


(* ::Input::Initialization:: *)
 If[Normal[Series[{x},{x,0,-1}]]=!={0}
,
Unprotect[Series];
Series[in_List,arg__]:=Series[#,arg]&/@in;
Protect[Series];
];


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
(*M01=Map[If[PossibleZeroQ[#],0,1]&,AMatrix,{2}];*)
M01=Map[If[#===0,0,1]&,AMatrix,{2}];
Do[M01[[ii1,ii1]]=0,{ii1,nn}];
inds=Position[#,1][[All,1]]&/@M01;
sectors={#}&/@Range[nn];
Do[
sectorinds=Table[
Position[sectors,#][[1,1]]&/@Union[Flatten[inds[[sectors[[ii1]]]]]]
,{ii1,Length[sectors]}];
sectorinds=Table[DeleteCases[sectorinds[[ii1]],ii1],{ii1,Length[sectorinds]}];
(*If[sectorinds==={{}},test=False;Break[]];*)
If[Union[sectorinds]==={{}},test=False;Break[]];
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
,{ii5,nn+1}];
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


(* ::Input::Initialization:: *)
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
Options[PFTransform]:=Join[{"DerivativeRules"->{},"SquareRoots"->{},"MaxDegree"->1000,"MaxPrimes"->150,"MaxSingularPoints"->Automatic,"NThreads"->Automatic,"TryOffDiagonal"->True,"TransformUsingFiniteFlow"->Automatic}];


(* ::Input::Initialization:: *)
PFTransform[amatrices_,Tmatrix_,xv_List,OptionsPattern[]]:=Module[{opt,out,ii1},
If[(Length[Dimensions[amatrices]]=!=3)||(Length[amatrices]=!=Length[xv]),Print["Dimensions do not match"];Return[$Failed]];

opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFTransform];
out=Table[PFTransform[amatrices[[ii1]],Tmatrix,xv[[ii1]],Sequence@@opt],{ii1,Length[xv]}];
out
];


(* ::Input::Initialization:: *)
PFTransform[amatrix_,Tmatrix_,xv_Symbol:None,OptionsPattern[]]:=Module[{graphvars,sz,Tgraph,Anode,TAnode,AddNode,outnode,opt,learn,
pA,qA,der1,derNode,derNode1,derNode21,derNode22,derNode23,derNode2,atest,amatrixS,TmatrixS,der2,xdummy,dervRl,fromSqrts,sqrtDervRl,ii1,tryODQ,tryOD2,TmatrixSInv,ii2,amatrixA,a,Adiff,Adiffnz,amatrixz,aout,Anew,tnode,ffQ},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFTransform];
(*testing input*)
If[!SquareMatrixQ[amatrix],Message[PFc::badmatrix1];Return[$Failed]];
If[!SquareMatrixQ[Tmatrix],Message[PFc::badmatrix1];Return[$Failed]];
If[Length[amatrix]=!=Length[Tmatrix],Print["Matrices have wrong dimensions"];Return[$Failed]];
amatrixS=amatrix;
TmatrixS=Tmatrix;
If[Tmatrix===IdentityMatrix[Length[Tmatrix]],Return[amatrix]];
dervRl=OptionValue["DerivativeRules"];
fromSqrts=OptionValue["SquareRoots"];
tryODQ=OptionValue["TryOffDiagonal"];
ffQ=OptionValue["TransformUsingFiniteFlow"];
If[ffQ===Automatic,
ffQ=LeafCount[TmatrixS]>LeafCount[amatrixS];
];

If[ffQ=!=True,tryODQ=False];
(*AppendTo[Global`tstout,{amatrix,Tmatrix,opt}];*)
(*graphvars=OptionValue["Variables"];*)
(*sqrtRedRl=Table[With[{sq=fromSqrts[[ii1,1]],sq2=fromSqrts[[ii1,2,1]]},sq^a_:>sq^If[EvenQ[a],0,1] sq2^((a-If[EvenQ[a],0,1])/2)],{ii1,Length[fromSqrts]}];*)
(*sqrtDervRl=Thread[D[fromSqrts[[All,1]],xv]->(D[fromSqrts[[All,2,1]],xv]fromSqrts[[All,1]])/(2fromSqrts[[All,2,1]])];*)
sqrtDervRl=Thread[D[fromSqrts[[All,1]],xv]->(D[fromSqrts[[All,2]]^2,xv]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)];
dervRl=Join[dervRl,sqrtDervRl];

If[ffQ,

tryOD2=Max[Length/@BlockIndices[TmatrixS]]<=1;
tryODQ=tryODQ&&tryOD2;
If[tryODQ,
TimeConstrained[TmatrixSInv=Inverse[TmatrixS];
amatrixA=Table[If[amatrixS[[ii1,ii2]]===0,
0,a[ii1,ii2]],{ii1,Length[amatrixS]},{ii2,Length[amatrixS[[ii1]]]}];
Anew=TmatrixSInv . (amatrixA . TmatrixS-D[TmatrixS,xv]);
Adiff=Anew-amatrixA;
,
1,
tryODQ=False];
];
If[tryODQ,
Adiffnz=Position[Map[(#===0)&,Adiff,{2}],False];
amatrixz=Anew[[Sequence@@#]]&/@Adiffnz;
amatrixz=Cases[amatrixz,a[_,_],Infinity]//Union;
amatrixz=Complement[Union[Cases[amatrixA,a[_,_],Infinity]],amatrixz];
Do[amatrixS[[Sequence@@amatrixz[[ii1]]]]=0,{ii1,Length[amatrixz]}];
];

(*If[graphvars===Automatic,graphvars=Variables[{amatrixS,TmatrixS,dervRl[[All,2]]}]];*)
graphvars=Variables[{amatrixS,TmatrixS,dervRl[[All,2]]}];
(*graphvars=DeleteDuplicates[Join[DeleteCases[graphvars,Alternatives@@fromSqrts[[All,1]]],fromSqrts[[All,1]]]];*)
If[graphvars==={},graphvars={xdummy}];
sz=Length[amatrixS];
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
{der1,der2}={der1,der2}//.dervRl//Together;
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

If[tryODQ,
FFAlgTake[Tgraph,tnode,{outnode},{Flatten[Array[a,{sz,sz}]]}->(a@@@Adiffnz)];
FFGraphOutput[Tgraph,tnode];
,
FFGraphOutput[Tgraph,outnode];
];

atest=FFReconstructFunction[Tgraph,graphvars,Sequence@@FilterRules[opt,Options[FFReconstructFunction]]];
If[atest===$Failed,Print["Reconstruction failed. Try increasing MaxDegree."];FFDeleteGraph[Tgraph];Return[$Failed]];
If[atest===FFMissingPrimes,Print["Reconstruction failed. Try increasing MaxPrimes."];FFDeleteGraph[Tgraph];Return[$Failed]];

FFDeleteGraph[Tgraph];

If[!tryODQ,
atest=ArrayReshape[atest,{sz,sz}];
,
aout=amatrix;
Do[aout[[Sequence@@Adiffnz[[ii1]]]]=atest[[ii1]]
,{ii1,Length[Adiffnz]}];
atest=aout;
];

,
atest=FFInverse[TmatrixS] . (amatrixS . TmatrixS-(D[TmatrixS,xv]//.dervRl));
Do[
If[atest[[ii1,ii2]]=!=amatrix[[ii1,ii2]],
atest[[ii1,ii2]]=atest[[ii1,ii2]]//Together//Cancel;
]
,{ii1,Length[atest]},{ii2,Length[atest[[ii1]]]}];
];

(*Do[atest=SquareRootToNumerator[atest,fromSqrts[[ii1]],Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]],{ii1,Length[fromSqrts]}];*)

Do[
If[atest[[ii1,ii2]]=!=amatrix[[ii1,ii2]],
atest[[ii1,ii2]]=SquareRootToNumerator[atest[[ii1,ii2]],fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];
]
,{ii1,Length[atest]},{ii2,Length[atest[[ii1]]]}];

atest];


(* ::Subsection::Closed:: *)
(*1.1.4 PFfindLinearDependence*)


(* ::Input::Initialization:: *)
Options[PFfindLinearDependence]:=DeleteDuplicates[Join[{"MaxSingularPoints"->Automatic,"MaxPrimes"->Automatic,"MaxDegree"->Automatic,"NThreads"->Automatic}]];
PFfindLinearDependence[ain_,w_:Global`r,OptionsPattern[]]:=Module[{opt,cs,ceqs,c,csol,ws,weqs,wsol,wind},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFfindLinearDependence];
cs=Array[c,Length[ain]];
ceqs=cs . ain;
ceqs=Collect[ceqs,c[_],Together];
ceqs=Thread[DeleteCases[ceqs,0]==0];
(*csol=Quiet[Solve[ceqs,cs][[1]],{Solve::svars}];*)
csol=FFSparseSolve[ceqs,cs//Reverse,Sequence@@FilterRules[opt,Options[FFSparseSolve]]];
If[csol===FFImpossible,Print["no solution"];Return[$Failed]];
If[csol===FFMissingPrimes,Print["Try increasing MaxPrimes"];Return[$Failed]];
ws=cs/.c->w;
weqs=Coefficient[cs . ws/.csol,#]&/@cs;
weqs=Collect[weqs,w[_],Together];
weqs=Thread[DeleteCases[weqs,0]==0];
(*wsol=Quiet[Solve[weqs,ws],{Solve::svars}][[1]];*)
wsol=FFSparseSolve[weqs,ws//Reverse,Sequence@@FilterRules[opt,Options[FFSparseSolve]]];
If[wsol===FFImpossible,Print["no solution"];Return[$Failed]];
If[wsol===FFMissingPrimes,Print["Try increasing MaxPrimes"];Return[$Failed]];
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
Options[PFSampleSolve]:=DeleteDuplicates[Join[{"Samples"->20,"FiniteFlow"->True,"Verbose"->1,"TakePolynomialCoefficients"->True,"ExtraVariables"->{},"MaxDegree"->Automatic,"MaxPrimes"->Automatic,"MaxSingularPoints"->Automatic,"NThreads"->Automatic}]];
PFSampleSolve[eqs_,varsIn_,elimvarsIn_,OptionsPattern[]]:=Module[{opt,eq,vars,elimvars,out,solvars,sol,elimvarsString,eqN,setTemp,tempout,i,ii1,ii2,ii3,ffQ,sampleSize,verb,takePCQ,variableRemainTest,extraVars,polyTest,solVarPattern,monitorF},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSampleSolve];
verb=OptionValue["Verbose"];
If[verb>=2,monitorF=Monitor,monitorF=MonitorDump];
sampleSize=OptionValue["Samples"];
takePCQ=OptionValue["TakePolynomialCoefficients"];
extraVars=OptionValue["ExtraVariables"];
vars={varsIn}//Flatten;
elimvars={elimvarsIn}//Flatten;
ffQ=OptionValue["FiniteFlow"];
solvars=DeleteCases[vars,Alternatives@@elimvars];
eq=Union[Flatten[{eqs}]];
If[ffQ,eq=eq/.{HoldPattern[Complex[a_,b_]]:>a+i b}];
If[takePCQ,
(*eq=If[PolynomialQ[#,elimvars],CoefficientRules[#,elimvars][[All,2]],#]&/@eq;*)
eqN=eq;
monitorF[
eqN=Table[
Catch[polyTest={eqN[[ii2]]};
Do[
polyTest=Table[
Quiet[Check[CoefficientList[polyTest[[ii3]],elimvars[[ii1]]],takePCQ=False;Throw[polyTest=eqN[[ii2]]],{CoefficientList::poly}],{CoefficientList::poly}]
,{ii3,Length[polyTest]}]//Flatten//Union;
,{ii1,Length[elimvars]}];
];
polyTest
,{ii2,Length[eqN]}],ProgressBar[ii2,Length[eqN]]];
eq=eqN;
];
(*If[FreeQ[eq,Alternatives@@elimvars,Infinity]&&takePCQ,*)
If[takePCQ,
eqN=eq;
,
(*MessagePrint[(verb>1)&&takePCQ,"Not a polynomial -> sampling"];*)
MessagePrint[True,"Not a polynomial -> sampling"];
elimvarsString=ToString[If[Head[#]===Symbol,#,Head[#]]]&/@elimvars//Union;
eqN=Quiet[Table[Label["newrand"];
(*Clear@@elimvarsString;*)
setTemp=Thread[elimvars->RandomChoice[{-1,1},Length[elimvars]]RandomInteger[{10,100},Length[elimvars]]/RandomInteger[{10,100},Length[elimvars]]];
(*Set@@@setTemp;*)
Check[eq/.Dispatch[setTemp],Goto["newrand"],{Power::infy,Infinity::indet}],sampleSize],{Power::infy,Infinity::indet}];
(*Clear@@elimvarsString;*)
];
variableRemainTest=Complement[Variables[eqN],solvars,extraVars];
If[variableRemainTest=!={},MessagePrint[True,"Warning: variables remaining: ",variableRemainTest[[1;;UpTo[10]]]]];
solVarPattern=Alternatives@@solvars;
If[Complement[solvars,Cases[solvars,a[_][_]]]==={},solVarPattern=a[_][_]];
If[Complement[solvars,Cases[solvars,c[_,_,_]]]==={},solVarPattern=c[_,_,_]];
(*Global`tstout=eqN;*)
eqN=Union[Flatten[eqN]];
(*eqN=Collect[eqN,solVarPattern,Together];*)
eqN=CoefficientArrays[eqN,solvars];
eqN=eqN//Together;
If[Length[eqN]>1,
eqN=eqN[[1]]+eqN[[2]] . solvars;
];
eqN=DeleteCases[eqN//Flatten//Union,0];
If[eqN==={},Return[{{}}]];
eqN=Thread[eqN==0];
(*If[MemberQ[eqN,False]||FreeQ[eqN,solVarPattern,Infinity],*)
If[AnyTrue[eqN,FreeQ[{#},solVarPattern,Infinity]&],
sol={},
If[ffQ,
(*AppendTo[Global`tstout,Global`tstFFSparseSolve[eqN,solvars,Sequence@@FilterRules[opt,Options[FFSparseSolve]]]];*)
sol=FFSparseSolve[eqN,solvars,Sequence@@FilterRules[opt,Options[FFSparseSolve]]];
If[sol===FFImpossible,Return[{}]];
If[sol===FFMissingPrimes,Print["Increase MaxPrimes"];Return[{}]];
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


(* ::Subsection::Closed:: *)
(*1.1.8 FindPrimitiveOld (BFunctions from external)*)


(* ::Input::Initialization:: *)
Options[FindPrimitiveOld]:=DeleteDuplicates[Join[{"DerivativeRules"->{},"SquareRoots"->{},"LOInfo"->{{},{}},"ExtraUnknowns"->False,"Parallel"->False,"Verbose"->1,"ReturnRemainder"->False,"ExtraOrders"->0,"MaxDegree"->1000,"MaxPrimes"->150,"CanonicalGs"->{}},DeleteCases[Options[PFSampleSolve],("MaxDegree"->_)|("MaxPrimes"->_)]]];


(* ::Input::Initialization:: *)
FindPrimitiveOld[in_List,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,out,verb,parallelQ,inF,inFS,inFSI,inFRl,kernels,ii1,tempMapF,temp},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitiveOld];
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
inFSI=ParallelMap[FindPrimitiveOld[#,x,BFunctionsIn,opt]&,
inFS,DistributedContexts->{"Global`","PFcanonical`","PFcanonical`Private`","FiniteFlow`","FiniteFlow`Private`"}];
,
If[verb>1,
Catch[Monitor[inFSI=Table[temp=FindPrimitiveOld[inFS[[ii1]],x,BFunctionsIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
,Overlay[{ProgressIndicator[ii1,{1,Length[inFS]}],Style[ToString[ii1]<>"/"<>ToString[Length[inFS]],Black]},Alignment->Center]]];
,
Catch[inFSI=Table[temp=FindPrimitiveOld[inFS[[ii1]],x,BFunctionsIn,opt];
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
FindPrimitiveOld[in_,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,inFac,ansatzEK,num,den,t,expPsi,expY,order,sampleOrder,ansatzF,ansatz,BFunctions,KAnsatz,as,asm1,eqs,dervRls,dervRlsGRestr,sola,res,extraas,extraasQ,denExtra,ansatzDerv,denDerv,scaleRlPsi,scaleRlY,scaleRlx,fromSqrts,sqrtDervRl,denTemp,extraOrder,verb,tstSqrts,ii1,sqrtExtra,sqrtRedRl,remQ,extraVars,GsIn,a,asn,asn2,asn3,iter,qdervExtra,tst},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitiveOld];
inFac=in//Factor;
BFunctions=Flatten[{BFunctionsIn}];
remQ=OptionValue["ReturnRemainder"];
If[PossibleZeroQ[inFac],Return[If[remQ,{0,0},0]]];
dervRls={OptionValue["DerivativeRules"]}//Flatten;
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
(*ansatzEK=OptionValue["Functions"];*)
verb=OptionValue["Verbose"];
extraVars=OptionValue["ExtraVariables"];
extraOrder=OptionValue["ExtraOrders"];
(*extraVars=Union[extraVars,DeleteCases[Variables[{tst,BFunctions}],x|psi[_][_][__]|G[_][__]|HoldPattern[Derivative[_][_][__]]]];*)

ansatzEK=PFFindFunctionsAndDerivatives[dervRls,x,Sequence@@FilterRules[opt,Options[PFFindFunctionsAndDerivatives]]];

extraVars=Union[extraVars,Complement[Variables[{inFac,BFunctions}],{x},ansatzEK,fromSqrts[[All,1]]]];
extraas=OptionValue["ExtraUnknowns"];
extraasQ=(extraas=!=False);
If[!extraasQ,extraas={}];
(*fromSqrts=Select[fromSqrts,MemberQ[{tst,dervRls[[All,2]]},#[[1]],Infinity]&];*)
fromSqrts=Select[fromSqrts,MemberQ[{inFac},#[[1]],Infinity]&];
sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
(*Remove G's that cannot appear because their derivative has G's that don't appear*)
GsIn=Union[Cases[{inFac},G[_][__],Infinity]];
GsIn=FixedPoint[Union[#,Union[Cases[{D[#,x]//.dervRls},G[_][__],Infinity]]]&,GsIn];
dervRlsGRestr=Select[dervRls,SubsetQ[Join[GsIn,{Integrate[#[[1]],x]}],Union[Cases[{#[[2]]},G[_][__],Infinity]]]&];
ansatzEK=Complement[ansatzEK,Integrate[Complement[dervRls[[All,1]],dervRlsGRestr[[All,1]]],x]];
dervRls=Join[dervRlsGRestr,sqrtDervRl];
(*If[ansatzEK==={},Return[Integrate[tst,x]/.{Log[_]->0}]];*)
{num,den}=NumeratorDenominator[inFac];
(*scaleRl=Thread[ansatzEK->(t ansatzEK)];*)
{scaleRlPsi,scaleRlY}=EllipticScaling[ansatzEK,dervRls,x];
scaleRlPsi=Thread[ansatzEK->(t^scaleRlPsi ansatzEK)];
scaleRlY=Thread[ansatzEK->(t^scaleRlY ansatzEK)];
expPsi=Exponent[num/.scaleRlPsi,t];
expPsi=expPsi-Exponent[den/.scaleRlPsi,t];
expY=Exponent[num/.scaleRlY,t];
expY=expY-Exponent[den/.scaleRlY,t];
BFunctions=Select[BFunctions,Exponent[#/.scaleRlPsi,t]===expPsi&];
BFunctions=Select[BFunctions,Exponent[#/.scaleRlY,t]===expY&];
BFunctions=Select[BFunctions,And@@Table[MemberQ[{#},fromSqrts[[ii1,1]],Infinity],{ii1,Length[fromSqrts]}]&];
(*BFunctions=Select[BFunctions,PFSquareRootParity[#,dervRls]===tstSqrts&];*)
BFunctions=Select[BFunctions,SubsetQ[Join[ansatzEK,fromSqrts[[All,1]],{x},extraVars],Variables[#]]&];
denTemp=PolynomialLCM[den,Sequence@@Denominator[dervRls[[All,2]]//.dervRls//Factor]];
extraOrder=extraOrder+Total[Select[PFFactorList[denTemp/den],MemberQ[{#},x,Infinity]&][[All,2]]-1];
den=denTemp;
qdervExtra=Select[dervRls,MatchQ[#[[1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&];
If[qdervExtra==={},
qdervExtra=1,
qdervExtra=PolynomialLCM@@Denominator[qdervExtra[[All,2]]];
];
qdervExtra=Times@@Power@@@Select[PFFactorList[qdervExtra],MemberQ[#,psi[_][_][__],Infinity]&];
If[MemberQ[{den},psi[_][_][__],Infinity]&&(qdervExtra=!=1),(*MessagePrint[True,qdervExtra];*)
den=den qdervExtra];
den=PFFactorList[den];
den[[All,2]]=den[[All,2]]-1;
den=Times@@Power@@@den;
denExtra=PolynomialLCM[denTemp,Sequence@@Denominator[BFunctions]];
(*denExtra=PolynomialLCM[den,Sequence@@Denominator[Join[dervRls[[All,2]],BFunctions]]];*)
denExtra=denExtra/den;

expPsi=expPsi+Exponent[den/.scaleRlPsi,t];
expY=expY+Exponent[den/.scaleRlY,t];
(*ansatzF=Exponent[tst den/.Thread[ansatzEK->(t ansatzEK)],t];
ansatzF=ansatzF-Min[Flatten[Exponent[{scaleRlPsi[[All,2]],scaleRlY[[All,2]]},t]]];*)
(*this is still heuristic, need to improve (might actually be infinite)*)
(*tst1=ansatzF=Times@@@Tuples[ansatzEK,Max[expPsi,expY]]//Union;*)
(*Global`tstout={ansatzEK,ansatzF,expPsi,expY,scaleRlPsi,scaleRlY};*)
(*ansatzF=Times@@@Tuples[Prepend[ansatzEK,1],ansatzF]//Union;
ansatzF=Select[ansatzF,Exponent[#/.scaleRlPsi,t]===expPsi&];
ansatzF=Select[ansatzF,Exponent[#/.scaleRlY,t]===expY&];*)

(*Global`tstout={ansatzEK,expPsi,expY,scaleRlPsi,scaleRlY};*)
If[ansatzEK==={},
ansatzF={1};
,
as=Array[a,Length[ansatzEK]];
asn={(Exponent[ansatzEK/.scaleRlPsi,t] . as)==expPsi,(Exponent[ansatzEK/.scaleRlY,t] . as)==expY};
asn=as/.Quiet[Solve[asn,as][[1]],{Solve::svars}];
asn2=Union[Cases[{asn},a[_],Infinity]];
asn3=Complement[as,asn2];
iter=Sequence@@Table[{ii1,0,4},{ii1,asn2}];
ansatzF=Table[asn,Evaluate[iter]];
ansatzF=Flatten[ansatzF,Length[Dimensions[ansatzF]]-2];
Do[ansatzF=Select[ansatzF,(0<=#[[ii1]]<=4)&],{ii1,asn3[[All,1]]}];
ansatzF=Times@@(ansatzEK^#)&/@ansatzF;
];
(*MessagePrint[True,Length[ansatzF]];*)

(*Return[{ansatzF,den,expPsi,expY,scaleRlPsi,scaleRlY}];*)

(*If[tst1=!=ansatzF,Print["check ansatzF: ",{tst1,ansatzF}]];*)
(*tstSqrts=PFSquareRootParity[tst,dervRls];
sqrtExtra=Select[Tally[Join[tstSqrts,PFSquareRootParity[#,dervRls]]],OddQ[#[[2]]]&][[All,1]]&/@ansatzF;
sqrtExtra=Times@@@sqrtExtra;
(*sqrtExtra=sqrtExtra/(sqrtExtra^2/.fromSqrts);*)
ansatzF=ansatzF sqrtExtra;*)
ansatzF=ansatzF (Times@@fromSqrts[[All,1]]);

order=PFFactorList[den denExtra];
order=Times@@order[[All,1]];
order=Exponent[order,x];
order=Exponent[num,x]+1+order+extraOrder;

scaleRlx=Join[{x->t x},scaleRlPsi];
sampleOrder=PFFactorList[den denExtra];
sampleOrder=Times@@sampleOrder[[All,1]];
sampleOrder=Exponent[sampleOrder/.scaleRlx,t];
sampleOrder=Exponent[num/.scaleRlx,t]+1+sampleOrder;
sampleOrder=sampleOrder(Length[scaleRlx]+1);

ansatz=Table[(PFpolyAnsatz[x,order,a]/.{a->a[ii1]}),{ii1,Length[ansatzF]}];
ansatzDerv=(If[Head[#]===Plus,((denExtra den #)&)/@#,denExtra den #]&/@ D[ansatzF,x])//.dervRls;
ansatzDerv=denExtra den D[ansatz,x] . ansatzF+ansatz . ansatzDerv;
ansatzDerv=ansatzDerv/.sqrtRedRl;
(*Global`tstout={ansatz,ansatzF,den,KAnsatz};*)
ansatz=ansatz . ansatzF;

denDerv=D[den,x];
denDerv=(If[Head[denDerv]===Plus,((denExtra #)&)/@denDerv,denExtra denDerv])//.dervRls;
KAnsatz=BFunctions;

(*denNoK=den/.Thread[ansatzEK->1];
denKAnsatzNoK=(PolynomialLCM[denNoK,#]===denNoK)&/@(Denominator[KAnsatz]/.Thread[ansatzEK->1]);
KAnsatz=Pick[KAnsatz,denKAnsatzNoK];*)(*Might have to remove this restriction*)

KAnsatz=denExtra den^2 KAnsatz;
KAnsatz=Array[a[-1][#]&,Length[KAnsatz]] . KAnsatz;

asm1=Cases[{KAnsatz},a[_][_],Infinity]//Union;
as=Cases[{ansatz},a[_][_],Infinity]//Union;
as=Join[asm1//Reverse,as,extraas//Reverse];
eqs={ansatzDerv,-ansatz denDerv,-denExtra den^2 inFac,-KAnsatz};
(*Global`tstout=eqs;*)
eqs=eqs//Total;

sola=PFSampleSolve[eqs,as,Join[ansatzEK,fromSqrts[[All,1]],{x}],"Samples"->sampleOrder,"Verbose"->2,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("Samples"->_)|("Verbose"->_)("ExtraVariables"->_)]];
If[sola===$Failed,MessagePrint[True,"Solver failed: ",ToString[inFac,InputForm]];
Return[$Failed]];
If[sola==={},MessagePrint[verb>=0,"no solution: ",
(*Global`tstout={in};*)
ToString[inFac,InputForm]];
(*AppendTo[Global`tstout,{in,BFunctionsIn,$Failed,opt}];*)
Return[$Failed]];
sola=sola[[1]];
res=ansatz/den;
If[remQ,res={res,-KAnsatz/(denExtra den^2)}];
res=res/.Dispatch[sola];
res=res/.{a[_][_]->0};
(*Print[-KAnsatz/(denExtra den^2)/.sola/.{a[_][_]->0}//Factor];*)
(*res=res/.{a[_][_]->0}//Simplify;*)
(*res=res/.{a[-1][_]->0}//Simplify;*)
If[extraasQ,res={res,Thread[extraas->(extraas/.Dispatch[sola]/.{a[_][_]->0})]}];
(*AppendTo[Global`tstout,{in,BFunctionsIn,res,opt}];*)
res];


(* ::Subsection::Closed:: *)
(*1.1.8 FindPrimitive (only BFunctions based on PFSeriesLO)*)


(* ::Input::Initialization:: *)
Options[FindPrimitive]:=DeleteDuplicates[Join[{"DerivativeRules"->{},"SquareRoots"->{},"LOInfo"->{{},{}},"ExtraUnknowns"->False,"Verbose"->1,"ReturnRemainder"->False,"ExtraOrders"->0,"MaxDegree"->1000,"MaxPrimes"->150,"CanonicalGs"->All,"SimpleDenominators"->True},DeleteCases[Options[PFSampleSolve],("MaxDegree"->_)|("MaxPrimes"->_)]]];


(* ::Input::Initialization:: *)
FindPrimitive[in_List,x_,OptionsPattern[]]:=Module[{opt,out,verb,inF,inFS,inFSI,inFRl,ii1,tempMapF,temp,monitorF},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitive];
verb=OptionValue["Verbose"];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];

inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[monitorF[inFSI=Table[temp=FindPrimitive[inFS[[ii1]],x,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
,ProgressBar[ii1,Length[inFS]]
]
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out
];


(* ::Input::Initialization:: *)
FindPrimitive[in_,x_,OptionsPattern[]]:=Module[{opt,inFac,ansatzEK,num,den,t,expPsi,expY,order,sampleOrder,ansatzF,ansatz,BFunctions,KAnsatz,as,asm1,eqs,dervRls,sola,res,extraas,extraasQ,denExtra,ansatzDerv,denDerv,scaleRlPsi,scaleRlY,scaleRlx,fromSqrts,sqrtDervRl,denTemp,extraOrder,verb,tstSqrts,ii1,sqrtExtra,sqrtRedRl,remQ,extraVars,a,asn,asn2,asn3,iter,tst,minPowers,polesIn,polesInB,singsAll,LOListAll,canGs,poles,singsCheck,qdervExtra,simpleDenoms},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitive];
inFac=in//Together//Cancel;
(*BFunctions=Flatten[{BFunctionsIn}];*)
remQ=OptionValue["ReturnRemainder"];
If[PossibleZeroQ[inFac],Return[If[remQ,{0,0},0]]];
dervRls={OptionValue["DerivativeRules"]}//Flatten;
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
(*ansatzEK=OptionValue["Functions"];*)
verb=OptionValue["Verbose"];
extraVars=OptionValue["ExtraVariables"];
extraOrder=OptionValue["ExtraOrders"];
extraas=OptionValue["ExtraUnknowns"];
extraasQ=(extraas=!=False);
If[!extraasQ,extraas={}];
{singsAll,LOListAll}=OptionValue["LOInfo"];
canGs=OptionValue["CanonicalGs"];
simpleDenoms=OptionValue["SimpleDenominators"];
If[canGs===All,canGs=Union[Cases[{inFac},G[_][__],Infinity]]];
(*extraVars=Union[extraVars,DeleteCases[Variables[{tst,BFunctions}],x|psi[_][_][__]|G[_][__]|HoldPattern[Derivative[_][_][__]]]];*)

If[(!extraasQ)&&FreeQ[{inFac},\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\),Infinity]&&SubsetQ[canGs,Union[Cases[{inFac},G[_][__],Infinity]]],

If[PFFuchsianQ[inFac,x,Sequence@@FilterRules[opt,Options[PFFuchsianQ]]],
Return[If[remQ,{0,in},0]];
];
];


(*Remove G's that cannot appear because their derivative has G's that don't appear*)
ansatzEK=PFRestrictFunctionsAndDerivatives[inFac,dervRls,x,Sequence@@FilterRules[opt,Options[PFRestrictFunctionsAndDerivatives]]];
dervRls=Select[dervRls,MemberQ[ansatzEK,Integrate[#[[1]],x]]&];
LOListAll=Select[LOListAll,MemberQ[dervRls[[All,1,0,1]],#[[1,0]]]&];

singsCheck=PFdenominators[{inFac,dervRls[[All,2]]},x,ep|psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them FP"];
];

extraVars=Union[extraVars,Complement[Variables[{inFac,fromSqrts[[All,2]]^2,singsAll}],{x},ansatzEK,fromSqrts[[All,1]]]];
(*fromSqrts=Select[fromSqrts,MemberQ[{tst,dervRls[[All,2]]},#[[1]],Infinity]&];*)
fromSqrts=Select[fromSqrts,MemberQ[{inFac},#[[1]],Infinity]&];
sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];

dervRls=Join[dervRls,sqrtDervRl];

Label["again"];

(*If[ansatzEK==={},Return[Integrate[tst,x]/.{Log[_]->0}]];*)
{num,den}=NumeratorDenominator[inFac];
(*scaleRl=Thread[ansatzEK->(t ansatzEK)];*)
{scaleRlPsi,scaleRlY}=EllipticScaling[ansatzEK,dervRls,x];
scaleRlPsi=Thread[ansatzEK->(t^scaleRlPsi ansatzEK)];
scaleRlY=Thread[ansatzEK->(t^scaleRlY ansatzEK)];
expPsi=Exponent[num/.scaleRlPsi,t];
expPsi=expPsi-Exponent[den/.scaleRlPsi,t];
expY=Exponent[num/.scaleRlY,t];
expY=expY-Exponent[den/.scaleRlY,t];

(*BFunctions=Variables[BFunctions];
BFunctions=Intersection[BFunctions,DeleteCases[ansatzEK,Derivative[__][psi[_][_]][__]|Derivative[__][Y[_][_]][__]]];*)
BFunctions=Join[Cases[ansatzEK,psi[_][_][__]|Y[_][_][__]],Intersection[ansatzEK,canGs]];
minPowers=(-Exponent[den,#])&/@BFunctions;
BFunctions=Join[BFunctions,fromSqrts[[All,1]]];
minPowers=Join[minPowers,ConstantArray[1,Length[fromSqrts]]];
(*polesIn=PFSeriesLO[inFac,{x,#},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@singsAll;
polesInB=Min[Max[#,-1],0]&/@polesIn;
polesInB[[-1]]=Max[polesInB[[-1]],1];*)
polesInB=ConstantArray[-1,Length[singsAll]];
polesInB[[-1]]=1;
KAnsatz=PFFunctionAnsatz[BFunctions,{expPsi,expY},minPowers,polesInB,x,
"ListOutput"->True,"Unknowns"->a,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},
Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
BFunctions=Times@@@KAnsatz/.{a->a[-1]};

denTemp=PolynomialLCM[den,Sequence@@Denominator[dervRls[[All,2]]//.dervRls//Factor]];
extraOrder=extraOrder+Total[Select[PFFactorList[denTemp/den],MemberQ[{#},x,Infinity]&][[All,2]]-1];
den=denTemp;

If[simpleDenoms=!=False,
qdervExtra=Select[dervRls,MatchQ[#[[1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&];
If[qdervExtra==={},
qdervExtra=1,
qdervExtra=PolynomialLCM@@Denominator[qdervExtra[[All,2]]];
];
qdervExtra=Times@@Power@@@Select[PFFactorList[qdervExtra],MemberQ[#,psi[_][_][__],Infinity]&];
If[MemberQ[{den},psi[_][_][__],Infinity]&&(qdervExtra=!=1),(*MessagePrint[True,qdervExtra];*)
den=den qdervExtra];
den=PFFactorList[den];
den[[All,2]]=den[[All,2]]-1;
den=Times@@Power@@@den;
];

denExtra=PolynomialLCM[denTemp,Sequence@@Denominator[BFunctions]];
(*denExtra=PolynomialLCM[den,Sequence@@Denominator[Join[dervRls[[All,2]],BFunctions]]];*)
denExtra=denExtra/den;

expPsi=expPsi+Exponent[den/.scaleRlPsi,t];
expY=expY+Exponent[den/.scaleRlY,t];
(*ansatzF=Exponent[tst den/.Thread[ansatzEK->(t ansatzEK)],t];
ansatzF=ansatzF-Min[Flatten[Exponent[{scaleRlPsi[[All,2]],scaleRlY[[All,2]]},t]]];*)
(*this is still heuristic, need to improve (might actually be infinite)*)
(*tst1=ansatzF=Times@@@Tuples[ansatzEK,Max[expPsi,expY]]//Union;*)
(*Global`tstout={ansatzEK,ansatzF,expPsi,expY,scaleRlPsi,scaleRlY};*)
(*ansatzF=Times@@@Tuples[Prepend[ansatzEK,1],ansatzF]//Union;
ansatzF=Select[ansatzF,Exponent[#/.scaleRlPsi,t]===expPsi&];
ansatzF=Select[ansatzF,Exponent[#/.scaleRlY,t]===expY&];*)

(*Global`tstout={ansatzEK,expPsi,expY,scaleRlPsi,scaleRlY};*)
If[ansatzEK==={},
ansatzF={1};
,
ansatzF=PFFunctionAnsatz[ansatzEK,{expPsi,expY},ConstantArray[0,Length[ansatzEK]],ConstantArray[0,Length[singsAll]],x,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},"ListOutput"->True,
Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
ansatzF=ansatzF[[All,1]];
ansatzF=ansatzF/(ansatzF/.Thread[ansatzEK->1]);
];
(*MessagePrint[True,Length[ansatzF]];*)

(*Return[{ansatzF,den,expPsi,expY,scaleRlPsi,scaleRlY}];*)

(*If[tst1=!=ansatzF,Print["check ansatzF: ",{tst1,ansatzF}]];*)
(*tstSqrts=PFSquareRootParity[tst,dervRls];
sqrtExtra=Select[Tally[Join[tstSqrts,PFSquareRootParity[#,dervRls]]],OddQ[#[[2]]]&][[All,1]]&/@ansatzF;
sqrtExtra=Times@@@sqrtExtra;
(*sqrtExtra=sqrtExtra/(sqrtExtra^2/.fromSqrts);*)
ansatzF=ansatzF sqrtExtra;*)
ansatzF=ansatzF (Times@@fromSqrts[[All,1]]);

order=PFFactorList[den denExtra];
order=Times@@order[[All,1]];
order=Exponent[order,x];
order=Exponent[num,x]+1+order+extraOrder;

scaleRlx=Join[{x->t x},scaleRlPsi];
sampleOrder=PFFactorList[den denExtra];
sampleOrder=Times@@sampleOrder[[All,1]];
sampleOrder=Exponent[sampleOrder/.scaleRlx,t];
sampleOrder=Exponent[num/.scaleRlx,t]+1+sampleOrder;
sampleOrder=sampleOrder(Length[scaleRlx]+1);

ansatz=Table[(PFpolyAnsatz[x,order,a]/.{a->a[ii1]}),{ii1,Length[ansatzF]}];
ansatzDerv=(If[Head[#]===Plus,((denExtra den #)&)/@#,denExtra den #]&/@ D[ansatzF,x])//.dervRls;
ansatzDerv=denExtra den D[ansatz,x] . ansatzF+ansatz . ansatzDerv;
ansatzDerv=ansatzDerv/.sqrtRedRl;
(*Global`tstout={ansatz,ansatzF,den,KAnsatz}/.{a->Global`a};*)
ansatz=ansatz . ansatzF;

denDerv=D[den,x];
denDerv=(If[Head[denDerv]===Plus,((denExtra #)&)/@denDerv,denExtra denDerv])//.dervRls;
KAnsatz=BFunctions;

(*denNoK=den/.Thread[ansatzEK->1];
denKAnsatzNoK=(PolynomialLCM[denNoK,#]===denNoK)&/@(Denominator[KAnsatz]/.Thread[ansatzEK->1]);
KAnsatz=Pick[KAnsatz,denKAnsatzNoK];*)(*Might have to remove this restriction*)

KAnsatz=denExtra den^2 KAnsatz;
KAnsatz=KAnsatz//Total;
(*KAnsatz=Array[a[-1][#]&,Length[KAnsatz]] . KAnsatz;*)

asm1=Cases[{KAnsatz},a[_][_][_],Infinity]//Union;
as=Cases[{ansatz},a[_][_],Infinity]//Union;
as=Join[asm1//Reverse,as,extraas//Reverse];
eqs={ansatzDerv,-ansatz denDerv,-denExtra den^2 inFac,-KAnsatz};
(*Global`tstout=eqs;*)
eqs=eqs//Total;
(*Global`tstout={in,ansatz/den,KAnsatz/(denExtra den^2)};*)
sola=PFSampleSolve[eqs,as,Join[ansatzEK,fromSqrts[[All,1]],{x}],"Samples"->sampleOrder,"Verbose"->2,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("Samples"->_)|("Verbose"->_)("ExtraVariables"->_)]];
If[sola===$Failed,MessagePrint[True,"Solver failed: ",ToString[inFac,InputForm]];
Return[$Failed]];
If[sola==={},
If[simpleDenoms===Automatic,
simpleDenoms=False;
Goto["again"];
];
MessagePrint[verb>=0,"no solution: ",
ToString[inFac,InputForm]];
(*AppendTo[Global`tstout,{in,$Failed,opt}];*)
Return[$Failed]];
sola=sola[[1]];
res=ansatz/den;
If[remQ,res={res,-KAnsatz/(denExtra den^2)}];
res=res/.Dispatch[sola];
res=res/.{a[_][_]->0};
res=res//Together//Cancel;
(*Print[-KAnsatz/(denExtra den^2)/.sola/.{a[_][_]->0}//Factor];*)
(*res=res/.{a[_][_]->0}//Simplify;*)
(*res=res/.{a[-1][_]->0}//Simplify;*)
If[extraasQ,res={res,Thread[extraas->(extraas/.Dispatch[sola]/.{a[_][_]->0})]}];
(*AppendTo[Global`tstout,{in,res,opt}];*)
res];


(* ::Subsection::Closed:: *)
(*1.1.8 FindPrimitiveNewDE (BFunctions based on PFSeriesLO, DEs for the derivative Ansatz)*)


(* ::Input::Initialization:: *)
Options[FindPrimitiveNewDE]:=DeleteDuplicates[Join[{"Functions"->{},"DerivativeRules"->{},"SquareRoots"->{},"LOInfo"->{{},{}},"Verbose"->1,"ReturnRemainder"->False,"MaxDegree"->1000,"MaxPrimes"->150},DeleteCases[Options[PFSampleSolve],("MaxDegree"->_)|("MaxPrimes"->_)]]];


(* ::Input::Initialization:: *)
FindPrimitiveNewDE[in_List,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,out,verb,inF,inFS,inFSI,inFRl,kernels,ii1,tempMapF,temp},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitiveNewDE];
verb=OptionValue["Verbose"];

inF=in//Flatten//Union;
inFS=inF//Factor;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

If[verb>1,
Catch[Monitor[inFSI=Table[temp=FindPrimitiveNewDE[inFS[[ii1]],x,BFunctionsIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
,Overlay[{ProgressIndicator[ii1,{1,Length[inFS]}],Style[ToString[ii1]<>"/"<>ToString[Length[inFS]],Black]},Alignment->Center]]];
,
Catch[inFSI=Table[temp=FindPrimitiveNewDE[inFS[[ii1]],x,BFunctionsIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}]];
];
inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out
];


(* ::Input::Initialization:: *)
FindPrimitiveNewDE[in_,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,inFac,ansatzEK,num,den,t,expPsi,expY,order,sampleOrder,ansatzF,ansatz,BFunctions,KAnsatz,as,asm1,eqs,dervRls,dervRlsGRestr,sola,res,ansatzDerv,scaleRlx,fromSqrts,sqrtDervRl,verb,tstSqrts,sqrtExtra,sqrtRedRl,remQ,extraVars,GsIn,a,asn,asn2,asn3,iter,qdervExtra,tst,singsAll,LOListAll,polesIn,polesInB,minPowers,functions,jv,AM,ii1,ii2,jLO,AMLO,newScale,infScale,ii3,singsAllN,iis,solaOld,Tnorm,TnormInv,poly,sola0,as0,asMissing,checkMiss,endCheck,infPowers,asv,undetPos,detPos,ansatzFv,sola1},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitiveNewDE];
inFac=in//Factor;
BFunctions=Flatten[{BFunctionsIn}];
remQ=OptionValue["ReturnRemainder"];
If[PossibleZeroQ[inFac],Return[If[remQ,{0,0},0]]];
dervRls={OptionValue["DerivativeRules"]}//Flatten;
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
ansatzEK=OptionValue["Functions"];
verb=OptionValue["Verbose"];
extraVars=OptionValue["ExtraVariables"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
singsAllN=If[Exponent[#,x]===1,Solve[#==0,x][[1,1,2]],#]&/@singsAll;
singsAllN=singsAllN//Together//Cancel;
(*extraVars=Union[extraVars,DeleteCases[Variables[{tst,BFunctions}],x|psi[_][_][__]|G[_][__]|HoldPattern[Derivative[_][_][__]]]];*)
extraVars=Union[extraVars,Complement[Variables[{inFac,BFunctions}],{x},ansatzEK,fromSqrts[[All,1]]]];

(*fromSqrts=Select[fromSqrts,MemberQ[{tst,dervRls[[All,2]]},#[[1]],Infinity]&];*)
fromSqrts=Select[fromSqrts,MemberQ[{inFac},#[[1]],Infinity]&];
sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
(*Remove G's that cannot appear because their derivative has G's that don't appear*)
GsIn=Union[Cases[{inFac},G[_][__],Infinity]];
GsIn=FixedPoint[Union[#,Union[Cases[{D[#,x]//.dervRls},G[_][__],Infinity]]]&,GsIn];
dervRlsGRestr=Select[dervRls,SubsetQ[Join[GsIn,{Integrate[#[[1]],x]}],Union[Cases[{#[[2]]},G[_][__],Infinity]]]&];
ansatzEK=Complement[ansatzEK,Integrate[Complement[dervRls[[All,1]],dervRlsGRestr[[All,1]]],x]];
dervRls=Join[dervRlsGRestr,sqrtDervRl];

{num,den}=NumeratorDenominator[inFac];

(*{scaleRlPsi,scaleRlY}=EllipticScaling[ansatzEK,dervRls,x];
scaleRlPsi=Thread[ansatzEK->(t^scaleRlPsi ansatzEK)];
scaleRlY=Thread[ansatzEK->(t^scaleRlY ansatzEK)];
expPsi=Exponent[num/.scaleRlPsi,t];
expPsi=expPsi-Exponent[den/.scaleRlPsi,t];
expY=Exponent[num/.scaleRlY,t];
expY=expY-Exponent[den/.scaleRlY,t];*)
{expPsi,expY}=EllipticScaling[inFac,dervRls,x];

BFunctions=DeleteCases[ansatzEK,\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)];
minPowers=(-Exponent[den,#])&/@BFunctions;
BFunctions=Join[BFunctions,fromSqrts[[All,1]]];
minPowers=Join[minPowers,ConstantArray[1,Length[fromSqrts]]];
polesIn=PFSeriesLO[inFac,{x,#},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@singsAll;
polesInB=Max[#,-1]&/@polesIn;
polesInB[[-1]]=Max[polesInB[[-1]],1];
KAnsatz=PFFunctionAnsatz[BFunctions,{expPsi,expY},minPowers,polesInB,x,
"ListOutput"->True,"Unknowns"->a,
Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
BFunctions=Times@@@KAnsatz/.{a->a[-1]};
asm1=Cases[{KAnsatz},a[_][_][_],Infinity]//Union;

(*denTemp=PolynomialLCM[den,Sequence@@Denominator[dervRls[[All,2]]]];*)
qdervExtra=Select[dervRls,MatchQ[#[[1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&];
If[qdervExtra==={},
qdervExtra=1,
qdervExtra=PolynomialLCM@@Denominator[qdervExtra[[All,2]]];
];
qdervExtra=Times@@Power@@@Select[PFFactorList[qdervExtra],MemberQ[#,psi[_][_][__],Infinity]&];
If[MemberQ[{den},psi[_][_][__],Infinity]&&(qdervExtra=!=1),
den=den qdervExtra];

minPowers=(-Exponent[den,#])&/@ansatzEK;
den=PFFactorList[den];
den[[All,2]]=den[[All,2]]-1;
den=Times@@Power@@@den;
functions=Join[ansatzEK,fromSqrts[[All,1]]];
den=den/.Thread[functions->1];

minPowers=If[Negative[#],#+1,#]&/@minPowers;
minPowers=Join[minPowers,ConstantArray[1,Length[fromSqrts]]];
polesIn=Join[polesIn[[1;;-2]]+1,{polesIn[[-1]]-1}];
(*Print[{ansatzF,{expPsi,expY},minPowers,polesIn,FilterRules[opt,Options[PFFunctionAnsatz]]}];*)
ansatzF=PFFunctionAnsatz[functions,{expPsi,expY},minPowers,polesIn,x,
"ListOutput"->True,"Unknowns"->a,
Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
(*ansatzF=Select[ansatzF,!PossibleZeroQ[#[[2]]]&];*)
(*ansatz=ansatzF[[All,2]];*)
ansatzF=ansatzF[[All,1]];
ansatz=ansatzF/.Thread[functions->1];
ansatzF=ansatzF/(ansatz den);

If[ansatzF==={},ansatz={};
,
sola0={};
asv=Array[a[#][x]&,Length[ansatzF]];
eqs=(D[asv . ansatzF,x]//.dervRls)-inFac-Total[BFunctions];
eqs=PFCollectFunctions[eqs,"ListOutput"->True]/.Thread[functions->1];
eqs=Thread[eqs==0];
Do[
as=Union[Cases[asv,a[_][_],Infinity]];
sola=Collect[Quiet[Solve[eqs,DeleteCases[Join[asm1,as,D[as,x]],0]],{Solve::svars}],a[_][_],Factor];
If[sola==={},Print["error 1"],sola=sola[[1]]];
sola0=Select[sola,MatchQ[#[[1]],a[_][_]]&&FreeQ[{#[[2]]},a[_][_]|a[_]'[_],Infinity]&];
solab=Select[sola,MatchQ[#[[1]],a[-1][_][_]]&];
If[solab=!={},Print[solab]];
sola1=Select[sola,MatchQ[#[[1]],a[_]'[_]]&&FreeQ[sola0[[All,1]],Integrate[#[[1]],x]]&];
sola1=Select[sola1,(Complement[Union[Cases[{#[[2]]},a[_][_]|a[_]'[_],Infinity]],{Integrate[#[[1]],x]}]==={})&];
sola1=DSolve[Equal@@#,Integrate[#[[1]],x],x]&/@sola1;
sola1=sola1//FullSimplify//Factor//Flatten;
Do[sola1[[ii2]]=sola1[[ii2]]/.{C[1]->a[-sola1[[ii2,1,0,1]]][0]},{ii2,Length[sola1]}];
(*sola0=Union[sola0,sola1,solab];*)
sola0=Union[sola0,solab];
If[sola0==={},Break[]];
(*If[MemberQ[sola0[[All,2]],(a[_]^\[Prime])[x],Infinity],Print["error 0"]];*)
asv=asv/.sola0;
sola0=Join[sola0,D[sola0,x]]//Factor;
eqs=Equal@@@sola/.sola0;
BFunctions=BFunctions/.solab;
,2Length[ansatzF]];

{asv,sola}={asv,sola}/.{a[_][0]->0};
as=DeleteCases[as,a[_][0]|a[-1][_][_]];
sola=DeleteCases[sola,(0->_)|(a[-1][_][_]->_)];
If[sola[[All,1]]=!=D[as,x],Print["error 2"]];
undetPos=Position[MatchQ[#,a[_][_]]&/@asv,True][[All,1]];
detPos=Complement[Range[Length[asv]],undetPos];
If[asv[[undetPos]]=!=as,Print["check 2"]];
ansatzFv=ansatzF[[detPos]];
asv=asv[[detPos]];
ansatzF=ansatzF[[undetPos]];
detPos=Position[PossibleZeroQ/@asv,False][[All,1]];
asv=asv[[detPos]];
ansatzFv=ansatzFv[[detPos]];

If[sola==={},
ansatzF=ansatzFv;
ansatz=asv;
,
{jv,AM}=CoefficientArrays[sola[[All,2]],as]//Normal//Factor;
Catch[
Do[Tnorm=IdentityMatrix[Length[AM]];
iis=singsAllN[[ii1]];
poly=singsAll[[ii1]];
endCheck=checkMiss=True;
If[poly===\[Infinity],poly=1/x];
ansatz=Table[PFpolyAnsatz[poly,5,a[ii2]],{ii2,Length[ansatzF]}];
as=SortBy[Union[Cases[ansatz,a[_][_],Infinity]],-#[[1]]&];
as0=Cases[as,a[_][0]];
Do[
eqs=D[ansatz,x]-AM . ansatz-jv;
eqs=If[MemberQ[{iis},x,Infinity],
PFApartSeries[eqs,x->iis],
Normal[Series[eqs,x->iis]]];
sola=Quiet[Solve[eqs==0,as],{Solve::svars}];
(*If[sola==={},Print["error 3 in ",poly];Throw[Return[$Failed]]];*)
If[sola=!={},sola=sola[[1]]];
asMissing=Union[Cases[List@@@sola,a[_][_],Infinity][[All,0,1]]];
asMissing=Complement[Range[Length[ansatzF]],asMissing];
If[checkMiss&&(asMissing=!={}),
ansatz[[asMissing]]=ansatz[[asMissing]] poly^-1;
Tnorm[[asMissing]]=Tnorm[[asMissing]]poly^-1;
,
checkMiss=False;
sola0=Select[sola,#[[2]]===0&][[All,1,0,1]];
If[sola0==={},
endCheck=False;Break[],
ansatz[[sola0]]=ansatz[[sola0]] poly;
Tnorm[[sola0]]=Tnorm[[sola0]]poly;
];
];
,50];
If[endCheck,Print["error 4 in ",poly]];
If[poly=!=1/x,
TnormInv=Tnorm//Inverse;
AM=TnormInv . (AM . Tnorm-D[Tnorm,x])//Factor;
jv=TnormInv . jv;
ansatzF=Tnorm . ansatzF;
,
infPowers=Exponent[Tnorm//Diagonal,x];
];
,{ii1,Length[singsAllN]}];
];

ansatz=Table[PFpolyAnsatz[x,infPowers[[ii1]],a[ii1]],{ii1,Length[ansatzF]}];
infPowers=Position[NonNegative/@infPowers,True][[All,1]];
(*infPowers=Intersection[infPowers,Position[PossibleZeroQ/@asv,False][[All,1]]];*)
ansatzF=Join[ansatzF[[infPowers]],ansatzFv];
ansatz=Join[ansatz[[infPowers]],asv];
];
];
ansatz=ansatz/.Log[_]->0;
(*ansatz=Table[(PFpolyAnsatz[x,order,a]/.{a->a[ii1]}),{ii1,Length[ansatzF]}];*)
ansatzDerv=D[ansatzF,x]//.dervRls;
ansatzDerv=If[Head[#]===Plus,List@@#,{#}]&/@ansatzDerv;
(*ansatzDerv=ansatzDerv//Factor;*)

(*den=PolynomialLCM[den,Sequence@@Denominator[Join[Flatten[ansatzDerv],BFunctions]]];*)
den=PolynomialLCM@@Denominator[Join[Flatten[ansatzDerv],BFunctions]];

ansatzDerv=ansatzDerv den;
ansatzDerv=Total/@ansatzDerv;
ansatzF=ansatzF den;

ansatzDerv=D[ansatz,x] . ansatzF+ansatz . ansatzDerv;
ansatzDerv=ansatzDerv/.sqrtRedRl;
(*Global`tstout={ansatz,ansatzF,den,KAnsatz};*)
ansatz=ansatz . ansatzF;

KAnsatz=BFunctions;
KAnsatz=den KAnsatz;
(*KAnsatz=Array[a[-1][#]&,Length[KAnsatz]] . KAnsatz;*)
KAnsatz=KAnsatz//Total;
asm1=Cases[{KAnsatz},a[_][_][_],Infinity]//Union;
as=Cases[{ansatz},a[_][_],Infinity]//Union;
as=Join[asm1//Reverse,as];
eqs={ansatzDerv,-0ansatz,-den inFac,-KAnsatz};
(*Return[eqs];*)
(*Global`tstout=eqs;*)
eqs=eqs//Total;

sola=PFSampleSolve[eqs,as,Join[ansatzEK,fromSqrts[[All,1]],{x}],"Samples"->sampleOrder,"Verbose"->2,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("Samples"->_)|("Verbose"->_)("ExtraVariables"->_)]];
If[sola===$Failed,MessagePrint[True,"Solver failed: ",ToString[inFac,InputForm]];
Return[$Failed]];
If[sola==={},MessagePrint[verb>=0,"no solution: ",
(*Global`tstout={in};*)
ToString[inFac,InputForm]];
(*AppendTo[Global`tstout,{in,BFunctionsIn,$Failed,opt}];*)
Return[$Failed]];
sola=sola[[1]];
res=ansatz/den;
If[remQ,res={res,-KAnsatz/den}];
res=res/.Dispatch[sola];
res=res/.{a[_][_]->0};

res];


(* ::Subsection::Closed:: *)
(*1.1.8 FindPrimitiveNew (based on PFSeriesLO)*)


(* ::Input:: *)
(*(*Options[FindPrimitiveNew]:=DeleteDuplicates[Join[{"Functions"->{},"DerivativeRules"->{},"SquareRoots"->{},"LOInfo"->{{},{}},"Verbose"->1,"ReturnRemainder"->False,"MaxDegree"->1000,"MaxPrimes"->150},DeleteCases[Options[PFSampleSolve],("MaxDegree"->_)|("MaxPrimes"->_)]]];*)*)


(* ::Input:: *)
(*(*FindPrimitiveNew[in_List,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,out,verb,inF,inFS,inFSI,inFRl,kernels,ii1,tempMapF,temp},*)
(*opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitiveNew];*)
(*verb=OptionValue["Verbose"];*)
(**)
(*inF=in//Flatten//Union;*)
(*inFS=inF//Factor;*)
(*inFRl=Thread[inF->inFS];*)
(*inFS=SortBy[Union[inFS],LeafCount]//Reverse;*)
(**)
(*If[verb>1,*)
(*Catch[Monitor[inFSI=Table[temp=FindPrimitiveNew[inFS[[ii1]],x,BFunctionsIn,opt];*)
(*If[temp===$Failed,Throw[Return[$Failed]]];*)
(*temp,{ii1,Length[inFS]}];*)
(*,Overlay[{ProgressIndicator[ii1,{1,Length[inFS]}],Style[ToString[ii1]<>"/"<>ToString[Length[inFS]],Black]},Alignment->Center]]];*)
(*,*)
(*Catch[inFSI=Table[temp=FindPrimitiveNew[inFS[[ii1]],x,BFunctionsIn,opt];*)
(*If[temp===$Failed,Throw[Return[$Failed]]];*)
(*temp,{ii1,Length[inFS]}]];*)
(*];*)
(*inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];*)
(**)
(*tempMapF[intemp_List]:=tempMapF/@intemp;*)
(*tempMapF[intemp_]:=Replace[intemp,inFRl];*)
(**)
(*out=tempMapF[in];*)
(*out*)
(*];*)*)


(* ::Input:: *)
(*(*FindPrimitiveNew[in_,x_,BFunctionsIn_,OptionsPattern[]]:=Module[{opt,inFac,ansatzEK,num,den,t,expPsi,expY,order,sampleOrder,ansatzF,ansatz,BFunctions,KAnsatz,as,asm1,eqs,dervRls,dervRlsGRestr,sola,res,ansatzDerv,scaleRlx,fromSqrts,sqrtDervRl,verb,tstSqrts,ii1,sqrtExtra,sqrtRedRl,remQ,extraVars,GsIn,a,asn,asn2,asn3,iter,qdervExtra,tst,singsAll,LOListAll,polesIn,polesInB,minPowers},*)
(*opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindPrimitiveNew];*)
(*inFac=in//Factor;*)
(*BFunctions=Flatten[{BFunctionsIn}];*)
(*remQ=OptionValue["ReturnRemainder"];*)
(*If[PossibleZeroQ[inFac],Return[If[remQ,{0,0},0]]];*)
(*dervRls={OptionValue["DerivativeRules"]}//Flatten;*)
(*fromSqrts={OptionValue["SquareRoots"]}//Flatten;*)
(*ansatzEK=OptionValue["Functions"];*)
(*verb=OptionValue["Verbose"];*)
(*extraVars=OptionValue["ExtraVariables"];*)
(*{singsAll,LOListAll}=OptionValue["LOInfo"];*)
(*(*extraVars=Union[extraVars,DeleteCases[Variables[{tst,BFunctions}],x|psi[_][_][__]|G[_][__]|HoldPattern[Derivative[_][_][__]]]];*)*)
(*extraVars=Union[extraVars,Complement[Variables[{inFac,BFunctions}],{x},ansatzEK,fromSqrts[[All,1]]]];*)
(**)
(*(*fromSqrts=Select[fromSqrts,MemberQ[{tst,dervRls[[All,2]]},#[[1]],Infinity]&];*)*)
(*fromSqrts=Select[fromSqrts,MemberQ[{inFac},#[[1]],Infinity]&];*)
(*sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};*)
(*sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2,1]],x]fromSqrts[[All,1]])/(2fromSqrts[[All,2,1]])]];*)
(*(*Remove G's that cannot appear because their derivative has G's that don't appear*)*)
(*GsIn=Union[Cases[{inFac},G[_][__],Infinity]];*)
(*GsIn=FixedPoint[Union[#,Union[Cases[D[#,x]//.dervRls,G[_][__],Infinity]]]&,GsIn];*)
(*dervRlsGRestr=Select[dervRls,SubsetQ[Join[GsIn,{Integrate[#[[1]],x]}],Union[Cases[{#[[2]]},G[_][__],Infinity]]]&];*)
(*ansatzEK=Complement[ansatzEK,Integrate[Complement[dervRls[[All,1]],dervRlsGRestr[[All,1]]],x]];*)
(*dervRls=Join[dervRlsGRestr,sqrtDervRl];*)
(**)
(*{num,den}=NumeratorDenominator[inFac];*)
(**)
(*(*{scaleRlPsi,scaleRlY}=EllipticScaling[ansatzEK,dervRls,x];*)
(*scaleRlPsi=Thread[ansatzEK->(t^scaleRlPsi ansatzEK)];*)
(*scaleRlY=Thread[ansatzEK->(t^scaleRlY ansatzEK)];*)
(*expPsi=Exponent[num/.scaleRlPsi,t];*)
(*expPsi=expPsi-Exponent[den/.scaleRlPsi,t];*)
(*expY=Exponent[num/.scaleRlY,t];*)
(*expY=expY-Exponent[den/.scaleRlY,t];*)*)
(*{expPsi,expY}=EllipticScaling[inFac,dervRls,x];*)
(**)
(*BFunctions=DeleteCases[ansatzEK,Derivative[__][psi[_][_]][__]|Derivative[__][Y[_][_]][__]];*)
(*minPowers=(-Exponent[den,#])&/@BFunctions;*)
(*BFunctions=Join[BFunctions,fromSqrts[[All,1]]];*)
(*minPowers=Join[minPowers,ConstantArray[1,Length[fromSqrts]]];*)
(*polesIn=PFSeriesLO[inFac,{x,#},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@singsAll;*)
(*polesInB=Max[#,-1]&/@polesIn;*)
(*polesInB[[-1]]=Max[polesInB[[-1]],1];*)
(*KAnsatz=PFFunctionAnsatz[BFunctions,{expPsi,expY},minPowers,polesInB,x,*)
(*"ListOutput"->True,"Unknowns"->a,*)
(*Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];*)
(*BFunctions=Times@@@KAnsatz/.{a->a[-1]};*)
(**)
(*(*denTemp=PolynomialLCM[den,Sequence@@Denominator[dervRls[[All,2]]]];*)*)
(*qdervExtra=Select[dervRls,MatchQ[#[[1]],Derivative[__][psi[_][_]][__]]&];*)
(*If[qdervExtra==={},*)
(*qdervExtra=1,*)
(*qdervExtra=PolynomialLCM@@Denominator[qdervExtra[[All,2]]];*)
(*];*)
(*qdervExtra=Times@@Power@@@Select[PFFactorList[qdervExtra],MemberQ[#,psi[_][_][__],Infinity]&];*)
(*If[MemberQ[{den},psi[_][_][__],Infinity]&&(qdervExtra=!=1),*)
(*den=den qdervExtra];*)
(*(*den=PFFactorList[den];*)
(*den[[All,2]]=den[[All,2]]-1;*)
(*den=Times@@Power@@@den;*)*)
(**)
(*minPowers=(-Exponent[den,#])&/@ansatzEK;*)
(*minPowers=If[Negative[#],#+1,#]&/@minPowers;*)
(*ansatzF=Join[ansatzEK,fromSqrts[[All,1]]];*)
(*minPowers=Join[minPowers,ConstantArray[1,Length[fromSqrts]]];*)
(*polesIn=Join[polesIn[[1;;-2]]+1,{polesIn[[-1]]-1}];*)
(*(*Print[{ansatzF,{expPsi,expY},minPowers,polesIn,FilterRules[opt,Options[PFFunctionAnsatz]]}];*)*)
(*ansatzF=PFFunctionAnsatz[ansatzF,{expPsi,expY},minPowers,polesIn,x,*)
(*"ListOutput"->True,"Unknowns"->a,*)
(*Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];*)
(*Return[ansatzF];*)
(*ansatz=ansatzF[[All,2]];*)
(*ansatzF=ansatzF[[All,1]];*)
(**)
(*(*ansatz=Table[(PFpolyAnsatz[x,order,a]/.{a->a[ii1]}),{ii1,Length[ansatzF]}];*)*)
(*ansatzDerv=D[ansatzF,x]//.dervRls;*)
(*ansatzDerv=If[Head[#]===Plus,List@@#,{#}]&/@ansatzDerv;*)
(*(*ansatzDerv=ansatzDerv//Factor;*)*)
(**)
(*den=PolynomialLCM[den,Sequence@@Denominator[Join[Flatten[ansatzDerv],BFunctions]]];*)
(**)
(*ansatzDerv=ansatzDerv den;*)
(*ansatzDerv=Total/@ansatzDerv;*)
(*ansatzF=ansatzF den;*)
(**)
(*ansatzDerv=D[ansatz,x] . ansatzF+ansatz . ansatzDerv;*)
(*ansatzDerv=ansatzDerv/.sqrtRedRl;*)
(*(*Global`tstout={ansatz,ansatzF,den,KAnsatz};*)*)
(*ansatz=ansatz . ansatzF;*)
(**)
(*KAnsatz=BFunctions;*)
(*KAnsatz=den KAnsatz;*)
(*(*KAnsatz=Array[a[-1][#]&,Length[KAnsatz]] . KAnsatz;*)*)
(*KAnsatz=KAnsatz//Total;*)
(*asm1=Cases[KAnsatz,a[_][_][_],Infinity]//Union;*)
(*as=Cases[ansatz,a[_][_],Infinity]//Union;*)
(*as=Join[asm1//Reverse,as];*)
(*eqs={ansatzDerv,-ansatz,-den inFac,-KAnsatz};*)
(*(*Global`tstout=eqs;*)*)
(*eqs=eqs//Total;*)
(**)
(*sola=PFSampleSolve[eqs,as,Join[ansatzEK,fromSqrts[[All,1]],{x}],"Samples"->sampleOrder,"Verbose"->2,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("Samples"->_)|("Verbose"->_)("ExtraVariables"->_)]];*)
(*If[sola===$Failed,MessagePrint[True,"Solver failed: ",ToString[inFac,InputForm]];*)
(*Return[$Failed]];*)
(*If[sola==={},MessagePrint[verb>=0,"no solution: ",*)
(*(*Global`tstout={in};*)*)
(*ToString[inFac,InputForm]];*)
(*(*AppendTo[Global`tstout,{in,BFunctionsIn,$Failed,opt}];*)*)
(*Return[$Failed]];*)
(*sola=sola[[1]];*)
(*res=ansatz/den;*)
(*If[remQ,res={res,-KAnsatz/den}];*)
(*res=res/.Dispatch[sola];*)
(*res=res/.{a[_][_]->0};*)
(**)
(*res];*)*)


(* ::Subsection::Closed:: *)
(*1.1.9 MessagePrint & TimePrint*)


(* ::Input::Initialization:: *)
Clear[MessagePrint,MessagePrintTime,TimePrint,time]


(* ::Input::Initialization:: *)
MessagePrint[verbQ_,Message__]:=If[verbQ,Print["   ",StringJoin@@(If[Head[#]===String,#,ToString[#,InputForm]]&/@{Message})]];
MessagePrintTime[verbQ_,Message__]:=If[verbQ,Print["   ",StringJoin@@(If[Head[#]===String,#,ToString[#,InputForm]]&/@{Message}),"..."];
time=SessionTime[]];
TimePrint[verbQ_,pre_:"",prec_:2]:=If[verbQ,
Print["   ",pre,ToString[SetPrecision[SessionTime[]-time,prec],InputForm,NumberMarks->False]," s"]];


(* ::Input::Initialization:: *)
Clear[logPut]


(* ::Input::Initialization:: *)
logPut[Message__]:=(Print[{Message,Round[MemoryAvailable[]/10^9,0.01],SessionTime[]-timeL}];PutAppend[{Message,Round[MemoryAvailable[]/10^9,0.01],SessionTime[]-timeL},"log.txt"]);


(* ::Input::Initialization:: *)
(*logPut[Message__]:=1;*)


(* ::Input::Initialization:: *)
(*MessagePrint[verbQ_,Message__]:=If[verbQ,Print[StringJoin@@(If[Head[#]===String,#,ToString[#,InputForm]]&/@{Message})]];
MessagePrintTime[verbQ_,Message__]:=If[verbQ,messageTemp=StringJoin@@(If[Head[#]===String,#,ToString[#,InputForm]]&/@{Message});
messageID=PrintTemporary[messageTemp];time=SessionTime[]];
TimePrint[verbQ_,prec_:2]:=If[verbQ,
NotebookDelete[messageID];Print[messageTemp," ",ToString[SetPrecision[SessionTime[]-time,prec],InputForm,NumberMarks->False]," s"]];*)


(* ::Input::Initialization:: *)
(*MessagePrint[verbQ_,Message__]:=If[verbQ,Print[Message];time=SessionTime[]];
TimePrint[verbQ_,prec_:1]:=If[verbQ,Print[SetPrecision[SessionTime[]-time,prec]," s"]];*)


(* ::Input::Initialization:: *)
(*MessagePrint[verbQ_,Message__]:=If[verbQ,WriteString["stdout",Sequence@@(If[Head[#]===String,#,ToString[#,InputForm]]&/@{Message}),"\n"]];
MessagePrintTime[verbQ_,Message__]:=If[verbQ,WriteString["stdout",Sequence@@(If[Head[#]===String,#,ToString[#,InputForm]]&/@{Message})," "];time=SessionTime[]];
TimePrint[verbQ_,prec_:2]:=If[verbQ,WriteString["stdout",ToString[SetPrecision[SessionTime[]-time,prec],InputForm,NumberMarks->False]," s","\n"]];*)


(* ::Subsection::Closed:: *)
(*1.1.10 distributeParallel*)


(* ::Input::Initialization:: *)
distributeParallel[funs___]:=DistributeDefinitions[FindPrimitive,PFpolyAnsatz,PFSampleSolve,FFSparseSolve,funs];


(* ::Subsection::Closed:: *)
(*1.1.11 PFInvMatMul*)


(* ::Input::Initialization:: *)
Options[PFInvMatMul] := DeleteDuplicates[Join[{"Sparse"->False,"InvertInput"->0,"LaurentExpand"->False,
"MaxSingularPoints"->Automatic,"MaxPrimes"->Automatic,"MaxDegree"->Automatic,"NThreads"->Automatic,"Parameters"->Automatic}]];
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
If[res===$Failed,Print["reconstruction failed"];FFDeleteGraph[graph];Return[$Failed]];
If[res===FFMissingPrimes,Print["Try increasing MaxPrimes"];
FFDeleteGraph[graph];Return[$Failed]];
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
Options[PFSumMatMul] := DeleteDuplicates[Join[{"LaurentExpand"->False,"MaxSingularPoints"->Automatic,"MaxPrimes"->Automatic,"MaxDegree"->Automatic,"NThreads"->Automatic,"Parameters"->Automatic,"TransformUsingFiniteFlow"->False}]];
PFSumMatMul[matricesIn__, OptionsPattern[]]:=Module[
    {eqs, len, params,res,graph,in,opt,dim,m,matmul,matrices,i,test,eps,epsOrder,LaurentGraph,outgraph,LEQ,expandvars,laurent,laurentlearn,outvars,addnode,ffQ},
    opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSumMatMul];

matrices={matricesIn};
    len=Length[matrices];

(*AppendTo[Global`tstout2,{matrices,opt}];*)

Do[dim[i]=Dimensions/@matrices[[i]],{i,len}];

test=Table[dim[i][[1,2]]===dim[i][[2,1]],{i,len}];
    If[!(And@@test), Print["Matrices have wrong dimensions for multiplication"]; Return[$Failed]];
test=Table[{dim[i][[1,1]],dim[i][[2,2]]},{i,len}]//Union;
If[Length[test]>1, Print["Matrices have wrong dimensions for addition"]; Return[$Failed]];
ffQ=OptionValue["TransformUsingFiniteFlow"];
ffQ=ffQ===True;

If[ffQ=!=True,
res=Dot@@@matrices//Total//Together//Cancel;
Return[res];
];

matrices=matrices//Together//Cancel;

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
If[res===$Failed,Print["reconstruction failed"];FFDeleteGraph[graph];Return[$Failed]];
If[res===FFMissingPrimes,Print["Try increasing MaxPrimes"];
FFDeleteGraph[graph];Return[$Failed]];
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
Options[ReduceSquareRoot]:=DeleteDuplicates[Join[{},Options[PFSumMatMul]]];


(* ::Input::Initialization:: *)
ReduceSquareRoot[in_List,fromSqrtIn_,OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[ReduceSquareRoot];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=ReduceSquareRoot[inFS[[ii1]],fromSqrtIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
ReduceSquareRoot[in_,fromSqrtIn_,OptionsPattern[]]:=Module[{opt,out,sqrtRedRl,fromSqrt,sq,sq2,exp,cs,sqList},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[ReduceSquareRoot];
fromSqrt=fromSqrtIn;
(*If[Head[fromSqrt]===List,fromSqrt=fromSqrt[[1]]];*)
If[Head[fromSqrt]===List,
out=in;
Do[out=ReduceSquareRoot[out,fromSqrt[[ii1]],Sequence@@opt],{ii1,Length[fromSqrt]}];
Return[out]
];
sq=fromSqrt[[1]];
(*sq2=fromSqrt[[2,1]];*)
sq2=fromSqrt[[2]]^2;
(*If[FreeQ[{in},sq,Infinity],Return[in]];*)
exp=Exponent[in,sq];
If[exp<=1,Return[in]];
sqrtRedRl={sq^a_:>sq^If[EvenQ[a],0,1] sq2^((a-If[EvenQ[a],0,1])/2)};
cs=CoefficientRules[in,sq];
sqList=sq^cs[[All,1,1]]/.sqrtRedRl;
cs=cs[[All,2]];
(*out=PFInvMatMul[{sqList},Transpose[{cs}]];*)
out=PFSumMatMul[{{sqList},Transpose[{cs}]},Sequence@@FilterRules[opt,Options[PFSumMatMul]]];
If[out===FFMissingPrimes,Print["Increase MaxPrimes"];
Return[$Failed]];
out=out[[1,1]];
(*out=sqList.cs//Factor;*)
out
];


(* ::Subsection::Closed:: *)
(*1.1.14 SquareRootToNumerator*)


(* ::Input::Initialization:: *)
Options[SquareRootToNumerator]:=Join[{},Options[ReduceSquareRoot]];


(* ::Input::Initialization:: *)
SquareRootToNumerator[in_List,fromSqrtIn_,OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSquareRootParity];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=SquareRootToNumerator[inFS[[ii1]],fromSqrtIn,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
SquareRootToNumerator[in_,fromSqrtIn_,OptionsPattern[]]:=Module[{opt,out,num,den,denFacs,fromSqrt,sq,sq2,fac},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[SquareRootToNumerator];
fromSqrt=fromSqrtIn;
(*If[Head[fromSqrt]===List,fromSqrt=fromSqrt[[1]]];*)
If[Head[fromSqrt]===List,
out=in;
Do[out=SquareRootToNumerator[out,fromSqrt[[ii1]],Sequence@@opt],{ii1,Length[fromSqrt]}];
Return[out]
];
sq=fromSqrt[[1]];
(*sq2=fromSqrt[[2,1]];*)
(*If[FreeQ[{in},sq,Infinity],Return[in]];*)
(*sqrtRedRl={sq^a_:>sq^If[EvenQ[a],0,1] sq2^((a-If[EvenQ[a],0,1])/2)};*)
{num,den}=NumeratorDenominator[in];

If[FreeQ[{den},sq,Infinity]&&(Exponent[num,sq]<=1),Return[in]];
sq2=fromSqrt[[2]]^2;
If[MemberQ[{den},sq,Infinity],
denFacs=PFFactorList[den];
den=Times@@Power@@@denFacs;
fac=Times@@Power@@@Select[denFacs,MemberQ[#,sq,Infinity]&];
fac=fac/.{sq->(-sq)};
{num,den}={num,den}fac;
];
{num,den}=ReduceSquareRoot[{num,den},fromSqrt,Sequence@@FilterRules[opt,Options[ReduceSquareRoot]]];
out=num/den;
out=out//Together//Cancel;
out
];


(* ::Subsection::Closed:: *)
(*1.1.15 PFSquareRootParity*)


(* ::Input::Initialization:: *)
Options[PFSquareRootParity]:=DeleteDuplicates[Join[{}]];


(* ::Input::Initialization:: *)
PFSquareRootParity[in_List,dervRls_,OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSquareRootParity];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFSquareRootParity[inFS[[ii1]],dervRls,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFSquareRootParity[in_,dervRlsIn_,OptionsPattern[]]:=Module[{opt,sqrtsTst,dervFunctions,temp,dervRls,nsqrtPos},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSquareRootParity];
temp=in;
dervRls=dervRlsIn;
dervFunctions=(#[[0,1]][Sequence@@#])&/@dervRls[[All,1]];
nsqrtPos=Complement[Range[Length[dervFunctions]],Position[dervFunctions,sqrt[_][__]][[All,1]]];
dervRls=dervRls[[nsqrtPos]];
dervFunctions=dervFunctions[[nsqrtPos]];
sqrtsTst=Union[Cases[{temp},sqrt[_][__],Infinity]];
If[sqrtsTst=!={},temp=sqrtsTst[[1]]Coefficient[temp,sqrtsTst[[1]],1]];
sqrtsTst=Union[Cases[{temp},sqrt[_][__],Infinity]];
temp=OddQ[Exponent[temp,#]]&/@dervFunctions;
temp=Pick[dervRls,temp];
temp=Union[Cases[{#},sqrt[_][__],Infinity]]&/@temp[[All,2]];
temp=Tally[Join[Flatten[temp],sqrtsTst]];
temp=Select[temp,OddQ[#[[2]]]&][[All,1]];
temp
];


(* ::Subsection::Closed:: *)
(*1.1.16 PFApartSeries, PFApartSeriesCoefficient*)


(* ::Input::Initialization:: *)
Options[PFApartSeries]:={"SquareRoots"->{},"Distribute"->True,"SeriesCoefficient"->False};


(* ::Input::Initialization:: *)
PFApartSeries[in_List,{x_,poly_,order_},OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeries];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFApartSeries[inFS[[ii1]],{x,poly,order},opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFApartSeries[in_List,x_->poly_,OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeries];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFApartSeries[inFS[[ii1]],x->poly,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFApartSeries[in_,{x_,polyIn_,order_},OptionsPattern[]]:=Module[{opt,out,poly,denPos,a,b,i,fromSqrts,num,den,distributeQ,temp,losNum,losDen,losTotal,neededOrder,coeffQ,denPwrs},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeries];
fromSqrts=OptionValue["SquareRoots"];
distributeQ=OptionValue["Distribute"];
coeffQ=OptionValue["SeriesCoefficient"];
poly=polyIn;
out=in;
out=out/.{HoldPattern[Complex[a_,b_]]:>a+i b};
out=out/.Select[fromSqrts,(#[[2]])^2===poly&];

If[(polyIn===Infinity)||(polyIn===1/x),
out=out/.{x->1/x,x^a_:>x^-a};
poly=x;
,
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
];

If[distributeQ&&MemberQ[{Power,Times},Head[out]],
out=If[Head[out]===Times,List@@out,{out}];
out=If[Head[#]===Power,List@@#,{#,1}]&/@out;
(*If[!AllTrue[out[[All,2]],NumberQ],Print["error: non-integer powers"];Return[$Failed]];*)
out=If[IntegerQ[#[[2]]],#,{#[[1]]^#[[2]],1}]&/@out;
num=Select[out,NonNegative[#[[2]]]&];
den=Complement[out,num];
den[[All,2]]=-den[[All,2]];
If[num==={},num={{1,1}}];
If[den==={},den={{1,1}}];
losNum=Table[temp=Select[PFFactorList[num[[ii1,1]]/.fromSqrts],#[[1]]===poly&];
If[temp==={},0,temp[[1,2]]]
,{ii1,Length[num]}];
losDen=Table[temp=Select[PFFactorList[den[[ii1,1]]/.fromSqrts],#[[1]]===poly&];
If[temp==={},0,temp[[1,2]]]
,{ii1,Length[den]}];
losTotal=losNum . num[[All,2]]-losDen . den[[All,2]];
neededOrder=order-losTotal;
Do[num[[ii1,1]]=If[Head[num[[ii1,1]]]===Plus,(poly^-losNum[[ii1]] #)&/@num[[ii1,1]],poly^-losNum[[ii1]] num[[ii1,1]]],{ii1,Length[num]}];
Do[den[[ii1,1]]=If[Head[den[[ii1,1]]]===Plus,(poly^-losDen[[ii1]] #)&/@den[[ii1,1]],poly^-losDen[[ii1]] den[[ii1,1]]],{ii1,Length[den]}];

num[[All,1]]=PFApartSeries[num[[All,1]],{x,poly,neededOrder},"SquareRoots"->fromSqrts,"Distribute"->False];
den[[All,1]]=PFApartSeries[den[[All,1]]^-1,{x,poly,neededOrder},"SquareRoots"->fromSqrts,"Distribute"->False];
num=Join[num,den];
If[!AllTrue[num[[All,2]],IntegerQ],Print["error: non-integer powers"];Return[$Failed]];
num=Table[num[[ii1,1]],{ii1,Length[num]},{ii2,num[[ii1,2]]}]//Flatten;
num=If[Head[#]===Plus,List@@#,{#}]&/@num;
Do[temp=Flatten[KroneckerProduct@@num[[-2;;-1]]];
temp=PFApartSeries[Total[temp],{x,poly,neededOrder},"SquareRoots"->fromSqrts,"Distribute"->False];
temp=If[Head[#]===Plus,List@@#,{#}]&@temp;
num[[-2]]=temp;
num=num[[1;;-2]],
Length[num]-1];
out=num[[1]]poly^losTotal//Together//Cancel//Total;
If[coeffQ,
out=PFApartSeries[out,{x,poly,order},"SquareRoots"->fromSqrts,"Distribute"->False,"SeriesCoefficient"->True];
];
(*out=PFApartSeries[out,{x,poly,order},"SquareRoots"->fromSqrts,"Distribute"->False];*)
If[(polyIn===Infinity)||(polyIn===1/x),
out=out/.{x->1/x};
];
out=out/.{i->I};
Return[out];
];

out=If[Head[out]===Plus,(#/poly^(order+1))&/@out,out/poly^(order+1)];
(*out=out/poly^(order+1);*)
(*out=Apart[out,x];*)
out=Quiet[Apart[out,x],{Apart::ztest1}];
out=If[Head[out]===Plus,List@@out,{out}];
(*out=Factor[out];*)
out=out//Together//Cancel;
denPwrs=out/.fromSqrts//Together//Cancel;
denPwrs=Denominator[denPwrs];
denPwrs=PFFactorList/@denPwrs;
If[coeffQ,
(*denPos=Position[MemberQ[#,poly]&/@denPos[[All,All,1]],True][[All,1]];*)
denPos=Position[MemberQ[#,{poly,1}]&/@denPwrs,True][[All,1]];
denPwrs=denPwrs[[denPos]];
out=out[[denPos]];
out={out poly^(1)//Together//Cancel//Total};
,
denPwrs=Select[#,MatchQ[#,{poly,_?(#>=1&)}]&]&/@denPwrs;
denPos=Position[(#==={})&/@denPwrs,False][[All,1]];
(*denPos=Position[MemberQ[#,{poly,_?(#>=1&)}]&/@denPwrs,True][[All,1]];*)
denPwrs=Total/@denPwrs[[denPos,All,2]];
out=out[[denPos]];
out=Total/@GatherBy[Transpose[{out,denPwrs}],#[[2]]&][[All,All,1]];
out=out poly^(order+1);
];
If[(polyIn===Infinity)||(polyIn===1/x),
out=out/.{x->1/x};
];
out=out/.{i->I};
out=out//Together//Cancel//Total;
out
];


(* ::Input::Initialization:: *)
PFApartSeries[in_,x_->polyIn_,OptionsPattern[]]:=Module[{opt,out,poly,lead,a,b,i,fromSqrts,num,den},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeries];
fromSqrts=OptionValue["SquareRoots"];
poly=polyIn;
out=in;
out=out/.{HoldPattern[Complex[a_,b_]]:>a+i b};
out=out/.Select[fromSqrts,(#[[2]]^2)===poly&];

If[(polyIn===Infinity)||(polyIn===1/x),
out=out/.{x->1/x,x^a_:>x^-a};
poly=x;
,
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
];
(*lead=out/.fromSqrts;
lead=Select[PFFactorList[lead],#[[1]]===poly&];
lead=If[lead==={},0,lead[[1,2]]];*)
lead=PFSeriesLO[out,{x,poly},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];
(*out=out poly^-lead;
out=PolynomialRemainder[out,poly,x]poly^lead;*)
out=PFApartSeries[out,{x,poly,lead},"SquareRoots"->fromSqrts];

If[(polyIn===Infinity)||(polyIn===1/x),
out=out/.{x->1/x};
];
out=out/.{i->I};

out
];


(* ::Input::Initialization:: *)
Options[PFApartSeriesCoefficient]:={"SquareRoots"->{},"Distribute"->True};


(* ::Input::Initialization:: *)
PFApartSeriesCoefficient[in_List,{x_,poly_,order_},OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeriesCoefficient];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFApartSeriesCoefficient[inFS[[ii1]],{x,poly,order},opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFApartSeriesCoefficient[in_,{x_,polyIn_,order_},opt:OptionsPattern[]]:=PFApartSeries[in,{x,polyIn,order},"SeriesCoefficient"->True,opt]


(* ::Subsection::Closed:: *)
(*1.1.17 PFApartSeriesIntegrate & logFactorRl & PFII*)


(* ::Input::Initialization:: *)
logFactorRl={a_RootSum:>a,Log[a_]:>(templog=PFFactorList[a];Sum[templog[[ii1,2]] Log[templog[[ii1,1]]],{ii1,Length[templog]}])};


(* ::Input::Initialization:: *)
\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", 
RowBox[{"0", ",", "1"}], "]"}], "[", "PFII", "]"}], "[", 
RowBox[{"in_", ",", "_"}], "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\):=in;
\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", 
RowBox[{"1", ",", "0"}], "]"}], "[", "PFII", "]"}], "[", 
RowBox[{"in_", ",", "_"}], "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\):=0;
PFII[0,_]:=0;


(* ::Input::Initialization:: *)
Options[PFApartSeriesIntegrate]:=DeleteDuplicates[Join[{"IntegrationConstant"->0,"ForceSquareRootFactor"->None},Options[PFApartSeries]]];


(* ::Input::Initialization:: *)
PFApartSeriesIntegrate[in_List,{x_,poly_,order_},OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeriesIntegrate];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFApartSeriesIntegrate[inFS[[ii1]],{x,poly,order},opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFApartSeriesIntegrate[in_,{x_,polyIn_,order_},OptionsPattern[]]:=Module[{opt,out,poly,denPos,fromSqrts,distributeQ,coeffQ,a,as,rS,polySings,logs,asol,ii1,ii2,logtst,temp,c0,sqrtRedRl,sqrtDervRl,sqrtFac,toSqrts,LO,ordersShift,ansatz,ansatzDerv,eqs,log,iis,iisExp,consts,iisRl,sqrtStepSize,ansatzII,c0Vars,cII,cII0},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeriesIntegrate];
fromSqrts=OptionValue["SquareRoots"];
distributeQ=OptionValue["Distribute"];
coeffQ=OptionValue["SeriesCoefficient"];
cII0=OptionValue["IntegrationConstant"];
sqrtFac=OptionValue["ForceSquareRootFactor"];
poly=polyIn;
out=in;
fromSqrts=Select[fromSqrts,MemberQ[{out},#[[1]],Infinity]&];
sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
toSqrts=RuleDelayed@@@Table[(fromSqrts[[ii1,2]]^2)^a_Rational->fromSqrts[[ii1,1]](fromSqrts[[ii1,2]]^2)^(a-1/2),{ii1,Length[fromSqrts]}];

poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;

out=out/.Select[fromSqrts,(#[[2]]^2)===poly&];
(*sqrtFac=Times@@fromSqrts[[All,1]];*)
If[sqrtFac===None,
sqrtFac=Times@@Select[fromSqrts,(#[[2]]^2)=!=poly&][[All,1]];
,
If[MemberQ[(Union[Cases[{sqrtFac},sqrt[_][__],Infinity]]/.fromSqrts)^2,poly,{1}],
Print["error: poly in square-roots"];
];
];

out=PFApartSeries[out,{x,poly,order-1},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];
(*If[PossibleZeroQ[out],Return[0]];*)

(*LO=PFSeriesLO[out,{x,poly},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];*)
LO=PFSeriesLO[out/.{sqrt[_][__]->1},{x,poly}];
If[LO===\[Infinity],LO=0];
iis=Union[Cases[{out},PFII[__],Infinity]];
iisExp=Exponent[out,#]&/@iis;
sqrtStepSize=If[MemberQ[{out},poly^_Rational,Infinity],1/2,1];

ansatz=Sum[sqrtFac PFpolyAnsatz[x,Exponent[poly,x]-1,a[ii1]]poly^ii1,{ii1,1+LO,order,sqrtStepSize}];
If[LO>-1,ansatz=ansatz+sqrtFac a[0][0]];
ansatzII=ansatz;

If[(order>=0)&&(LO<0),
If[iis=!={},
Do[
ansatzII=ansatzII+Sum[(ansatz/.{a[b_][c_]:>a[b][c,ii1,ii2]})iis[[ii1]]^ii2,{ii2,iisExp[[ii1]]+1}];
,{ii1,Length[iis]}];
ansatz=ansatzII;
,
ansatz=ansatz+sqrtFac^0PFII[sqrtFac^1 PFpolyAnsatz[x,Exponent[poly,x]-1,a[log]]/poly,x];
];
];
ansatz=ansatz/.{a[0][0]->cII};

iis=Union[Cases[{ansatz,iis},PFII[__],Infinity]];
as=Union[Cases[{ansatz,iis[[All,1]]},a[_][__],Infinity]];
ansatzDerv=D[ansatz,x]/.sqrtDervRl;

eqs=out-ansatzDerv;
eqs=If[Head[eqs]===Plus,(#(poly^(-LO+1)))&/@eqs,eqs(poly^(-LO+1))];
eqs=PFApartSeries[eqs,{x,poly,order-LO},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];
eqs=CoefficientList[eqs,Sqrt[poly]];
eqs=CoefficientList[eqs,Join[iis,fromSqrts[[All,2]],{x}]];
eqs=CoefficientList[eqs,fromSqrts[[All,1]]];
(*Print[{ansatz,as,iis,eqs}/.{a->Global`a,log->Global`log}];*)
asol=Quiet[Solve[eqs==0,as],{Solve::svars}];
If[asol==={},Print["PFApartSeriesIntegrate unsuccessful: ",{in,{x,poly,order}}];Return[$Failed]];
(*Print[{eqs,ansatz,asol,LO}/.{a->Global`a,log->Global`log}];*)
out=ansatz/.asol[[1]];

(*eqs=Coefficient[out,Log[poly]];*)
iis=Union[Cases[{out},PFII[__],Infinity]];
If[MemberQ[iis,cpsi[_][__]|G[_],Infinity],
out=out/.{PFII[a_,b_]:>PFII[Expand[a],b]}/.{PFII[a_Plus,b_]:>(PFII[#,b]&/@a)};
iis=Union[Cases[{out},PFII[__],Infinity]];
];
iisRl=Table[temp=PFFactorList[iis[[ii1,1]]];
(*consts=Select[temp,Intersection[Variables[#],Variables[iis[[ii1,2]]]]==={}&];*)
consts=Select[temp,FreeQ[{#},Alternatives@@Variables[{iis[[ii1,2]]}]]&];
temp=Times@@Power@@@Complement[temp,consts];
consts=Times@@Power@@@consts;
consts PFII[temp,iis[[ii1,2]]]
,{ii1,Length[iis]}];
iisRl=Thread[iis->iisRl];
out=out/.iisRl;
iis=Union[Cases[{out},PFII[__],Infinity]];
eqs=Table[Coefficient[out,ii1,ii2],{ii1,iis},{ii2,Exponent[out,ii1]}];
eqs=eqs//Together//Cancel//Numerator;
eqs=CoefficientList[eqs,Join[fromSqrts[[All,2]],{x}]];
asol=Quiet[Solve[eqs==0,as],{Solve::svars}]//Flatten;
out=out/.asol;

c0=PFApartSeriesCoefficient[out,{x,poly,0},Sequence@@FilterRules[opt,Options[PFApartSeriesCoefficient]]];
(*c0Vars=Complement[Variables[c0],as];*)
c0Vars=Join[Union[Cases[{c0},PFII[__],Infinity]],{x}];
c0Vars={CoefficientList[c0,c0Vars]}//Flatten//Union;
Do[asol=Quiet[Solve[c0Vars[[ii1]]==0,Append[as,dummy]],{Solve::svars}]//Flatten;
{c0Vars,c0,out}={c0Vars,c0,out}/.asol;
,{ii1,Length[c0Vars]}];

(*c0=c0/.{PFII[__]->0,Log[_]->0,sqrt[_][__]->0,x->0};
If[MemberQ[{c0},x,Infinity],Print["c0 error: ",c0]];
out=out-c0;*)

out=out/.{a[_][__]->0};
If[(order>=0)&&FreeQ[{out},cII,Infinity],Print["error: no integration constant left: ", {in,x,polyIn,order}]];
(*out=out/.{cII->0};*)
out=out/.{cII->cII0};
If[Head[out]===Plus,out=Cancel[Together[#]]&/@out];
out
];


(* ::Input::Initialization:: *)
Options[PFApartSeriesIntegrateOld]:=DeleteDuplicates[Join[{},Options[PFApartSeries]]];


(* ::Input::Initialization:: *)
PFApartSeriesIntegrateOld[in_List,{x_,poly_,order_},opt:OptionsPattern[]]:=PFApartSeriesIntegrateOld[#,{x,poly,order},opt]&/@in;


(* ::Input::Initialization:: *)
PFApartSeriesIntegrateOld[in_,{x_,polyIn_,order_},OptionsPattern[]]:=Module[{opt,out,poly,denPos,fromSqrts,distributeQ,coeffQ,a,as,rS,polySings,logs,asol,ii1,ii2,logtst,temp,c0,sqrtRedRl,sqrtDervRl,sqrtFac,sqrtFacDerv,polySqrts,toSqrts},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFApartSeriesIntegrateOld];
fromSqrts=OptionValue["SquareRoots"];
distributeQ=OptionValue["Distribute"];
coeffQ=OptionValue["SeriesCoefficient"];
poly=polyIn;
out=in;
fromSqrts=Select[fromSqrts,MemberQ[{out},#[[1]],Infinity]&];
sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
toSqrts=RuleDelayed@@@Table[(fromSqrts[[ii1,2]]^2)^a_Rational->fromSqrts[[ii1,1]](fromSqrts[[ii1,2]]^2)^(a-1/2),{ii1,Length[fromSqrts]}];

poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;

out=PFApartSeries[out,{x,poly,order-1},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];
If[PossibleZeroQ[out],Return[out]];
out=out+(Times@@fromSqrts[[All,1]])PFpolyAnsatz[x,Exponent[poly,x]-1,a] poly^order;
as=Union[Cases[{out},a[_],Infinity]];
(*polySqrts=Select[fromSqrts,#[[2,1]]===poly&];
fromSqrts=Complement[fromSqrts,polySqrts];*)

(*If[fromSqrts=!={},
sqrtFac=Times@@fromSqrts[[All,1]];
sqrtFacDerv=D[sqrtFac,x]/.sqrtDervRl;
out=out/.Thread[fromSqrts[[All,1]]->1];
out=PFApartSeriesIntegrate[out,{x,poly,order},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeriesIntegrate]]];
test=PFApartSeries[out,x->poly,"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];
Print[test];
out=out sqrtFac-PFApartSeriesIntegrate[out sqrtFacDerv,{x,poly,order},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeriesIntegrate]]];
Return[out];
];*)
out=Integrate[out/.fromSqrts,x]/.toSqrts/.sqrtRedRl;
out=out+a[-1];
as=Join[as,{a[-1]}];
out=PFApartSeries[out,{x,poly,order},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];
out=out/.logFactorRl;
out=out/.{RootSum[a_,Function[b_]]:>rS[a,b]}
//.{a_. rS[b_,c_]+d_. rS[b_,e_]:>rS[b,FullSimplify[a c+d e]]}
/.{rS[a_,b_]:>RootSum[a,Function[b]]};

polySings=Solve[poly==0,x][[All,1,2]]//Factor;
logs=Union[Cases[{out},Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logs=Select[logs,MemberQ[{#},x,Infinity]&];
logs=Complement[logs,{Log[x-#1]}];
(*For now: try to remove all logs that have singularities different from the ones in poly*)
logs=Complement[logs,{Log[poly]}];
logtst=Table[temp=Union[Cases[{TrigToExp[Normal[logs[[ii1]]]]}/.logFactorRl,Log[_],Infinity]];
temp=Solve[#[[1]]==0,x][[All,1,2]]&/@temp//Factor;
MemberQ[temp,{}]||(Complement[Flatten[temp],polySings]=!={})
(*Intersection[temp//Flatten,polySings]==={}*)
,{ii1,Length[logs]}];
logs=Pick[logs,logtst];
out=out/.Thread[logs->(TrigToExp[Normal[logs]]/.logFactorRl)];
out=PFApartSeries[out,{x,poly,order},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];
logs=Union[Cases[{out},Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logs=Select[logs,MemberQ[{#},x,Infinity]&];
logs=Complement[logs,{Log[x-#1]}];
logs=Complement[logs,{Log[poly]}];
logtst=Table[temp=Union[Cases[{TrigToExp[Normal[logs[[ii1]]]]}/.logFactorRl,Log[_],Infinity]];
temp=Solve[#[[1]]==0,x][[All,1,2]]&/@temp//Factor;
MemberQ[temp,{}]||(Complement[Flatten[temp],polySings]=!={})
(*Intersection[temp//Flatten,polySings]==={}*)
,{ii1,Length[logs]}];
logs=Pick[logs,logtst];Print[logs];
Return[{logs,out,as}/.a->Global`a];

If[logs=!={},
asol=Table[Coefficient[out,logs[[ii1]],ii2],{ii1,Length[logs]},{ii2,Max[Exponent[out,logs[[ii1]]]]}];
asol=CoefficientList[asol,x];
asol=Union[Flatten[asol]];
(*If[asol==={},Print["error log-asol 1: ",logs]];*)
asol=Quiet[Solve[asol==0,as],{Solve::svars}];
asol=asol//Flatten;Print[asol];
(*If[asol=!={},
v2=v2/.asol[[1]];
(*Print["error log-asol 2: ",logs];*)
];
v2=v2/.{a[_][_]->0};*)
out=out/.asol;
out=PFApartSeries[out,{x,poly,order},"SeriesCoefficient"->False,Sequence@@FilterRules[opt,Options[PFApartSeries]]];

logs=Union[Cases[{out},Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_],Infinity]|PFII[__]];
logs=Select[logs,MemberQ[{#},x,Infinity]&];
logs=Complement[logs,{Log[x-#1]}];
logs=Complement[logs,{Log[poly]}];
logtst=Table[temp=Union[Cases[{TrigToExp[Normal[logs[[ii1]]]]}/.logFactorRl,Log[_],Infinity]];
temp=Solve[#[[1]]==0,x][[All,1,2]]&/@temp//Flatten//Factor;
Intersection[temp,polySings]==={}
,{ii1,Length[logs]}];
logs=Pick[logs,logtst];
If[logs=!={},Print["error log-asol 2: ",logs]];
];
(*c0=PFApartSeries[v2-PFApartSeries[v2,{x,poly,-1/2}],{x,poly,0}];*)
(*c0=PFApartSeriesCoefficient[v2,{x,poly,0}];*)
c0=PFApartSeriesCoefficient[out,{x,poly,0},Sequence@@FilterRules[opt,Options[PFApartSeriesCoefficient]]];
c0=c0/.{Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__]->0};
asol=CoefficientList[c0,Join[fromSqrts[[All,1]],{x}]];
asol=Quiet[Solve[asol==0,as],{Solve::svars}];
If[asol==={},
Print["cannot normalize bc"],asol=asol[[1]]];
out=out/.asol/.{a[_][_]->0};
If[coeffQ,out=PFApartSeriesCoefficient[out,{x,poly,order},Sequence@@FilterRules[opt,Options[PFApartSeriesCoefficient]]]];

out
];


(* ::Subsection::Closed:: *)
(*1.1.18 PFReduceCoeffDEs*)


(* ::Input::Initialization:: *)
PFReduceCoeffDEs[eqsIn_,as_,x_]:=Module[{sola,eqs,temp,tempD,asD,asaD,tempS,tempSD},
eqs=eqsIn;
asD=D[as,x];
asaD=Join[as,asD];
eqs=Collect[eqs,Alternatives@@asaD,Cancel[Together[#]]&];
eqs=Union[DeleteCases[eqs,0]];
sola={};
Catch[Do[
(*tempD=Quiet[Solve[eqs==0,asaD],{Solve::svars}];*)
If[AnyTrue[eqs,FreeQ[{#},Alternatives@@asaD,Infinity]&],
tempD=FFImpossible;
,
tempD=FFSparseSolve[Thread[eqs==0],asaD//Reverse];
];
If[(tempD==={})||(tempD===FFImpossible),
sola={};eqs={False};Break[];
];
tempD=tempD//Flatten;
temp=Select[tempD,FreeQ[{#[[2]]},Alternatives@@asD,Infinity]&];
tempS=Select[temp,MemberQ[as,#[[1]]]&];
If[tempS==={},
Break[]
];
tempSD=D[tempS,x];
(*Print["1: ",{tempD,temp,tempS,tempSD}];*)
{tempD,tempS,tempSD}=Union/@Collect[{tempD,tempS,tempSD},Alternatives@@asaD,Cancel[Together[#]]&];
tempD=Complement[tempD,tempS];

sola=Join[sola,tempS];
sola[[All,2]]=sola[[All,2]]//.sola;
sola=Union[Collect[sola,Alternatives@@asaD,Cancel[Together[#]]&]];
If[!DuplicateFreeQ[sola[[All,1]]],Print["error dup ",GatherBy[sola,#[[1]]&]]];

eqs=tempD[[All,1]]-tempD[[All,2]];
(*tempD=GatherBy[tempD,#[[1]]&];
tempD=Tuples[tempD];*)
eqs=eqs/.tempSD//Flatten;
eqs=Union[Collect[eqs,Alternatives@@asaD,Cancel[Together[#]]&]];
eqs=DeleteCases[eqs,0];
If[eqs==={},Break[]];
,Length[as]+Length[eqs]]];

{sola,eqs}
];


(* ::Subsection::Closed:: *)
(*1.1.19 MonitorDump, ProgressBar*)


(* ::Input::Initialization:: *)
MonitorDump[expr_,_]:=expr;


(* ::Input::Initialization:: *)
ProgressBar[ii1_,n_]:=Overlay[{ProgressIndicator[ii1,{1,n}],Style[ToString[ii1]<>"/"<>ToString[n],Black]},Alignment->Center];


(* ::Subsection::Closed:: *)
(*1.1.20 PFSeriesDerv & PFSeriesCollect*)


(* ::Input::Initialization:: *)
PFSeriesDerv[in_List|in_Rule,x_]:=PFSeriesDerv[#,x]&/@in;


(* ::Input::Initialization:: *)
PFSeriesDerv[in_SeriesData,x_]:=
Module[{out,infSign},
infSign=If[in[[2]]===\[Infinity],-1,1];
out=Normal[in];
out=If[Head[out]===Plus,List@@out,{out}];
out=Collect[out,Log[_],Cancel[Together[#]]&];
out=If[Head[#]===Plus,List@@#,{#}]&/@out;
out=out//Flatten;
out=D[out,x];
out=Collect[out,Log[_],Cancel[Together[#]]&];
out=Series[out,{in[[1]],in[[2]],Ceiling[in[[5]]/in[[6]]-infSign-1/in[[6]]]}];
out=Total[out];
If[Head[out]=!=SeriesData,
out=SeriesData[in[[1]],in[[2]],{out},0,in[[5]]-infSign in[[6]],in[[6]]];
,
out[[5]]=in[[5]]-infSign in[[6]];
];
out];


(* ::Input::Initialization:: *)
PFSeriesDerv[in_:Except[_List|_Rule|_SeriesData],x_]:=D[in,x];


(* ::Input::Initialization:: *)
PFSeriesCollect[in_List|in_Rule,pattern_,f_]:=PFSeriesCollect[#,pattern,f]&/@in;


(* ::Input::Initialization:: *)
PFSeriesCollect[in_SeriesData, pattern_, f_]:=
Module[{out,LTC},
out=in;
LTC=Collect[out[[3]],pattern,f];
out[[3]]=LTC;
out];


(* ::Input::Initialization:: *)
PFSeriesCollect[in_:Except[_List|_Rule|_SeriesData],pattern_,f_]:=in;


(* ::Input::Initialization:: *)
(*PFSeriesCollect[in_:Except[_List|_Rule|_SeriesData],pattern_,f_]:=Collect[in,pattern,f];*)


(* ::Section:: *)
(*1.2 Functions from INITIAL*)


(* ::Subsection::Closed:: *)
(*1.1.1 PFpsiStep*)


(* ::Input::Initialization:: *)
Options[PFpsiStep]:={"DerivativeRules"->{},Method->Automatic};
PFpsiStep[startA_,stepA_,xv_,OptionsPattern[]]:=Module[{opt,sz,outA,Dreps},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFpsiStep];
(*testing some things*)

If[!SquareMatrixQ[startA],Message[PFc::badmatrix1];Return[$Failed]];

sz=Length[startA];

If[Dimensions[stepA]=!={sz},Message[PFc::badlist];Return[$Failed]];
Dreps=Flatten[{OptionValue["DerivativeRules"]}];

(*graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[startA]];
If[Length[graphvars]<1,Message[PFc::badvars];Return[$Failed]];*)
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
Options[PFFFpsiStep]:=Join[{"DerivativeRules"->{},"MaxSingularPoints"->Automatic,"MaxDegree"->1000,"MaxPrimes"->150,"NThreads"->Automatic}];
PFFFpsiStep[startAIn_,stepAIn_,xv_,OptionsPattern[]]:=Module[{outA,pA,qA,psiGraph,input,starANode,stepANode,derNode1,derNode2,graphvars,mulNode,addNode,sz,startA,stepA,
der1,der2,time,derNode21,derNode22,derNode23,opt,Dreps},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFFpsiStep];
(*testing some things*)

If[!SquareMatrixQ[startAIn],Message[PFc::badmatrix1];Return[$Failed]];

sz=Length[startAIn];

If[Dimensions[stepAIn]=!={sz},Message[PFc::badlist];Return[$Failed]];

Dreps=Flatten[{OptionValue["DerivativeRules"]}];

(*graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[startAIn]];*)
graphvars=Variables[startAIn];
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
PFpsiCalc[Am_,xv_,OptionsPattern[]]:=Module[{Aco,sz,psi1,time,graphvars,i,opt,FFQ,nthreads,tr,sqrRtRls,sqrRts,dervRls,sqrRtDRls,a,verb,monitorF},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFpsiCalc];

tr=OptionValue["TakeRow"];
verb=OptionValue["Verbose"];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];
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
(*graphvars=OptionValue["Variables"];
If[graphvars===Automatic,graphvars=Variables[Am]];*)
graphvars=Variables[Am];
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
MessagePrintTime[verb>1,"   Computing psi-Matrix"];
Aco[1]=Am[[tr]]//Together;
Catch[
monitorF[
Do[
If[FFQ,
Aco[i]=PFFFpsiStep[Am,Aco[i-1],xv,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFFFpsiStep]],"DerivativeRules"->_],{"DerivativeRules"->dervRls}]],
Aco[i]=PFpsiStep[Am,Aco[i-1],xv,Sequence@@Join[DeleteCases[FilterRules[opt,Options[PFpsiStep]],"DerivativeRules"->_],{"DerivativeRules"->dervRls}]];
];
If[Aco[i]===$Failed,Throw[Return[$Failed]]];
Aco[i]=Aco[i]/.sqrRtRls;
,{i,2,sz}];
,ProgressBar[i,sz]];
];
(*Assembling the result*)
psi1=Table[Aco[i],{i,sz}];
TimePrint[verb>1,"   "];

psi1];


(* ::Subsection::Closed:: *)
(*1.1.4 PFdenominators & PFFactorList*)


(* ::Input::Initialization:: *)
PFFactorList[in_]:=Module[{out,temp},
out=FactorList[in];
out=Table[If[Head[out[[ii1,1]]]===Power,
{out[[ii1,1,1]],out[[ii1,1,2]]out[[ii1,2]]},
out[[ii1]]
]
,{ii1,Length[out]}];
out=Table[temp=FactorList[out[[ii1,1]]];
temp[[All,2]]=temp[[All,2]]out[[ii1,2]];
temp
,{ii1,Length[out]}];
out=Flatten[out,1];
out=GatherBy[out,#[[1]]&];
out={#[[1,1]],Total[#[[All,2]]]}&/@out;
out=DeleteCases[out,{1,_}|{-1,_?EvenQ}]//Sort;
out=Replace[#,{{1,_Integer}->{1,1},{-1,_?OddQ}->{-1,1}}]&/@out;
out
];


(* ::Input::Initialization:: *)
PFgetDenomFacs[in_List]:=PFgetDenomFacs/@in;
PFgetDenomFacs[in_Plus]:=PFgetDenomFacs/@(List@@in);
PFgetDenomFacs[in:Except[_List|_Plus]]:=Union[PFFactorList[Denominator[in]][[All,1]]];


(* ::Input::Initialization:: *)
PFdenominators[amatrix_]:=Select[Union[Flatten[PFgetDenomFacs[amatrix]]],Variables[#]=!={}&];
(*PFdenominators[amatrix_,xv_]:=Factor[#/CoefficientList[#,xv][[-1]]]&/@Select[PFdenominators[amatrix],MemberQ[{#},xv,Infinity]&];*)
PFdenominators[amatrix_,xv_List]:=Select[PFdenominators[amatrix],MemberQ[{#},Alternatives@@xv,Infinity]&];
PFdenominators[amatrix_,xv_]:=Select[PFdenominators[amatrix],MemberQ[{#},xv,Infinity]&];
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
If[comp===$Failed,Return[$Failed]];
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
Options[PFDFactor]:={"Debug"->False,"Executable"->"maple","InputFile"->"dfactortempin.txt","OutputFile"->"dfactortempout.txt"};
PFDFactor[bs_,x_,OptionsPattern[]]:=Module[{string,st,out,DF,ii,infile,outfile},
infile=OptionValue["InputFile"];
outfile=OptionValue["OutputFile"];
(*Print[Length[bs]];*)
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
mploutput := convert(mploutput, radical);
save mploutput, \""<>outfile<>"\":
";
st=OpenWrite[infile];
WriteString[st,string];
Close[st];
Run[OptionValue["Executable"]<>" "<>infile];
out=PFmapleRead[outfile];
If[out===$Failed,Return[$Failed]];
out=CoefficientList[#,DF]&/@out;
If[!OptionValue["Debug"],
DeleteFile[{infile,outfile}];
];
out];


(* ::Subsection::Closed:: *)
(*2.2.3 PFThiele*)


(* ::Input::Initialization:: *)
Options[PFThiele]:={};


(* ::Input::Initialization:: *)
PFThiele[points_, evaluations_, x_,OptionsPattern[]] := Module[{opt,n,as,ii1,ii2,ii3,atemp,out}, 
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFThiele];
n = Length[points];
as = ConstantArray[0,n];
Catch[
Do[
atemp = evaluations[[ii1]];
Do[
If[atemp == as[[ii2]],

 n = ii1 - 1;
out = as[[n]];
Do[
out = as[[ii3]] + (x-points[[ii3]])/out;
,{ii3,n-1,1,-1}];
 out = out // Together//Cancel;
Throw[Return[out]];

];

atemp =(points[[ii1]] - points[[ii2]])/(atemp - as[[ii2]]);
,{ii2,1,ii1-1}];
 as[[ii1]] = atemp;
,{ii1,n}];
];

Return[PFMorePoints];
]


(* ::Subsection::Closed:: *)
(*2.2.4 PFFormatThieleEvaluations*)


(* ::Input::Initialization:: *)
Options[PFFormatThieleEvaluations]:={};


(* ::Input::Initialization:: *)
PFFormatThieleEvaluations[pointsIn_, evaluationsIn_,OptionsPattern[]]:=Module[{opt,vars,ordersD,ordersDU,keepPosD,ordersN,ordersNU,keepPosN,keepPos,points,evaluations,nums,den,csN,csD},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFormatThieleEvaluations];
points=pointsIn;
evaluations=evaluationsIn//Together//Cancel;
nums=Numerator[evaluations];
den=Denominator[evaluations];
vars=Variables[evaluations];

csD=SortBy[CoefficientRules[#,vars],First]&/@den;
ordersD=csD[[All,All,1]];
ordersDU=Flatten[ordersD,1]//Union;
keepPosD=Position[(#===ordersDU)&/@ordersD,True][[All,1]];
csN=SortBy[CoefficientRules[#,vars],First]&/@nums;
ordersN=csN[[All,All,1]];
ordersNU=Flatten[ordersN,1]//Union;
keepPosN=Position[(#===ordersNU)&/@ordersN,True][[All,1]];

keepPos=Intersection[keepPosN,keepPosD];
If[keepPos==={},Print["error keepPos"]];
points=points[[keepPos]];
csD=csD[[keepPos,All,2]]//Transpose;
csN=csN[[keepPos,All,2]]//Transpose;
csN=#/csD[[1]]&/@csN;
csD=#/csD[[1]]&/@csD;

{vars,{ordersNU,ordersDU},{csN,csD},keepPos}
]


(* ::Subsection::Closed:: *)
(*2.2.5 PFThieleAtFunction*)


(* ::Input::Initialization:: *)
Options[PFThieleAtFunction]:=DeleteDuplicates[Join[{},Options[PFThiele]]];


(* ::Input::Initialization:: *)
PFThieleAtFunction[pointsIn_, evaluations_, x_,OptionsPattern[]]:=Module[{n,opt,vars,ordersNU,ordersDU,ii1,csN,csD,keepPos,points,recN,recD,out,num,den,temp,helperF,thieleFormat,formattedEvals,allEvals,outList},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFThieleAtFunction];
points=pointsIn;
n=Length[points];

helperF[in_]:=helperF[#]&/@Transpose[in]/;(Head[in[[1]]]===List);
helperF[in_]:=thieleFormat@@PFFormatThieleEvaluations[points,in,Sequence@@FilterRules[opt,Options[PFFormatThieleEvaluations]]]/;(Head[in[[1]]]=!=List);

formattedEvals=helperF[evaluations];

allEvals=Union[Cases[{formattedEvals},thieleFormat[__],Infinity]];

keepPos=Intersection@@allEvals[[All,-1]];

If[keepPos=!=Range[n],Print["removed ",n-Length[keepPos]," points",keepPos,n]];
If[keepPos=!=Range[n],Return[$keep@@keepPos]];
(*points=points[[keepPos]];*)

outList=Catch[Table[
{vars,{ordersNU,ordersDU},{csN,csD},keepPos}=List@@eval;
recN=Table[temp=PFThiele[points,csN[[ii1]],x,Sequence@@FilterRules[opt,Options[PFThiele]]];
If[temp===PFMorePoints,Throw[Return[PFMorePoints]]];
temp
,{ii1,Length[csN]}];
recD=Table[temp=PFThiele[points,csD[[ii1]],x,Sequence@@FilterRules[opt,Options[PFThiele]]];
If[temp===PFMorePoints,Throw[Return[PFMorePoints]]];
temp
,{ii1,Length[csD]}];

num=(Times@@(vars^#))&/@ordersNU;
den=(Times@@(vars^#))&/@ordersDU;
num=num . recN;
den=den . recD;

out=num/den//Together//Cancel;
out
,{eval,allEvals}]];

out=formattedEvals/.Thread[allEvals->outList];
out
]


(* ::Subsection::Closed:: *)
(*2.2.6 PFThieleEvaluate*)


(* ::Input::Initialization:: *)
Options[PFThieleEvaluate]:=DeleteDuplicates[Join[{"NumberOfPoints"->Automatic,"EarlyStopCondition"->None,"MaxPoints"->1000,"Verbose"->1},Options[PFThieleAtFunction]]];


(* ::Input::Initialization:: *)
PFThieleEvaluate[function_,ratfun_,vars_,OptionsPattern[]]:=Module[{maxPoints,othervars,vartorec,points,nextPoints,evaluations,rec,currentEval,nrPoints,nrPointsIn,temp,nextEvaluations,monitorF,repN,ii1,earlyStopF,verb},
nrPointsIn=OptionValue["NumberOfPoints"];
earlyStopF=OptionValue["EarlyStopCondition"];
maxPoints=OptionValue["MaxPoints"];
verb=OptionValue["Verbose"];
If[(nrPointsIn=!=Automatic)&&(Length[vars]=!=Length[nrPointsIn]),Print["error"];Return[$Failed]];
If[vars==={},
(*Print[vars,", ",nrPointsIn,", ",0];*)
(*Pause[0.01];*)
++$PFcountVar;
currentEval=function[ratfun];
(*Print["currentEval: ",currentEval];*)
If[currentEval===$Failed,Return[$Failed]];
Return[{currentEval,nrPointsIn}];
];
nrPoints=nrPointsIn;
If[nrPoints===Automatic,
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];
$PFcountVar=0;
repN=Thread[vars->(100Range[Length[vars]])];

If[earlyStopF=!=None,
Label["new"];
Quiet[Check[
currentEval=ratfun/.repN//Together//Cancel;
,
repN[[All,2]]=repN[[All,2]]+1;
Goto["new"];
,{Power::infy}],{Power::infy}];
currentEval=function[currentEval];
If[currentEval===$Failed,Return[$Failed]];
If[earlyStopF[currentEval],Return[{{ratfun},nrPoints}]];
];

nrPoints=Catch[Table[
Label["new"];
Quiet[Check[
currentEval=ratfun/.Drop[repN,{ii1}]//Together//Cancel;
,
repN[[All,2]]=repN[[All,2]]+1;
Goto["new"];
,{Power::infy}],{Power::infy}];
temp=PFThieleEvaluate[function,currentEval,{vars[[ii1]]},"NumberOfPoints"->{1}];
(*Print["temp1: ",temp];*)
If[temp===$Failed,Throw[Return[$Failed]]];
temp[[2,1]]
,{ii1,Length[vars]}]];
$PFcountVar=0;
,
monitorF=MonitorDump;
];
vartorec=vars[[1]];
othervars=vars//Rest;
points={};
evaluations={};
nextPoints=(100*Length[vars])+Range[nrPoints[[1]]];
rec=$Failed;
monitorF[
Catch[Do[
nextEvaluations=Table[
Label["new"];
Quiet[Check[
currentEval=ratfun/.{vartorec->nextPoints[[ii1]]}//Together//Cancel;
,
nextPoints[[ii1]]=Max[nextPoints]+1;
Goto["new"];
,{Power::infy}],{Power::infy}];
temp=PFThieleEvaluate[function,currentEval,othervars,"NumberOfPoints"->nrPoints[[2;;-1]]];
(*Print["temp2: ",temp];*)
If[temp===$Failed,Throw[Return[$Failed]]];
{currentEval,nrPoints[[2;;-1]]}=temp;
currentEval
,{ii1,Length[nextPoints]}];
evaluations=Join[evaluations,nextEvaluations];
points=Join[points,nextPoints];
rec=PFThieleAtFunction[points,evaluations,vartorec,"Verbose"->0];
If[Head[rec]===$keep,
points=points[[List@@rec]];
,
If[rec=!=PFMorePoints,Break[]];
];
nextPoints={points[[-1]]+1};
,maxPoints]];
,ProgressBar[$PFcountVar,Times@@nrPoints]];
nrPoints[[1]]=Length[points];
(*If[Length[points]=!=nrPointsIn,Print[vars,", ",nrPointsIn,", ",nrPoints]];*)
{rec,nrPoints}
];


(* ::Chapter:: *)
(*3 Diagonal blocks*)


(* ::Section:: *)
(*3.1 Removing poles in eps*)


(* ::Subsection::Closed:: *)
(*3.1.1 PFRescalePoles*)


(* ::Input::Initialization:: *)
Options[PFRescalePoles]:={};
PFRescalePoles[Atstx_,ep_,OptionsPattern[]]:=Module[{opt,nn,los,e,es,es1,Tdiag,losSc,sol},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFRescalePoles];
nn=Length[Atstx];
los=PFSeriesLO[Atstx,{ep,ep}];
If[AllTrue[Flatten[los],NonNegative],Return[IdentityMatrix[nn]]];

es=Array[e,nn]/.{e[1]->0};
es1=es[[2;;-1]];

losSc=Table[los[[ii1,ii2]]-es[[ii1]]+es[[ii2]],{ii1,Length[los]},{ii2,Length[los[[ii1]]]}];

sol=FindInstance[Thread[Flatten[losSc]>=0],es1,Integers];
If[sol==={},Print["no solution for eps-rescaling"];Return[$Failed]];

Tdiag=DiagonalMatrix[ep^es]/.sol[[1]];
Tdiag
];


(* ::Section:: *)
(*3.2 Removing A0*)


(* ::Subsection::Closed:: *)
(*3.2.1 PFdecoupleFromPFFactor*)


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
basisJT=basisJT[[-1]]//Inverse//Together//Cancel;
basisJT
];


(* ::Subsection::Closed:: *)
(*3.2.2 PFdecoupleA0*)


(* ::Input::Initialization:: *)
Options[PFdecoupleA0]:=DeleteDuplicates[Join[{"FiniteFlow"->True,"PFDFactor"->True,"FunctionalReconstructDFactor"->True},DeleteCases[Join[Options[PFDFactor],Options[PFpsiCalc],Options[PFdecoupleFromPFFactor],Options[PFTransform]],("FiniteFlow"->_)]]];


(* ::Input::Initialization:: *)
PFdecoupleA0[A0_,x_List,OptionsPattern[]]:=Module[{opt,T0dec,A0dec,ii1,temp},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFdecoupleA0];
T0dec=PFdecoupleA0[A0[[1]],x[[1]],Sequence@@opt];
Do[temp=PFTransform[A0[[ii1]],T0dec,x[[ii1]],Sequence@@FilterRules[opt,Options[PFTransform]]];
temp=PFdecoupleA0[temp,x[[ii1]],Sequence@@opt];
T0dec=T0dec . temp//Together;
,{ii1,2,Length[x]}];
T0dec
];


(* ::Input::Initialization:: *)
PFdecoupleA0[A0_,x_Symbol,OptionsPattern[]]:=Module[{opt,out,inds,psiM,psiMDecoupleFull,ii1,r,indPos,psiMDecouple,A0psiDec,bs0,dfac,T0dec,A0dec,dfactorQ,othervars,thieleQ},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFdecoupleA0];
dfactorQ=OptionValue["PFDFactor"];
thieleQ=OptionValue["FunctionalReconstructDFactor"];
inds=BlockIndices[A0];
If[Length[inds]>1,
out=IdentityMatrix[Length[A0]];
Do[out[[inds[[ii1]],inds[[ii1]]]]=PFdecoupleA0[A0[[inds[[ii1]],inds[[ii1]]]],x,Sequence@@opt],{ii1,Length[inds]}];
Return[out];
];

If[A0[[1;;-2]]=!=IdentityMatrix[Length[A0]][[2;;-1]],

psiM=PFpsiCalc[A0,x,"FiniteFlow"->False,Sequence@@DeleteCases[FilterRules[opt,Options[PFpsiCalc]],("FiniteFlow"->_)]];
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
If[dfactorQ,
othervars=DeleteCases[Variables[bs0],x]//Sort;
If[(!thieleQ)||(othervars==={}),
dfac=PFDFactor[bs0,x,Sequence@@FilterRules[opt,Options[PFDFactor]]];
,
dfac=PFThieleEvaluate[PFDFactor[#,x,Sequence@@FilterRules[opt,Options[PFDFactor]]]&,bs0,othervars,"EarlyStopCondition"->((Length[#]==1)&)];
If[Head[dfac]==List&&Length[dfac]>1,dfac=dfac[[1]]];
];
If[(dfac==={})||(dfac===$Failed),Print["Factorization failed. Not factorizing!"];dfac={bs0}];
,
dfac={bs0}];
T0dec=PFdecoupleFromPFFactor[dfac,x,Sequence@@FilterRules[opt,Options[PFdecoupleFromPFFactor]]];
Return[T0dec];
];


(* ::Subsection::Closed:: *)
(*3.2.3 PFSolveDFactors*)


(* ::Input::Initialization:: *)
Options[PFSolveDFactors]:=DeleteDuplicates[Join[{"IterateBlocks"->True,"NormalizePsis"->True,"SquareRoots"->{},"DerivativeRules"->{},"LOInfo"->{{},{}}},Options[PFFindLO],Options[PFSemiSimple],Options[PFTransform]]];


(* ::Input::Initialization:: *)
PFSolveDFactors[A0_,x_List,OptionsPattern[]]:=Module[{opt,out,A0dec,ii1,temp,allsqrtsUnion,allpsisUnion},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSolveDFactors];
out=PFSolveDFactors[A0[[1]],x[[1]],Sequence@@opt];
{out,allsqrtsUnion,allpsisUnion}=out;

Do[temp=PFTransform[A0[[ii1]],out,x[[ii1]],Sequence@@FilterRules[opt,Options[PFTransform]]];
temp=PFSolveDFactors[temp,x[[ii1]],Sequence@@opt];
out=out . temp[[1]]//Together;
allsqrtsUnion=Join[allsqrtsUnion,temp[[2]]];
allpsisUnion=Join[allpsisUnion,temp[[3]]];
,{ii1,2,Length[x]}];
{out,allsqrtsUnion,allpsisUnion}
];


(* ::Input::Initialization:: *)
PFSolveDFactors[AIn_,x_Symbol,OptionsPattern[]]:=Module[{opt,A0,inds,out,nn,sqrts,fromSqrts,toSqrts,temp,bs,dervRl1,singsPF,LOList,Wss,GTsol1,ii1,allsqrts,allpsis,allsqrtsUnion,allWs,allpsisUnion,diffPower,bsNorm,maxDerv,
pos2,fromY1,dervPwr,toY1,y1dervRl,a,psiNormQ,checkNew,scaleFactor,TScale,A0new,T0decScale,dervRls,singsAll,LOListAll,psiNumbers,nonTrivPos,allOldPsiNumbers,psiNumbersNew,newPos,f},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSolveDFactors];
psiNormQ=OptionValue["NormalizePsis"];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
fromSqrts=OptionValue["SquareRoots"];
A0=AIn;
inds=A0//BlockIndices;
(*If[Length[inds]>1,*)
If[OptionValue["IterateBlocks"],
allpsis=allsqrts=allWs={};
Catch[Do[temp=PFSolveDFactors[A0[[inds[[ii1]],inds[[ii1]]]],x,"IterateBlocks"->False,Sequence@@DeleteCases[opt,("IterateBlocks"->_)]];
If[temp===$Failed,Throw[Return[$Failed]]];
allWs=Append[allWs,temp[[1]]];
allsqrts=Append[allsqrts,temp[[2]]];
allpsis=Append[allpsis,temp[[3]]];
,{ii1,Length[inds]}]];
allsqrtsUnion=allsqrts[[All,All,2]]//Flatten//Union;
allsqrtsUnion=Complement[allsqrtsUnion,fromSqrts[[All,2]]];
allsqrtsUnion=Thread[
Complement[Array[sqrt[#][x]&,Length[allsqrtsUnion]+Length[fromSqrts]],fromSqrts[[All,1]]][[1;;Length[allsqrtsUnion]]]->allsqrtsUnion];
allsqrtsUnion=Join[fromSqrts,allsqrtsUnion];

nonTrivPos=Position[(#=!={})&/@allpsis,True][[All,1]];
allpsis=allpsis[[nonTrivPos]];

psiNumbers=Table[temp=Select[dervRls,MemberQ[Flatten[allpsis[[ii1]]],(#/.{psi[_][a_]->psi[a]})]&];
If[temp=!={},temp=temp[[1,1,0,1,0,1]]];
temp
,{ii1,Length[allpsis]}];
newPos=Position[(#==={})&/@psiNumbers,True][[All,1]];

allpsisUnion=allpsis[[newPos]]//Union;
allOldPsiNumbers=Select[dervRls[[All,1]],MatchQ[#,\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "x", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&][[All,0,1,0,1]];
psiNumbersNew=Range[If[allOldPsiNumbers==={},0,Max[allOldPsiNumbers]]+Length[allpsisUnion]];
psiNumbersNew=Complement[psiNumbersNew,allOldPsiNumbers][[1;;Length[allpsisUnion]]];
psiNumbers[[newPos]]=Replace[allpsis[[newPos]],Thread[allpsisUnion->psiNumbersNew],1];

temp=psiNumbers;
psiNumbers=ConstantArray[0,Length[inds]];
psiNumbers[[nonTrivPos]]=temp;

Do[allpsisUnion[[ii1]]=allpsisUnion[[ii1]]/.{psi->psi[psiNumbersNew[[ii1]]],Y->Y[psiNumbersNew[[ii1]]]}
,{ii1,Length[psiNumbersNew]}];

out=IdentityMatrix[Length[A0]];
Do[out[[inds[[ii1]],inds[[ii1]]]]=allWs[[ii1]]/.
Thread[allsqrts[[ii1,All,1]]->(allsqrts[[ii1,All,2]]/.(Reverse/@allsqrtsUnion))]/.
{psi->psi[psiNumbers[[ii1]]],Y->Y[psiNumbers[[ii1]]]};
,{ii1,Length[inds]}];
(*allpsisUnion=Flatten[allpsis[[Union[allpsisUnion]]],1];*)
allpsisUnion=Flatten[allpsisUnion,1];
Return[{out,allsqrtsUnion,allpsisUnion}];
];

nn=Length[A0];
If[nn==1,
(*out=Integrate[A0,x]//Exp;*)
(*out={{DSolve[f'[x]==f[x]A0[[1,1]],f[x],x][[1,1,2]]/.{C[1]->1}}};*)
If[A0[[1,1]]===0,
out={{1}};
,
out=Integrate[A0[[1,1]],x];
out=out//TrigToExp;
out=Collect[out,{Log[_],RootSum[_,_]}];
out=If[Head[out]===Plus,List@@out,{out}];
out=out/.{a_. RootSum[b_,c_]:>{RootSum[b,c],a},a_. Log[b_]:>{b,a}};
If[!AllTrue[out,Head[#]===List&],Print["error list: ",A0[[1,1]]]];
out=out/.{RootSum[a_,Log[x-#1]&]:>a[x]};
out=out/.{Log[a_]:>a};
out=Times@@Power@@@out;
out={{out}}//Together//Cancel;
];
out=out/.{a_^b_Rational:>(temp=PFFactorList[a];
temp[[All,2]]=temp[[All,2]]b;Times@@Power@@@Select[temp,MemberQ[#,x,Infinity]&])};
(*Need to get rid of overall constants like I. This works because the sqrts are just solutions to a DE, so they don't care about overall factors*);
(*out=out/.{a_^b_Rational:>(temp=PFFactorList[a];
temp[[All,2]]=temp[[All,2]]b;Times@@Power@@@temp)};*)

sqrts=Union[Cases[out,_^_Rational,Infinity]][[All,1]];
sqrts=Select[Flatten[PFFactorList/@sqrts],MemberQ[{#},x,Infinity]&]//Union;
fromSqrts=Thread[Array[sqrt[#][x]&,Length[sqrts]]->Sqrt[sqrts]];
toSqrts=RuleDelayed@@@Table[sqrts[[ii1]]^a_Rational->sqrt[ii1][x]sqrts[[ii1]]^(a-1/2),{ii1,Length[sqrts]}];
out=out/.toSqrts;
Return[{out,fromSqrts,{}}];
];
checkNew=False;
Label["New Scale"];

If[A0[[1;;-2]]=!=IdentityMatrix[nn][[2;;-1]],
Print["Error: not in derivative basis"];
Return[$Failed]];

bs=A0[[-1]];
bs=Append[-bs,1];

singsPF=PFdenominators[bs,x];
singsPF=SortBy[singsPF,{Exponent[#,x],LeafCount[#]}&];
(*singsPF=Append[singsPF,\[Infinity]];*)
singsPF=Append[singsPF,DirectedInfinity[1]];
LOList=PFFindLO[bs,{x,singsPF},Sequence@@FilterRules[opt,Options[PFFindLO]]];
If[LOList===$Failed,Return[$Failed]];

(*normalizing*)
If[psiNormQ,
scaleFactor=Floor[Min/@LOList[[1;;-2]]];
scaleFactor=Times@@(singsPF[[1;;-2]]^scaleFactor);
If[scaleFactor=!=1,
If[checkNew,Print["error in scaling"];Return[$Failed]];
TScale=IdentityMatrix[nn];
TScale[[1,1]]=scaleFactor;
A0new=PFTransform[A0,TScale,x,Sequence@@FilterRules[opt,Options[PFTransform]]];
T0decScale=PFdecoupleA0[A0new,x,"PFDFactor"->False,Sequence@@FilterRules[opt,Options[PFdecoupleA0]]];
A0=PFTransform[A0new,T0decScale,x,Sequence@@FilterRules[opt,Options[PFTransform]]];
checkNew=True;
Goto["New Scale"];
];
];

dervRl1={\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "nn", "]"}], "[", 
RowBox[{"psi", "[", "1", "]"}], "]"}], "[", "x", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)->Factor[Sum[-bs[[ii1]]D[psi[1][x],{x,ii1-1}],{ii1,Length[bs]-1}]]};
Wss=PFSemiSimple[bs,x,{singsPF,LOList},Sequence@@FilterRules[opt,Options[PFSemiSimple]]];
If[Wss===$Failed,Return[$Failed]];
{Wss,GTsol1}=Wss;

If[checkNew,
Wss=TScale . T0decScale . Wss//Together//Cancel;
];
(*GTsol1=Cases[GTsol1,HoldPattern[Derivative[_][psi[_][_]][x]->_]];*)
dervRl1=Join[dervRl1,GTsol1];
dervRl1[[All,2]]=dervRl1[[All,2]]//.dervRl1//Factor;
(*maxDerv=Complement[Variables[Wss],{x}];*)
maxDerv=Union[Cases[Wss,psi[_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{"psi", "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\),Infinity]];
maxDerv=Complement[D[maxDerv,x],maxDerv];
dervRl1=Thread[maxDerv->Factor[maxDerv//.dervRl1]];

pos2=Position[dervRl1[[All,1,0,1,1]],2];
If[pos2=!={},
pos2=pos2[[1,1]];
fromY1={Y[1][x]->psi[1][x]^2 D[psi[2][x]/psi[1][x],x]}//Factor;
dervPwr=dervRl1[[pos2,1,0,0,1]];
Do[fromY1=Append[fromY1,D[fromY1[[-1]],x]//Factor],dervPwr-1];
toY1=Table[D[psi[2][x],{x,ii1}],{ii1,dervPwr}];
toY1=Solve[Equal@@@fromY1,toY1][[1]];
y1dervRl=Equal@@dervRl1[[pos2]]/.toY1;
y1dervRl=Solve[y1dervRl,\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", 
RowBox[{"dervPwr", "-", "1"}], "]"}], "[", 
RowBox[{"Y", "[", "1", "]"}], "]"}], "[", "x", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)][[1]];
dervRl1[[pos2]]=y1dervRl[[1]];
dervRl1[[All,2]]=dervRl1[[All,2]]//.dervRl1//Factor;
Wss=Wss/.toY1//Together//Cancel;
];

out={Wss,{},{{dervRl1,singsPF,{psi[1][x]->LOList}}}};
out=out/.{a_^b_Rational:>(temp=PFFactorList[a];
temp[[All,2]]=temp[[All,2]]b;Times@@Power@@@Select[temp,MemberQ[#,x,Infinity]&])};
(*out=out/.{a_^b_Rational:>(temp=PFFactorList[a];
temp[[All,2]]=temp[[All,2]]b;Times@@Power@@@temp)};*)

sqrts=Union[Cases[out,_^_Rational,Infinity]][[All,1]];
sqrts=Select[Flatten[PFFactorList/@sqrts],MemberQ[{#},x,Infinity]&]//Union;
fromSqrts=Thread[Array[sqrt[#][x]&,Length[sqrts]]->Sqrt[sqrts]];
toSqrts=RuleDelayed@@@Table[sqrts[[ii1]]^a_Rational->sqrt[ii1][x]sqrts[[ii1]]^(a-1/2),{ii1,Length[sqrts]}];
out=out/.toSqrts;
out[[2]]=fromSqrts;

Return[out];
];


(* ::Subsection::Closed:: *)
(*3.2.4 PFFuchsify0*)


(* ::Input::Initialization:: *)
Options[PFFuchsify0]:=DeleteDuplicates[DeleteCases[Join[{},Options[DefinePoleFreeG],Options[FindPrimitive],Options[PFTransform]],("ReturnRemainder"->_)]];
PFFuchsify0[A0_,x_,OptionsPattern[]]:=Module[{opt,singsAll,LOListAll,out,nn,Atemp,Ttemp,ii1,ii2,ind1,ind2,inds0,dervRls,fromSqrts,sqrtRedRl,Gcounter,tempI,dervRlG,sqrtsFac,expList,t,canGs,canGstemp,canGscurr,monitorF,verb},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFuchsify0];
{singsAll,LOListAll}=OptionValue["LOInfo"];
verb=OptionValue["Verbose"];
(*ansatzEK=OptionValue["Functions"];*)
dervRls=OptionValue["DerivativeRules"];
fromSqrts=OptionValue["SquareRoots"];
canGs=OptionValue["CanonicalGs"];
If[canGs===All,canGs=Union[Cases[{A0},G[_][__],Infinity]]];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];
sqrtRedRl={sqrt[n_][xs__]^a_:>sqrt[n][xs]^If[EvenQ[a],0,1] (sqrt[n][xs]/.fromSqrts)^(a-If[EvenQ[a],0,1])};
Gcounter=Integrate[dervRls[[All,1]],x];
Gcounter=Union[Cases[{canGs,A0,Gcounter},G[_][__],Infinity]];
If[Gcounter==={},Gcounter=1,Gcounter=Gcounter[[-1,0,1]]+1];
nn=Length[A0];
inds0=BlockIndices[A0]//Flatten;
Atemp=A0;
out=IdentityMatrix[nn];
Catch[
monitorF[
Do[
ind1=inds0[[ii1]];
monitorF[
Do[
ind2=inds0[[ii2]];
If[Atemp[[ind1,ind2]]=!=0,
Ttemp=IdentityMatrix[nn];
tempI=FindPrimitive[Atemp[[ind1,ind2]],x,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},"Verbose"->-1,"CanonicalGs"->canGs,Sequence@@DeleteCases[FilterRules[opt,Options[FindPrimitive]],("Functions"->_)|("DerivativeRules"->_)|("Verbose"->_)|("LOInfo"->_)]];
If[tempI===$Failed,
MessagePrint[True,"      Defining G["<>ToString[Gcounter]<>"] from element ",{ind1,ind2}];
(*Global`tstout={Atemp[[ind1,ind2]],dervRls,{singsAll,LOListAll},FilterRules[opt,Options[DefinePoleFreeG]]};*)
(*{dervRlG,tempI,sqrtsFac}=DefinePoleFreeG[Atemp[[ind1,ind2]],x,{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[DefinePoleFreeG]]]/.{G[0]->G[Gcounter]};*)
tempI=DefinePoleFreeG[Atemp[[ind1,ind2]],x,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[DefinePoleFreeG]]]/.{G[0]->G[Gcounter]};
If[tempI===$Failed,Throw[Return[$Failed]]];
{dervRlG,tempI,sqrtsFac,canGstemp}=tempI;
(*ansatzEK=Append[ansatzEK,G[Gcounter][x]];*)
dervRls=Join[dervRls,dervRlG];
canGs=Complement[Append[canGs,G[Gcounter][x]],canGstemp];
Gcounter=Gcounter+1;
];

Ttemp[[ind1,ind2]]=tempI;
out=out . Ttemp;
out=SquareRootToNumerator[out,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];
Atemp=PFTransform[Atemp,Ttemp,x,"DerivativeRules"->dervRls,Sequence@@DeleteCases[FilterRules[opt,Options[PFTransform]],("DerivativeRules"->_)]];
];
,{ii2,ii1-1,1,-1}];
,ProgressBar[ii1-ii2,ii1-1]]
,{ii1,nn}];
(*,ProgressBar[ii1(ii1-1)/2+ii1-ii2,nn (nn-1)/2]]*)
,ProgressBar[ii1,nn ]]
];
out=out//Together//Cancel;

{out,Atemp,dervRls,canGs}
];


(* ::Subsection::Closed:: *)
(*3.2.5 RemoveRestA0*)


(* ::Input::Initialization:: *)
Options[RemoveRestA0]:=DeleteDuplicates[Join[{"MaxIterations"->20},Options[PFFuchsify0],Options[PFWeightAlign]]];
RemoveRestA0[A_,x_,ep_,OptionsPattern[]]:=Module[{opt,out,nn,Atemp,TFuchs,Atemp0,fT,tst,Ttemp,nmax,verb,ii3,dervRls,ansatzFunctions,loopTest,fromSqrts,extraVars,canGs,elimVars,tep,tep2,fTT},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[RemoveRestA0];
nmax=OptionValue["MaxIterations"];
verb=OptionValue["Verbose"];
dervRls=OptionValue["DerivativeRules"];
(*ansatzFunctions=OptionValue["Functions"];*)
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
extraVars=OptionValue["ExtraVariables"];
canGs=OptionValue["CanonicalGs"];
If[canGs===All,canGs=Union[Cases[{A},G[_][__],Infinity]]];
loopTest={};
Atemp=A;

ansatzFunctions=PFFindFunctionsAndDerivatives[dervRls,x,Sequence@@FilterRules[opt,Options[PFFindFunctionsAndDerivatives]]];

nn=Length[Atemp];
out=IdentityMatrix[nn];
Catch[Do[
tst=Map[If[FreeQ[{#},ep,Infinity],0,#]&,Atemp,{2}];
tst=Series[tst,{ep,0,-1}]//Normal;
tst=AllTrue[Flatten[tst],PossibleZeroQ];
If[!tst,Print["Error: poles in ",ep];tst=True;Break[];Throw[Return[{out,$Failed}]]];
Atemp0=SeriesCoefficient[Atemp,{ep,0,0}];
tst=AllTrue[Flatten[Atemp0],PossibleZeroQ];
If[tst,Break[]];
MessagePrintTime[verb>0,"   Starting iteration ",ii3," "];
TFuchs=PFFuchsify0[Atemp0,x,"DerivativeRules"->dervRls,"CanonicalGs"->canGs,Sequence@@DeleteCases[FilterRules[opt,Options[PFFuchsify0]],("Functions"->_)|("DerivativeRules"->_)|("CanonicalGs"->_)]];
(*TFuchs=TFuchs//Factor;*)
If[TFuchs===$Failed,MessagePrint[verb>0,"Error: cannot Fuchsify"];Throw[Return[{out,$Failed}]]];
(*{TFuchs,Atemp0}=TFuchs;*)
{TFuchs,Atemp0,dervRls,canGs}=TFuchs;

elimVars=Join[{x},ansatzFunctions,canGs,fromSqrts[[All,1]]];
extraVars=Union[extraVars,Complement[Variables[Atemp0],elimVars]];

fT=PFWeightAlign[Atemp0,elimVars,ep,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFWeightAlign]],("ExtraVariables"->_)]];
If[fT===$Failed,Throw[Return[{out,$Failed}]]];

(*fT=PFWeightAlign[Atemp0,elimVars,1,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFWeightAlign]],("ExtraVariables"->_)]];
If[fT===$Failed,Throw[Return[{out,$Failed}]]];
Atemp0=Inverse[fT] . Atemp0 . fT//Factor;
fTT=PFWeightAlign[Atemp0//Transpose,elimVars,1,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFWeightAlign]],("ExtraVariables"->_)]];
If[fTT===$Failed,Throw[Return[{out,$Failed}]]];
fTT=fTT//Transpose//Inverse;
Atemp0=Inverse[fTT] . Atemp0 . fTT//Factor;

tep=(And@@@PossibleZeroQ/@Transpose[Atemp0])/.{False->ep,True->1}//DiagonalMatrix;
tep2=PFWeightAlign[Atemp0,elimVars,ep,"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFWeightAlign]],("ExtraVariables"->_)]];
If[tep=!=tep2,Print["error tep ",tep,tep2]];
fT=fT . fTT . tep;*)
Ttemp=TFuchs . fT//Together;
Atemp=PFTransform[Atemp,Ttemp,x,"DerivativeRules"->dervRls,Sequence@@DeleteCases[FilterRules[opt,Options[PFTransform]],("DerivativeRules"->_)]];
If[Atemp===$Failed,Throw[Return[{out,$Failed}]]];
(*Atemp=Inverse[Ttemp].(Atemp.Ttemp-(D[Ttemp,x]/.dervRl))//Together;*)
AppendTo[loopTest,Atemp];
If[!DuplicateFreeQ[loopTest],Print["Infinite loop. Try changing the first integral."];Throw[Return[{out,$Failed}]]];
out=out . Ttemp//Together//Cancel;
out=SquareRootToNumerator[out,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];
TimePrint[verb>0,"   "];
,{ii3,nmax}]];
(*TimePrint[verb>0];*)
If[!tst,Print["Warning: maximum iterations reached"]];
{out,Atemp,dervRls,canGs}
];


(* ::Subsection::Closed:: *)
(*3.2.6 PFWeightAlign*)


(* ::Input::Initialization:: *)
Options[PFWeightAlign]:=DeleteDuplicates[Join[{},Options[PFSampleSolve]]];
PFWeightAlign[Atemp0_,elimvarsIn_,ep_,OptionsPattern[]]:=Module[{opt,fs,f,nn,fsol,fT},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFWeightAlign];
nn=Length[Atemp0];
fs=Array[f,nn];
fsol=Atemp0(PolynomialLCM@@@Denominator[Atemp0]);
fsol=fsol//Cancel;
fsol=PFSampleSolve[fsol . fs,fs,elimvarsIn,Sequence@@FilterRules[opt,Options[PFSampleSolve]]];
If[fsol===$Failed,Throw[Return[$Failed]]];
fsol=fsol[[1]];
fT=fs/.Thread[fsol[[All,1]]->(ep^-1 (fsol[[All,1]]-fsol[[All,2]]))];
fT=CoefficientArrays[fT,fs][[2]]//Normal//Inverse//Together//Cancel;
fT
];


(* ::Section:: *)
(*3.3 Non-polylog functions*)


(* ::Subsection::Closed:: *)
(*3.3.1 PFFindLO*)


(* ::Input::Initialization:: *)
Options[PFFindLO]:=DeleteDuplicates[Join[{}]];
PFFindLO[bs1_,{x_,singsPFIn_},OptionsPattern[]]:=Module[{opt,LOList,temp,tempsing,dentst,c,ii1,ii2,toInfPF,f,y,a,LOinf,infPos,singsPF,poly},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFindLO];
singsPF=Flatten[{singsPFIn}];
infPos=Position[singsPF,\[Infinity]][[All,1]];
If[infPos==={},
infPos=False;
singsPF=singsPF;
,
infPos=infPos[[1]];
singsPF=Drop[singsPF,{infPos}];
];
singsPF=Table[poly=singsPF[[ii1]];
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
poly
,{ii1,Length[singsPF]}];

LOList=Table[
tempsing=singsPF[[ii2]];
temp=tempsing^c Table[D[tempsing^-c,{x,ii1-1}],{ii1,Length[bs1]}] . bs1//Together//Cancel;
dentst=PFFactorList[Denominator[temp]];
If[dentst[[Position[dentst[[All,1]],tempsing,1][[1,1]],2]]=!=(Length[bs1]-1),Print["error ",ii2]];
temp=PolynomialRemainder[Numerator[temp],tempsing,x];
Solve[CoefficientList[temp,x]==0,c][[All,1,2]]
,{ii2,Length[singsPF]}];

If[infPos=!=False,
toInfPF={f[y]};
Do[toInfPF=Append[toInfPF,D[1/y,y]^-1 D[toInfPF[[-1]],y]],Length[bs1]-1];
toInfPF=toInfPF . Array[a,Length[bs1]];
toInfPF=Coefficient[toInfPF,#]&/@Array[D[f[y],{y,#-1}]&,Length[bs1]];
toInfPF=toInfPF/.{a[b_]:>bs1[[b]]}/.{x->1/y};
toInfPF=toInfPF/toInfPF[[-1]]//Together//Cancel;

tempsing=y;
temp=tempsing^c Table[D[tempsing^-c,{y,ii1-1}],{ii1,Length[toInfPF]}] . toInfPF//Together//Cancel;
dentst=PFFactorList[Denominator[temp]];
If[dentst[[Position[dentst[[All,1]],tempsing,1][[1,1]],2]]=!=(Length[toInfPF]-1),Print["error ",ii2]];
temp=PolynomialRemainder[Numerator[temp],tempsing,y];
LOinf=Solve[CoefficientList[temp,y]==0,c][[All,1,2]];

LOList=Insert[LOList,LOinf,infPos];
];

LOList=-LOList//Together//Cancel;
If[!AllTrue[Flatten[LOList],Element[#,Reals]&],Print["indicials are not real numbers"];(*Return[$Failed]*)];
If[Head[singsPFIn]=!=List,LOList=LOList[[1]]];
LOList
];


(* ::Subsection::Closed:: *)
(*3.3.2 PFSemiSimple*)


(* ::Input::Initialization:: *)
Options[PFSemiSimple]:=DeleteDuplicates[Join[{},Options[FindGTSolution]]];
PFSemiSimple[bs1_,x_,{singsPF_,LOList_},OptionsPattern[]]:=Module[{opt,GTsol1,nt,WM,Wu,a,as,WssF,Wss},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSemiSimple];

nt=Length[bs1]-1;
GTsol1=FindGTSolution[bs1,x,{singsPF,LOList},Sequence@@FilterRules[opt,Options[FindGTSolution]]];
If[GTsol1===$Failed,Return[$Failed]];

WM=Array[psi[#][x]&,nt];
WM=Table[D[WM,{x,ii1-1}],{ii1,nt}];
Wu=Array[a,{nt,nt}]/.{a[b_,b_]:>1}/.{a[b_,c_]:>0/;(b>c)};
as=Union[Cases[Wu,a[_,_],Infinity]];
WssF=WM . Inverse[Wu]//Together//Cancel;
{Wu,WssF}={Wu,WssF}/.Solve[UpperTriangularize[WssF,1]==0,as][[1]];

Wss=WssF/.GTsol1//Simplify;
{Wss,GTsol1}
];


(* ::Subsection::Closed:: *)
(*3.3.3 FindGTSolution*)


(* ::Input::Initialization:: *)
Options[FindGTSolution]:=DeleteDuplicates[Join[{"SkipEllipticExpansion"->True}]];
FindGTSolution[bs1_,x_,{singsPFIn_,LOListIn_},OptionsPattern[]]:=Module[{opt,nt,WM,xorder,psiExp,f,tst,Sig,ii1,GTM,Z,expPoint,expStartOrder,a,ZAnsatz,as,eqsZ,sola,ZFix,GT,GTsol1,singsPF,LOList,infPos,LOinf,nzPos,sol,addDervs,exponents,ansatzOrder,solvars,extraTestOrder,ellSkip},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[FindGTSolution];
ellSkip=OptionValue["SkipEllipticExpansion"];

nt=Length[bs1]-1;
{singsPF,LOList}={singsPFIn,-LOListIn};
infPos=Position[singsPF,\[Infinity],1][[1,1]];
LOinf=LOList[[infPos]];
LOList=Drop[LOList,{infPos}];
singsPF=Drop[singsPF,{infPos}];

(*ZAnsatz=Table[singsPF[[ii1]]^(Ceiling[Max[-LOList[[ii1]]]]-1),{ii1,Length[singsPF]}];*)
(*exponents=Table[(nt-1)(Ceiling[Max[-LOList[[ii1]]]]-(nt-1)),{ii1,Length[singsPF]}];*)
(*exponents=Table[(nt-1)(Ceiling[Min[-LOList[[ii1]]]]-(nt-1)),{ii1,Length[singsPF]}];*)
(*exponents=Table[2(Ceiling[-Max[LOList[[ii1]]]]-(nt-1)),{ii1,Length[singsPF]}];*)
exponents=Table[Ceiling[-2(Max[LOList[[ii1]]]+(nt-1))],{ii1,Length[singsPF]}];
exponents=If[#>0,0,#]&/@exponents;
ZAnsatz=Table[singsPF[[ii1]]^exponents[[ii1]],{ii1,Length[singsPF]}];
(*ZAnsatz=Table[singsPF[[ii1]]^((nt-1)(Ceiling[-SortBy[LOList[[ii1]],Abs][[-1]]]-(nt-1))),{ii1,Length[singsPF]}];*)
ZAnsatz=Times@@ZAnsatz;
(*ansatzOrder=Series[ZAnsatz,{x,Infinity,0}][[4]]+Min[LOinf](nt-1)^2;*)
ansatzOrder=Series[ZAnsatz,{x,Infinity,0}][[4]]+Min[LOinf](nt-1)+1//Ceiling;
ZAnsatz=PFpolyAnsatz[x,ansatzOrder,a]ZAnsatz;

WM=Array[psi[#][x]&,nt];
WM=Table[D[WM,{x,ii1-1}],{ii1,nt}];
Sig=Reverse/@DiagonalMatrix[Table[(-1)^(ii1-1),{ii1,Length[WM]}]];
GTM=WM . Sig . Transpose[WM];

If[TrueQ[ellSkip]&&(Length[bs1]===3),
eqsZ=D[ZAnsatz,x];
eqsZ={eqsZ,bs1[[2]]ZAnsatz}//Together//Cancel;
eqsZ=eqsZ(PolynomialLCM@@Denominator[eqsZ]);
eqsZ=eqsZ//Total;
eqsZ=CoefficientList[eqsZ,x];
as=Union[Cases[{ZAnsatz},a[_],Infinity]];
sol=Quiet[Solve[eqsZ==0,as][[1]],{Solve::svars}];
ZFix=ZAnsatz/.sol//Together//Cancel;
as=Union[Cases[{ZFix},a[_],Infinity]];
sol=Solve[Series[ZFix,x->0][[3,1]]==1,as][[1]];
ZFix=ZFix/.sol;
ZFix={{0,ZFix},{-ZFix,0}};
,

(*expPoint=Position[Length/@Union/@LOList,1][[All,1]];
expPoint=Select[singsPF[[expPoint]],Exponent[#,x]==1&];*)
expPoint=Select[singsPF,Exponent[#,x]==1&];
expPoint=SortBy[expPoint,LeafCount][[1]];
expStartOrder=-LOList[[Position[singsPF,expPoint,{1}][[1,1]],1]];
expPoint=Solve[expPoint==0,x][[1,1,2]];

(*xorder=5;*)
xorder=ansatzOrder;
extraTestOrder=0;
(*extraTestOrder=-17;*)
(*extraTestOrder=-20;*)
(*psiExp=Sum[bs1[[ii1]]D[f[x],{x,ii1-1}],{ii1,Length[bs1]}];
psiExp=AsymptoticDSolveValue[psiExp==0,f[x],{x,expPoint,expStartOrder+xorder+1+Length[bs1]}]/.{C[a_]:>IdentityMatrix[Length[bs1]-1][[a]]};*)
psiExp=PFFrobeniusSolve[bs1,{x,expPoint,expStartOrder+xorder+nt+2+extraTestOrder}];
tst=Exponent[#,Log[x-expPoint]]&/@psiExp;
If[tst=!=(Range[Length[bs1]-1]-1),Print["error"]];
psiExp=Series[psiExp,{x,expPoint,expStartOrder+xorder+nt+1+extraTestOrder}];

psiExp=PFSeriesCollect[psiExp,Log[_],Cancel[Together[#]]&];

psiExp={psiExp};
Do[psiExp=Append[psiExp,D[psiExp[[-1]],x]],Length[bs1]-2];
(*Do[psiExp=Append[psiExp,PFSeriesDerv[psiExp[[-1]],x]],Length[bs1]-2];*)

psiExp=PFSeriesCollect[psiExp,Log[_],Cancel[Together[#]]&];
psiExp=Thread[Flatten[WM]->Flatten[psiExp]];

(*Z=GTM/.psiExp//Simplify;*)

Z=GTM/.psiExp;

Z=PFSeriesCollect[Z,Log[_],Cancel[Together[#]]&];

ZAnsatz=Table[If[PossibleZeroQ[Normal[Z[[ii1,ii2]]]],0,ZAnsatz/.{a->a[ii1,ii2]}],{ii1,Length[Z]},{ii2,Length[Z]}];
as=Union[Cases[{ZAnsatz},a[__][__],Infinity]];

(*eqsZ=Factor[ZAnsatz];*)
eqsZ=ZAnsatz//Together//Cancel;

(*Put[{eqsZ,Z},"eqsZ_test.m"];
Global`tstout={eqsZ,Z};
Return[{eqsZ,Z}];*)
eqsZ=Numerator[eqsZ]-(Denominator[eqsZ]Z);
eqsZ=If[Head[#]===SeriesData,#[[3]],#]&/@Flatten[eqsZ];
sola=Solve[eqsZ==0,as];
If[sola==={},Print["Cannot determine GT relations"];Return[$Failed]];
If[Complement[as,sola[[1,All,1]]]=!={},Print["GT relations not fully determined"];Return[$Failed]];
ZFix=ZAnsatz/.sola[[1]];
ZFix=ZFix//Together//Cancel;
(*Return[{ZFix,Z,ZAnsatz,psiExp,WM,sola,Sig,GTM}];*)

];

GT=GTM-ZFix;
(*Global`tstout2={Sig,ZFix};*)
(*GTsol1=Solve[GT==0,Derivative[1][psi[nt]][x]][[1]]//Factor;*)
GTsol1={};
Catch[Do[
nzPos=Position[Map[PossibleZeroQ,GT,{2}],False];
If[nzPos==={},Break[]];
solvars=Intersection[Variables[GT[[Sequence@@nzPos[[1]]]]],Flatten[Transpose[WM]]];
solvars=SortBy[solvars,Position[Flatten[Transpose[WM]],#][[1,1]]&];
solvars=solvars[[-1]];
(*sol=Quiet[Solve[GT[[Sequence@@nzPos[[1]]]]==0,Flatten[WM]],{Solve::svars}];*)
sol=Quiet[Solve[GT[[Sequence@@nzPos[[1]]]]==0,solvars],{Solve::svars}];
If[sol==={},Print["error while solving"];Throw[Return[$Failed]],
sol=sol[[1,1]]];
GTsol1=Append[GTsol1,sol];
GTsol1[[All,2]]=GTsol1[[All,2]]/.sol;
addDervs=If[MatchQ[sol[[1,0,0]],Derivative[_]],
sol[[1,0,0,1]],
0
];
addDervs=nt-1-addDervs;
Do[sol=D[sol,x];
sol[[2]]=sol[[2]]/.GTsol1;
GTsol1=Append[GTsol1,sol];
GTsol1[[All,2]]=GTsol1[[All,2]]/.sol;
,addDervs];

GTsol1=GTsol1//Simplify//PowerExpand//Together//Cancel//Simplify;
GT=GT/.GTsol1//Together//Cancel//Simplify;
,nt^2]];

GTsol1
];


(* ::Subsection::Closed:: *)
(*3.3.4 BFunctionsFromPF*)


(* ::Input::Initialization:: *)
Options[BFunctionsFromPF]:=DeleteDuplicates[Join[{"SquareRoots"->{}}]];
BFunctionsFromPF[x_,{singsAll_,LOListAll_},OptionsPattern[]]:=Module[{opt,BFunctions,temp,singsPF,LOList,exp,expInf,LOinf,inftst,BFunctionsF,infPos,y,ii1,ii2,ii3,fromSqrts,iterList,LOListSqrts,sqrtsPos,LOinfSqrts,allFunctionCombos,LOListCombined,funsCombined,LOinfCombined,Itst},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[BFunctionsFromPF];
(*only one elliptic curve for now*)
fromSqrts=OptionValue["SquareRoots"];
LOList=-LOListAll[[All,2]];

singsPF=singsAll;
infPos=Position[singsPF,\[Infinity],1][[1,1]];
LOinf=LOList[[All,infPos]];
LOList=Drop[#,{infPos}]&/@LOList;
singsPF=Drop[singsPF,{infPos}];
LOList=Map[Max,LOList,{2}];
LOinf=Max/@LOinf;
(*LOList=Map[Min,LOList,{2}];
LOinf=Min/@LOinf;*)

sqrtsPos=(Position[singsPF,#][[1,1]]&/@((fromSqrts[[All,2]])^2));
LOListSqrts=Table[temp=ConstantArray[0,Length[singsPF]];
temp[[sqrtsPos[[ii1]]]]=-1/2;
temp,
{ii1,Length[fromSqrts]}];

LOinfSqrts=Exponent[#,x]&/@(fromSqrts[[All,2]]^2)/2;
allFunctionCombos=Table[psi[1][x]^ii3,{ii3,-2,2}];
allFunctionCombos=Table[allFunctionCombos/.{psi->psi[ii1]},{ii1,Length[LOListAll]}];
allFunctionCombos=Join[allFunctionCombos,
{1,#}&/@fromSqrts[[All,1]]];
allFunctionCombos=Times@@@Tuples[allFunctionCombos//Reverse];
funsCombined=Join[Table[psi[ii1][1][x],{ii1,Length[LOListAll]}],fromSqrts[[All,1]]];
LOListCombined=Join[LOList,LOListSqrts];
LOListCombined=Table[Sum[LOListCombined[[ii2]]Exponent[allFunctionCombos[[ii1]],funsCombined[[ii2]]],{ii2,Length[funsCombined]}],{ii1,Length[allFunctionCombos]}];
LOinfCombined=Join[LOinf,LOinfSqrts];
LOinfCombined=Table[Sum[LOinfCombined[[ii2]]Exponent[allFunctionCombos[[ii1]],funsCombined[[ii2]]],{ii2,Length[funsCombined]}],{ii1,Length[allFunctionCombos]}];
If[funsCombined==={},
LOListCombined={ConstantArray[0,Length[singsPF]]};
];

BFunctions=Table[
temp=Table[singsPF[[ii1]]^(Ceiling[Max[LOListCombined[[ii3,ii1]]]]-1),{ii1,Length[singsPF]}];
temp=Times@@temp;
exp=Exponent[Denominator[temp],x]-Exponent[Numerator[temp],x];
(*expInf=-If[ii3<0,Min[LOinf],Max[LOinf]];*)
expInf=-Max[LOinfCombined[[ii3]]];
(*exp=Min[exp,exp+ii3 expInf];*)
exp=exp+Floor[expInf];
temp=Table[x^(ii2-1) temp,{ii2,exp}];
temp=temp allFunctionCombos[[ii3]];
inftst=D[1/y,y]temp/.Thread[funsCombined->y^-Join[LOinf,LOinfSqrts]]/.{x->1/y};
inftst=Series[inftst+O[y],{y,0,-1}];
inftst=inftst-y^-1 SeriesCoefficient[inftst,{y,0,-1}];
inftst=PossibleZeroQ/@Normal[inftst];
If[!(And@@inftst),Print["error ",ii3]];
temp
,{ii3,Length[allFunctionCombos]}];
Itst=BFunctions (PolynomialLCM@@Denominator[Flatten[BFunctions]]);
If[(PFfindIndependentFunctions[#,Join[funsCombined,{x}]]&/@Itst)=!=Itst,Print["BFunctions not independent"]];
(*BFunctionsF=Flatten[KroneckerProduct[Times@@@Subsets[fromSqrts[[All,1]]],#]&/@BFunctions,1];*)
BFunctionsF=BFunctions;
BFunctionsF=DeleteCases[BFunctionsF,{}];
BFunctionsF=BFunctionsF/.Thread[Table[psi[ii1][1][x],{ii1,Length[LOListAll]}]->LOListAll[[All,1]]];
BFunctionsF
];


(* ::Subsection::Closed:: *)
(*3.3.5 DefinePoleFreeGOld (partially integrating derivatives)*)


(* ::Input::Initialization:: *)
Options[DefinePoleFreeGOld] := DeleteDuplicates[Join[{"SquareRoots" -> {}, "SkipGPoleSubtraction" -> False, "Verbose" -> 1}]];
DefinePoleFreeGOld[in_, x_, {singsAll_, LOListAll_}, OptionsPattern[]] := Module[{opt, newGDerv, sqrtsFacL, sqrtsFac, psiCoeff, psiFacs, sPos, pole, eq, c, csol, totalDadd, newGDervRl, LOList, singsPF, infPos, LOinf, fromSqrts, sqrtDervRl, addI, addITotal, dervs, dervCoeffs, noPolePsiFactorR, noPolePsiFactor, poleTotalOld, newGDervO, infp, infpS, infAdd, infAddS, minInfOrder, ansatzInfOrder, infAddAnsatz, cs, poleSqrtQ, sqrtSplit1, addITotalO, GLOinf, cAnsatz, check, skipQ, verb, t, a, psiR, ii1, ii2, npsi, psis, nbreak},
      opt = (#[[1]] -> OptionValue[#[[1]]]) & /@ Options[DefinePoleFreeGOld];
      skipQ = OptionValue["SkipGPoleSubtraction"];
      verb = OptionValue["Verbose"];
      
      If[MemberQ[{in}, psi[Except[1]][Except[1]][__] | HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", 
RowBox[{"Except", "[", "1", "]"}], "]"}], "[", 
RowBox[{"Except", "[", "1", "]"}], "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)] |
              psi[1][Except[1]][__] | HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "1", "]"}], "[", 
RowBox[{"Except", "[", "1", "]"}], "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)] |
              psi[Except[1]][1][__] |
              HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", 
RowBox[{"Except", "[", "1", "]"}], "]"}], "[", "1", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)] |
              Y[_][_][__] |
              HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)] |
              G[_][__], Infinity] ||
          MemberQ[{Denominator[in]}, psi[_][_][__] | HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)], Infinity] ||
          (Exponent[in /. {a : psi[_][_][__] | HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)] :> t a}, t] > 1),
        MessagePrint[(verb > 0) && (! skipQ), "skipping pole subtraction"];
        skipQ = True;
        ];
      
      newGDerv = in;
      sqrtsFacL = Union[Cases[{newGDerv}, sqrt[_][__], Infinity]];
      sqrtsFac = Times @@ sqrtsFacL;
      LOList = -LOListAll[[1, 2]];
      
      singsPF = singsAll;
      infPos = Position[singsPF, \[Infinity], 1][[1, 1]];
      LOinf = LOList[[infPos]];
      LOList = Drop[LOList, {infPos}];
      singsPF = Drop[singsPF, {infPos}];
      LOList = Max /@ LOList;
      LOinf = Max[LOinf];
      fromSqrts = OptionValue["SquareRoots"];
      sqrtDervRl = Thread[D[fromSqrts[[All, 1]], x] -> Factor[(D[fromSqrts[[All, 2]]^2, x] fromSqrts[[All, 1]])/(2 fromSqrts[[All, 2]]^2)]];
      
      addITotal = 0;
      If[skipQ === True, Goto["skip"]];
      Do[
        dervs = Union[Cases[{newGDerv}, \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "x", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\), Infinity]];
        If[dervs === {}, Break[]];
        dervCoeffs = Coefficient[newGDerv, #] & /@ dervs;
        dervs = dervs /. {\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "a_", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "x", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\) :> \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", 
RowBox[{"a", "-", "1"}], "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "x", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)};
        addITotal = addITotal + dervs . dervCoeffs;
        dervCoeffs = D[dervCoeffs, x] /. sqrtDervRl;
        newGDerv = Coefficient[newGDerv, psi[1][1][x]] psi[1][1][x] - dervCoeffs . dervs;
        , 20];
      (*,Max[Length/@LOListAll[[1,1]]]];*)
      newGDerv = newGDerv // Together // Cancel;
      
      noPolePsiFactorR = Table[singsPF[[ii1]]^(Ceiling[Max[LOList[[ii1]]]]), {ii1, Length[singsPF]}];
      noPolePsiFactorR = Times @@ noPolePsiFactorR;
      
      If[PossibleZeroQ[newGDerv], Return[{G[0]'[x] -> 0, addITotal, 0}]];
      (*Return[{{G[0]'[x]->newGDerv},G[0][x]+addITotal,0}];*)
      
      newGDervO = newGDerv;
      addITotalO = addITotal;
      (*addITotal={0,0};*)
      addITotal = 0;
      totalDadd = 0;
      
      Do[poleTotalOld = \[Infinity];
        noPolePsiFactor = noPolePsiFactorR singsPF[[ii1]]^(Max[LOList[[ii1]]] - Ceiling[Max[LOList[[ii1]]]]);
        psiCoeff = newGDerv /. {psi[1][1][x] -> psiR[x]/noPolePsiFactor, \!\(\*SuperscriptBox[\(\(psi[1]\)[1]\), 
TagBox[
RowBox[{"(", "n_", ")"}],
Derivative],
MultilineFunction->None]\)[x] :> D[psiR[x]/noPolePsiFactor, {x, n}]};
        psis = Union[Cases[{psiCoeff}, psiR[x] | \!\(\*SuperscriptBox[\(psiR\), 
TagBox[
RowBox[{"(", "n_", ")"}],
Derivative],
MultilineFunction->None]\)[x], Infinity]];
        psiCoeff = Coefficient[psiCoeff, #] & /@ psis // Together // Cancel;
        (*psiCoeff=newGDerv/(noPolePsiFactor psi[1][1][x]);*)
        nbreak = 0;
        Label["nextOrder"];
        nbreak = nbreak + 1;
        If[nbreak >= 100, Print["error nbreak"]; Break[]];
        npsi = Length[psiCoeff];
        Do[
          psiFacs = PFFactorList[psiCoeff[[ii2]]];
          psiFacs = If[Head[#[[1]]] === Power, {#[[1, 1]], #[[2]] #[[1, 2]]}, #] & /@ psiFacs;
          sPos = Position[psiFacs[[All, 1]], singsPF[[ii1]], {1}];
          pole = If[sPos === {}, 0, -psiFacs[[sPos[[1, 1]], 2]]];
          poleSqrtQ = Position[sqrtsFacL^2 /. fromSqrts, singsPF[[ii1]]];
          If[poleSqrtQ === {},
            poleSqrtQ = 0;
            sqrtSplit1 = sqrtsFac;
            ,
            sqrtSplit1 = sqrtsFacL[[poleSqrtQ[[1, 1]]]];
            poleSqrtQ = -1/2
            ];
          If[(pole + poleSqrtQ) <= 1, Goto["next sing"]];
          If[pole >= poleTotalOld, Print["error pole reduction"]; Break[]];
          If[ii2 === npsi, poleTotalOld = pole];
          eq = psiCoeff[[ii2]] singsPF[[ii1]]^pole/sqrtSplit1;
          cAnsatz = PFpolyAnsatz[x, Exponent[singsPF[[ii1]], x] - 1, c];
          cs = Union[Cases[{cAnsatz}, c[_], Infinity]];
          eq = PolynomialRemainder[Numerator[eq] + cAnsatz Denominator[eq] D[singsPF[[ii1]], x], singsPF[[ii1]], x];
          eq = CoefficientList[eq, x];
          csol = Solve[eq == 0, cs][[1]];
          csol = cAnsatz /. csol;
          (*addI={-((sqrtSplit1 csol)/((pole+poleSqrtQ-1)singsPF[[ii1]]^(pole-1))) ,noPolePsiFactor psi[1][1][x]};*)
          addI = {-((sqrtSplit1 csol)/((pole + poleSqrtQ - 1) singsPF[[ii1]]^(pole - 1))) , psis[[ii2]]};
          (*totalDadd={D[addI[[1]],x]addI[[2]],
          addI[[1]]D[addI[[2]],x]}/.sqrtDervRl;*)
          psiCoeff[[ii2]] = psiCoeff[[ii2]] + (D[addI[[1]], x] /. sqrtDervRl);
          psiCoeff = Append[psiCoeff, addI[[1]]];
          psis = Append[psis, D[addI[[2]], x]];
          addITotal = addITotal - addI[[1]] (addI[[2]] /. {psiR[x] :> psi[1][1][x] noPolePsiFactor, \!\(\*SuperscriptBox[\(psiR\), 
TagBox[
RowBox[{"(", "n_", ")"}],
Derivative],
MultilineFunction->None]\)[x] :> D[psi[1][1][x] noPolePsiFactor, {x, n}]});
          , {ii2, npsi}];
        Goto["nextOrder"];
        Label["next sing"];
        newGDerv = psiCoeff[[1]] psis[[1]] /. {psiR[x] :> psi[1][1][x] noPolePsiFactor};
        totalDadd = totalDadd + psiCoeff[[2 ;; -1]] . (psis[[2 ;; -1]] /. {\!\(\*SuperscriptBox[\(psiR\), 
TagBox[
RowBox[{"(", "n_", ")"}],
Derivative],
MultilineFunction->None]\)[x] :> D[psi[1][1][x] noPolePsiFactor, {x, n}]});
        (*newGDerv=newGDerv+totalDadd[[1]];
        addITotal=addITotal+{totalDadd[[2]],-(Times@@addI)};*)
        , {ii1, Length[singsPF]}];
      newGDerv = newGDerv + totalDadd;
      (*newGDerv=newGDerv+addITotal[[1]];
      addITotal=addITotal[[2]];*)
      
      GLOinf = -Exponent[sqrtsFac^2 /. fromSqrts, x]/2;
      infp = {newGDervO, addITotal}/sqrtsFac;
      infAdd = psi[1][1][x] noPolePsiFactorR;
      {infpS, infAddS} = {infp, infAdd} x^-GLOinf /. {psi[1][1][x] -> x^Max[LOinf], \!\(\*SuperscriptBox[\(\(psi[1]\)[1]\), 
TagBox[
RowBox[{"(", "n_", ")"}],
Derivative],
MultilineFunction->None]\)[x] :> D[x^Max[LOinf], {x, n}]};
      infAddS = Series[infAddS, x -> Infinity];
      minInfOrder = Exponent[infAddS, x];
      infpS = Series[infpS, {x, Infinity, Ceiling[-minInfOrder] + 1}];
      infpS[[1]] = Integrate[infpS[[1]], x];
      infpS = Total[infpS];
      ansatzInfOrder = -(infpS[[4]]/infpS[[6]]) - minInfOrder;
      If[(infpS[[4]]/infpS[[6]] < 0) && (ansatzInfOrder < 0), Print["error: cannot remove pole at infinity in G"]];
      infAddAnsatz = PFpolyAnsatz[x, ansatzInfOrder, c];
      infAddS = infAddAnsatz infAddS;
      eq = (infpS + infAddS)[[3]];
      cs = Union[Cases[{infAddAnsatz}, c[_], Infinity]];
      csol = Solve[eq == 0, cs][[1]];
      csol = Thread[cs -> (cs /. csol)];
      infAdd = sqrtsFac infAdd (infAddAnsatz /. csol);
      
      newGDerv = newGDerv + (D[infAdd, x] /. sqrtDervRl);
      addITotal = addITotal - infAdd;
      
      addITotal = addITotal + addITotalO;
      
      Label["skip"];
      
      newGDerv = newGDerv/sqrtsFac - G[0][x] (D[sqrtsFac, x] /. sqrtDervRl)/sqrtsFac;
      addITotal = sqrtsFac G[0][x] + addITotal;
      (*sqrtsFac=1;
      addITotal=G[1][x]+addITotal;
      GLOinf=0;*)
      
      newGDerv = newGDerv // Together // Cancel;
      addITotal = addITotal // Together // Cancel;
      newGDervRl = {G[0]'[x] -> newGDerv};
      
      check = PossibleZeroQ[in - (D[addITotal, x] /. newGDervRl /. sqrtDervRl)];
      If[! check, MessagePrint[True, "Gderv-error"]];
      
      If[skipQ, sqrtsFac = False];
      
      {newGDervRl, addITotal, sqrtsFac}
      ];


(* ::Subsection::Closed:: *)
(*3.3.5b PFIntegrateOutPolesG*)


(* ::Input::Initialization:: *)
Options[PFIntegrateOutPolesG] := DeleteDuplicates[Join[{"SquareRoots" -> {}, "Verbose" -> 1, "DerivativeRules" -> {}, "LOInfo" -> {{}, {}},"ReturnRemainder"->False}]];
PFIntegrateOutPolesG[in_, x_, OptionsPattern[]] := Module[{opt,verb,dervRls,singsAll,LOListAll,fromSqrts,los,dPolePos,singsdPole,losdPole,infPos,inFac,tInRat,onlyPsis,losRat,counter,poleCoeffs,counterDerv,newGDerv,addITotal,remQ,out,singsCheck},
         opt = (#[[1]] -> OptionValue[#[[1]]]) & /@ Options[PFIntegrateOutPolesG];
         verb = OptionValue["Verbose"];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
fromSqrts=OptionValue["SquareRoots"];
remQ=OptionValue["ReturnRemainder"];

inFac=in//Together//Cancel;

singsCheck=PFdenominators[{inFac,dervRls[[All,2]]},x,psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them IOPG"];
];
         
         If[MemberQ[{inFac},   HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)] |
                     HoldPattern[\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)],Infinity]
,
Print["Derivatives not supported!"];Return[$Failed]];
         
los=PFSeriesLO[inFac,{x,#},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@singsAll;
dPolePos=los;
dPolePos[[-1]]=dPolePos[[-1]]-2;

If[AnyTrue[dPolePos,(#<-2)&],Print["Check double poles for: ",in]];

dPolePos=Position[(#<(-1))&/@dPolePos,True][[All,1]];
singsdPole=singsAll[[dPolePos]];
losdPole=los[[dPolePos]];
infPos=Position[singsdPole,\[Infinity]];
If[Length[infPos]>=1,
singsdPole[[infPos[[1,1]]]]=1/x;
losdPole[[infPos[[1,1]]]]=losdPole[[infPos[[1,1]]]]-2;
];
        
tInRat=inFac/.{psi[_][_][__]|Y[_][_][__]|G[_][__]|sqrt[_][__]->1};
onlyPsis=inFac/tInRat//Together//Cancel;
losRat=PFSeriesLO[tInRat,{x,#}]&/@singsdPole;
poleCoeffs=Table[PFApartSeriesCoefficient[tInRat,{x,singsdPole[[ii1]],losRat[[ii1]]}],{ii1,Length[singsdPole]}];
(*noPoleTest=tInRat-Sum[poleCoeffs[[ii1]]singsdPole[[ii1]]^losRat[[ii1]],{ii1,Length[singsdPole]}];
noPoleTest=noPoleTest onlyPsis//Factor;
noPoleTest=PFSeriesLO[noPoleTest,{x,#},"DerivativeRules"\[Rule]dervRlsTmp,"SquareRoots"\[Rule]fromSqrts,"LOInfo"\[Rule]{singsAll,LOListAll}]&/@singsAll;
noPoleTest[[-1]]=noPoleTest[[-1]]-2;
AllTrue[noPoleTest,#>=-1&]*)

counter=Table[-(1/(losdPole[[ii1]]+1)) D[singsdPole[[ii1]],x]^-1 poleCoeffs[[ii1]]singsdPole[[ii1]]^(losRat[[ii1]]+1),{ii1,Length[singsdPole]}];
If[Length[infPos]>=1,losRat[[infPos[[1,1]]]]=losRat[[infPos[[1,1]]]]-2];
counter=Table[PFApartSeries[counter[[ii1]],{x,singsdPole[[ii1]],losRat[[ii1]]+1}],{ii1,Length[singsdPole]}]//Together//Cancel;
counter[[-1]]=counter[[-1]];
counter=counter//Total;
counter=counter onlyPsis//Together//Cancel;
counterDerv=D[counter,x]/.dervRls;

addITotal=-counter//Together//Cancel;

(*PFSeries[newGDerv,{x,If[#===(1/x),\[Infinity],#],If[#===(1/x),0,-2]},"DerivativeRules"\[Rule]dervRlsTmp,"SquareRoots"\[Rule]fromSqrts,"LOInfo"\[Rule]{singsAll,LOListAll}]&/@singsdPole;*)

If[remQ,
newGDerv=inFac+counterDerv//Together//Cancel;
out={addITotal,newGDerv};
,
out=addITotal;
];
out
         ];


(* ::Subsection::Closed:: *)
(*3.3.6 DefinePoleFreeG*)


(* ::Input::Initialization:: *)
Options[DefinePoleFreeG]:=DeleteDuplicates[Join[{"SkipGPoleSubtraction"->False,"TryIntegratingOutDerivatives"->Automatic,"TryIntegratingOutPoles"->Automatic},Options[PFSubtractPolesG]]];
DefinePoleFreeG[in_,x_,OptionsPattern[]]:=Module[{opt,skipQ,verb,newGDerv,sqrtsFacL,sqrtsFac,fromSqrts,sqrtDervRl,dervRlsIn,dervRls,singsAll,LOListAllIn,LOListAll,tdOutQ,inFac,IOutG,addITotalSub,newGDervSub,addITotal,newGDervRl,check,Gfix,tpOutQ,simpleEllipticQ,functions,test,GfixAdd,singsCheck},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[DefinePoleFreeG];
skipQ=OptionValue["SkipGPoleSubtraction"];
verb=OptionValue["Verbose"];
dervRls=OptionValue["DerivativeRules"];
dervRlsIn=dervRls;
{singsAll,LOListAll}=OptionValue["LOInfo"];
fromSqrts=OptionValue["SquareRoots"];
tdOutQ=OptionValue["TryIntegratingOutDerivatives"];
tpOutQ=OptionValue["TryIntegratingOutPoles"];
Gfix={};

inFac=in//Together//Cancel;

functions=PFRestrictFunctionsAndDerivatives[inFac,dervRls,x,Sequence@@FilterRules[opt,Options[PFRestrictFunctionsAndDerivatives]]];
dervRls=Select[dervRls,MemberQ[functions,Integrate[#[[1]],x]]&];

singsCheck=PFdenominators[{inFac,dervRls[[All,2]]},x,psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them DPFG"];
];
LOListAllIn=LOListAll;
LOListAll=Select[LOListAll,MemberQ[dervRls[[All,1,0,1]],#[[1,0]]]&];

simpleEllipticQ=Cases[dervRls[[All,1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]//Union;
If[Length[simpleEllipticQ]=!=1,
simpleEllipticQ=False,
simpleEllipticQ=(simpleEllipticQ[[1,0,0,1]]===2)&&FreeQ[{Denominator[simpleEllipticQ/.dervRls//Together//Cancel]},psi[_][_][__],Infinity];
];
If[tdOutQ===Automatic,
tdOutQ=simpleEllipticQ;
];
If[tdOutQ===False,
tpOutQ=False;
];
If[tpOutQ===Automatic,
tpOutQ=simpleEllipticQ&&tdOutQ;
];

(*AppendTo[Global`tstout,{in,dervRls,{singsAll,LOListAll},fromSqrts}];*)

(*If[FreeQ[{inFac},Derivative[__][psi[_][_]][__]|Derivative[__][Y[_][_]][__],Infinity],*)
If[tdOutQ===True,MessagePrint[verb>=0,"         integrating out derivatives"];
IOutG=PFIntegrateOutDerivativesG[inFac,x,"ReturnRemainder"->True,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFIntegrateOutDerivativesG]]];
,
IOutG=$Failed;
];
If[IOutG===$Failed,
tpOutQ=False;
addITotalSub=0;
newGDervSub=inFac;
,
{addITotalSub,newGDervSub}=IOutG;
(*addITotalSub=-addITotalSub;*)
If[MemberQ[addITotalSub,Derivative[__][psi[_][_]][__]|Derivative[__][Y[_][_]][__],Infinity],
Gfix={G[0][x]};
];

];
addITotal=0;
newGDerv=newGDervSub;

sqrtsFacL=Union[Cases[{newGDerv},sqrt[_][__],Infinity]];
sqrtsFac=Times@@sqrtsFacL;
(*newGDerv=newGDerv/.{sqrt[_][__]->1};*)
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];

If[skipQ===False,
If[tpOutQ===True,MessagePrint[verb>=0,"         integrating out poles"];
test=PFIntegrateOutPolesG[newGDerv,x,"ReturnRemainder"->True,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFIntegrateOutPolesG]]];
If[test===$Failed,Print["Failed to integrate out poles"];
tpOutQ=False;
,
{addITotal,newGDerv}=test;
];
];
If[tpOutQ===False,MessagePrint[verb>=0,"         subtracting"];
(*Need to use dervRlsIn and LOListAllIn so Y's are properly passed on to PFcMatrices*)
{addITotal,newGDerv,GfixAdd}=PFSubtractPolesG[newGDerv,x,"DerivativeRules"->dervRlsIn,"LOInfo"->{singsAll,LOListAllIn},Sequence@@FilterRules[opt,Options[PFSubtractPolesG]]];
Gfix=Union[Gfix,GfixAdd];
];
];

(*If[IOutG===$Failed,*)
(*If[True,*)
newGDervRl={G[0]'[x]->Factor[newGDerv/sqrtsFac-G[0][x] D[sqrtsFac,x]/sqrtsFac//.dervRls/.sqrtDervRl]};
(*,
newGDervRl=G[0]'[x]->f[d[PFCollectFunctions[Factor[-(addITotal/sqrtsFac)]],x]+PFCollectFunctions[newGDervSub/sqrtsFac-(G[0][x]+Factor[addITotal/sqrtsFac])Factor[D[sqrtsFac,x]/sqrtsFac//.dervRls/.sqrtDervRl]]];
newGDervRl={RuleDelayed@@newGDervRl/.{d->D,f->Factor}};
];*)
(*Global`tstout={in,addITotal,addITotalSub,newGDerv};*)
addITotal=sqrtsFac G[0][x]+addITotal;
addITotal=addITotal+addITotalSub//Together//Cancel;
(*out=inFac-(D[addITotal,x]/.dervRls)*)
check=PossibleZeroQ[in-(D[addITotal,x]//.newGDervRl//.dervRls/.sqrtDervRl)];
If[!check,MessagePrint[True,"Gderv-error"]];

If[skipQ,sqrtsFac=False];
{newGDervRl,addITotal,sqrtsFac,Gfix}
];


(* ::Subsection::Closed:: *)
(*3.3.6b PFSubtractPolesG (series expansion)*)


(* ::Input::Initialization:: *)
Options[PFSubtractPolesG]:=DeleteDuplicates[Join[{"SquareRoots"->{},"Verbose"->1,"DerivativeRules"->{},"LOInfo"->{{},{}},"FixConstants"->True,"IgnoreLogWarnings"->False}]];
PFSubtractPolesG[in_,x_,OptionsPattern[]]:=Module[{opt,verb,newGDerv,sqrtsFacL,sqrtsFac,fromSqrts,sqrtDervRl,singsAllN,inExps,p,ii1,ii2,inExpsp,subTractPos,outExps,outExpsI,logs,Gfix,Gcs,GfixL,GfixLO,oldDV,oldPos,expPsi,expY,dervRls,singsAll,LOListAll,LOs,functions,psis,Ys,ansatz,a,minPowers,ansatzExp,eqs,temp,as,asol,addITotal,check,ansatzExpDerv,oldValues,cExps,cFix,cpsis,ctst,cFixOld,cM,lotemp,Gs,inFac,IOutG,d,f,oldValuesMod,singsCheck},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSubtractPolesG];
verb=OptionValue["Verbose"];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
fromSqrts=OptionValue["SquareRoots"];

inFac=in//Together//Cancel;
(*AppendTo[Global`tstout,{in,dervRls,{singsAll,LOListAll},fromSqrts}];*)

(*If[FreeQ[{inFac},Derivative[__][psi[_][_]][__]|Derivative[__][Y[_][_]][__],Infinity],*)

addITotal=0;
newGDerv=inFac;

sqrtsFacL=Union[Cases[{newGDerv},sqrt[_][__],Infinity]];
sqrtsFac=Times@@sqrtsFacL;
(*newGDerv=newGDerv/.{sqrt[_][__]->1};*)
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
singsAllN=If[Exponent[#,x]===1,Solve[#==0,x][[1,1,2]],#]&/@singsAll;
singsAllN=singsAllN//Together//Cancel;

functions=PFRestrictFunctionsAndDerivatives[newGDerv,dervRls,x,Sequence@@FilterRules[opt,Options[PFRestrictFunctionsAndDerivatives]]];
(*commenting out because it's a problem if Y's are not also passed to PFcMatrices through PFSeries*)
(*dervRls=Select[dervRls,MemberQ[functions,Integrate[#[[1]],x]]&];
LOListAll=Select[LOListAll,MemberQ[dervRls[[All,1,0,1]],#[[1,0]]]&];*)

psis=Cases[functions,psi[_][_][__]];
Ys=Cases[functions,Y[_][_][__]];
Gs=Cases[Integrate[dervRls[[All,1]],x],G[_][__]];

singsCheck=PFdenominators[{inFac,dervRls[[All,2]]},x,psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them SPG"];
];

inExps=Table[temp=PFSeries[newGDerv,{x,p,If[p=!=\[Infinity],0,2]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},
Sequence@@FilterRules[opt,Options[PFSeries]]];
temp,{p,singsAllN}];
inExps=PFSeriesCollect[inExps,Log[_],Cancel[Together[#]]&];
(*inExpsp=inExps;*)
inExpsp=Table[temp=If[MemberQ[{singsAllN[[ii1]]},x,Infinity],
PFApartSeries[inExps[[ii1]]-PFApartSeriesCoefficient[inExps[[ii1]],{x,singsAllN[[ii1]],-1},Sequence@@FilterRules[opt,Options[PFApartSeries]]]/singsAllN[[ii1]],{x,singsAllN[[ii1]],-1},Sequence@@FilterRules[opt,Options[PFApartSeries]]]
,
If[singsAllN[[ii1]]=!=\[Infinity],
Series[If[!FreeQ[{Normal[inExps[[ii1]]]},x,Infinity],Normal[inExps[[ii1]]],inExps[[ii1]]],{x,singsAllN[[ii1]],-1}]-SeriesCoefficient[inExps[[ii1]],{x,singsAllN[[ii1]],-1}]/(x-singsAllN[[ii1]])
,
Series[If[!FreeQ[{Normal[inExps[[ii1]]]},x,Infinity],Normal[inExps[[ii1]]],inExps[[ii1]]],{x,\[Infinity],1}]-SeriesCoefficient[inExps[[ii1]],{x,\[Infinity],1}]/x
]
];
temp
,{ii1,Length[singsAllN]}];(*Normal needed to deal with bug: Series[x^(3/2)+O[x]^2,{x,0,1}]=!=O[x]^(3/2)*)
subTractPos=Position[PossibleZeroQ/@Normal[inExpsp],False][[All,1]];
Gfix=Union[Cases[inExpsp,G[_],Infinity]];
Gfix=Select[Gs,MemberQ[Gfix,#[[0]]]&];
functions=Join[psis,Ys,Gfix];

If[subTractPos==={},
(*out=inFac;*)
(*addITotal=0;*)
outExps=inExps;
,
{expPsi,expY}=EllipticScaling[newGDerv,dervRls,x];
LOs=Table[PFSeriesLO[inExps[[ii1]],{x,singsAllN[[ii1]]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFSeriesLO]]],{ii1,Length[singsAllN]}];
LOs=If[#===Infinity,0,#]&/@LOs;
LOs[[1;;-2]]=If[#<=(-1),#+1,0]&/@LOs[[1;;-2]];
(*LOs[[-1]]=If[#<2,#-1,2]&@LOs[[-1]];*)
LOs[[-1]]=If[#<=1,#-1,0]&@LOs[[-1]];
minPowers=-Exponent[Denominator[newGDerv],#]&/@functions;
(*minPowers=If[#<0,#+1,#]&/@minPowers;*)
functions=Join[functions,sqrtsFacL];
minPowers=Join[minPowers,ConstantArray[1,Length[sqrtsFacL]]];
ansatz=PFFunctionAnsatz[functions,{expPsi,expY},minPowers,LOs,x,"Unknowns"->a,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
as=Union[Cases[{ansatz},a[_][_],Infinity]];
If[as==={},Print["error: cannot remove pole, no ansatz"];Return[$Failed]];
ansatzExp=Table[PFSeries[ansatz,{x,p,If[p=!=\[Infinity],0,2]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},
Sequence@@FilterRules[opt,Options[PFSeries]]],{p,singsAllN[[subTractPos]]}];
(*ansatzExpDerv=D[ansatzExp,x]/.sqrtDervRl;*)
ansatzExpDerv=PFSeriesDerv[ansatzExp,x]/.sqrtDervRl;
(*inExpsp=inExps;*)
ansatzExpDerv=Table[p=singsAllN[[subTractPos[[ii1]]]];
If[MemberQ[{p},x,Infinity],
PFApartSeries[ansatzExpDerv[[ii1]]-PFApartSeriesCoefficient[ansatzExpDerv[[ii1]],{x,p,-1},Sequence@@FilterRules[opt,Options[PFApartSeries]]]/p,{x,p,-1},Sequence@@FilterRules[opt,Options[PFApartSeries]]]
,
If[p=!=\[Infinity],
Series[If[!FreeQ[{Normal[ansatzExpDerv[[ii1]]]},x,Infinity],Normal[ansatzExpDerv[[ii1]]],ansatzExpDerv[[ii1]]],{x,p,-1}]-SeriesCoefficient[ansatzExpDerv[[ii1]],{x,p,-1}]/(x-p)
,
Series[If[!FreeQ[{Normal[ansatzExpDerv[[ii1]]]},x,Infinity],Normal[ansatzExpDerv[[ii1]]],ansatzExpDerv[[ii1]]],{x,\[Infinity],1}]-SeriesCoefficient[ansatzExpDerv[[ii1]],{x,\[Infinity],1}]/x
]
]
,{ii1,Length[subTractPos]}];
eqs=ansatzExpDerv-inExpsp[[subTractPos]];
eqs=Table[lotemp=PFSeriesLO[eqs[[ii1]],{x,singsAllN[[subTractPos[[ii1]]]]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];
(*p=singsAll[[subTractPos[[ii1]]]]^(-LOs[[subTractPos[[ii1]]]]+1);*)
p=singsAll[[subTractPos[[ii1]]]]^(-lotemp);
If[Head[eqs[[ii1]]]===SeriesData,
temp=eqs[[ii1,3]];
,
temp=If[Head[eqs[[ii1]]]===Plus,
(# p)&/@eqs[[ii1]],
eqs[[ii1]] p];
temp=CoefficientList[temp,x];
];
temp
,{ii1,Length[eqs]}];
eqs=CoefficientList[eqs,Gs[[All,0]]];
asol=Quiet[Solve[eqs==0,as],{Solve::svars}];
If[asol==={},Print["error: cannot remove pole, no solution"];
Return[$Failed]];
asol=asol[[1]];
temp=(ansatz/.asol/.{a[_][_]->0});
addITotal=addITotal+temp;
newGDerv=newGDerv-(D[temp,x]//.dervRls/.sqrtDervRl)//PFCollectFunctions;
outExps=Table[PFSeries[newGDerv,{x,p,If[p=!=\[Infinity],0,2]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},
Sequence@@FilterRules[opt,Options[PFSeries]]],{p,singsAllN}];
];

check=Table[PFSeriesLO[outExps[[ii1]],{x,singsAllN[[ii1]]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFSeriesLO]]],{ii1,Length[singsAllN]}];
check[[-1]]=check[[-1]]-2;
If[!AllTrue[check,#>=(-1)&],Print["error: not all poles subtracted! ",check]];
(*outExpsI=Integrate[outExps,x];*)
outExpsI=Table[p=singsAllN[[ii1]];
If[MemberQ[{p},x,Infinity],
PFApartSeriesIntegrate[outExps[[ii1]],{x,p,1},Sequence@@FilterRules[opt,Options[PFApartSeriesIntegrate]]]
,
PFSeriesCollect[Integrate[outExps[[ii1]],x]/.logFactorRl,Log[_],Cancel[Together[#]]&]
]
,{ii1,Length[singsAllN]}];
(*Print[outExps];
Print[outExpsI];*)
(*Global`tstout3={newGDerv,outExps,outExpsI};*)

logs=Union[Cases[{#},Log[_]|ArcTan[_]|ArcTanh[_]|RootSum[_,_]|PFII[__],Infinity]]&/@outExpsI;
logs=Select[#,MemberQ[{#},x,Infinity]&]&/@logs;

GfixL={};
Do[If[logs[[ii1]]==={},AppendTo[GfixL,{}];Continue[]];
(*Gfix=Coefficient[Normal[outExpsI[[ii1]]],#]&/@logs[[ii1]];*)
Gfix=Table[temp=Normal[outExpsI[[ii1]]];
Table[Coefficient[temp,logs[[ii1,ii2]],ii3],{ii3,Exponent[temp,logs[[ii1,ii2]]]}]
,{ii2,Length[logs[[ii1]]]}];
Gfix=CoefficientList[Numerator[Cancel[Together[Gfix]]],Prepend[fromSqrts[[All,1]],x]]//Flatten//Union;
Gcs=Union[Cases[{Gfix},G[_],Infinity]];
If[Gcs==={},Gfix={},
Gfix=Quiet[Solve[Gfix==0,Gcs],{Solve::svars}];
];
If[Gfix==={},
Print["         Warning: cannot remove ",logs[[ii1]]];
(*Print["Warning: cannot remove log in ",outExpsI[[ii1]]];*)

(*Implementing stuff for removing it with general c's*)
(*If[False,*)
If[(!OptionValue["IgnoreLogWarnings"])&&(OptionValue["FixConstants"]===True),
Print["         proceeding with analytic bc's"];
p=singsAllN[[ii1]];
oldValues=DownValues[PFSeriesStorage];
oldValuesMod=Select[oldValues,(#[[1,1,2,2]]=!=p)||(#[[1,1,1,0]]===G)||(#[[1,1,1,0]]===cpsi)&];
DownValues[PFSeriesStorage]=oldValuesMod;
cExps=PFSeries[newGDerv,{x,p,If[p=!=\[Infinity],0,2]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},"FixConstants"->False,
Sequence@@FilterRules[opt,Options[PFSeries]]];
cExps=If[MemberQ[{p},x,Infinity],
PFApartSeriesIntegrate[cExps,{x,p,1},Sequence@@FilterRules[opt,Options[PFApartSeriesIntegrate]]]
,
PFSeriesCollect[Integrate[cExps,x]/.logFactorRl,Log[_],Cancel[Together[#]]&]
];
logs[[ii1]]=Union[Cases[{cExps},Log[_]|ArcTan[_]|ArcTanh[_]|RootSum[_,_]|PFII[__],Infinity]];
logs[[ii1]]=Select[logs[[ii1]],MemberQ[{#},x,Infinity]&];
cFix=If[MemberQ[{p},x,Infinity],
temp=PFSeriesLO[cExps,{x,p},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];
temp=If[Head[cExps]===Plus,(p^-temp #)&/@cExps,p^-temp cExps];
CoefficientList[temp,Join[{Sqrt[p],x},sqrtsFacL]]
,
cExps[[3]]
];
cFix=Coefficient[cFix,#]&/@logs[[ii1]]//Flatten//Union;
cFix=DeleteCases[Numerator[cFix//Together//Cancel],0]//Union;
cFix=(Times@@Power@@@Select[PFFactorList[#],MemberQ[{#},cpsi[_][__],Infinity]&])&/@cFix;
cpsis=Union[Cases[{cFix},cpsi[_][__],Infinity]];
ctst=Quiet[Solve[cFix==0,cpsis],{Solve::svars}];
If[ctst==={},Print["         Warning: cannot remove log through c's either -- keeping it"];
DownValues[PFSeriesStorage]=oldValues;
,
DownValues[PFSeriesStorage]=oldValuesMod;
cFixOld=PFSeriesStorage[cpsis[[1,0]],{x,p}];
If[Head[cFixOld]===PFSeriesStorage,cFixOld={}];
PFSeriesStorage[cpsis[[1,0]],{x,p}]=Append[cFixOld,{cFix}];
(*cM=Table[PFcMatrices[x,singsAllN[[ii1]],"ReturnNewLO"->True,Sequence@@FilterRules[opt,Options[PFcMatrices]]],{ii1,Length[singsAllN]}];
Do[PFSeriesStorage[psis[[ii1,0]],{x,singsAllN[[ii2]]}]=psis[[ii1,0]]/.cM[[ii2]],{ii1,Length[psis]},{ii2,Length[singsAll]}];*)
(*Print[{out,x,p,Sequence@@FilterRules[opt,Options[PFSeries]]}];*)
cExps=PFSeries[newGDerv,{x,p,If[p=!=\[Infinity],0,2]},"FixConstants"->True,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},
Sequence@@FilterRules[opt,Options[PFSeries]]];
cExps=If[MemberQ[{p},x,Infinity],
PFApartSeriesIntegrate[cExps,{x,p,1},Sequence@@FilterRules[opt,Options[PFApartSeriesIntegrate]]]
,
PFSeriesCollect[Integrate[cExps,x]/.logFactorRl,Log[_],Cancel[Together[#]]&]
];
logs[[ii1]]=Union[Cases[{cExps},Log[_]|ArcTan[_]|ArcTanh[_]|RootSum[_,_]|PFII[__],Infinity]];
logs[[ii1]]=Select[logs[[ii1]],MemberQ[{#},x,Infinity]&];
If[logs[[ii1]]=!={},Print["         Warning: log still there in G"]];
];
];
,
Gfix=Gfix[[1]];
];
outExpsI[[ii1]]=outExpsI[[ii1]]/.Gfix;
AppendTo[GfixL,Gfix];
,{ii1,Length[logs]}];(*Print[GfixL];*)
If[MemberQ[GfixL,x,Infinity],Print["error: x in Gc"]];

Gfix=Select[Integrate[dervRls[[All,1]],x],MemberQ[Flatten[GfixL[[All,All,1]]],#[[0]]]&];
GfixLO=Table[Gfix[[ii1]]->Table[If[(Gfix[[ii1,0]]/.GfixL[[ii2]])===0,1,0],{ii2,Length[singsAllN]}],{ii1,Length[Gfix]}];

oldDV=DownValues[PFSeriesStorage];

Do[
(*oldPos=Position[oldDV[[All,1,1,1,0]],GfixL[[ii1,ii2,1]]][[All,1]];
oldPos=Intersection[oldPos,];*)
oldPos=Position[(#===singsAllN[[ii1]])&/@oldDV[[All,1,1,2,2]],True][[All,1]];
oldDV[[oldPos,2]]=oldDV[[oldPos,2]]/.GfixL[[ii1]];
,{ii1,Length[GfixL]},{ii2,Length[GfixL[[ii1]]]}];
DownValues[PFSeriesStorage]=oldDV;

(*Do[PFSeriesStorage[GfixL[[ii1,ii2,1]],{x,If[MemberQ[{Infinity,DirectedInfinity[1]},singsAllN[[ii1]]],Infinity|DirectedInfinity[1],singsAllN[[ii1]]]}]=GfixL[[ii1,ii2,2]],{ii1,Length[singsAllN]},{ii2,Length[GfixL[[ii1]]]}];*)
Do[PFSeriesStorage[GfixL[[ii1,ii2,1]],{x,singsAllN[[ii1]]}]=GfixL[[ii1,ii2,2]],{ii1,Length[singsAllN]},{ii2,Length[GfixL[[ii1]]]}];

(*Do[With[{o=If[singsAllN[[ii1]]=!=\[Infinity],0,2]},PFSeriesStorage[G[0][x],{x,singsAllN[[ii1]],_?(#<=o&)}]=YTempExp];
,{ii1,Length[outExpsI]}];*)
Gfix=Select[Gs,MemberQ[Flatten[GfixL][[All,1]],#[[0]]]&];
If[Gfix=!={},Print["         ",{GfixL,Gfix}]];

(*newGDerv=out;*)
(*newGDerv=newGDerv/sqrtsFac-G[0][x] (D[sqrtsFac,x]/.sqrtDervRl)/sqrtsFac;
newGDerv=newGDerv//Factor;*)

addITotal=addITotal//Factor;
(*out=inFac-(D[addITotal,x]/.dervRls)*)

{addITotal,newGDerv,Gfix}
];


(* ::Subsection::Closed:: *)
(*3.3.6c DefinePoleFreeGNewLOA (subtract based on PFSeriesLO)*)


(* ::Input::Initialization:: *)
Options[DefinePoleFreeGNewLOA]:=DeleteDuplicates[Join[{"SquareRoots"->{},"SkipGPoleSubtraction"->False,"Verbose"->1,"DerivativeRules"->{},"LOInfo"->{{},{}}}]];
DefinePoleFreeGNewLOA[in_,x_,OptionsPattern[]]:=Module[{opt,skipQ,verb,newGDerv,sqrtsFacL,sqrtsFac,inFac,fromSqrts,sqrtDervRl,ii1,ii2,dervRls,singsAll,singsAllN,LOListAll,functions,rem,psis,Ys,Gs,out,check,newGDervRl,addITotal,LOs,expPsi,expY,minPowers,ansatz,as,a,eqs,LOsrat,LOsElim,asol,temp,tempD},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[DefinePoleFreeGNewLOA];
skipQ=OptionValue["SkipGPoleSubtraction"];
verb=OptionValue["Verbose"];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];

newGDerv=in;
sqrtsFacL=Union[Cases[{newGDerv},sqrt[_][__],Infinity]];
sqrtsFac=Times@@sqrtsFacL;
(*newGDerv=newGDerv/.{sqrt[_][__]->1};*)
inFac=newGDerv//Together//Cancel;
fromSqrts=OptionValue["SquareRoots"];
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
singsAllN=If[Exponent[#,x]===1,Solve[#==0,x][[1,1,2]],#]&/@singsAll;
singsAllN=singsAllN//Together//Cancel;
singsAll[[-1]]=1/x;

Gs=Union[Cases[{inFac},G[_][__],Infinity]];
Gs=FixedPoint[Union[#,Union[Cases[{D[#,x]//.dervRls},G[_][__],Infinity]]]&,Gs];
dervRls=Select[dervRls,SubsetQ[Join[Gs,{Integrate[#[[1]],x]}],Union[Cases[{#[[2]]},G[_][__],Infinity]]]&];

functions=Integrate[dervRls[[All,1]],x];
functions=Union[functions,LOListAll[[All,1]]];
rem=functions;
rem=Cases[rem,Derivative[_][_][__]];
While[rem=!={},
rem=Integrate[rem,x];
functions=Union[functions,rem];
rem=Cases[rem,Derivative[_][_][__]];
];
psis=Cases[functions,psi[_][_][__]];
Ys=Cases[functions,Y[_][_][__]];
Gs=Cases[functions,G[_][__]];
(*Gfix=Union[Cases[inExpsp,G[_],Infinity]];
Gfix=Select[Gs,MemberQ[Gfix,#[[0]]]&];*)
(*functions=Join[psis,Ys,Gs];*)
If[skipQ,
addITotal=0;
out=inFac;
Goto["skip subtraction"];
];

{expPsi,expY}=EllipticScaling[inFac,dervRls,x];
LOs=Table[PFSeriesLO[inFac,{x,singsAllN[[ii1]]},Sequence@@FilterRules[opt,Options[PFSeriesLO]]],{ii1,Length[singsAllN]}];
(*If[skipQ||(!(AnyTrue[LOs[[1;;-2]],#<(-1)&]||(LOs[[-1]]<1))),
Goto["skip subtraction"];
];*)

LOs=If[#===Infinity,0,#]&/@LOs;
LOs[[1;;-2]]=If[#<0,#+1,0]&/@LOs[[1;;-2]];
LOs[[-1]]=If[#<2,#-1,2]&@LOs[[-1]];

minPowers=PolynomialLCM@@Denominator[Append[dervRls[[All,2]]//.dervRls//Factor,inFac]];
minPowers=-Exponent[minPowers,#]&/@functions;
(*minPowers=If[#<0,#+1,#]&/@minPowers;*)
functions=Join[functions,sqrtsFacL];
minPowers=Join[minPowers,ConstantArray[1,Length[sqrtsFacL]]];
Print[1];
ansatz=PFFunctionAnsatz[functions,{expPsi,expY},minPowers,LOs,x,"Unknowns"->a,Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
Print[2];
as=Union[Cases[{ansatz},a[_][_],Infinity]];
eqs=inFac-(D[ansatz,x]//.dervRls/.sqrtDervRl);
out=eqs=PFCollectFunctions[eqs,"ListOutput"->True];
Print[3];
LOs=Table[PFSeriesLO[eqs[[ii2]],{x,singsAllN[[ii1]]},Sequence@@FilterRules[opt,Options[PFSeriesLO]]],{ii1,Length[singsAllN]},{ii2,Length[eqs]}];
Print[4];
LOsElim=LOs;
LOsElim[[1;;-2]]=-LOsElim[[1;;-2]]-1;
LOsElim[[-1]]=-LOsElim[[-1]]+1;
eqs=eqs/.{\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", "_", "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)->1}/.Thread[functions->1];
LOsrat=Table[PFSeriesLO[eqs[[ii2]],{x,singsAllN[[ii1]]},Sequence@@FilterRules[opt,Options[PFSeriesLO]]],{ii1,Length[singsAllN]},{ii2,Length[eqs]}];
eqs=Table[eqs[[ii2]]singsAll[[ii1]]^-LOsrat[[ii1,ii2]],{ii1,Length[singsAll]},{ii2,Length[eqs]}];Print[5];
(*eqs=Table[
PFApartSeries[eqs[[ii1,ii2]]-PFApartSeriesCoefficient[eqs[[ii1,ii2]],{x,singsAll[[ii1]],LOsElim[[ii1,ii2]]},Sequence@@FilterRules[opt,Options[PFApartSeriesCoefficient]]]singsAll[[ii1]]^LOsElim[[ii1,ii2]],{x,singsAll[[ii1]],LOsElim[[ii1,ii2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]]
,{ii1,Length[singsAll]},{ii2,Length[eqs[[ii1]]]}];*)
eqs=Table[
PFApartSeries[eqs[[ii1,ii2]],{x,singsAll[[ii1]],LOsElim[[ii1,ii2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]]
,{ii1,Length[singsAll]},{ii2,Length[eqs[[ii1]]]}];
eqs=Table[
eqs[[ii1,ii2]]-PFApartSeriesCoefficient[eqs[[ii1,ii2]],{x,singsAll[[ii1]],LOsElim[[ii1,ii2]]},Sequence@@FilterRules[opt,Options[PFApartSeriesCoefficient]]]singsAll[[ii1]]^LOsElim[[ii1,ii2]]
,{ii1,Length[singsAll]},{ii2,Length[eqs[[ii1]]]}];
eqs=eqs//Flatten//Union;
eqs=CoefficientList[eqs,x]//Flatten//Union;
Print[6];
asol=Quiet[Solve[eqs==0,as],{Solve::svars}];
Print[7];
If[asol==={},Print["cannot subtract poles"];Return[$Failed]];
asol=asol[[1]];
(*Return[{out,ansatz,asol}/.{a->Global`a}];*)

{out,addITotal}={out,ansatz}/.asol;


out=SortBy[out,Total[Cases[{#},Derivative[_][_][__],Infinity][[All,0,0,1]]]&];
(*out=SortBy[out,Max[Cases[{#},Derivative[_][_][__],Infinity][[All,0,0,1]]]&];*)
Return[{out,ansatz,asol}/.{a->Global`a}];
eqs=CoefficientList[out//Reverse//Numerator,Append[functions,x]];
Do[Print[{ii1,Length[eqs]}];
temp=Quiet[Solve[eqs[[ii1]]==0,as],{Solve::svars}]//Flatten;
tempD=Dispatch[temp];
asol[[All,2]]=asol[[All,2]]/.tempD;
eqs=eqs/.tempD;
asol=Join[asol,temp];
,{ii1,Length[eqs]}];
{out,addITotal}={out,addITotal}/.asol/.{a[_][_]->0};
out=out//Total;

Label["skip subtraction"];

newGDerv=out;
newGDerv=newGDerv/sqrtsFac-G[0][x] (D[sqrtsFac,x]/.sqrtDervRl)/sqrtsFac;
newGDervRl={G[0]'[x]->newGDerv};
addITotal=sqrtsFac G[0][x]+addITotal;

newGDerv=newGDerv//Factor;
addITotal=addITotal//Factor;
newGDervRl={G[0]'[x]->newGDerv};
(*out=inFac-(D[addITotal,x]/.dervRls)*)
check=PossibleZeroQ[in-(D[addITotal,x]//.newGDervRl//.dervRls/.sqrtDervRl)];
If[!check,MessagePrint[True,"Gderv-error"]];

If[skipQ,sqrtsFac=False];

{newGDervRl,addITotal,sqrtsFac}
];


(* ::Subsection::Closed:: *)
(*3.3.7 PFFrobeniusSolve*)


(* ::Input::Initialization:: *)
Options[PFFrobeniusSolve]:=DeleteDuplicates[Join[{},Options[PFPolyFrobeniusSolve]]];
PFFrobeniusSolve[bsIn_,{x_,x0In_,orderIn_},OptionsPattern[]]:=Module[{opt,ii1,n,s,k,a,b,bs,j,den,bsCoeffs,Icoeff,I0,r,rr,rs,order,As,out,rtemp,outL,bs0,bsReduced,v2,orderShift,bsNormQ,verb,f,y,toInfPF,x0,sNr,rsQ,rsv2,lcm},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFrobeniusSolve];
If[MemberQ[{x0In},x,Infinity],Return[PFPolyFrobeniusSolve[bsIn,{x,x0In,orderIn},Sequence@@FilterRules[opt,Options[PFPolyFrobeniusSolve]]]]];
verb=OptionValue["Verbose"];
sNr=OptionValue["NrOfSolutions"];
rsQ=OptionValue["ReturnIndicials"];
If[(sNr<1)&&(!rsQ),Return[{}]];
n=Length[bsIn]-1;
If[n<1,Return[bsIn]];
bs=bsIn;
order=orderIn;
(*order=order//Ceiling;*)
(*x0=x0In//Factor//Expand//Simplify;*)
x0=x0In;
bsNormQ=OptionValue["bsNormalized"];

If[x0===Infinity,
bs=bs//Normal;
toInfPF={f[y]};
Do[toInfPF=Append[toInfPF,D[1/y,y]^-1 D[toInfPF[[-1]],y]],Length[bs]-1];
toInfPF=toInfPF . Array[a,Length[bs]];
toInfPF=Coefficient[toInfPF,#]&/@Array[D[f[y],{y,#-1}]&,Length[bs]];
toInfPF=toInfPF/.{a[b_]:>bs[[b]]}/.{x->1/y};
toInfPF=toInfPF/toInfPF[[-1]]//Together//Cancel;
bs=toInfPF/.{y->x};
x0=0;
];

If[!bsNormQ,
bs=bs//Normal;
bs=bs/bs[[-1]]/.{x->(x+x0)};
bs=bs Table[x^(n-m),{m,0,n}]//Together//Cancel;
den=PolynomialLCM@@Denominator[bs];
bs=bs den//Together//Cancel;
];

bs0=Coefficient[bs,x,0];
If[AllTrue[bs0,PossibleZeroQ],
Print["Not regular at ",x,"=",x0];
Return[$Failed]
];
I0=Sum[bs0[[m+1]]Factorial[m]Binomial[rr,m],{m,0,n}];
I0=I0//FunctionExpand;
rs=Solve[I0==0,rr];
rs=rs[[All,1,2]]//Simplify//Sort;
If[Length[rs]=!=n,Print["error: not all indicials found"];Return[$Failed]];

If[!AllTrue[rs,Element[#,Reals]&],Print["Indicials not numbers: ",rs];
rs=Select[rs,Element[#,Reals]&];
If[rs==={},Return[$Failed]]];

If[(sNr<1)&&(rsQ),Return[{{},rs}]];
If[(sNr===All)||(sNr>Length[rs]),sNr=Length[rs]];
rs=rs[[(Length[rs]-sNr+1);;-1]];
If[bsNormQ,
orderShift=order;
,
orderShift=order-rs[[1]];
];
orderShift=orderShift//Floor;

If[orderShift<0,
lcm=LCM@@Denominator[rs];
If[rsQ,
Return[{\!\(\*
TagBox[
StyleBox[
RowBox[{"SeriesData", "[", 
RowBox[{"x", ",", "x0In", ",", 
RowBox[{"List", "[", "]"}], ",", "#", ",", "#", ",", "lcm"}], "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)&/@(rs lcm),rs}]
,
Return[\!\(\*
TagBox[
StyleBox[
RowBox[{"SeriesData", "[", 
RowBox[{"x", ",", "x0In", ",", 
RowBox[{"List", "[", "]"}], ",", "#", ",", "#", ",", "lcm"}], "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)&/@(rs lcm)]
]
];
r=rs[[-1]];

bsCoeffs=Table[Coefficient[bs,x,m],{m,0,orderShift}];
Icoeff[a_,b_]:=Sum[bsCoeffs[[a+1,m+1]]Factorial[m]Binomial[b,m],{m,0,n}]//FunctionExpand;
As={1};
Do[As=Append[As,
-Icoeff[0,r+s]^-1Sum[As[[k+1]]Icoeff[s-k,r+k],{k,0,s-1}]//Together//Cancel
];
,{s,1,orderShift}];
(*As=As//Factor;*)

out=Table[As[[k+1]],{k,0,orderShift}];
out=out . Table[x^(r+k),{k,0,orderShift}];
out=Series[out,{x,0,Ceiling[orderShift+r]}];
If[Head[out]=!=SeriesData,out=out+O[x]^(Ceiling[orderShift+r]+1)];

If[Length[rs]>1,
If[verb>1,Print["Remaining DE order: ",Length[rs]-1]];
bsReduced=Table[Sum[bsCoeffs[[l+1,m+1]]As[[k+1]]x^(l+k) Binomial[m,j+1]Factorial[m-j-1]Binomial[r+k,m-j-1],{m,j+1,n},{k,0,orderShift},{l,0,orderShift-k}],{j,0,n-1}]//FunctionExpand;
bsReduced=bsReduced//Together//Cancel;
{v2,rsv2}=PFFrobeniusSolve[bsReduced,{x,0,orderShift},"bsNormalized"->True,"Verbose"->verb,"NrOfSolutions"->sNr-1,"ReturnIndicials"->True];
v2=Integrate[v2,x];
v2=PFSeriesCollect[v2,Log[_],Cancel[Together[#]]&];
(*v2c=Integrate[Series[v2,x->0],x];*)
(*v2=Integrate[v2,{x,1,x},Assumptions\[Rule]{0<x<1}];*)
(*v2=v2/.{Log[x0-x]->Log[x-x0]};*)
(*v2[[All,2]]=v2[[All,2]]//Factor//Expand//Simplify;*)
v2=v2 out;
v2=PFSeriesCollect[v2,Log[_],Cancel[Together[#]]&];
out={out,v2}//Flatten;
];
out={out}//Flatten;
If[x0In===Infinity,
out[[All,2]]=Infinity;
out[[All,3]]=out[[All,3]]/.{Log[x]->-Log[x]};
,
out=Table[SeriesData[x,x0,out[[ii1,3]]/.{Log[x]->Log[x-x0]},out[[ii1,4]],out[[ii1,5]],out[[ii1,6]]],{ii1,Length[out]}];
];
If[rsQ,out={out,rs//Reverse}];
out
];


(* ::Subsection::Closed:: *)
(*3.3.8 PFPolyFrobeniusSolve*)


(* ::Input::Initialization:: *)
Options[PFPolyFrobeniusSolve]:=DeleteDuplicates[Join[{"bsNormalized"->False,"Verbose"->1,"NrOfSolutions"->All,"ReturnIndicials"->False}]];
PFPolyFrobeniusSolve[bsIn_,{x_,polyIn_,orderIn_},OptionsPattern[]]:=Module[{opt,verb,n,bs,order,poly,f,a,b,y,toInfPF,dd,ansatzR,rr,rs,r,I0,orderShift,ansatz,eqs,eqsN,asol,out,bsNormQ,bs0,bsExp,bsReduced,v2,as,den,c0,sNr,logs,rsQ,rsv2,tst,ii1,ii2,rootSums,rootSumsTst,polySings,logtst,temp,rS,distrRl},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFPolyFrobeniusSolve];
verb=OptionValue["Verbose"];
sNr=OptionValue["NrOfSolutions"];
rsQ=OptionValue["ReturnIndicials"];
If[(sNr<1)&&(!rsQ),Return[{}]];
n=Length[bsIn]-1;
If[n<1,Return[bsIn]];
bs=bsIn//Normal;
order=orderIn;
(*order=order//Ceiling;*)
poly=polyIn;
bsNormQ=OptionValue["bsNormalized"];

If[(polyIn===Infinity)||(polyIn===1/x),
toInfPF={f[y]};
Do[toInfPF=Append[toInfPF,D[1/y,y]^-1 D[toInfPF[[-1]],y]],Length[bs]-1];
toInfPF=toInfPF . Array[a,Length[bs]];
toInfPF=Table[Coefficient[toInfPF,\!\(\*SuperscriptBox[\(f\), 
TagBox[
RowBox[{"(", "ii1", ")"}],
Derivative],
MultilineFunction->None]\)[y]],{ii1,0,n}];
toInfPF=toInfPF/.{a[b_]:>bs[[b]]}/.{x->1/y};
toInfPF=toInfPF/toInfPF[[-1]]//Together//Cancel;
bs=toInfPF/.{y->x};
poly=x;
];
If[FreeQ[{poly},x,Infinity],poly=x-poly];

dd=Exponent[poly,x];

poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;

If[!bsNormQ,
bs=bs/bs[[-1]];
bs=bs Table[poly^(n-m),{m,0,n}]//Together//Cancel;
den=PolynomialLCM@@Denominator[bs];
bs=bs den Table[poly^(-n+m),{m,0,n}]//Together//Cancel;
];
bs0=Table[PFApartSeries[bs[[ii1+1]],{x,poly,-n+ii1}],{ii1,0,n}];
I0=Sum[bs0[[ii1+1]]D[poly^rr,{x,ii1}],{ii1,0,n}];
I0=I0 poly^(n-rr);
I0=I0//Together//Cancel;
I0=PFApartSeries[I0,{x,poly,0}];
rs=Solve[I0==0,rr];
rs=rs[[All,1,2]]//Simplify//Sort;
If[Length[rs]=!=n,Print["error: not all indicials found"];Return[$Failed]];
If[!AllTrue[rs,Element[#,Reals]&],Print["Indicials not numbers: ",rs];
rs=Select[rs,Element[#,Reals]&];
If[rs==={},Return[$Failed]]];

If[(sNr<1)&&(rsQ),Return[{{},rs}]];
If[(sNr===All)||(sNr>Length[rs]),sNr=Length[rs]];
rs=rs[[(Length[rs]-sNr+1);;-1]];

If[bsNormQ,
orderShift=order;
,
orderShift=order-rs[[1]];
];
orderShift=orderShift//Floor;
If[orderShift<0,
If[rsQ,
Return[{ConstantArray[0,Length[rs]],rs}]
,
Return[ConstantArray[0,Length[rs]]]
]
];
r=rs[[-1]];

ansatz=Table[PFpolyAnsatz[x,dd-1,a[ii1]]poly^(r+ii1),{ii1,0,orderShift}];
ansatz=ansatz/.{a[0][0]->1}/.{a[0][_]->0};
(*ansatz=ansatz//Total;*)

If[!bsNormQ,
bsExp=Table[PFApartSeries[bs[[ii1+1]],{x,poly,-n+ii1+orderShift}],{ii1,0,n}];
,
bsExp=bs;
];

eqs=Table[bsExp[[ii1+1]]D[ansatz,{x,ii1}],{ii1,0,n}];
as=Union[Cases[{ansatz},a[_][_],Infinity]];
eqs=eqs poly^(n-1-r);
eqs=eqs//Together//Cancel;
eqs=eqs//Total//Total;
eqs=PFApartSeries[eqs,{x,poly,orderShift-1}];
eqsN=CoefficientList[eqs,x];
asol=Solve[eqsN==0,as][[1]];
out=ansatz/.asol;
out=out//Together//Cancel;
out=out//Total;

If[Length[rs]>1,
(*If[False,*)
If[verb>1,Print["Remaining DE order: ",Length[rs]-1]];
distrRl={\!\(\*SuperscriptBox[\(f\), 
TagBox[
RowBox[{"(", "a_", ")"}],
Derivative],
MultilineFunction->None]\)[x]g_Plus b_Integer:>((b \!\(\*SuperscriptBox[\(f\), 
TagBox[
RowBox[{"(", "a", ")"}],
Derivative],
MultilineFunction->None]\)[x]#)&/@g),
\!\(\*SuperscriptBox[\(f\), 
TagBox[
RowBox[{"(", "a_", ")"}],
Derivative],
MultilineFunction->None]\)[x]g_Plus:>((\!\(\*SuperscriptBox[\(f\), 
TagBox[
RowBox[{"(", "a", ")"}],
Derivative],
MultilineFunction->None]\)[x]#)&/@g),
f[x]g_Plus:>((f[x]#)&/@g)};
bsReduced=Table[D[f[x]out,{x,ii1}]/.distrRl,{ii1,0,n}];
(*bsReduced=Sum[bsExp[[ii1+1]]bsReduced[[ii1+1]],{ii1,0,n}];*)
bsReduced=Sum[If[Head[bsReduced[[ii1+1]]]===Plus,(bsExp[[ii1+1]]#)&/@bsReduced[[ii1+1]],bsExp[[ii1+1]]bsReduced[[ii1+1]]],{ii1,0,n}];
bsReduced=Table[Coefficient[bsReduced,\!\(\*SuperscriptBox[\(f\), 
TagBox[
RowBox[{"(", "ii1", ")"}],
Derivative],
MultilineFunction->None]\)[x] ],{ii1,0,n}];
(*bsReduced=bsReduced poly^-r;*)
bsReduced=Table[If[Head[bsReduced[[ii1]]]===Plus,Cancel[Together[poly^-r #]]&/@bsReduced[[ii1]],poly^-r bsReduced[[ii1]]//Together//Cancel],{ii1,Length[bsReduced]}];
(*bsReduced=bsReduced/bsReduced[[-1]];*)

bsReduced=Table[PFApartSeries[bsReduced[[ii1+1]],{x,poly,-n+ii1+orderShift}],{ii1,n}];
{v2,rsv2}=PFPolyFrobeniusSolve[bsReduced,{x,poly,orderShift},"bsNormalized"->True,"Verbose"->verb,"NrOfSolutions"->sNr-1,"ReturnIndicials"->True];
(*rsv2=Reverse[rsv2];*)
v2=Table[PFApartSeriesIntegrate[v2[[ii1]],{x,poly,rsv2[[ii1]]+orderShift+1}],{ii1,Length[v2]}];
v2=v2 out;
(*v2=PFPolySeries[v2,{x,poly,orderShift}];*)
(*v2=PFApartSeries[v2,{x,poly,order}];*)
(*This Table does not access rs[[Length[rs]]] on purpose, because that's the indicial of out, which is not yet in v2 but will be added only afterwards*)
v2=Table[PFApartSeries[v2[[ii1]],{x,poly,orderShift+rs[[Length[rs]-ii1]]}],{ii1,Length[v2]}];
If[MemberQ[v2,\[Pi],Infinity],Print[\[Pi]," in expansion"]];
out={out,v2}//Flatten;
];

out={out}//Flatten;
If[(polyIn===Infinity)||(polyIn===1/x),
out=out/.{x->1/x}/.{Log[1/x]->-Log[x]};
];
If[rsQ,out={out,rs//Reverse}];
out
];


(* ::Subsection::Closed:: *)
(*3.3.9 EllipticScaling*)


(* ::Input::Initialization:: *)
Options[EllipticScaling]:=DeleteDuplicates[Join[{"CheckHomogeneity"->True}]];
EllipticScaling[functions_,dervRls_,x_,OptionsPattern[]]:=Module[{opt,out,functionsRem,old,temp,nextFunctionsPos,nextFunctions,t,ii1,scalePsi,scaleY,tempPsi,tempY,hCheckQ,scalePsiOut,scaleYOut},
functionsRem=Union[Cases[{functions},G[_][__],Infinity]];
hCheckQ=OptionValue["CheckHomogeneity"];
old={};
While[old=!=functionsRem,
old=functionsRem;
functionsRem=Union[Cases[{functionsRem,D[functionsRem,x]//.dervRls},G[_][__],Infinity]];
];
scalePsi=Union[Cases[{functions,D[functionsRem,x]//.dervRls},psi[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\),Infinity]];
scaleY=Union[Cases[{functions,D[functionsRem,x]//.dervRls},Y[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\),Infinity]];
scalePsi=Thread[scalePsi->t scalePsi];
scaleY=Thread[scaleY->t scaleY];
Do[If[functionsRem==={},Break[]];
temp=D[functionsRem,x]//.dervRls;
nextFunctionsPos=Table[FreeQ[{temp[[ii1]]},Alternatives@@Drop[functionsRem,{ii1}],Infinity],{ii1,Length[temp]}];
nextFunctionsPos=Position[nextFunctionsPos,True][[All,1]];
nextFunctions=functionsRem[[nextFunctionsPos]];
temp=temp[[nextFunctionsPos]];
tempPsi=Exponent[Numerator[temp]/.scalePsi,t]-Exponent[Denominator[temp]/.scalePsi,t];
tempY=Exponent[Numerator[temp]/.scaleY,t]-Exponent[Denominator[temp]/.scaleY,t];
scalePsi=Join[scalePsi,Thread[nextFunctions->(t^tempPsi nextFunctions)]];
scaleY=Join[scaleY,Thread[nextFunctions->(t^tempY nextFunctions)]];
functionsRem=Complement[functionsRem,nextFunctions];
,Length[dervRls]];
scalePsiOut=Exponent[Numerator[functions]/.scalePsi,t]-Exponent[Denominator[functions]/.scalePsi,t];
scaleYOut=Exponent[Numerator[functions]/.scaleY,t]-Exponent[Denominator[functions]/.scaleY,t];
(*out=Transpose[{scalePsi,scaleY}];*)
If[hCheckQ,
If[MemberQ[(functions/.scalePsi)/t^(scalePsiOut/.{-\[Infinity]->0})//Cancel,t,Infinity]||
MemberQ[(functions/.scaleY)/t^(scaleYOut/.{-\[Infinity]->0})//Cancel,t,Infinity],
Print["error: not homogeneously non-polylogarithmic"]
];
];
out={scalePsiOut,scaleYOut};
out
];


(* ::Subsection::Closed:: *)
(*3.3.10 PFSeriesLO*)


(* ::Input::Initialization:: *)
Options[PFSeriesLO]:=DeleteDuplicates[Join[{"SquareRoots"->{},"DerivativeRules"->{},"LOInfo"->{{},{}},"ReturnFunctionsLO"->False,"Termwise"->False}]];


(* ::Input::Initialization:: *)
PFSeriesLO[in_List,{x_,x0In_},OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSeriesLO];
inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFSeriesLO[inFS[[ii1]],{x,x0In},opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFSeriesLO[in_,{x_,x0In_},OptionsPattern[]]:=Module[{opt,verb,out,dervRls,singsAll,LOListAll,functions,rem,denfs,numfs,singPos,functionsLO,ratLO,tst,temp,numfsLOs,ii1,ii2,polyQ,poly,x0,numfsL,f,functionsLOQ,splitTermsQ,fromSqrts,sqrts,sqrtsLO,homGRule,temp2},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSeriesLO];
dervRls=OptionValue["DerivativeRules"];
functionsLOQ=OptionValue["ReturnFunctionsLO"];
splitTermsQ=OptionValue["Termwise"];
fromSqrts=OptionValue["SquareRoots"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
LOListAll[[All,2]]=Map[Min,LOListAll[[All,2]],{2}];
x0=x0In;
polyQ=MemberQ[{x0},x,Infinity];
poly=x0;
out=in//Normal;
{dervRls,homGRule}=PFHomogeneousG[dervRls,fromSqrts,x];
out=out/.homGRule//Together//Cancel;
(*functions=Integrate[dervRls[[All,1]],x];
functions=Union[functions,LOListAll[[All,1]]];
rem=functions;
rem=Cases[rem,Derivative[_][_][__]];
While[rem=!={},
rem=Integrate[rem,x];
functions=Union[functions,rem];
rem=Cases[rem,Derivative[_][_][__]];
];
functions=Intersection[functions,Variables[out]];*)
functions=Union[Cases[{out},psi[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|Y[_][_][__]|G[_][__]|sqrt[_][__],Infinity]];

If[(Head[in]===SeriesData)&&(!polyQ)&&(functions==={})&&(in[[1]]===x)&&(in[[2]]===x0),
Return[in[[4]]/in[[6]]]
];

If[(x0===Infinity)||(poly===1/x),
singPos=Position[singsAll,Infinity];
x0=Infinity;
poly=1/x;
,
If[!polyQ,poly=x-x0];
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
If[polyQ,
x0=poly;
singPos=Position[singsAll,poly,{1}];
,
singPos=Position[Solve[#==0,x][[All,All,2]]&/@singsAll,x0,{3}];
];
];
If[singPos==={},
LOListAll[[All,2]]=0;
,
LOListAll[[All,2]]=LOListAll[[All,2,singPos[[1,1]]]];
];
sqrts=Cases[functions,sqrt[_][__]];
sqrts=Select[sqrts,MemberQ[{#},x,Infinity]&];
sqrtsLO=(sqrts/.fromSqrts);
If[MemberQ[sqrtsLO,sqrt[_][__]],Print["error: not all square-roots provided: ",{in,x,x0In,fromSqrts,dervRls}]];
sqrtsLO=sqrtsLO[[All,1]];
If[x0===Infinity,
sqrtsLO=-Exponent[sqrtsLO,x]/2;
,
(*If[singPos==={},
sqrtsLO=ConstantArray[0,Length[sqrtsLO]];
,
sqrtsLO=If[#===singsAll[[singPos[[1,1]]]],1/2,0]&/@sqrtsLO;
];*)
sqrtsLO=If[#===poly,1/2,0]&/@sqrtsLO;
];
sqrtsLO=Thread[sqrts->sqrtsLO];
LOListAll=Join[LOListAll,sqrtsLO];

functionsLO=functions/.LOListAll;
functionsLO=functionsLO/.{G[_][__]->0};
(*functionsLO=functionsLO/.{f->0};*)
temp=LOListAll;
Do[If[FreeQ[functionsLO,Derivative[_][_][__]],Break[]];
temp[[All,1]]=D[temp[[All,1]],x];
If[x0=!=Infinity,
temp[[All,2]]=If[#!=0,#-1,#]&/@temp[[All,2]];
,
temp[[All,2]]=If[#!=0,#+1,#+2]&/@temp[[All,2]];
];
tst=functionsLO;
functionsLO=functionsLO/.temp;
,50];
If[!AllTrue[functionsLO,#\[Element]Reals&],Print["error LO Head"]];

(*numfsL=Table[
{numfs,denfs}=NumeratorDenominator[out[[ii1]]];*)
{numfs,denfs}=NumeratorDenominator[out];
denfs=If[functions==={},{{}->denfs},PFCoefficientRules[denfs,functions]];
If[Length[denfs]>1,MessagePrint[True,"Sum in denominator not allowed"];Return[$Failed]];
numfs=If[functions==={},{{}->numfs},PFCoefficientRules[numfs,functions]];
numfs[[All,1]]=(#-denfs[[1,1]])&/@numfs[[All,1]];
numfs[[All,2]]=numfs[[All,2]]/denfs[[1,2]]//Together//Cancel;
(*numfs
,{ii1,Length[out]}];
numfs=Union@@numfsL;*)

If[polyQ&&(x0=!=Infinity),
ratLO=Table[
If[MemberQ[{numfs[[ii1,2]]},poly^_Rational,Infinity],
temp=Collect[numfs[[ii1,2]],poly^(1/2),Cancel[Together[#]]&];
,
temp=numfs[[ii1,2]];
];
temp=If[Head[temp]===Plus,List@@temp,{temp}];
temp=Table[temp2=PFFactorList[temp[[ii2]]];
temp2=Select[temp2,#[[1]]===poly&];
temp2=temp2[[All,2]]//Total;
temp2
,{ii2,Length[temp]}];
temp=Min[temp];
temp
,{ii1,Length[numfs]}];
,
ratLO=Series[numfs[[All,2]],x->x0];
ratLO=If[Head[#]===SeriesData,#[[4]]/#[[6]],0]&/@ratLO;
];
numfs[[All,2]]=ratLO;
numfsLOs=Total[# functionsLO]&/@numfs[[All,1]];
numfsLOs=numfsLOs+numfs[[All,2]];

functionsLO=Thread[functions->functionsLO];
If[splitTermsQ,
functionsLO=Table[Pick[functionsLO,Not/@PossibleZeroQ/@numfs[[ii1,1]]],{ii1,Length[numfsLOs]}];
,
numfsLOs=Min[numfsLOs];
];
If[out===0,
If[splitTermsQ,numfsLOs={\[Infinity]},numfsLOs=\[Infinity]]];
If[functionsLOQ,numfsLOs={numfsLOs,functionsLO}];
If[splitTermsQ,numfsLOs=numfsLOs//Transpose];

numfsLOs
];


(* ::Subsection::Closed:: *)
(*3.3.11 PFNeededOrder*)


(* ::Input::Initialization:: *)
Options[PFNeededOrder]:=DeleteDuplicates[Join[{"RecursiveGs"->True,"RecursiveYs"->True},DeleteCases[Options[PFSeriesLO],("Termwise"->_)]]];


(* ::Input::Initialization:: *)
PFNeededOrder[in_,{x_,x0In_,order_},OptionsPattern[]]:=Module[{opt,out,verb,dervRls,functionsLO,tst,temp,orderShift,functionOrders,ii1,Gs,GsNO,rGsQ,GsDone,ii2,rYsQ,polyQ,poly,x0,numfsLOs,functionsLOQ,newfs,infextra,Ys,YsDone,YsNO,fromSqrts,homGRule},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFNeededOrder];
dervRls=OptionValue["DerivativeRules"];
functionsLOQ=OptionValue["ReturnFunctionsLO"];
rGsQ=OptionValue["RecursiveGs"];
rYsQ=OptionValue["RecursiveYs"];
fromSqrts=OptionValue["SquareRoots"];
x0=x0In;
polyQ=MemberQ[{x0},x,Infinity];
poly=x0;

If[(x0===Infinity)||(poly===1/x),
x0=Infinity;
poly=1/x;
,
If[!polyQ,poly=x-x0];
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
If[polyQ,x0=poly];
];

out={in}//Flatten//Normal//DeleteDuplicates;
{dervRls,homGRule}=PFHomogeneousG[dervRls,fromSqrts,x];
out=out/.homGRule//Together//Cancel;

numfsLOs=PFSeriesLO[out,{x,x0},"DerivativeRules"->dervRls,"ReturnFunctionsLO"->True,"Termwise"->True,Sequence@@DeleteCases[FilterRules[opt,Options[PFSeriesLO]],("ReturnFunctionsLO"->_)]];
(*numfsLOs=Transpose[numfsLOs];*)
numfsLOs=Flatten[numfsLOs,1];
functionsLO=Union[Flatten[numfsLOs[[All,2]]]];
If[functionsLO==={},Return[{}]];

orderShift=order-numfsLOs[[All,1]];
functionOrders=numfsLOs[[All,2]];
functionOrders[[All,All,2]]=functionOrders[[All,All,2]]+orderShift;
functionOrders=functionOrders//Flatten//Union;

(*Now we determine the orders for the G's and in retrospect new orders for psi's and Y's*)
GsDone={};
Label["Grem"];
Gs=Select[functionOrders,MatchQ[#[[1]],G[_][__]]&];
Gs=SortBy[Gs,First];

If[(Gs=!={})&&rGsQ,
Gs=Gs[[-1]];
GsDone=Prepend[GsDone,Gs];
functionOrders=DeleteCases[functionOrders,Gs];
(*needed because the integration removes an order in the case of expansion around infinity*)
infextra=If[(x0===Infinity)||(poly===1/x),1,-1];
{GsNO,newfs}=PFNeededOrder[D[Gs[[1]],x]//.dervRls/.{Gs[[1]]->0},{x,x0,Gs[[2]]+infextra},"DerivativeRules"->dervRls,"RecursiveGs"->False,"RecursiveYs"->False,"ReturnFunctionsLO"->True,Sequence@@DeleteCases[opt,("RecursiveGs"->_)|("RecursiveYs"->_)|("ReturnFunctionsLO"->_)]];
functionsLO=Union[functionsLO,newfs];
(*Integration will give the same or higher orders, so no need to correct the order.*)
functionOrders=Join[functionOrders,GsNO];
Goto["Grem"];
];
functionOrders=Join[functionOrders,GsDone];

(*Now we translate the needed orders for the derivatives to the original function*)
While[MemberQ[functionOrders[[All,1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", "_", "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)],
Do[
If[MatchQ[functionOrders[[ii1,1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", "_", "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)],
functionOrders[[ii1,1]]=Integrate[functionOrders[[ii1,1]],x];
(*functionOrders[[ii1,2]]=functionOrders[[ii1,2]]+1;*)
temp=functionOrders[[ii1,2]];
(*If[x0=!=Infinity,
temp=If[temp!=0,temp+1,temp];
,
temp=If[temp!=0,temp-1,temp-2];
];*)
If[x0=!=Infinity,temp=temp+1,temp=temp-1];
functionOrders[[ii1,2]]=temp;
];
,{ii1,Length[functionOrders]}];
];
(*Now we determine the orders for the Y's and in retrospect new orders for psi's*)
YsDone={};
Label["Yrem"];
Ys=Select[functionOrders,MatchQ[#[[1]],Y[_][_][__]]&];

If[(Ys=!={})&&rYsQ,
Ys=Ys[[-1]];
YsDone=Prepend[YsDone,Ys];
functionOrders=DeleteCases[functionOrders,Ys];
(*needed because the integration removes an order in the case of expansion around infinity*)
YsNO=Ys[[1]]/.{Y[a_][1][z__]:>psi[a][1][z]psi[a][1]'[z]};
{YsNO,newfs}=PFNeededOrder[YsNO,{x,x0,Ys[[2]]},"DerivativeRules"->dervRls,"RecursiveGs"->False,"RecursiveYs"->False,"ReturnFunctionsLO"->True,Sequence@@DeleteCases[opt,("RecursiveGs"->_)|("RecursiveYs"->_)|("ReturnFunctionsLO"->_)]];
functionsLO=Union[functionsLO,newfs];
(*Integration will give the same or higher orders, so no need to correct the order.*)
functionOrders=Join[functionOrders,YsNO];
Goto["Yrem"];
];
functionOrders=Join[functionOrders,YsDone];

functionOrders=GatherBy[functionOrders,#[[1]]&];
functionOrders=Thread[functionOrders[[All,1,1]]->(Max/@functionOrders[[All,All,2]])];
functionOrders=Union[functionOrders];

If[functionsLOQ,functionOrders={functionOrders,functionsLO}];
functionOrders
];


(* ::Subsection::Closed:: *)
(*3.3.12 PFcMatrices*)


(* ::Input::Initialization:: *)
Options[PFcMatrices]:=DeleteDuplicates[Join[{"ReturnBcSolution"->False,"FixConstants"->True,"DerivativeRules"->{},"LOInfo"->{{},{}},"ReturnNewLO"->False,"SquareRoots"->{}},DeleteCases[Join[Options[PFFrobeniusSolve]],("NrOfSolutions"->_)]]];


(* ::Input::Initialization:: *)
PFcMatrices[x_,x0In_,OptionsPattern[]]:=Module[{opt,dervRls,bcsolQ,x0,poly,polyQ,singsAll,LOListAll,fs,psis,Ys,psif,bspsi,dervOrderPsi,psiTemp,singPos,psiExpTemp,expOrder,Yf,cM,cs,temp1,logs,csolL1,Yexp,csolL2,temp2,bsY,YTemp,dervOrderY,bsyExp,temp3,csolY,csolComb,fixcpsisQ,nzcond,cfix,allcMs,ii1,ii2,iipsi,poleOrder,poleOrderY,nzPsi1,nzY,nzcondden,newLOQ,los,zcond,nzcondComb,relaxQ,cfixVars,allnzcond,allnzcondden,LOListAlltst,losAll,allnzcondExtraVars},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFcMatrices];
dervRls=OptionValue["DerivativeRules"];
bcsolQ=OptionValue["ReturnBcSolution"];
fixcpsisQ=OptionValue["FixConstants"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
newLOQ=OptionValue["ReturnNewLO"];
(*LOListAll[[All,2]]=Map[Min,LOListAll[[All,2]],{2}];*)

x0=x0In;
polyQ=MemberQ[{x0},x,Infinity];
poly=x0;
If[(x0===Infinity)||(poly===1/x),
singPos=Position[singsAll,Infinity];
x0=Infinity;
poly=1/x;
,
If[!polyQ,poly=x-x0];
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
If[polyQ,
x0=poly;
singPos=Position[singsAll,poly,{1}];
,
singPos=Position[Solve[#==0,x][[All,All,2]]&/@singsAll,x0,{3}];
];
];
If[singPos==={},
LOListAll[[All,2]]=0;
,
LOListAll[[All,2]]=LOListAll[[All,2,singPos[[1,1]]]];
];

fs=dervRls[[All,1,0,1]];
psis=Select[fs,MatchQ[#,psi[_][_]]&]//Union;
Ys=Select[fs,MatchQ[#,Y[_][_]]&]//Union;

allcMs={};
allnzcond={};
allnzcondden={};
losAll={};

(*psi and Y expansions*)
Catch[Do[

psif=psis[[iipsi]];
Yf=Cases[Ys,psif/.psi->Y];
If[Length[Yf]>1,Print["too many Ys ",Yf]];
bspsi=Select[dervRls,MatchQ[#[[1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", "psif", "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&];
If[bspsi==={},Print["error bspsi"];Throw[Return[$Failed]],bspsi=bspsi[[1]]];
psiTemp=bspsi[[1]];
dervOrderPsi=psiTemp[[0,0,1]];
Do[psiTemp=Integrate[psiTemp,x],dervOrderPsi];
(*bspsi=Table[Coefficient[bspsi[[1]]-bspsi[[2]],D[psiTemp,{x,ii1}]],{ii1,0,dervOrderPsi}]//Factor;*)
bspsi=PFbsFromRule[bspsi,x];
expOrder=psiTemp/.LOListAll;
If[Head[expOrder]=!=List,
(*expOrder=PFFindLO[bspsi,{x,x0}];*)
expOrder=PFFrobeniusSolve[bspsi,{x,x0,0},"NrOfSolutions"->0,"ReturnIndicials"->True][[2]];
LOListAll[[Position[LOListAll[[All,1]],psiTemp][[1,1]],2]]=expOrder;
];
expOrder=Max[expOrder]+1+Length[Yf];
psiExpTemp=PFFrobeniusSolve[bspsi,{x,x0,expOrder},Sequence@@FilterRules[opt,Options[PFFrobeniusSolve]]];
If[AnyTrue[psiExpTemp,PossibleZeroQ[Normal[#]]&],Print["error: not enough psi-orders for cMatrix"]];
cM=Array[psif/.{psi[a_][_]:>cpsi[a]},{Length[psiExpTemp],Length[Yf]+1}];
cs=Flatten[cM];
psiExpTemp=psiExpTemp . cM;
(*removing log from psi[1]*)
If[polyQ,
psiExpTemp=PFApartSeries[psiExpTemp,{x,poly,expOrder}];
poleOrder=psiTemp/.LOListAll//Min;
temp1=psiExpTemp[[1]];
temp1=If[Head[temp1]===Plus,(poly^-poleOrder #)&/@temp1,poly^-poleOrder temp1];
temp1=CoefficientList[temp1,x];
,
temp1=psiExpTemp[[1,3]];
];
logs=Union[Cases[temp1,Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logs=Select[logs,MemberQ[{#},x,Infinity]&];
(*If[Length[logs]>1,Print["error logs ",logs]];*)
If[logs==={},
csolL1={},
temp1=Table[Coefficient[temp1,logs[[ii2]],ii1],{ii2,Length[logs]},{ii1,Max[Exponent[temp1,logs[[ii2]]]]}];
(*If[MemberQ[temp1,x,Infinity],Print["error x"]];*)
temp1=CoefficientList[temp1,x];
csolL1=Quiet[Solve[temp1==0,cs],{Solve::svars}];
csolL1=SortBy[csolL1,Length];
csolL1=csolL1[[1]];
];
psiExpTemp=psiExpTemp/.csolL1;
If[Yf==={},
csolY={};
csolL2={};
,
Yf=Yf[[1]];
(*Yexp=psiExpTemp[[1]]^2D[psiExpTemp[[2]]/psiExpTemp[[1]],x];*)
(*Yexp=psiExpTemp[[1]]D[psiExpTemp[[2]],x]-psiExpTemp[[2]]D[psiExpTemp[[1]],x];*)
Yexp=psiExpTemp[[1]]PFSeriesDerv[psiExpTemp[[2]],x]-psiExpTemp[[2]]PFSeriesDerv[psiExpTemp[[1]],x];
Yexp=PFSeriesCollect[Yexp,Log[_],Cancel[Together[#]]&];
If[PossibleZeroQ[Normal[Yexp]],Print["error: not enough Y-orders for cMatrix"]];
(*removing log from Y[1]*)
If[polyQ,
(*poleOrderY=Select[PFFactorList[Yexp],#[[1]]===poly&];
poleOrderY=If[poleOrderY==={},0,poleOrderY[[1,2]]];*)
poleOrderY=PFSeriesLO[Yexp,{x,poly},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];
temp2=PFApartSeries[poly^-poleOrderY Yexp,{x,poly,expOrder-1-poleOrderY}];
Yexp=poly^poleOrderY temp2;
temp2=CoefficientList[temp2,x];
nzPsi1=PFApartSeries[psiExpTemp[[1]],x->poly];
nzPsi1=CoefficientList[Numerator[nzPsi1],x]//Flatten;
nzPsi1={Or@@Thread[nzPsi1!=0]};
,
temp2=Yexp[[3]];
nzPsi1={psiExpTemp[[1,3,1]]!=0};
];
logs=Union[Cases[temp2,Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logs=Select[logs,MemberQ[{#},x,Infinity]&];
(*If[Length[logs]>1,Print["error logs ",logs]];*)
If[logs==={},
csolL2={},
temp2=Table[Coefficient[temp2,logs[[ii2]],ii1],{ii2,Length[logs]},{ii1,Max[Exponent[temp2,logs[[ii2]]]]}];
(*If[MemberQ[temp2,x,Infinity],Print["error x"]];*)
temp2=CoefficientList[temp2,x];
temp2=Flatten[temp2]==0//Thread;
temp2=Join[temp2,nzPsi1];
csolL2=Quiet[Solve[temp2,cs],{Solve::svars}];
csolL2=SortBy[csolL2,Length];
csolL2=csolL2[[1]];
];
psiExpTemp=psiExpTemp[[1]]/.csolL2;
Yexp=Yexp/.csolL2;
psiExpTemp={psiTemp->psiExpTemp};
(*Do[psiExpTemp=Append[psiExpTemp,D[psiExpTemp[[-1]],x]],dervOrderPsi];*)
Do[psiExpTemp=Append[psiExpTemp,PFSeriesDerv[psiExpTemp[[-1]],x]],dervOrderPsi];

bsY=Select[dervRls,MatchQ[#[[1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", "Yf", "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&];
If[bsY==={},Print["error bsY"];Throw[Return[$Failed]],bsY=bsY[[1]]];
YTemp=bsY[[1]];
dervOrderY=YTemp[[0,0,1]];
Do[YTemp=Integrate[YTemp,x],dervOrderY];
(*bsY=Table[Coefficient[bsY[[1]]-bsY[[2]],D[YTemp,{x,ii1}]],{ii1,0,dervOrderY}]//Factor;*)
bsY=PFbsFromRule[bsY,x];
bsyExp=PFCollectFunctions[bsY]/.psiExpTemp;
temp3={Yexp};
(*Do[temp3=Append[temp3,D[temp3[[-1]],x]],dervOrderY];*)
Do[temp3=Append[temp3,PFSeriesDerv[temp3[[-1]],x]],dervOrderY];
If[polyQ,
(*temp3=Table[PFApartSeries[temp3[[ii1]],{x,poly,expOrder-ii1}],{ii1,Length[temp3]}];
bsyExp=Table[PFApartSeries[bsyExp[[ii1]],{x,poly,expOrder-Length[bsyExp]+ii1}],{ii1,Length[bsyExp]}];*)
temp3=PFApartSeries[bsyExp temp3,{x,poly,1}];
temp3=PFApartSeries[Total[temp3],x->poly];
temp3=Flatten[CoefficientList[Numerator[temp3],x]];
{nzPsi1,nzY}=Flatten[CoefficientList[Numerator[PFApartSeries[#,x->poly]],x]]&/@{psiExpTemp[[1,2]],Yexp};
nzY={Or@@Thread[nzPsi1!=0],Or@@Thread[nzY!=0]};
,
temp3=bsyExp . temp3;
temp3=temp3[[3]];
nzY={psiExpTemp[[1,2,3,1]]!=0,Yexp[[3,1]]!=0};
];
temp3=Thread[temp3==0];
If[temp3==={},
csolY={};
,
temp3=Join[temp3,nzY];
csolY=Quiet[Solve[temp3,cs],{Solve::svars}];
csolY=SortBy[csolY,Length];
csolY=csolY[[1]];
];
];
csolComb=Join[csolL1,csolL2,csolY];
csolComb[[All,2]]=csolComb[[All,2]]//.csolComb;
cM=cM/.csolComb;
cM=cM//Together//Cancel;

psiExpTemp=psiExpTemp[[1]]/.csolY;
psiExpTemp=PFSeriesCollect[psiExpTemp,Log[_],Cancel[Together[#]]&];

If[fixcpsisQ,
(*psiExpTemp=psiExpTemp[[1]]/.csolY;*)
If[Yf==={},
If[polyQ,
nzcond=Numerator[PFApartSeries[psiExpTemp,x->poly]];
nzcond=Flatten[CoefficientList[nzcond,x]];
nzcond={Or@@Thread[nzcond!=0]};
,
nzcond={psiExpTemp[[3,1]]}/.{HoldPattern[Complex[a_,b_]]:>{a,b}}//Flatten;
nzcond=Thread[nzcond!=0];
];
,
Yexp=Yexp/.csolY;
Yexp=PFSeriesCollect[Yexp,Log[_],Cancel[Together[#]]&];
If[polyQ,
nzcond=Numerator[PFApartSeries[{psiExpTemp[[2]],Yexp},x->poly]];
nzcond=(Or@@Thread[Flatten[CoefficientList[#,x]]!=0])&/@nzcond;
,
nzcond={psiExpTemp[[2,3,1]],Yexp[[3,1]]}/.{HoldPattern[Complex[a_,b_]]:>{a,b}}//Flatten;
nzcond=Thread[nzcond!=0];
];
];
nzcondden=Select[Flatten[Denominator[cM]],MemberQ[{#},cpsi[_][__],Infinity]&];
nzcondden=Thread[nzcondden!=0];

AppendTo[allnzcond,nzcond];
AppendTo[allnzcondden,nzcondden];
];

If[Yf==={},
If[polyQ,
(*los=PFApartSeries[psiExpTemp,x->poly];
los=Select[PFFactorList[los],#[[1]]===poly&];
los=If[los==={},0,los[[1,2]]];*)
los=PFSeriesLO[psiExpTemp,{x,poly},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];
,
los=psiExpTemp[[4]]/psiExpTemp[[6]];
];
los={psiTemp->los};
,
Yexp=Yexp/.csolY;
If[polyQ,
(*los=PFApartSeries[{psiExpTemp[[2]],Yexp},x->poly];
los=Select[PFFactorList[#],#[[1]]===poly&]&/@los;
los=If[#==={},0,#[[1,2]]]&/@los;*)
los=PFSeriesLO[#,{x,poly},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@{psiExpTemp[[2]],Yexp};
,
los={psiExpTemp[[2,4]]/psiExpTemp[[2,6]],Yexp[[4]]/Yexp[[6]]};
];
los=Thread[{psiTemp,YTemp}->los];
];

If[bcsolQ,cM={cM,csolComb}];
allcMs=Append[allcMs,psiTemp[[0]]->cM];
losAll=Flatten[{losAll,los}];
If[newLOQ,allcMs=Flatten[{allcMs,los}]];

,{iipsi,Length[psis]}]];

LOListAll[[All,2]]=Min/@LOListAll[[All,2]];
LOListAlltst=Thread[LOListAll[[All,1]]->(LOListAll[[All,1]]/.losAll)];
If[LOListAll=!=LOListAlltst,Print["Warning: LOcM is not LOMin: ",{LOListAll,LOListAlltst}]];

If[fixcpsisQ&&(psis=!={}),
relaxQ=False;
Label["relax"];
zcond=Table[PFSeriesStorage[cpsi[iipsi],{x,x0}],{iipsi,psis[[All,0,1]]}];
zcond=If[Head[#]===PFSeriesStorage,{},#]&/@zcond;
If[relaxQ,
(*nzcond={Or@@Thread[cfixVars!=0]};*)
zcond=If[Length[#]>0,Most[#],#]&/@zcond;
Do[PFSeriesStorage[cpsi[psis[[ii1,0,1]]],{x,x0}]=zcond[[ii1]],{ii1,Length[zcond]}];
];
zcond=Thread[Flatten[zcond]==0];
cfixVars=Union[Cases[allcMs[[All,2]],cpsi[_][__],Infinity]];
(*Print[{nzcondden,nzcond,zcond}];*)
allnzcondExtraVars={allnzcondden,allnzcond}/.{Unequal->List,Or->List,And->List,Equal->List}//Variables;
allnzcondExtraVars=DeleteCases[allnzcondExtraVars,cpsi[_][__]]//Union;
If[allnzcondExtraVars=!={},
allnzcondExtraVars=Thread[allnzcondExtraVars->RandomPrime[{100,1000},Length[allnzcondExtraVars]]];
];
nzcondComb=Union[Flatten[{allnzcondden,allnzcond}]]/.allnzcondExtraVars;
nzcondComb=Union[Flatten[{nzcondComb,zcond}]];
(*cfix=FindInstance[Thread[Join[Flatten[Denominator[cM]],nzcond]!=0],cfix,Integers];
cfix=cfix[[1]];*)
(*cfix=Maximize[{-Total[Abs/@cfix],nzcond},cfix,Integers];*)

TimeConstrained[
cfix=Quiet[Check[Minimize[{Total[Abs/@cfixVars],nzcondComb/.{a:cpsi[_][__]:>-a}},cfixVars,Integers],If[relaxQ,
Print["error: no bc values"]
,
(*Print["Relaxing zero condition for bc's"];*)
Print["         Removing zero condition for bc's, log will likely remain"];
relaxQ=True;Goto["relax"]
],{Minimize::infeas}],{Minimize::infeas,Minimize::consc,Infinity::indet}];
If[Head[cfix]===Minimize,Pause[3]];
cfix[[2,All,2]]=-cfix[[2,All,2]];
cfix=cfix[[2]];
,
1,Quiet[Check[
cfix=FindInstance[nzcondComb,cfixVars,Integers];
,
cfix=FindInstance[nzcondComb,cfixVars,Rationals];
]
,{FindInstance::nsmet,FindInstance::nddc}];
If[(cfix===$Failed)||(Head[cfix]===FindInstance),Print["         FindInstance failed -> Removing zero condition for bc's, log will likely remain"];
relaxQ=True;
Goto["relax"];
];
cfix=cfix[[1]];
];
(*cM=cM/.cfix;
csolComb=Join[csolComb,cfix];*)
allcMs[[All,2]]=allcMs[[All,2]]/.cfix;
];

allcMs
];


(* ::Subsection::Closed:: *)
(*3.3.13 PFSeries*)


(* ::Input::Initialization:: *)
Options[PFSeries]:={"SquareRoots"->{},"DerivativeRules"->{},"LOInfo"->{{},{}},"FixConstants"->True};


(* ::Input::Initialization:: *)
PFSeries[in_,{x_,x0In_,orderIn_},OptionsPattern[]]:=Module[{opt,verb,out,dervRls,neededOrders,psis,Ys,YTemp,Gs,psiTemp,psif,bspsi,dervOrderPsi,psiExpTemp,psiExpTempL,allExps,Gtemp,GtempExp,x0,poly,polyQ,infextra,ii1,ii2,iipsi,cM,logTst,logTstlogs,YTempExp,fixcpsisQ,c0,helperF,Gconst,neededSolutions,helper0,temp,tempLO,nzPos,sqrts,order,fromSqrts,homGRule,G0,sqrtFac},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFSeries];
dervRls=OptionValue["DerivativeRules"];
fixcpsisQ=OptionValue["FixConstants"];
fromSqrts=OptionValue["SquareRoots"];
x0=x0In;
polyQ=MemberQ[{x0},x,Infinity];
poly=x0;
order=orderIn;
If[!polyQ,order=Ceiling[order]];

If[x0===Infinity,
poly=1/x;
,
If[!polyQ,poly=x-x0];
poly=PFFactorList[poly];
poly=Select[poly,MemberQ[#,x,Infinity]&];
If[Length[poly]=!=1,Print["polynomial factorizable"];Return[$Failed]];
poly=Times@@Power@@@poly;
];

If[polyQ,
x0=poly;
helperF[ex_List,fs_,repl_,or_]:=helperF[#,fs,repl,or]&/@ex;
helperF[ex_,fs_,repl_,or_]:=PFApartSeries[Total[PFApartSeries[
SquareRootToNumerator[#/.repl,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]]
,{x,poly,or},Sequence@@FilterRules[opt,Options[PFApartSeries]]]&/@PFCollectFunctions[ex,fs,"ListOutput"->True]],{x,poly,or},Sequence@@FilterRules[opt,Options[PFApartSeries]]];
];

out=in//Normal;
{dervRls,homGRule}=PFHomogeneousG[dervRls,fromSqrts,x];
out=out/.homGRule//Together//Cancel;

helper0[ex_List,or_]:=helper0[#,or]&/@ex;
(*helper0[ex_,or_]:=Total[If[PFSeriesLO[#,{x,x0},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]>or,0,#]&/@PFCollectFunctions[ex,"ListOutput"->True]];*)
helper0[ex_,or_]:=(temp=PFCollectFunctions[ex,"ListOutput"->True];
tempLO=PFSeriesLO[#,{x,x0},"DerivativeRules"->dervRls,Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@temp;
nzPos=Position[(#>or)&/@tempLO,False][[All,1]];
temp=If[(nzPos==={})&&(!polyQ),
tempLO=Min[tempLO];
If[tempLO===DirectedInfinity[1],tempLO=or+1];
SeriesData[x,x0,{},Numerator[tempLO],Numerator[tempLO],Denominator[tempLO]]
,
temp[[nzPos]]//Total
];
If[(!polyQ)&&FreeQ[{temp},psi[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|Y[_][_][__]|G[_][__]|sqrt[_][__],Infinity],
temp=Series[temp,{x,x0,or}];
If[Head[temp]=!=SeriesData,temp=temp+O[x-x0]^(or+1)];
];
temp
);

out=helper0[out,order];

neededOrders=PFNeededOrder[out,{x,x0,order},"DerivativeRules"->dervRls,Sequence@@FilterRules[opt,Options[PFNeededOrder]]];
If[!polyQ,neededOrders[[All,2]]=Ceiling[neededOrders[[All,2]]]];

psis=Select[neededOrders,MatchQ[#[[1]],psi[_][_][__]]&];
Ys=Select[neededOrders,MatchQ[#[[1]],Y[_][_][__]]&];
Ys=SortBy[Ys,#[[1]]&];
Gs=Select[neededOrders,MatchQ[#[[1]],G[_][__]]&];
Gs=SortBy[Gs,#[[1]]&];
sqrts=Select[neededOrders,MatchQ[#[[1]],sqrt[_][__]]&];
sqrts=SortBy[sqrts,#[[1]]&];
If[Complement[neededOrders,psis,Ys,Gs,sqrts]=!={},Print["error: unkown functions: ",Complement[neededOrders,psis,Ys,Gs,sqrts][[All,1]]]];
If[polyQ,
allExps={};
,
allExps=Table[sqrts[[ii1,1]]->Series[sqrts[[ii1,1]]/.fromSqrts,{x,x0,Ceiling[sqrts[[ii1,2]]]},Assumptions->If[x0=!=DirectedInfinity[1],{x>x0},{}]],{ii1,Length[sqrts]}];
];
(*psi and Y expansions*)
Catch[Do[
psiTemp=psis[[iipsi]];
psif=psiTemp[[1,0]];
YTemp=Select[Ys,(#[[1,0]]/.{Y->psi})===psif&];
If[Length[YTemp]>1,Print["too many Ys ",YTemp]];

bspsi=Select[dervRls,MatchQ[#[[1]],\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "_", "]"}], "[", "psif", "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)]&];
If[bspsi==={},Print["error bspsi"];Throw[Return[$Failed]],bspsi=bspsi[[1]]];
dervOrderPsi=bspsi[[1,0,0,1]];

psiExpTempL=PFSeriesStorage[psiTemp[[1]],{x,x0,psiTemp[[2]]}];

If[Head[psiExpTempL]===PFSeriesStorage,
(*bspsi=Table[Coefficient[bspsi[[1]]-bspsi[[2]],D[psiTemp[[1]],{x,ii1}]],{ii1,0,dervOrderPsi}]//Factor;*)
bspsi=PFbsFromRule[bspsi,x];
cM=PFSeriesStorage[psiTemp[[1,0]],{x,x0}];
If[Head[cM]===PFSeriesStorage,
cM=PFcMatrices[x,x0,Sequence@@FilterRules[opt,Options[PFcMatrices]]];
cM=psiTemp[[1,0]]/.cM;
(*DownValues[PFSeriesStorage]=Select[DownValues[PFSeriesStorage],!((Length[#[[1,1,2]]]===2)&&(#[[1,1,1]]===psiTemp[[1]]))&];*)
PFSeriesStorage[psiTemp[[1,0]],{x,x0}]=cM;
];
neededSolutions=Position[AllTrue[#,PossibleZeroQ]&/@cM,False][[-1,1]];
cM=cM[[1;;neededSolutions]];
psiExpTempL=PFFrobeniusSolve[bspsi,{x,x0,psiTemp[[2]]},"NrOfSolutions"->neededSolutions,Sequence@@DeleteCases[FilterRules[opt,Options[PFFrobeniusSolve]],"NrOfSolutions"->_]];
psiExpTempL=psiExpTempL . cM;
If[polyQ,
psiExpTempL[[1]]=PFApartSeries[psiExpTempL[[1]],{x,poly,psiTemp[[2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]];
,
(*psiExpTempL[[1]]=Series[psiExpTempL[[1]],{x,x0,psiTemp[[2]]}];*)
(*psiExpTempL[[1,3]]=psiExpTempL[[1,3]]//Together//Cancel;*)
psiExpTempL[[1]]=PFSeriesCollect[psiExpTempL[[1]],Log[_],Cancel[Together[#]]&];
];
logTstlogs=Union[Cases[{psiExpTempL[[1]]},Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logTstlogs=Select[logTstlogs,MemberQ[{#},x,Infinity]&];
logTst=Table[Coefficient[psiExpTempL[[1]]//Normal,logTstlogs[[ii1]],ii2],{ii1,Length[logTstlogs]},{ii2,Exponent[psiExpTempL[[1]],logTstlogs[[ii1]]]}];
If[!AllTrue[Flatten[logTst],PossibleZeroQ],Print["error log: ",logTstlogs];(*Throw[Return[$Failed]]*)];
DownValues[PFSeriesStorage]=Select[DownValues[PFSeriesStorage],!((Length[#[[1,1,2]]]===3)&&(#[[1,1,1]]===psiTemp[[1]])&&(#[[1,1,2,1;;2]]==={x,x0}))&];
With[{o=psiTemp[[2]]},PFSeriesStorage[psiTemp[[1]],{x,x0,_?(#<=o&)}]=psiExpTempL];
,
If[polyQ,
psiExpTempL[[1]]=PFApartSeries[psiExpTempL[[1]],{x,poly,psiTemp[[2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]];
,
psiExpTempL[[1]]=Series[psiExpTempL[[1]],{x,x0,psiTemp[[2]]}];
];
];
psiExpTemp={psiTemp[[1]]->psiExpTempL[[1]]};
(*Do[psiExpTemp=Append[psiExpTemp,D[psiExpTemp[[-1]],x]],dervOrderPsi-1];*)
Do[psiExpTemp=Append[psiExpTemp,PFSeriesDerv[psiExpTemp[[-1]],x]],dervOrderPsi-1];
allExps=Join[allExps,psiExpTemp];

If[YTemp=!={},
YTemp=YTemp[[1]];
YTempExp=PFSeriesStorage[YTemp[[1]],{x,x0,YTemp[[2]]}];

If[Head[YTempExp]===PFSeriesStorage,
(*YTempExp=psiExpTempL[[1]]D[psiExpTempL[[2]],x]-psiExpTempL[[2]]D[psiExpTempL[[1]],x];*)
YTempExp=psiExpTempL[[1]]PFSeriesDerv[psiExpTempL[[2]],x]-psiExpTempL[[2]]PFSeriesDerv[psiExpTempL[[1]],x];
If[polyQ,
YTempExp=PFApartSeries[YTempExp,{x,poly,YTemp[[2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]];
,
(*YTempExp=Series[YTempExp,{x,x0,YTemp[[2]]}];*)
(*YTempExp[[3]]=YTempExp[[3]]//Together//Cancel;*)
YTempExp=PFSeriesCollect[YTempExp,Log[_],Cancel[Together[#]]&];
];
logTstlogs=Union[Cases[{YTempExp},Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logTstlogs=Select[logTstlogs,MemberQ[{#},x,Infinity]&];
logTst=Table[Coefficient[YTempExp//Normal,logTstlogs[[ii1]],ii2],{ii1,Length[logTstlogs]},{ii2,Exponent[YTempExp,logTstlogs[[ii1]]]}];
If[!AllTrue[Flatten[logTst],PossibleZeroQ],Print["error log Y: ",logTstlogs];(*Throw[Return[$Failed]]*)];
DownValues[PFSeriesStorage]=Select[DownValues[PFSeriesStorage],!((Length[#[[1,1,2]]]===3)&&(#[[1,1,1]]===YTemp[[1]])&&(#[[1,1,2,1;;2]]==={x,x0}))&];
With[{o=YTemp[[2]]},PFSeriesStorage[YTemp[[1]],{x,x0,_?(#<=o&)}]=YTempExp];
,
If[polyQ,
YTempExp=PFApartSeries[YTempExp,{x,poly,YTemp[[2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]];
,
YTempExp=Series[YTempExp,{x,x0,YTemp[[2]]}];
];
];

YTempExp={YTemp[[1]]->YTempExp};
(*Do[YTempExp=Append[YTempExp,D[YTempExp[[-1]],x]],1];*)
Do[YTempExp=Append[YTempExp,PFSeriesDerv[YTempExp[[-1]],x]],1];
allExps=Join[allExps,YTempExp];
];
,{iipsi,Length[psis]}]];

(*G expansions*)
Do[
Gtemp=Gs[[ii2]];
GtempExp=PFSeriesStorage[Gtemp[[1]],{x,x0,Gtemp[[2]]}];

If[Head[GtempExp]===PFSeriesStorage,
GtempExp=D[Gtemp[[1]],x]//.dervRls;
sqrtFac=Union[Cases[{GtempExp},sqrt[_][__],Infinity]];
sqrtFac=Times@@Select[sqrtFac,(#^2/.fromSqrts)=!=poly&];
infextra=If[(x0===Infinity)||(poly===1/x),1,-1];
(*/.allExps;
GtempExp=PFCollectFunctions[GtempExp,allExps[[All,1]]];*)
GtempExp=helper0[GtempExp,Gtemp[[2]]+infextra];
If[polyQ,
GtempExp=helperF[GtempExp,allExps[[All,1]],allExps,Gtemp[[2]]+infextra];
,
(*GtempExp=PFCollectFunctions[GtempExp,allExps[[All,1]]];
GtempExp=Quiet[GtempExp/.allExps,{Series::sbyc}];*)
GtempExp=GtempExp/.allExps;
If[Head[GtempExp]=!=SeriesData,
GtempExp=GtempExp+SeriesData[x,x0,{},Gtemp[[2]]+infextra,Gtemp[[2]]+infextra+1,1];
GtempExp=PFSeriesCollect[GtempExp,Log[_],Cancel[Together[#]]&];
];
];

Gconst=PFSeriesStorage[Gtemp[[1,0]],{x,x0}];
If[Head[Gconst]===PFSeriesStorage,
Gconst=Gtemp[[1,0]]];

If[polyQ,
GtempExp=PFApartSeriesIntegrate[GtempExp,{x,poly,Gtemp[[2]]},"IntegrationConstant"->G0,"ForceSquareRootFactor"->sqrtFac,Sequence@@FilterRules[opt,Options[PFApartSeriesIntegrate]]];
(*GtempExp=GtempExp//Normal//TrigToExp;
c0=PFApartSeriesCoefficient[GtempExp,{x,poly,0},Sequence@@FilterRules[opt,Options[PFApartSeries]]]/.{Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__]->0,x->0};
GtempExp=GtempExp-c0;*)
GtempExp=GtempExp/.{G0->Gconst};
(*GtempExp=GtempExp+Gconst;*)

(*GtempExp=PFApartSeries[GtempExp,{x,poly,Gtemp[[2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]];*)
,
GtempExp=Integrate[GtempExp,x]/.logFactorRl;
If[(!PossibleZeroQ[Normal[GtempExp]])&&(Gtemp[[2]]>=0),
GtempExp=GtempExp-(SeriesCoefficient[GtempExp,{x,x0,0}]/.{Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__]->0,x->0});
];
(*GtempExp[[3]]=GtempExp[[3]]//Together//Cancel;*)
GtempExp=PFSeriesCollect[GtempExp,Log[_],Cancel[Together[#]]&];
GtempExp=GtempExp+Gconst;
(*GtempExp=Series[GtempExp,{x,x0,Gtemp[[2]]}];*)
];

If[fixcpsisQ,
logTstlogs=Union[Cases[{GtempExp},Log[_]|ArcTanh[_]|ArcTan[_]|RootSum[_,_]|PFII[__],Infinity]];
logTstlogs=Select[logTstlogs,MemberQ[{#},x,Infinity]&];
logTst=Table[Coefficient[GtempExp//Normal,logTstlogs[[ii1]],ii2],{ii1,Length[logTstlogs]},{ii2,Exponent[GtempExp,logTstlogs[[ii1]]]}];
If[!AllTrue[Flatten[logTst],PossibleZeroQ],Print["         Warning: log G: ",logTstlogs];(*Throw[Return[$Failed]]*)];
];

DownValues[PFSeriesStorage]=Select[DownValues[PFSeriesStorage],!((Length[#[[1,1,2]]]===3)&&(#[[1,1,1]]===Gtemp[[1]])&&(#[[1,1,2,1;;2]]==={x,x0}))&];
With[{o=Gtemp[[2]]},PFSeriesStorage[Gtemp[[1]],{x,x0,_?(#<=o&)}]=GtempExp];
,
If[polyQ,
GtempExp=PFApartSeries[GtempExp,{x,poly,Gtemp[[2]]},Sequence@@FilterRules[opt,Options[PFApartSeries]]];
,
GtempExp=Series[GtempExp,{x,x0,Gtemp[[2]]}];
];
];
GtempExp=Gtemp[[1]]->GtempExp;
allExps=Append[allExps,GtempExp];
,{ii2,Length[Gs]}];

If[polyQ,
out=helperF[out,allExps[[All,1]],allExps,order];
,
(*out=PFCollectFunctions[out,allExps[[All,1]]];
out=Quiet[out/.allExps,{Series::sbyc}];*)
out=out/.allExps;
(*out=Series[out,{x,x0,order}];*)
out=out/.{HoldPattern[SeriesData[a1_,a2_,a3_,a4_,a5_,a6_]]:>SeriesData[a1,a2,a3//Together//Cancel,a4,a5,a6]};
];

out
];


(* ::Subsection::Closed:: *)
(*3.3.14 PFCollectFunctions & PFCoefficientRules*)


(* ::Input::Initialization:: *)
Options[PFCollectFunctions]:={"ListOutput"->False};


(* ::Input::Initialization:: *)
PFCollectFunctions[in_List|in_Rule _,OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFCollectFunctions];
inF=in/.{Rule->List}//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFCollectFunctions[inFS[[ii1]],opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List|intemp_Rule]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFCollectFunctions[in_List|in_Rule,functions_,OptionsPattern[]]:=
Module[{opt,inF,inFS,inFRl,inFSI,temp,tempMapF,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFCollectFunctions];
inF=in/.{Rule->List}//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[inFSI=Table[temp=PFCollectFunctions[inFS[[ii1]],functions,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List|intemp_Rule]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out];


(* ::Input::Initialization:: *)
PFCollectFunctions[in_,{},opt:OptionsPattern[]]:=If[OptionValue["ListOutput"],{Factor[Normal[in]]},Factor[Normal[in]]]


(* ::Input::Initialization:: *)
PFCollectFunctions[in_,opt:OptionsPattern[]]:=PFCollectFunctions[in,Union[Cases[{in},psi[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|Y[_][_][__]|G[_][__]|sqrt[_][__],Infinity]],opt]


(* ::Input::Initialization:: *)
PFCollectFunctions[in_,functionsIn_,OptionsPattern[]]:=Module[{opt,out,functions,listQ,num,den},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFCollectFunctions];
listQ=OptionValue["ListOutput"];
functions=functionsIn;
functions=Union[Flatten[{functions}]];
out=in//Normal;
(*out=out//Factor;*)
out=If[Head[out]===Plus,List@@out,{out}];
out=out//Cancel;
den=PolynomialLCM@@Denominator[out];
num=Total[out den//Cancel];
num=MonomialList[num,functions];
out=Factor[num/den];
(*{num,den}=NumeratorDenominator[out];
out=Factor[MonomialList[Numerator[out],functions]/Denominator[out]];*)
If[!listQ,out=Total[out]];
out
];


(* ::Input::Initialization:: *)
PFCoefficientRules[in_,functionsIn_,OptionsPattern[]]:=Module[{opt,out,functions,exps},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFCoefficientRules];
If[Head[in]===List,Print["PFCoefficientRules doesn't allow Lists"];Return[$Failed]];
functions=functionsIn;
functions=Flatten[{functions}];
out=in;
out=PFCollectFunctions[out,functions,"ListOutput"->True];
exps=Exponent[#,functions]&/@out;
out=out/.Thread[functions->1];
out=Thread[exps->out];
out
];


(* ::Subsection::Closed:: *)
(*3.3.15 PFbsFromRule*)


(* ::Input::Initialization:: *)
Options[PFbsFromRule]:={};


(* ::Input::Initialization:: *)
PFbsFromRule[dervRlIn_,x_,OptionsPattern[]]:=Module[{opt,dervRl,lhs,varPos,dervOrder,fs,ordinaryQ,bs,dervTable,a,asol},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFbsFromRule];
dervRl=Flatten[{dervRlIn}];
If[Length[dervRl]=!=1,Print["error: need exactly one rule"];Return[$Failed]];
dervRl=dervRl[[1]];
lhs=dervRl[[1]];
varPos=Position[List@@lhs,x][[1,1]];
dervOrder=lhs[[0,0,varPos]];
fs={lhs};
Do[fs=Append[fs,Integrate[fs[[-1]],x]],dervOrder];
fs=fs//Reverse;
ordinaryQ=PolynomialQ[dervRl[[2]],fs]&&AllTrue[fs,Exponent[dervRl[[2]],#]<=1&];
If[ordinaryQ,
bs=Coefficient[dervRl[[1]]-dervRl[[2]],#]&/@fs//Together//Cancel;
,
dervOrder=dervOrder+1;
dervTable=fs//.dervRl;
dervTable=Append[dervTable,D[dervTable[[-1]],x]//.dervRl]//Together//Cancel;
bs=Array[a,dervOrder+1]/.{a[dervOrder+1]->1};
dervTable=dervTable(PolynomialLCM@@Denominator[dervTable]);
asol=CoefficientRules[bs . dervTable,fs][[All,2]];
asol=Solve[asol==0,Most[bs]];
If[asol==={},Print["no higher-order solution"];Return[$Failed]];
bs=bs/.asol[[1]]//Together//Cancel;
];
bs
];


(* ::Subsection::Closed:: *)
(*3.3.16 PFFunctionAnsatz*)


(* ::Input::Initialization:: *)
Options[PFFunctionAnsatz]:={"SquareRoots"->{},"LOInfo"->{{},{}},"DerivativeRules"->{},"MaxPowers"->10,"ListOutput"->False,"Unknowns"->Global`a,"Verbose"->1};


(* ::Input::Initialization:: *)
PFFunctionAnsatz[functions_,ellipticScalings_,minPowers_,maxPoles_,x_,OptionsPattern[]]:=Module[{opt,singsAll,LOListAll,functionsLO,dervRls,ellipticFunctionScalings,functionPowers,ii1,as,iter,ansatzF,ansatzFLOs,ii2,maxPowers,Gpos,asEqs,fromSqrts,sqrtpos,listQ,a,aPowers,maxPowersIn,verb},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFunctionAnsatz];
{singsAll,LOListAll}=OptionValue["LOInfo"];
dervRls=OptionValue["DerivativeRules"];
fromSqrts=OptionValue["SquareRoots"];
maxPowers=maxPowersIn=OptionValue["MaxPowers"];
listQ=OptionValue["ListOutput"];
a=OptionValue["Unknowns"];
verb=OptionValue["Verbose"];
ellipticFunctionScalings=EllipticScaling[functions,dervRls,x];
If[Head[maxPowers]=!=List,
Gpos=Position[functions,G[_][__]][[All,1]];
sqrtpos=Position[functions,sqrt[_][__]][[All,1]];
(*maxPowers=ConstantArray[\[Infinity],Length[functions]];*)
maxPowers=ConstantArray[maxPowers,Length[functions]];
maxPowers[[Gpos]]=4;
maxPowers[[sqrtpos]]=1;
];
as=functionPowers=Array[a,Length[functions]];
ellipticFunctionScalings=ellipticFunctionScalings . functionPowers-ellipticScalings;
ellipticFunctionScalings=Quiet[Solve[ellipticFunctionScalings==0,functionPowers],{Solve::svars}];
If[ellipticFunctionScalings==={},MessagePrint[verb>=1,"no valid ansatz 1"];Return[If[listQ,{},0]]];
ellipticFunctionScalings=ellipticFunctionScalings[[1]];

functionPowers=functionPowers/.ellipticFunctionScalings;
as=Complement[as,ellipticFunctionScalings[[All,1]]];
aPowers=minPowers<=functionPowers<=maxPowers;
aPowers=Thread[aPowers];
If[as==={},
If[(Union[aPowers]=!={True})&&(aPowers=!={}),MessagePrint[verb>=1,"no valid ansatz 2"];
Return[If[listQ,{},0]]];
functionPowers={functionPowers};
,
(*aPowers=Table[Reduce[aPowers,{as[[ii1]]},DeleteCases[as,as[[ii1]]]],{ii1,Length[as]}];*)
aPowers=RegionBounds[ImplicitRegion[aPowers,Evaluate[as]]];
aPowers=Ceiling[aPowers];
If[MemberQ[aPowers,{_,-\[Infinity]}|{\[Infinity],_}],
MessagePrint[verb>=1,"no valid ansatz 3"];
Return[If[listQ,{},0]];
];

iter={as,aPowers[[All,1]],aPowers[[All,2]]}//Transpose;
aPowers=Table[functionPowers,Evaluate[Sequence@@iter]];
aPowers=Flatten[aPowers,Length[Dimensions[aPowers]]-2];
aPowers=Select[aPowers,AllTrue[#,Head[#]===Integer&]&];
functionPowers=Select[aPowers,And@@Thread[minPowers<=#<=maxPowers]&];
];

(*ellipticFunctionScalings=aPowers . Transpose[ellipticFunctionScalings];
functionPowers=Position[(#===ellipticScalings)&/@ellipticFunctionScalings,True][[All,1]];
functionPowers=aPowers[[functionPowers]];*)

If[(functionPowers==={})&&(functions=!={}),MessagePrint[verb>=1,"no valid ansatz 4"];Return[If[listQ,{},0]]];

If[Max[Flatten[functionPowers]]>=Max[maxPowersIn],
Print["Warning: boundary of ansatz set reached, full ansatz might be infinite"];
];

ansatzF=Times@@(functions^#)&/@functionPowers;
If[functions==={},
ansatzFLOs={ConstantArray[0,Length[singsAll]]};
,
functionsLO=PFSeriesLO[functions,{x,#},Sequence@@FilterRules[opt,Options[PFSeriesLO]]]&/@singsAll;

ansatzFLOs=functionPowers . Transpose[functionsLO];
];
Do[ansatzF[[ii1]]=ansatzF[[ii1]]singsAll[[ii2]]^Ceiling[maxPoles[[ii2]]-ansatzFLOs[[ii1,ii2]]];
ansatzFLOs[[ii1,-1]]=ansatzFLOs[[ii1,-1]]-Ceiling[maxPoles[[ii2]]-ansatzFLOs[[ii1,ii2]]]Exponent[singsAll[[ii2]],x];
,{ii1,Length[ansatzF]},{ii2,Length[singsAll]-1}];

ansatzF=Table[{ansatzF[[ii1]],PFpolyAnsatz[x,Floor[ansatzFLOs[[ii1,-1]]-maxPoles[[-1]]],a[ii1]]},{ii1,Length[ansatzF]}];

If[!listQ,ansatzF=ansatzF[[All,1]] . ansatzF[[All,2]]];

ansatzF
];


(* ::Subsection::Closed:: *)
(*3.3.17 PFHomogeneousG*)


(* ::Input::Initialization:: *)
Options[PFHomogeneousG]:={};


(* ::Input::Initialization:: *)
PFHomogeneousG[dervRlsIn_,fromSqrts_,x_,OptionsPattern[]]:=Module[{opt,dervRls,Gs,Gpos,a,sqrtFacs,sqrtDervRl,ii1,temprhs,eqs,out,sqrtFacsDen},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFHomogeneousG];
dervRls=dervRlsIn;
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
If[Head[dervRls]=!=List,dervRls={dervRls}];
Gs=Integrate[dervRls[[All,1]],x];
Gpos=Position[Gs,G[_][__]][[All,1]];
Gs=Gs[[Gpos]];
dervRls=dervRls[[Gpos]];
sqrtFacs=Times@@(fromSqrts[[All,1]]^Array[a,Length[fromSqrts]]);
temprhs=D[sqrtFacs,x]/sqrtFacs/.sqrtDervRl//Factor;
out=Table[eqs=Coefficient[dervRls[[ii1,2]]//.dervRls,Gs[[ii1]]];
eqs=CoefficientList[Numerator[Cancel[Together[temprhs-eqs]]],x];
{sqrtFacs^-1/.Solve[eqs==0,Array[a,Length[fromSqrts]]][[1]],
dervRls[[ii1]]/.{Gs[[ii1]]->0}}
,{ii1,Length[Gs]}];
sqrtFacs=out[[All,1]];
sqrtFacsDen=sqrtFacs/(sqrtFacs^2/.fromSqrts);
dervRls=dervRlsIn;
dervRls[[Gpos,2]]=out[[All,2,2]]sqrtFacs;
{dervRls,Thread[Gs->(Gs sqrtFacsDen)]}
];


(* ::Subsection::Closed:: *)
(*3.3.18 PFIntegrateOutDerivativesG*)


(* ::Input::Initialization:: *)
Options[PFIntegrateOutDerivativesG]:=DeleteDuplicates[Join[{"DerivativeRules"->{},"SquareRoots"->{},"LOInfo"->{{},{}},"ExtraUnknowns"->False,"Verbose"->1,"ReturnRemainder"->False,"ExtraOrders"->0,"MaxDegree"->1000,"MaxPrimes"->150},DeleteCases[Options[PFSampleSolve],("MaxDegree"->_)|("MaxPrimes"->_)]]];


(* ::Input::Initialization:: *)
PFIntegrateOutDerivativesG[in_List,x_,OptionsPattern[]]:=Module[{opt,out,verb,inF,inFS,inFSI,inFRl,ii1,tempMapF,temp,monitorF},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFIntegrateOutDerivativesG];
verb=OptionValue["Verbose"];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];

inF=in//Flatten//Union;
inFS=inF//Together//Cancel;
inFRl=Thread[inF->inFS];
inFS=SortBy[Union[inFS],LeafCount]//Reverse;

Catch[monitorF[inFSI=Table[temp=PFIntegrateOutDerivativesG[inFS[[ii1]],x,opt];
If[temp===$Failed,Throw[Return[$Failed]]];
temp,{ii1,Length[inFS]}];
,ProgressBar[ii1,Length[inFS]]
]
];

inFRl[[All,2]]=Replace[inFRl[[All,2]],Thread[inFS->inFSI],{1}];

tempMapF[intemp_List]:=tempMapF/@intemp;
tempMapF[intemp_]:=Replace[intemp,inFRl];

out=tempMapF[in];
out
];


(* ::Input::Initialization:: *)
PFIntegrateOutDerivativesG[in_, x_, OptionsPattern[]] := Module[{opt, inFac, dervRls, fromSqrts, verb, extraVars, extraOrder, extraas, extraasQ, singsAll, LOListAll,ansatzEK,sqrtRedRl,sqrtDervRl,num,den,scaleRlPsi,scaleRlY,expPsi,expY,denTemp,qdervExtra,denExtra,ansatzF,order,scaleRlx,sampleOrder,ansatz,ansatzDerv,denDerv,as,eqs,sola,res,psis,Ys,Gs,functions,functionsAndDervs,functionsDervs,functionsAnsatz,useDerivativesQ,t,a,remQ,inDervOnly,inRem,eqsDervOnly,eqsRem,singsCheck},
      opt = (#[[1]] -> OptionValue[#[[1]]]) & /@ Options[PFIntegrateOutDerivativesG];
remQ=OptionValue["ReturnRemainder"];
inFac=in;

inFac=PFCollectFunctions[inFac,"ListOutput"->True];
inDervOnly=Select[inFac,MemberQ[{#},\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\) | \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\),Infinity]&];
inRem=Complement[inFac,inDervOnly]//Total;
inFac=inDervOnly//Total;

      inFac = inFac // Together // Cancel;
      If[PossibleZeroQ[inFac], Return[If[remQ,{0,in},0]]];
      dervRls = {OptionValue["DerivativeRules"]} // Flatten;
      fromSqrts = {OptionValue["SquareRoots"]} // Flatten;
      
   verb = OptionValue["Verbose"];
      extraVars = OptionValue["ExtraVariables"];
      extraOrder = OptionValue["ExtraOrders"];
      extraas = OptionValue["ExtraUnknowns"];
      extraasQ = (extraas =!= False);
      If[! extraasQ, extraas = {}];
      {singsAll, LOListAll} = OptionValue["LOInfo"];
            
      (*Remove G's that cannot appear because their derivative has G's that don't appear*)
      ansatzEK = PFRestrictFunctionsAndDerivatives[inFac, dervRls, x, Sequence @@ FilterRules[opt, Options[PFRestrictFunctionsAndDerivatives]]];
      dervRls = Select[dervRls, MemberQ[ansatzEK, Integrate[#[[1]], x]] &];
LOListAll=Select[LOListAll,MemberQ[dervRls[[All,1,0,1]],#[[1,0]]]&];
 
singsCheck=PFdenominators[{inFac,dervRls[[All,2]]},x,psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them IODG"];
];

functionsAndDervs=ansatzEK;

psis=Cases[functionsAndDervs,psi[_][_][__]];
Ys=Cases[functionsAndDervs,Y[_][_][__]];
Gs=Cases[functionsAndDervs,G[_][__]];
functions=Join[psis,Ys,Gs];

functionsDervs=Complement[functionsAndDervs,functions];

      extraVars = Union[extraVars, Complement[Variables[{inFac, fromSqrts[[All, 2]]^2, singsAll}], {x}, ansatzEK, fromSqrts[[All, 1]]]];
      
      fromSqrts = Select[fromSqrts, MemberQ[{inFac}, #[[1]], Infinity] &];
      sqrtRedRl = {sqrt[n_][xs__]^a_ :> sqrt[n][xs]^If[EvenQ[a], 0, 1] (sqrt[n][xs] /. fromSqrts)^(a - If[EvenQ[a], 0, 1])};
      sqrtDervRl = Thread[D[fromSqrts[[All, 1]], x] -> Factor[(D[fromSqrts[[All, 2]]^2, x] fromSqrts[[All, 1]])/(2 fromSqrts[[All, 2]]^2)]];
      
      dervRls = Join[dervRls, sqrtDervRl];
      
      {num, den} = NumeratorDenominator[inFac];
      
      {scaleRlPsi, scaleRlY} = EllipticScaling[ansatzEK, dervRls, x];
      scaleRlPsi = Thread[ansatzEK -> (t^scaleRlPsi ansatzEK)];
      scaleRlY = Thread[ansatzEK -> (t^scaleRlY ansatzEK)];
      expPsi = Exponent[num /. scaleRlPsi, t];
      expPsi = expPsi - Exponent[den /. scaleRlPsi, t];
      expY = Exponent[num /. scaleRlY, t];
      expY = expY - Exponent[den /. scaleRlY, t];

      denTemp = PolynomialLCM[den, Sequence @@ Denominator[dervRls[[All, 2]] //. dervRls // Factor]];
      extraOrder = extraOrder + Total[Select[PFFactorList[denTemp/den], MemberQ[{#}, x, Infinity] &][[All, 2]] - 1];
      den = denTemp;

      (*qdervExtra = Select[dervRls, MatchQ[#[[1]], Derivative[__][psi[_][_]][__]] &];
      If[qdervExtra === {},
        qdervExtra = 1,
        qdervExtra = PolynomialLCM @@ Denominator[qdervExtra[[All, 2]]];
        ];
  qdervExtra = Times @@ Power @@@ Select[PFFactorList[qdervExtra], MemberQ[#, psi[_][_][__], Infinity] &];
      If[MemberQ[{den}, psi[_][_][__], Infinity] && (qdervExtra =!= 1),
        den = den qdervExtra];
      den = PFFactorList[den];
      (*den[[All, 2]] = den[[All, 2]] - 1;*)
      den = Times @@ Power @@@ den;*)

      denExtra = PolynomialLCM[denTemp];
      denExtra = denExtra/den;
      
      expPsi = expPsi + Exponent[den /. scaleRlPsi, t];
      expY = expY + Exponent[den /. scaleRlY, t];
      
functionsAnsatz=functions;
useDerivativesQ=False;
Label["useDerivatives"];

      If[functionsAnsatz === {},
        ansatzF = {1};
        ,
        ansatzF = PFFunctionAnsatz[functionsAnsatz, {expPsi, expY}, ConstantArray[0, Length[functionsAnsatz]], ConstantArray[0, Length[singsAll]], x, "ListOutput" -> True,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},
            Sequence @@ FilterRules[opt, Options[PFFunctionAnsatz]]];
        ansatzF = ansatzF[[All, 1]];
        ansatzF = ansatzF/(ansatzF /. Thread[functionsAnsatz -> 1]);
        ];
      ansatzF = ansatzF (Times @@ fromSqrts[[All, 1]]);
      
      order = PFFactorList[den denExtra];
      order = Times @@ order[[All, 1]];
      order = Exponent[order, x];
      order = Exponent[num, x] + 1 + order + extraOrder;
      
      scaleRlx = Join[{x -> t x}, scaleRlPsi];
      sampleOrder = PFFactorList[den denExtra];
      sampleOrder = Times @@ sampleOrder[[All, 1]];
      sampleOrder = Exponent[sampleOrder /. scaleRlx, t];
      sampleOrder = Exponent[num /. scaleRlx, t] + 1 + sampleOrder;
      sampleOrder = sampleOrder (Length[scaleRlx] + 1);
      
      ansatz = Table[(PFpolyAnsatz[x, order, a] /. {a-> a[ii1]}), {ii1, Length[ansatzF]}];
ansatz=ansatz/.{a[b_][c_]:>a[c][b]};(*Prefer sorting w.r.t. order rather than function number*)
      ansatzDerv = (If[Head[#] === Plus, ((denExtra den #) &) /@ #, denExtra den #] & /@ D[ansatzF, x]) //. dervRls;
      ansatzDerv = denExtra den D[ansatz, x] . ansatzF + ansatz . ansatzDerv;
      ansatzDerv = ansatzDerv /. sqrtRedRl;
      
      ansatz = ansatz . ansatzF;
      
      denDerv = D[den, x];
      denDerv = (If[Head[denDerv] === Plus, ((denExtra #) &) /@ denDerv, denExtra denDerv]) //. dervRls;

      as = Cases[{ansatz}, a[_][_], Infinity] // Union;
      as = Join[ as, extraas // Reverse];
      eqs = {ansatzDerv, -ansatz denDerv, -denExtra den^2 inFac};
      eqs = eqs // Total;

eqs=PFCollectFunctions[eqs,"ListOutput"->True];
eqsDervOnly=Select[eqs,MemberQ[{#},\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\) | \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\),Infinity]&];
eqsRem=Complement[eqs,eqsDervOnly]//Total;
eqs=eqsDervOnly//Total;
      sola = PFSampleSolve[eqs, as//Reverse, Join[ansatzEK, fromSqrts[[All, 1]], {x}], "Samples" -> sampleOrder, "Verbose" -> 2, "ExtraVariables" -> extraVars, Sequence @@ DeleteCases[FilterRules[opt, Options[PFSampleSolve]], ("Samples" -> _) | ("Verbose" -> _) ("ExtraVariables" -> _)]];
      If[sola === $Failed, MessagePrint[True, "Solver failed: ", ToString[inFac, InputForm]];
        Return[$Failed]];

If[sola==={},
If[useDerivativesQ,
MessagePrint[verb >= 0, "no solution: ",

          ToString[inFac, InputForm]];
Return[$Failed];
,
useDerivativesQ=True;
functionsAnsatz=functionsAndDervs;
Print["Trying derivatives"];
Goto["useDerivatives"];
];
];

      sola = sola[[1]];
      res = ansatz/den;
If[remQ,res={res,inRem-eqsRem/(denExtra den^2)}];
      res = res /. Dispatch[sola];
      res = res /. {a[_][_] -> 0};
      res = res // Together // Cancel;
      If[extraasQ, res = {res, Thread[extraas -> (extraas /. Dispatch[sola] /. {a[_][_] -> 0})]}];
      res];


(* ::Subsection::Closed:: *)
(*3.3.18b PFIntegrateOutDerivativesGCoeffDEs*)


(* ::Input::Initialization:: *)
Options[PFIntegrateOutDerivativesGCoeffDEs]:=DeleteDuplicates[Join[{"SquareRoots"->{},"DerivativeRules"->{},"LOInfo"->{{},{}},"ReturnRemainder"->False,"Verbose"->1}]];
PFIntegrateOutDerivativesGCoeffDEs[in_,x_,OptionsPattern[]]:=Module[{opt,dervRls,singsAll,LOListAll,newGDerv,sqrtsFacL,fromSqrts,sqrtDervRl,singsAllN,Gs,functions,rem,minPowers,ansatz,expPsi,expY,LOs,as,eqs,psis,Ys,functionsAndDervs,temp,ii1,sola,useDerivativesQ,functionsDervs,functionsAnsatz,newGDervSub,check,addITotal,remQ,singsCheck,verb},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFIntegrateOutDerivativesGCoeffDEs];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];
verb=OptionValue["Verbose"];

remQ=OptionValue["ReturnRemainder"];
newGDerv=in//Together//Cancel;
sqrtsFacL=Union[Cases[{newGDerv},sqrt[_][__],Infinity]];
fromSqrts=OptionValue["SquareRoots"];
sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
singsAllN=If[Exponent[#,x]===1,Solve[#==0,x][[1,1,2]],#]&/@singsAll;
singsAllN=singsAllN//Together//Cancel;
(*singsAll[[-1]]=1/x;*)

functionsAndDervs=PFRestrictFunctionsAndDerivatives[newGDerv,dervRls,x,Sequence@@FilterRules[opt,Options[PFRestrictFunctionsAndDerivatives]]];
psis=Cases[functionsAndDervs,psi[_][_][__]];
Ys=Cases[functionsAndDervs,Y[_][_][__]];
Gs=Cases[functionsAndDervs,G[_][__]];
functions=Join[psis,Ys,Gs];

dervRls=Select[dervRls,MemberQ[functionsAndDervs,Integrate[#[[1]],x]]&];
LOListAll=Select[LOListAll,MemberQ[dervRls[[All,1,0,1]],#[[1,0]]]&];

singsCheck=PFdenominators[{newGDerv,dervRls[[All,2]]},x,psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them IODCGDE"];
];

functionsDervs=Complement[functionsAndDervs,functions];

{expPsi,expY}=EllipticScaling[newGDerv,dervRls,x];

LOs=Table[PFSeriesLO[newGDerv,{x,singsAllN[[ii1]]},"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFSeriesLO]]],{ii1,Length[singsAllN]}];

LOs=If[#===Infinity,0,#]&/@LOs;
LOs[[1;;-2]]=If[#<0,#+1,0]&/@LOs[[1;;-2]];
LOs[[-1]]=If[#<2,#-1,2]&@LOs[[-1]];

functionsAnsatz=functions;
useDerivativesQ=False;
Label["useDerivatives"];

minPowers=PolynomialLCM@@Denominator[Append[dervRls[[All,2]]//.dervRls//Together//Cancel,newGDerv]];
minPowers=-Exponent[minPowers,#]&/@functionsAnsatz;

minPowers=If[#<0,#+1,#]&/@minPowers;
functionsAnsatz=Join[functionsAnsatz,sqrtsFacL];
minPowers=Join[minPowers,ConstantArray[1,Length[sqrtsFacL]]];

ansatz=PFFunctionAnsatz[functionsAnsatz,{expPsi,expY},minPowers,LOs,x,"ListOutput"->True,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},Sequence@@FilterRules[opt,Options[PFFunctionAnsatz]]];
ansatz=ansatz[[All,1]];
ansatz=ansatz/(ansatz/.Thread[functionsAndDervs->1]/.Thread[sqrtsFacL->1])//Sort;
as=Array[a[#][x]&,Length[ansatz]];
ansatz=as . ansatz;
newGDervSub=eqs=newGDerv-(D[ansatz,x]//.dervRls/.sqrtDervRl);
eqs=PFCollectFunctions[eqs,"ListOutput"->True];
eqs=Select[eqs,MemberQ[{#},Alternatives@@functionsDervs,Infinity]&];
eqs=eqs/.Thread[functionsAndDervs->1]/.Thread[sqrtsFacL->1];
{sola,eqs}=PFReduceCoeffDEs[eqs,as,x];

If[eqs==={False},
If[useDerivativesQ,
(*If[True,*)
Print["no solution"];(*AppendTo[Global`tstout,{in,fromSqrts,dervRls,{singsAll,LOListAll},ansatz}];*)Return[$Failed];
,
useDerivativesQ=True;
functionsAnsatz=functionsAndDervs;
Goto["useDerivatives"];
];
];

If[eqs=!={},(*Print["Method not applicable!!"];*)
Print["System not completely reduced, reducing ansatz"];
functionsAnsatz=functionsAndDervs[[1;;-2]];
Goto["useDerivatives"];
Return[$Failed]];

{newGDerv,addITotal}={newGDervSub,ansatz}/.sola/.D[sola,x]/.{a[_][_]->0}/.{a[_]'[_]->0}//Factor;

check=PossibleZeroQ[in-newGDerv-(D[addITotal,x]//.dervRls/.sqrtDervRl)];
If[!check,MessagePrint[True,"Gderv-error"]];
If[useDerivativesQ,Print["Derivatives needed!"]];

If[remQ,Return[{addITotal,newGDerv}]];

addITotal
];


(* ::Subsection::Closed:: *)
(*3.3.19 PFFindFunctionsAndDerivatives*)


(* ::Input::Initialization:: *)
Options[PFFindFunctionsAndDerivatives]:=DeleteDuplicates[Join[{}]];
PFFindFunctionsAndDerivatives[dervRls_,x_,OptionsPattern[]]:=Module[{opt,functions,rem},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFindFunctionsAndDerivatives];

functions=Integrate[dervRls[[All,1]],x];
rem=functions;
rem=Cases[rem,Derivative[_][_][__]];
While[rem=!={},
rem=Integrate[rem,x];
functions=Union[functions,rem];
rem=Cases[rem,Derivative[_][_][__]];
];

functions
];


(* ::Subsection::Closed:: *)
(*3.3.20 MergeNonPolSingularities*)


(* ::Input::Initialization:: *)
Options[MergeNonPolSingularities]:=DeleteDuplicates[Join[{},Options[PFFindFunctionsAndDerivatives]]];


(* ::Input::Initialization:: *)
MergeNonPolSingularities[singsAll_,nonPolInfo_,x_,OptionsPattern[]]:=Module[{opt,dervRls,LOListAll,temp,tempP,functions,psis,Ys,LOListYs,ii1,ii2},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[MergeNonPolSingularities];
(*merge singular points*)
dervRls=Join@@nonPolInfo[[All,1]];
LOListAll=Table[
tempP=Position[singsAll,#,1][[1,1]]&/@nonPolInfo[[ii1,2]];
temp=ConstantArray[0,Length[singsAll]];
(*temp[[tempP]]=nonPolInfo[[ii1,3]];*)
temp[[tempP]]=nonPolInfo[[ii1,3,ii2,2]];
temp=nonPolInfo[[ii1,3,ii2,1]]->temp;
temp
,{ii1,Length[nonPolInfo]},{ii2,Length[nonPolInfo[[ii1,3]]]}];
LOListAll=LOListAll//Flatten;

functions=PFFindFunctionsAndDerivatives[dervRls,x,Sequence@@FilterRules[opt,Options[PFFindFunctionsAndDerivatives]]];
functions=Complement[functions,LOListAll[[All,1]]];
psis=Cases[functions,psi[_][_][__]];
Ys=Cases[functions,Y[_][_][__]];

LOListYs=Ys/.LOListAll/.Y->psi/.LOListAll;
(*LOListYs=LOListYs[[All,All,-1]]+LOListYs[[All,All,-2]]-1;
LOListYs[[All,-1]]=LOListYs[[All,-1]]+2;*)
If[AnyTrue[LOListYs[[All,-1]],(Head[#]=!=List)&],Print["Y-List error"]];
LOListYs[[All,1;;-2]]=Map[If[Head[#]===List,#[[-1]]+#[[-2]]-1,#]&,LOListYs[[All,1;;-2]],{2}];
LOListYs[[All,-1]]=Map[If[Head[#]===List,#[[-1]]+#[[-2]]+1,#]&,LOListYs[[All,-1]],{1}];
LOListYs=Thread[Ys->LOListYs];
LOListAll=Union[LOListAll,LOListYs];

LOListAll[[All,2]]=Map[Min,LOListAll[[All,2]],{2}];

LOListAll
];


(* ::Subsection::Closed:: *)
(*3.3.21 PFRestrictFunctionsAndDerivatives*)


(* ::Input::Initialization:: *)
Options[PFRestrictFunctionsAndDerivatives]:=DeleteDuplicates[Join[{}]];
PFRestrictFunctionsAndDerivatives[expr_,dervRls_,x_,OptionsPattern[]]:=Module[{opt,functions,rem,Gs,psis,Ys,allGs,GsNew},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFRestrictFunctionsAndDerivatives];
allGs=Cases[dervRls[[All,1]],G[_]'[__]];
allGs=Integrate[allGs,x];

Gs=Union[Cases[{expr},G[_][__],Infinity]];
Label["again"];
Gs=FixedPoint[Union[#,Union[Cases[{D[#,x]//.dervRls},G[_][__],Infinity]]]&,Gs];

functions=Union[Cases[{expr,Gs/.dervRls},psi[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|Y[_][_][__],Infinity]];
rem=Cases[functions,Derivative[_][_][__]];
While[rem=!={},
rem=Integrate[rem,x];
functions=Union[functions,rem];
rem=Cases[rem,Derivative[_][_][__]];
];
psis=Cases[functions,psi[_][_][__]];
Ys=Cases[functions,Y[_][_][__]];
rem=functions=Join[psis,Ys];
While[rem=!={},
rem=Complement[D[rem,x],dervRls[[All,1]]];
functions=Join[functions,rem];
];

GsNew=Select[allGs,SubsetQ[Join[Gs,{#},functions],Union[Cases[{D[#,x]/.dervRls},psi[_][_][__]|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|Y[_][_][__]|G[_][__],Infinity]]]&];
GsNew=GsNew//Union;
If[GsNew=!=Gs,Gs=GsNew;Goto["again"]];

functions=Union[functions,Gs];

functions
];


(* ::Subsection::Closed:: *)
(*3.3.20 PFAddLOListYs*)


(* ::Input::Initialization:: *)
Options[PFAddLOListYs]:=DeleteDuplicates[Join[{},Options[PFFindFunctionsAndDerivatives]]];


(* ::Input::Initialization:: *)
PFAddLOListYs[nonPolInfo_,x_,OptionsPattern[]]:=Module[{opt,dervRls,LOListAll,temp,tempP,functions,psis,Ys,LOListYs,ii1,ii2,out},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFAddLOListYs];

LOListAll=Table[
dervRls=nonPolInfo[[ii1,1]];
functions=PFFindFunctionsAndDerivatives[dervRls,x,Sequence@@FilterRules[opt,Options[PFFindFunctionsAndDerivatives]]];
functions=Complement[functions,nonPolInfo[[ii1,1]]];
psis=Cases[functions,psi[_][_][__]];
Ys=Cases[functions,Y[_][_][__]];

LOListYs=Ys/.Y->psi/.nonPolInfo[[ii1,3]];
(*LOListYs=LOListYs[[All,All,-1]]+LOListYs[[All,All,-2]]-1;
LOListYs[[All,-1]]=LOListYs[[All,-1]]+2;*)
If[AnyTrue[LOListYs[[All,-1]],(Head[#]=!=List)&],Print["Y-List error"]];
LOListYs[[All,1;;-2]]=Map[If[Head[#]===List,#[[-1]]+#[[-2]]-1,#]&,LOListYs[[All,1;;-2]],{2}];
LOListYs[[All,-1]]=Map[If[Head[#]===List,#[[-1]]+#[[-2]]+1,#]&,LOListYs[[All,-1]],{1}];
LOListYs=Thread[Ys->LOListYs];
out=Join[nonPolInfo[[ii1,3]],LOListYs];

out[[All,2]]=Map[Min,out[[All,2]],{2}];
out={nonPolInfo[[ii1,2]],out};
out
,{ii1,Length[nonPolInfo]}];

LOListAll
];


(* ::Section:: *)
(*3.4 Higher-order terms*)


(* ::Subsection::Closed:: *)
(*3.4.1 RemoveSubLeading*)


(* ::Input::Initialization:: *)
Options[RemoveSubLeading]:=DeleteDuplicates[DeleteCases[Join[{"Verbose"->1,"MaxEpsOrder"->20,"TransformUsingFiniteFlow"->Automatic},Options[FindPrimitive]],("ReturnRemainder"->_)]];
RemoveSubLeading[Ain_,x_,ep_,OptionsPattern[]]:=Module[{opt,verb,ACs,TCs,Ac,nn,An,cs,termCheck,termCheck2,eqcs,eqlcs,csol,TCan,maxEpsOrder,TCsCheck,ii1,ii2,kernels,dervRls,ansatzFunctions,fromSqrts,sqrtDervRl,Ancs,Anpcs,TCscs,TCsCheckcs,extraVars,A0tst,monitorF,ACan},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[RemoveSubLeading];
verb=OptionValue["Verbose"];
maxEpsOrder=OptionValue["MaxEpsOrder"];
dervRls={OptionValue["DerivativeRules"]}//Flatten;
fromSqrts={OptionValue["SquareRoots"]}//Flatten;
(*ansatzFunctions=OptionValue["Functions"];*)
extraVars=OptionValue["ExtraVariables"];

sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->Factor[(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)]];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];

ansatzFunctions=PFFindFunctionsAndDerivatives[dervRls,x,Sequence@@FilterRules[opt,Options[PFFindFunctionsAndDerivatives]]];

dervRls=Join[dervRls,sqrtDervRl];
nn=Length[Ain];
A0tst=Series[Ain,{ep,0,0}];
If[!AllTrue[Flatten[Normal[A0tst]],PossibleZeroQ],Print["Leading orders not removed"];Return[$Failed]];
MessagePrint[verb>0,"Starting order ",1];
ACs=SeriesCoefficient[Ain,{ep,0,1}];
MessagePrintTime[verb>0,"   Integrating"];
(*TCs=FindPrimitive[ACs,x,{},Sequence@@FilterRules[opt,Options[FindPrimitive]]];*)
TCs=FindPrimitive[ACs,x,"ReturnRemainder"->True,Sequence@@FilterRules[opt,Options[FindPrimitive]]];
TimePrint[verb>0,"   "];
If[TCs===$Failed,Return[$Failed]];
(*Ac=ACs-(D[TCs,x]/.dervRls)//Factor;*)
Ac=TCs[[All,All,2]]//Together//Cancel;
TCs=TCs[[All,All,1]];
ACs=ACs-Ac;
ACs={ACs}//Together;
TCs={IdentityMatrix[nn],TCs+Array[c[1,#1,#2]&,{nn,nn}]};
termCheck=termCheck2={{}};
(*k=2;*)
Catch[Do[MessagePrint[verb>0,"Starting order ",k];
MessagePrintTime[verb>0,"   Computing coefficient matrix"];
If[Length[ACs]<k,ACs=Append[ACs,SeriesCoefficient[Ain,{ep,0,k}]//Together]];
cs=Union[Cases[TCs,c[_,_,_],Infinity]];
TCscs=Append[Coefficient[TCs,#]&/@cs,TCs/.{c[_,_,_]->0}];
TCscs=TCscs//Together;
(*Ancs=Table[Ac . TCscs[[ii1,k-1+1]]-TCscs[[ii1,k-1+1]] . Ac+Sum[ACs[[n]] . TCscs[[ii1,k-n+1]],{n,1,k}],{ii1,Length[TCscs]}];*)

monitorF[
Ancs=Table[
PFSumMatMul[Sequence@@Join[{{Ac , TCscs[[ii1,k-1+1]]},{TCscs[[ii1,k-1+1]] , -Ac}},Table[{ACs[[n]] , TCscs[[ii1,k-n+1]]},{n,1,k}]],
Sequence@@FilterRules[opt,Options[PFSumMatMul]]]
,{ii1,Length[TCscs]}];
,ProgressBar[ii1,Length[TCscs]]];

(*An=Ac . TCs[[k-1+1]]-TCs[[k-1+1]] . Ac+Sum[ACs[[n]] . TCs[[k-n+1]],{n,1,k}];*)
If[fromSqrts=!={},
Do[Ancs=ReduceSquareRoot[Ancs,fromSqrts[[ii1]],Sequence@@FilterRules[opt,Options[ReduceSquareRoot]]],{ii1,Length[fromSqrts]}];
];
Ancs=Ancs//Together//Cancel;
An=Append[cs,1] . Ancs;
TimePrint[verb>0,"   "];

MessagePrintTime[verb>0,"   Checking if series terminates"];
(*termCheck=An//Flatten;*)
termCheck=Table[Ancs[[All,ii1,ii2]](PolynomialLCM@@Denominator[Ancs[[All,ii1,ii2]]]),{ii1,nn},{ii2,nn}];
extraVars=Union[extraVars,Complement[Variables[{termCheck}],{x},ansatzFunctions,fromSqrts[[All,1]]]];
termCheck=termCheck . Append[cs,1]//Flatten;
termCheck=PFSampleSolve[termCheck,cs,Join[{x},ansatzFunctions,fromSqrts[[All,1]]],"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("ExtraVariables"->_)]];
TimePrint[verb>0,"   "];
(*If[Length[termCheck]>0,
Print["Done at ",k];Break[]];*)
If[Length[termCheck]>0,
MessagePrintTime[verb>0,"   Possibly finished, checking next order"];
If[Length[ACs]<(k+1),ACs=Append[ACs,SeriesCoefficient[Ain,{ep,0,k+1}]//Together]];
TCsCheck=TCs/.termCheck[[1]];
TCsCheck=Append[TCsCheck,ConstantArray[0,{nn,nn}]];
TCsCheckcs=Append[Coefficient[TCsCheck,#]&/@cs,TCsCheck/.{c[_,_,_]->0}];
TCsCheckcs=TCsCheckcs//Together;
(*Anpcs=Table[Sum[ACs[[n]] . TCsCheckcs[[ii1,k+1-n+1]],{n,1,k+1}],{ii1,Length[TCsCheckcs]}];*)
monitorF[
Anpcs=Table[
PFSumMatMul[Sequence@@Table[{ACs[[n]] , TCsCheckcs[[ii1,k+1-n+1]]},{n,1,k+1}],Sequence@@FilterRules[opt,Options[PFSumMatMul]]]
,{ii1,Length[TCsCheckcs]}];
,ProgressBar[ii1,Length[TCsCheckcs]]];
(*Anp1=Sum[ACs[[n]] . TCsCheck[[k+1-n+1]],{n,1,k+1}];*)

If[fromSqrts=!={},
Do[Anpcs=ReduceSquareRoot[Anpcs,fromSqrts[[ii1]],Sequence@@FilterRules[opt,Options[ReduceSquareRoot]]],{ii1,Length[fromSqrts]}];
];
Anpcs=Anpcs//Together//Cancel;
(*Anp1=Append[cs,1] . Anpcs;*)

(*termCheck2=Anp1//Flatten;*)
termCheck2=Table[Anpcs[[All,ii1,ii2]](PolynomialLCM@@Denominator[Anpcs[[All,ii1,ii2]]]),{ii1,nn},{ii2,nn}];
extraVars=Union[extraVars,Complement[Variables[{termCheck2}],{x},ansatzFunctions,fromSqrts[[All,1]]]];
termCheck2=termCheck2 . Append[cs,1]//Flatten;
termCheck2=PFSampleSolve[termCheck2,cs,Join[{x},ansatzFunctions,fromSqrts[[All,1]]],"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("ExtraVariables"->_)]];
TimePrint[verb>0,"   "];
If[termCheck2===$Failed,Throw[Return[$Failed]]];
If[Length[termCheck2]>0,
MessagePrint[verb>0,"Done at ",k];Break[];
];
];
(*cs=UCases[An,c[k-1,_,_]];*)
eqcs=Append[Coefficient[An,#]&/@cs,An/.{c[_,_,_]->0}];
MessagePrintTime[verb>0,"   Integrating"];
eqcs=FindPrimitive[eqcs,x,"ReturnRemainder"->True,Sequence@@FilterRules[opt,Options[FindPrimitive]]];
TimePrint[verb>0,"   "];
If[eqcs===$Failed,Throw[Return[$Failed]]];
eqlcs=eqcs[[All,All,All,2]]//Together//Cancel;
eqlcs=Table[eqlcs[[All,ii1,ii2]](PolynomialLCM@@Denominator[eqlcs[[All,ii1,ii2]]]),{ii1,nn},{ii2,nn}];
extraVars=Union[extraVars,Complement[Variables[{eqlcs}],{x},ansatzFunctions,fromSqrts[[All,1]]]];
eqlcs=eqlcs . Append[cs,1]//Flatten;
eqcs=Append[cs,1] . eqcs[[All,All,All,1]];
(*eqlcs=An-(D[eqcs,x]/.dervRls)//Flatten;*)
MessagePrintTime[verb>0,"   Removing simple poles"];
csol=PFSampleSolve[eqlcs,cs//Reverse,Join[{x},ansatzFunctions,fromSqrts[[All,1]]],"ExtraVariables"->extraVars,Sequence@@DeleteCases[FilterRules[opt,Options[PFSampleSolve]],("ExtraVariables"->_)]];
TimePrint[verb>0,"   "];
If[csol===$Failed,Throw[Return[$Failed]]];
If[csol==={},Print["Error: Cannot remove simple poles"];(*Global`tstout={eqlcs,cs,fromSqrts,BFunctions};*)Throw[Return[$Failed]],csol=csol[[1]]];
eqcs=eqcs/.csol;
eqcs=eqcs+Array[c[k,#1,#2]&,{nn,nn}];
TCs=Append[TCs/.csol,eqcs];
If[k===maxEpsOrder,Print["MaxEpsOrder reached"];termCheck=termCheck2={{}};];
,{k,2,maxEpsOrder}]];
TCan=Sum[ep^k TCs[[k+1]],{k,0,Length[TCs]-1}]/.termCheck[[1]]/.termCheck2[[1]];
TCan=TCan/.{c[_,_,_]->0};
TCan=TCan//Together//Cancel;
ACan=Ac ep;
{TCan,ACan}
];


(* ::Section:: *)
(*3.5 Combined functions*)


(* ::Subsection:: *)
(*3.5.1 PFCanonicalize*)


(* ::Input::Initialization:: *)
Options[PFCanonicalize]:=DeleteDuplicates[Join[{"ClearPFSeriesStorage"->True},Options[PFdecoupleA0],Options[PFTransform],Options[PFSolveDFactors],Options[BFunctionsFromPF],Options[RemoveRestA0],Options[RemoveSubLeading]]];
PFCanonicalize[Ain_,x_,ep_,OptionsPattern[]]:=Module[{opt,Atstx,Atstx0,T0dec,A0dec,T0Norm,fromSqrts,nonPolInfo,Adec,dervRls,ii1,ii2,Adec0,ARem,TRem,TRest,Tcan,verb,canGs,TepScale,rem,clearQ,Acan,dervRlsOld,LOInfo,LOInfoOld},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFCanonicalize];
timeL=SessionTime[];
clearQ=OptionValue["ClearPFSeriesStorage"];
If[clearQ,Clear[PFSeriesStorage]];
verb=OptionValue["Verbose"];
dervRlsOld=OptionValue["DerivativeRules"];
LOInfoOld=OptionValue["LOInfo"];
Atstx=Ain;
TepScale=PFRescalePoles[Atstx,ep,Sequence@@FilterRules[opt,Options[PFRescalePoles]]];
Atstx=Inverse[TepScale] . Atstx . TepScale;
MessagePrintTime[verb>0,"Decoupling"];
Atstx0=Atstx/.ep->0//Together//Cancel;
T0dec=PFdecoupleA0[Atstx0,x,Sequence@@FilterRules[opt,Options[PFdecoupleA0]]];
A0dec=PFTransform[Atstx0,T0dec,x,Sequence@@FilterRules[opt,Options[PFTransform]]];
T0Norm=PFSolveDFactors[A0dec,x,Sequence@@FilterRules[opt,Options[PFSolveDFactors]]];
If[T0Norm===$Failed,Return[T0dec]];
{T0Norm,fromSqrts,nonPolInfo}=T0Norm;
T0Norm=T0dec . T0Norm//Together;
dervRls=Flatten[{dervRlsOld,nonPolInfo[[All,1]]}];
Adec=PFTransform[Atstx,T0Norm,x,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts,Sequence@@FilterRules[opt,Options[PFTransform]]];
(*merge singular points*)
LOInfo=PFAddLOListYs[nonPolInfo,x,Sequence@@FilterRules[opt,Options[PFAddLOListYs]]];
LOInfo=Union[LOInfo,LOInfoOld];
TimePrint[verb>0];
(*Return[{T0Norm,fromSqrts,dervRls,BFunctions,{singsAll,LOListAll},functions}];*)
MessagePrint[verb>0,"Removing leading orders"];
TRem=RemoveRestA0[Adec,x,ep,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts,"LOInfo"->LOInfo,Sequence@@FilterRules[opt,Options[RemoveRestA0]]];
If[TRem[[2]]===$Failed,
Return[{T0Norm,fromSqrts,dervRls,LOInfo}]];(*Return[{T0Norm.TRem[[1]]//Together,fromSqrts,dervRls}]];*)
{TRem,ARem,dervRls,canGs}=TRem;

(*If[FreeQ[ARem/ep//Cancel,ep,Infinity],*)
If[False,
If[(rem=Complement[Union[Cases[ARem,\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|\!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\)|G[_][__],Infinity]],canGs])=!={},
Print["Eps-factorized, but ",rem," remain"];
,
MessagePrint[verb>0,"Done at ",1];
];
TRest=IdentityMatrix[Length[ARem]];
Acan=ARem;
,
TRest=RemoveSubLeading[ARem,x,ep,"DerivativeRules"->dervRls,"SquareRoots"->fromSqrts,"LOInfo"->LOInfo,"CanonicalGs"->canGs,Sequence@@FilterRules[opt,Options[RemoveSubLeading]]];
If[TRest===$Failed,Return[{T0Norm  . TRem //Together//Cancel,fromSqrts,dervRls,LOInfo,canGs}]];
{TRest,Acan}=TRest;
];

Tcan=TepScale . T0Norm . TRem . TRest//Together//Cancel;
Tcan=SquareRootToNumerator[Tcan,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];
(*Do[Tcan=SquareRootToNumerator[Tcan,fromSqrts[[ii1]],Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]],{ii1,Length[fromSqrts]}];*)

{Tcan,Acan,fromSqrts,dervRls,LOInfo,canGs}
];


(* ::Subsection::Closed:: *)
(*3.5.2 PFCanonicalizeDiagonalBlocks*)


(* ::Input::Initialization:: *)
Options[PFCanonicalizeDiagonalBlocks]:=DeleteDuplicates[Join[{},Options[PFCanonicalize]]];
PFCanonicalizeDiagonalBlocks[Ain_,x_,ep_,OptionsPattern[]]:=Module[{opt,Atstx,clearQ,verb,indices,Tdiag,TdiagL,ii1,Atemp,Ttemp,monitorF,canGs,fromSqrts,dervRls,LOListAll,singsAll,Acantemp,AdiagL,Adiag},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFCanonicalizeDiagonalBlocks];
clearQ=OptionValue["ClearPFSeriesStorage"];
If[clearQ,Clear[PFSeriesStorage]];
verb=OptionValue["Verbose"];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];
canGs=OptionValue["CanonicalGs"];
If[canGs===All,canGs=Union[Cases[{Ain},G[_][__],Infinity]]];
fromSqrts=OptionValue["SquareRoots"];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];

Atstx=Ain;
indices=BlockIndices[Atstx];
AdiagL=TdiagL=ConstantArray[$Failed,Length[indices]];

Catch[monitorF[Do[(*timeTmp=SessionTime[];memTemp=MemoryAvailable[];*)
Atemp=Atstx[[indices[[ii1]],indices[[ii1]]]];
Ttemp=PFCanonicalize[Atemp,x,ep,"Verbose"->(verb-1),"ClearPFSeriesStorage"->False,"SquareRoots"->fromSqrts,"DerivativeRules"->dervRls,"LOInfo"->{singsAll,LOListAll},"CanonicalGs"->canGs,Sequence@@FilterRules[opt,Options[PFCanonicalize]]];
If[Length[Ttemp]=!=6,Throw[Return[Tdiag]]];
{Ttemp,Acantemp,fromSqrts,dervRls,{singsAll,LOListAll},canGs}=Ttemp;
TdiagL[[ii1]]=Ttemp;
AdiagL[[ii1]]=Acantemp;
(*PutAppend[{ii1,SessionTime[]-timeTmp,(memTemp-MemoryAvailable[])/10^6//N,memTemp/10^6//N,MemoryAvailable[]/10^6//N},"tstLog.txt"];*)
,{ii1,Length[indices]}],ProgressBar[ii1,Length[indices]]]];

Adiag=Tdiag=IdentityMatrix[Length[Atstx]];
Do[Tdiag[[indices[[ii1]],indices[[ii1]]]]=TdiagL[[ii1]];
Adiag[[indices[[ii1]],indices[[ii1]]]]=AdiagL[[ii1]];
,{ii1,Length[indices]}];

{Tdiag,Adiag,fromSqrts,dervRls,{singsAll,LOListAll},canGs}
];


(* ::Chapter:: *)
(*4 Off-Diagonal blocks*)


(* ::Subsection::Closed:: *)
(*4.1 PFFuchsianQ*)


(* ::Input::Initialization:: *)
Options[PFFuchsianQ]:=DeleteDuplicates[Join[{"SquareRoots"->{},"DerivativeRules"->{},"LOInfo"->{{},{}},"CanonicalGs"->All,"Verbose"->1}]];


(* ::Input::Initialization:: *)
PFFuchsianQ[Ain_,{x_,x0_},OptionsPattern[]]:=Module[{opt,pole,singsAll,LOListAll,canGs},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFuchsianQ];
{singsAll,LOListAll}=OptionValue["LOInfo"];
canGs = OptionValue["CanonicalGs"];
If[canGs===All,canGs=Union[Cases[{Ain},G[_][__],Infinity]]];

If[MemberQ[{Ain}, \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\) | \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\), Infinity] ||(! SubsetQ[canGs, Union[Cases[{Ain}, G[_][__], Infinity]]])
,
Return[False]];

pole=PFSeriesLO[{Ain}//Flatten//Union,{x,x0},Sequence@@FilterRules[opt,Options[PFSeriesLO]]];
pole=pole//Flatten//Min;
If[x0===\[Infinity],pole=pole-2];

pole>=-1
];


(* ::Input::Initialization:: *)
PFFuchsianQ[Ain_,x_?(Head[#]=!=List&),OptionsPattern[]]:=Module[{opt,poles,singsAll,LOListAll,inFac,singsCheck,functions,dervRls,canGs,verb},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFuchsianQ];
{singsAll,LOListAll}=OptionValue["LOInfo"];
dervRls = {OptionValue["DerivativeRules"]} // Flatten;
canGs = OptionValue["CanonicalGs"];
If[canGs===All,canGs=Union[Cases[{Ain},G[_][__],Infinity]]];
verb=OptionValue["Verbose"];

inFac=Ain//Together//Cancel;

If[MemberQ[{inFac}, \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"psi", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\) | \!\(\*
TagBox[
StyleBox[
RowBox[{
RowBox[{
RowBox[{"Derivative", "[", "__", "]"}], "[", 
RowBox[{
RowBox[{"Y", "[", "_", "]"}], "[", "_", "]"}], "]"}], "[", "__", "]"}],
ShowSpecialCharacters->False,
ShowStringCharacters->True,
NumberMarks->True],
FullForm]\), Infinity] ||(! SubsetQ[canGs, Union[Cases[{inFac}, G[_][__], Infinity]]])
,
Return[False]];

functions=PFRestrictFunctionsAndDerivatives[inFac,dervRls,x,Sequence@@FilterRules[opt,Options[PFRestrictFunctionsAndDerivatives]]];
dervRls=Select[dervRls,MemberQ[functions,Integrate[#[[1]],x]]&];
LOListAll=Select[LOListAll,MemberQ[dervRls[[All,1,0,1]],#[[1,0]]]&];

singsCheck=PFdenominators[{inFac,dervRls[[All,2]]},x,psi[_][_][__]|Y[_][_][__]];
singsCheck=Complement[singsCheck,singsAll];
If[singsCheck=!={},
LOListAll[[All,2]]=Join[#,
ConstantArray[0,Length[singsCheck]]]&/@LOListAll[[All,2]];
singsAll=Join[singsCheck,singsAll];
];
If[FreeQ[singsAll,\[Infinity]]&&LOListAll==={},
AppendTo[singsAll,\[Infinity]];
AppendTo[singsCheck,\[Infinity]];
];
If[singsCheck=!={},
MessagePrint[verb>1,"Warning: ",singsCheck," not in singsAll, adding them FQ"];
];

poles=PFFuchsianQ[inFac,{x,#},"CanonicalGs"->canGs,"DerivativeRules"->dervRls,Sequence@@FilterRules[opt,Options[PFFuchsianQ]]]&/@singsAll;

And@@poles
];


(* ::Subsection::Closed:: *)
(*4.2 PFFuchsifyOffDiagonalBlocks*)


(* ::Input::Initialization:: *)
Options[PFFuchsifyOffDiagonalBlocks]:=DeleteDuplicates[Join[{},Options[FindPrimitive],Options[DefinePoleFreeG]]];
PFFuchsifyOffDiagonalBlocks[Ain_,x_,ep_,OptionsPattern[]]:=Module[{opt,verb,monitorF,canGs,fromSqrts,dervRls,singsAll,LOListAll,Atstx,indices,ii1,ii2,ii3,ii4,ii5,ii6,n,n1,n2,TF,Tout,ADiagTest,temp,A11,A22,A21,epFactor,epFactorNum,epFactorDen,A21cs,maxEpOrder,Atemp,Ttemp,Ttemp2,Gcounter,dervRlG,sqrtsFac,canGstemp,singsEpx,TEpxRem,tempLO,Aepx,lo,polytst,loOld,singsNewTemp,LOListNewTemp,commonDenom,commonDenom2,denAnsatz,d,c,newA21tempNum,newAHighNum,out,cs,ds,extraVars,sola,newTtempNum,eqs,vars},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFuchsifyOffDiagonalBlocks];
verb=OptionValue["Verbose"];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];
canGs=OptionValue["CanonicalGs"];
If[canGs===All,canGs=Union[Cases[{Ain},G[_][__],Infinity]]];
fromSqrts=OptionValue["SquareRoots"];
dervRls=OptionValue["DerivativeRules"];
{singsAll,LOListAll}=OptionValue["LOInfo"];

(*sqrtDervRl=Thread[D[fromSqrts[[All,1]],x]->(D[fromSqrts[[All,2]]^2,x]fromSqrts[[All,1]])/(2fromSqrts[[All,2]]^2)];
dervRls=Join[dervRls,sqrtDervRl];*)

Gcounter=Integrate[dervRls[[All,1]],x];
Gcounter=Union[Cases[{canGs,Ain,Gcounter},G[_][__],Infinity]];
If[Gcounter==={},Gcounter=1,Gcounter=Gcounter[[-1,0,1]]+1];

Atstx=Ain;
n=Length[Atstx];
indices=Flatten/@BlockIndices[Atstx,"GatherIndependentSectors"->True];
Tout=IdentityMatrix[n];

ADiagTest=Atstx[[#,#]]&/@indices//Flatten//Union;
If[!PFFuchsianQ[ADiagTest,x,Sequence@@FilterRules[opt,Options[PFFuchsianQ]]],
Print["error: diagonal blocks not Fuchsian"];
Return[$Failed];
];
If[MemberQ[ADiagTest/ep//Cancel,ep,Infinity],
Print["error: diagonal blocks ep-factorized"];
Return[$Failed];
];

Catch[monitorF[Do[
monitorF[Do[
(*timeTemp=SessionTime[];*)
(*Print[{ii1,ii2}];*)
A22=Atstx[[indices[[ii1]],indices[[ii1]]]]/ep//Cancel;
A11=Atstx[[indices[[ii2]],indices[[ii2]]]]/ep//Cancel;
A21=Atstx[[indices[[ii1]],indices[[ii2]]]];
n1=Length[A11];
n2=Length[A22];

If[Union[Flatten[A21]]==={0},Goto["continue"]];

singsEpx=(Select[PFFactorList[#],(MemberQ[{#},ep,Infinity]&&MemberQ[{#},x,Infinity]&&Negative[#[[2]]])&][[All,1]])&/@Union[Flatten[A21]]//Flatten//Union;

Do[polytst=singsEpx[[ii4]];
lo=PFSeriesLO[A21/.{sqrt[_][__]->1},{x,polytst}]//Flatten//Min;
While[lo<-1,
Ttemp=PFApartSeries[A21,{x,polytst,lo}];
Ttemp=PFApartSeries[(lo+1)^-1 Ttemp polytst D[polytst,x]^-1,{x,polytst,lo+1}];
(*A21=A21+ep A22.Ttemp-ep Ttemp.A11-(D[Ttemp,x]//.dervRls);
A21=SquareRootToNumerator[A21,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];*)
TF=IdentityMatrix[n];
TF[[indices[[ii1]],indices[[ii2]]]]=Ttemp;
Atstx=PFTransform[Atstx,TF,x,"SquareRoots"->fromSqrts,"DerivativeRules"->dervRls,Sequence@@FilterRules[opt,Options[PFTransform]]];
Tout=Tout . TF//Together//Cancel;
Tout=SquareRootToNumerator[Tout,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];
A21=Atstx[[indices[[ii1]],indices[[ii2]]]];
loOld=lo;
lo=PFSeriesLO[A21/.{sqrt[_][__]->1},{x,polytst}]//Flatten//Min;
If[lo<=loOld,Print["Error: ep-x-pole order not reduced"]];
];
,{ii4,Length[singsEpx]}];

epFactor=(Times@@Power@@@Select[PFFactorList[#],FreeQ[{#},x,Infinity]&&MemberQ[{#},ep,Infinity]&])&/@Union[Flatten[A21]];
epFactorDen=PolynomialLCM@@Denominator[epFactor];
epFactorNum=PolynomialGCD@@Numerator[epFactor];
epFactor=epFactorNum/epFactorDen;

A21=A21/epFactor//Cancel;
If[Min[Flatten[PFSeriesLO[A21,{ep,0}]]]<0,
Print["epNorm wrong in off-diagonal computation ",{ii1,ii2}];
Throw[Return[$Failed]]];
If[MemberQ[A21//Denominator,ep,Infinity],
Print["ep in denominator in off-diagonal computation ",{ii1,ii2}];
Throw[Return[$Failed]]];

maxEpOrder=Max[Flatten[Exponent[A21,ep]]];
(*A21cs={};*)
A21cs=Table[Coefficient[A21,ep,ii3],{ii3,0,maxEpOrder}];
A21cs=A21cs//Together//Cancel;
(*this is order -1*)
Ttemp={ConstantArray[0,{n2,n1}]};
monitorF[Do[
(*If[ii3>maxEpOrder,AppendTo[A21cs,ConstantArray[0,{n2,n1}]]];*)
(*A21cs=Append[A21cs,Coefficient[A21,ep,ii3]];*)
Atemp=If[ii3>maxEpOrder,0,A21cs[[ii3+1]]]+A22 . Ttemp[[ii3+1]]-Ttemp[[ii3+1]] . A11;
Atemp=Atemp//Together//Cancel;
Atemp=SquareRootToNumerator[Atemp,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];
(*AtempF=Flatten[Atemp];*)

Ttemp2=ConstantArray[0,{n2,n1}];

monitorF[Do[
monitorF[Do[
singsNewTemp=PFdenominators[Atemp[[ii4,ii5]],x,ep|psi[_][_][__]|Y[_][_][__]];
singsNewTemp=Complement[singsNewTemp,singsAll];
LOListNewTemp=LOListAll;
LOListNewTemp[[All,2]]=Join[#,
ConstantArray[0,Length[singsNewTemp]]]&/@LOListNewTemp[[All,2]];
singsNewTemp=Join[singsNewTemp,singsAll];
(*If[singsNewTemp=!=singsAll,Print[{singsNewTemp,LOListNewTemp}]];*)
temp=FindPrimitive[Atemp[[ii4,ii5]],x,"Verbose"->(verb-1),"SquareRoots"->fromSqrts,"DerivativeRules"->dervRls,"LOInfo"->{singsNewTemp,LOListNewTemp},"CanonicalGs"->canGs];
If[temp===$Failed,
(*Print[{ii1,ii2,ii3,ii4,ii5,epFactor}];
AppendTo[Global`tstout,{Atemp[[ii4,ii5]],fromSqrts,dervRls,{singsAll,LOListAll},canGs,DownValues[PFSeriesStorage]}];*)
(*Throw[Return[$Failed]];*)
MessagePrint[True,"Defining G["<>ToString[Gcounter]<>"] from element ",{indices[[ii1,ii4]],indices[[ii2,ii5]]},{ii1,ii2,ii3,ii4,ii5}];
temp=DefinePoleFreeG[Atemp[[ii4,ii5]],x,"SquareRoots"->fromSqrts,"DerivativeRules"->dervRls,"LOInfo"->{singsNewTemp,LOListNewTemp},Sequence@@FilterRules[opt,Options[DefinePoleFreeG]]]/.{G[0]->G[Gcounter]};
If[temp===$Failed,Throw[Return[$Failed]]];
{dervRlG,temp,sqrtsFac,canGstemp}=temp;
(*ansatzEK=Append[ansatzEK,G[Gcounter][x]];*)
dervRls=Join[dervRls,dervRlG];
canGs=Complement[Append[canGs,G[Gcounter][x]],canGstemp];
Gcounter=Gcounter+1;
];
Ttemp2[[ii4,ii5]]=temp;
,{ii5,n1}],ProgressBar[ii5,n1]];
,{ii4,n2}],ProgressBar[ii4,n2]];

(*Ttemp2=ArrayReshape[Ttemp2,{n2,n1}];*)
AppendTo[Ttemp,Ttemp2];

(*"no point in trying below maxEpOrder because there can't be a solution"*)
If[ii3>=maxEpOrder,
(*t21[x]~(PFpolyAnsatz[eps,ii3,b]/PFpolyAnsatz[eps,ii3,d])*)
commonDenom={Ttemp,A21cs}//Denominator//Flatten//Union;
commonDenom=PolynomialLCM@@commonDenom;
commonDenom2={A11,A22}//Denominator//Flatten//Union;
commonDenom2=PolynomialLCM@@commonDenom2;
denAnsatz=Table[d[ii4],{ii4,0,ii3}]/.{d[0]->1};
(*newTtempNum=Table[
Sum[denAnsatz[[ii4+1]]commonDenom Ttemp[[ii5-ii4+2]]+denAnsatz[[ii4+1]] commonDenom Array[c[ii5-ii4],{n2,1}],{ii4,0,ii5}]
,{ii5,0,ii3}];*)
newTtempNum=Table[
Table[{denAnsatz[[ii4+1]]commonDenom Ttemp[[ii5-ii4+2]],denAnsatz[[ii4+1]] commonDenom Array[c[ii5-ii4],{n2,n1}]},{ii4,0,ii5}]
,{ii5,0,ii3}];

newA21tempNum=Table[
Sum[
If[
(ii4>ii3)||(ii5-ii4>maxEpOrder)
,
ConstantArray[0,{n2,n1}]
,
denAnsatz[[ii4+1]]A21cs[[ii5-ii4+1]]commonDenom
]
,{ii4,0,ii5}]
,{ii5,0,Max[1,maxEpOrder]+ii3}];
(*a21+a22  t21[x]-a11  t21I[x]- (t21^\[Prime])[x], take numerator of this; last term is irrelevant because too low in eps*)
newAHighNum=Table[
commonDenom2 newA21tempNum[[ii5+1]]+
If[ii5>ii3+1,0,
Sum[commonDenom2 A22 . newTtempNum[[ii5,ii6,ii7]]-newTtempNum[[ii5,ii6,ii7]] . A11 commonDenom2,{ii6,Length[newTtempNum[[ii5]]]},{ii7,2}]]
,{ii5,ii3+1,Max[1,maxEpOrder]+ii3}];

eqs=newAHighNum//Flatten//Union;
ds=Union[Cases[{denAnsatz},d[_],Infinity]];
cs=Union[Cases[newTtempNum,c[_][_,_],Infinity]];
extraVars=eqs//Variables//Union;
vars=Select[extraVars,MemberQ[{#},x,Infinity]&];
extraVars=Complement[extraVars,vars];
 sola = PFSampleSolve[eqs, Join[ds,cs], Join[vars ,{x}],"ExtraVariables" -> extraVars, Sequence@@FilterRules[opt, Options[PFSampleSolve]]];
      If[sola === $Failed, MessagePrint[True, "Solver failed: ", ToString[eqs, InputForm]];
        Return[$Failed]];

(*AppendTo[Global`tstout,
{{ii1,ii2,ii3},eqs,denAnsatz,newTtempNum,newA21tempNum,newA21tempNum,newAHighNum,Ttemp,A21cs,commonDenom,A22,A11}];*)

If[sola=!={},
If[Length[sola]>1,Print["Multiple solutions!"]];
out=Table[
Sum[denAnsatz[[ii4+1]] (Ttemp[[ii5-ii4+2]]+ Array[c[ii5-ii4],{n2,n1}]),{ii4,0,ii5}]
,{ii5,0,ii3}];
denAnsatz=Sum[denAnsatz[[ii5+1]]ep^ii5,{ii5,0,ii3}];
out=out/denAnsatz;
out=out/.sola[[1]];
out=out/.{d[_]->0,c[_][_,_]->0};
out=out//Together//Cancel;
Ttemp=Prepend[out,ConstantArray[0,{n2,n1}]];
Goto["Ttemp done"];
];
(*demand that the higher orders in the numerator vanish, so the series expansion to ii3 is exact*)
];
,{ii3,0,maxEpOrder+2}],ProgressBar[ii3,maxEpOrder+1]];
Print["Max eps order reached!"];
Label["Ttemp done"];
(*Ttemp=Sum[Ttemp[[ii3+2]]ep^ii3,{ii3,-1,maxEpOrder}];*)
Ttemp=Sum[Ttemp[[ii3+2]]ep^ii3,{ii3,-1,Length[Ttemp]-2}];
Ttemp=Ttemp epFactor//Together//Cancel;

TF=IdentityMatrix[n];
TF[[indices[[ii1]],indices[[ii2]]]]=Ttemp;
Atstx=PFTransform[Atstx,TF,x,"SquareRoots"->fromSqrts,"DerivativeRules"->dervRls,Sequence@@FilterRules[opt,Options[PFTransform]]];
Tout=Tout . TF//Together//Cancel;
Tout=SquareRootToNumerator[Tout,fromSqrts,Sequence@@FilterRules[opt,Options[SquareRootToNumerator]]];

(*PutAppend[{ii1,ii2,timeTemp},"tempLog.txt"];*)

Label["continue"];
,{ii2,ii1-1,1,-1}],ProgressBar[ii1-ii2,ii1-1]];
,{ii1,2,Length[indices]}],ProgressBar[ii1-1,Length[indices]-1]]];

{Tout,Atstx,fromSqrts,dervRls,{singsAll,LOListAll},canGs}
];


(* ::Subsection::Closed:: *)
(*4.3 BlockIndicesFromMasters*)


(* ::Input::Initialization:: *)
Options[BlockIndicesFromMasters]:={"GatherIndependentSectors"->False};
BlockIndicesFromMasters[Masters_,OptionsPattern[]]:=Module[{opt,allintsG,allinds,gatherSecsQ},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[BlockIndicesFromMasters];
allintsG=Masters;
gatherSecsQ=OptionValue["GatherIndependentSectors"];

If[(Head[allintsG]=!=List),
Print["Expected a List as input"];
Return[$Failed]];

If[(allintsG=!={})&&(Length[allintsG[[1]]]>1)&&(Head[allintsG[[1,2]]]===List),
allintsG=allintsG[[All,2]];
];

allinds=GatherBy[allintsG,Total[#/. {_?Negative->0,_?Positive->1}]&];
allinds=SortBy[allinds,Total[#[[1]]/. {_?Negative->0,_?Positive->1}]&];
allinds=GatherBy[#,(#/. {_?Negative->0,_?Positive->1})&]&/@allinds;
allinds=Map[Position[allintsG,#,{1}][[1,1]]&,allinds,{3}];

If[!gatherSecsQ,allinds=Flatten[allinds,1]];

allinds
];


(* ::Subsection::Closed:: *)
(*4.4 PFFactorizeEpsilon*)


(* ::Input::Initialization:: *)
Options[PFFactorizeEpsilon]:=DeleteDuplicates[Join[{"Mu"->Automatic,"Masters"->Automatic,"BlockIndices"->Automatic,"ts"->tc,"EllipticScaling"->Automatic,"ForceOnEpFactor"->False,"DerivativeRules"->{}},Options[PFSampleSolve]]];
PFFactorizeEpsilon[AMatrix_,x_,ep_,OptionsPattern[]]:=Module[{opt,out,tAnsatzf,tas,eq,\[Mu],solf,tAnsatzf0,eqN,eqN2,eqN2F,ii1,ii2,allinds,ta,elimVars,n,temp,levelInds,params,masters,allintsG,ellipticScaling,dervRls,ellipticBlockNrs,tempInds,tOld,verb,monitorF,denFac,AT},
opt = (#[[1]]->OptionValue[#[[1]]])&/@Options[PFFactorizeEpsilon];
\[Mu]=OptionValue["Mu"];
masters=OptionValue["Masters"];
allinds=OptionValue["BlockIndices"];
ta=OptionValue["ts"];
ellipticScaling=OptionValue["EllipticScaling"];
dervRls=OptionValue["DerivativeRules"];
verb=OptionValue["Verbose"];
If[verb>=1,monitorF=Monitor,monitorF=MonitorDump];
If[(masters=!=Automatic)&&(allinds=!=Automatic),
Print["Please choose between manual BlockIndices and manual Masters"];
Return[$Failed]];

If[(!OptionValue["ForceOnEpFactor"])&&FreeQ[AMatrix/ep//Cancel,ep,Infinity],
Return[IdentityMatrix[Length[AMatrix]]]];

n=Length[AMatrix];

(*tAnsatzf=Table[If[ekweights[[ii1,ii2]]===0,ta[ii1,ii2],0],{ii1,Length[ekweights]},{ii2,Length[ekweights[[ii1]]]}];*)

tAnsatzf=Array[ta,{n,n}];

If[allinds===Automatic,
allinds=BlockIndices[AMatrix,"GatherIndependentSectors"->False];
];
If[allinds===None,
allinds={Range[n]};
];

If[masters===Automatic,
Do[
If[Union[Flatten[AMatrix[[allinds[[ii1]],allinds[[ii2]]]]]]==={0},
tAnsatzf[[allinds[[ii1]],allinds[[ii2]]]]=0
];
,{ii1,Length[allinds]},{ii2,ii1+1,Length[allinds]}];
,
If[Head[masters]===List,
allintsG=masters;
If[(allintsG=!={})&&(Length[allintsG[[1]]]>1)&&(Head[allintsG[[1,2]]]===List),
allintsG=allintsG[[All,2]];
];
allintsG=allintsG/. {_?Negative->0,_?Positive->1};
allinds=BlockIndicesFromMasters[allintsG,"GatherIndependentSectors"->False];
Do[
If[
!AllTrue[allintsG[[ii1]]-allintsG[[ii2]],NonNegative]
,
tAnsatzf[[ii1,ii2]]=0;
];
,{ii1,n},{ii2,n}];
,
If[masters=!=None,
Print["error: masters list format not recognized"];
];
];
];

If[ellipticScaling===Automatic,
ellipticScaling=Map[EllipticScaling[#,dervRls,x]&,AMatrix,{2}];
ellipticScaling=Transpose[ellipticScaling,{2,3,1}];
];

If[ellipticScaling=!=None,
ellipticBlockNrs=Union[Flatten[ellipticScaling[[All,#,#]]]]&/@allinds;
ellipticBlockNrs=(Complement[#,{-\[Infinity],0}]=!={})&/@ellipticBlockNrs;
ellipticBlockNrs=Position[ellipticBlockNrs,True][[All,1]];
tOld=tAnsatzf;
Do[tempInds=allinds[[ii1]];
ellipticScaling[[All,tempInds,tempInds]]=0;
Do[(*rows*)
If[Complement[Union[Flatten[ellipticScaling[[All,ii2]]]],{-\[Infinity],0}]=!={},
tAnsatzf[[ii2,All]]=0];
(*columns*)
If[Complement[Union[Flatten[ellipticScaling[[All,All,ii2]]]],{-\[Infinity],0}]=!={},
tAnsatzf[[All,ii2]]=0];
,{ii2,tempInds}];
(*diagonal Block*)
tAnsatzf[[tempInds,tempInds]]=DiagonalMatrix[Diagonal[tOld[[tempInds,tempInds]]]];
,{ii1,ellipticBlockNrs}];
];
(*Return[tAnsatzf];*)

tas=Cases[tAnsatzf,ta[__],Infinity]//Union;

AT=AMatrix//Together//Cancel;
denFac=AT//Denominator//Flatten//Union;
denFac=Flatten[FactorList/@denFac,1]//Union;
denFac=PolynomialLCM@@Power@@@Select[denFac,MemberQ[{#},x,Infinity]&];
If[MemberQ[{denFac},ep,Infinity],Print["error: denominator mixing ",x," and ",ep];
Return[$Failed]];
AT=AT denFac//Cancel;

If[\[Mu]===Automatic,\[Mu]=-2];
Quiet[
Label["Newmu"];
Check[
eq=(AT . tAnsatzf)/ep-((tAnsatzf . AT)/\[Mu]/.{ep->\[Mu]});

eq=eq//Flatten//Union;
(*monitorF[
eq=Table[
temp=If[Head[#]===Plus,List@@#,{#}]&@eq[[ii1]];
temp=temp//Together//Cancel;
temp=temp(PolynomialLCM@@Denominator[temp])//Cancel;
temp=temp//Total;
temp
,{ii1,Length[eq]}];
,ProgressBar[ii1,Length[eq]]];*)
,
\[Mu]=\[Mu]+Sign[\[Mu]];
Print["Matrix singular, trying next mu"];Goto["Newmu"],{Power::infy,Infinity::indet}];
,{Power::infy,Infinity::indet}];

params=Variables[AMatrix];
elimVars=Select[params,MemberQ[{#},x,Infinity]&];
params=Complement[params,elimVars];
solf=PFSampleSolve[eq,tas,elimVars,"Verbose"->(verb+1),"ExtraVariables"->params,Sequence@@FilterRules[opt,Options[PFSampleSolve]]];
If[solf==={},
Print["Factorization of ",ep," not possible"];
solf={ta[__]->0}
,
solf=solf[[1]]];
tAnsatzf0=tAnsatzf/.solf//Together//Cancel;

out=tAnsatzf0;

out
];


(* ::Chapter:: *)
(*End*)


(* ::Input::Initialization:: *)
End[];


(* ::Input::Initialization:: *)
Protect@@PFcanonical`Private`functionNames;
(*Clear[PFcanonical`Private`functionNames];
Remove[PFcanonical`Private`functionNames];*)


(* ::Input::Initialization:: *)
EndPackage[];
