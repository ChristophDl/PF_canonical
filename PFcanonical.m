(* ::Package:: *)

(* ::Title:: *)
(*Package for finding a canonical form by factorizing the PF operator at eps=0*)


(* ::Input::Initialization:: *)
BeginPackage["PFcanonical`",{"FiniteFlow`"}];


(* ::Input::Initialization:: *)
(*Print["Package for finding a canonical form by factorizing the PF operator at eps=0"]
Print["Author: Christoph Dlapa"];


(* ::Input:: *)
(*SetOptions[EvaluationNotebook[],ShowGroupOpener->True]*)


(* ::Subsection::Closed:: *)
(*Descriptions*)


(* ::Input::Initialization:: *)
functionNames={};


(* ::Input::Initialization:: *)
Unprotect@@functionNames//Quiet;

Clear@@functionNames;

Remove@@functionNames//Quiet;


(* ::Subsection:: *)
(*Context lifting*)


(* ::Input::Initialization:: *)
Begin["`Private`"]


(* ::Input::Initialization:: *)
(*x=Global`x;*)


(* ::Chapter:: *)
(*1 Diagonal blocks*)


(* ::Section:: *)
(*1.1 Decoupling*)


(* ::Subsection:: *)
(*1.1.1 mapleInterface*)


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
