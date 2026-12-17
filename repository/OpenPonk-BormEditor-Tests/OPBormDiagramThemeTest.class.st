"
Verifies OPDiagramTheme rendering, vector canvas icons without RSBitmap, live theme switching, selection preservation, and light export across BORM diagram shapes.
"
Class {
	#name : 'OPBormDiagramThemeTest',
	#superclass : 'TestCase',
	#instVars : [
		'canvas',
		'diagram',
		'model',
		'diagramController',
		'projectController'
	],
	#category : 'OpenPonk-BormEditor-Tests-DiagramElements',
	#package : 'OpenPonk-BormEditor-Tests',
	#tag : 'DiagramElements'
}

{ #category : 'running' }
OPBormDiagramThemeTest >> buildCompleteBormModel [

	| personParticipant systemParticipant organizationParticipant initialState activityWithSubmodel finalState systemActivity orgState transitionToActivity transitionToFinal communication dataFlow constraint |
	model := BormORModel named: 'Theme BORM'.
	personParticipant := (BormParticipant named: 'Customer')
		                     type: BormParticipantType Person;
		                     yourself.
	systemParticipant := (BormParticipant named: 'Backend')
		                     type: BormParticipantType System;
		                     yourself.
	organizationParticipant := (BormParticipant named: 'Bank')
		                           type: BormParticipantType Organization;
		                           yourself.
	initialState := (BormState named: 'Start')
		                beInitial;
		                yourself.
	activityWithSubmodel := (BormActivity named: 'Process')
		                        submodel: (BormORModel named: 'Subprocess');
		                        yourself.
	finalState := (BormState named: 'Done')
		              beFinal;
		              yourself.
	transitionToActivity := BormTransition from: initialState to: activityWithSubmodel.
	constraint := BormConstraint named: 'valid'.
	transitionToActivity constraint: constraint.
	transitionToFinal := BormTransition from: activityWithSubmodel to: finalState.
	personParticipant addAll: {
			initialState.
			activityWithSubmodel.
			finalState.
			transitionToActivity.
			transitionToFinal }.

	systemActivity := BormActivity named: 'Handle'.
	systemParticipant add: systemActivity.
	orgState := BormState named: 'Archive'.
	organizationParticipant add: orgState.
	model addAll: {
			personParticipant.
			systemParticipant.
			organizationParticipant }.

	communication := BormFactory communicationFrom: activityWithSubmodel to: systemActivity.
	dataFlow := BormDataFlow named: 'Order'.
	communication addDataFlow: dataFlow
]

{ #category : 'running' }
OPBormDiagramThemeTest >> setUp [

	| project |
	super setUp.
	self buildCompleteBormModel.
	project := OPProject named: 'BORM Theme Test'.
	project addModel: model.
	diagram := OPOpenPonkDiagram forModelElement: model.
	project addDiagram: diagram.
	projectController := OPProjectController forProject: project.
	canvas := RSCanvas new.
	diagramController := OPBormDiagramController new.
	projectController addDiagramController: diagramController.
	diagramController
		canvasPresenter: (OPHeadlessCanvasPresenter new
				 canvas: canvas;
				 yourself);
		diagramElement: diagram;
		model: model
]

{ #category : 'running' }
OPBormDiagramThemeTest >> tearDown [

	diagramController := nil.
	projectController := nil.
	diagram := nil.
	model := nil.
	canvas := nil.
	super tearDown
]

{ #category : 'tests' }
OPBormDiagramThemeTest >> testLiveThemeSwitchPreservesSelectionAndUpdatesParticipantTypeAndDataFlowDirection [

	| participantController participantShape activityController transitionController dataFlowController darkTheme lightTheme highlightShape unhighlightShape |
	lightTheme := OPDiagramTheme light.
	darkTheme := OPDiagramTheme dark.
	canvas @ OPRSSelectableCanvas.
	highlightShape := [ :aRoassalShape | (aRoassalShape propertyAt: OPRSSelectable) announceHighlight: aRoassalShape source: canvas ].
	unhighlightShape := [ :aRoassalShape |
	                    (aRoassalShape propertyAt: OPRSSelectable) announceUnHightlight: aRoassalShape source: canvas ].

	OPDiagramTheme use: lightTheme during: [
			diagramController showAllElements.
			participantController := diagramController controllerForModel: (model participants detect: [ :each | each name = 'Customer' ]).
			participantShape := participantController diagramElement.
			activityController := diagramController controllerForModel: model @ 'Customer::Process'.
			transitionController := diagramController controllers detect: [ :each | each model isKindOf: BormTransition ].
			dataFlowController := diagramController controllers detect: [ :each | each model isKindOf: BormDataFlow ].

			highlightShape value: participantShape roassalShape.
			highlightShape value: activityController diagramElement roassalShape.
			highlightShape value: transitionController diagramElement roassalShape.
			highlightShape value: dataFlowController diagramElement roassalShape ].

	OPDiagramTheme use: darkTheme during: [
			diagram updateRenderFromTheme.
			self assert: participantShape roassalShape borderColor equals: darkTheme selectionColor.
			self assert: activityController diagramElement roassalShape borderColor equals: darkTheme selectionColor.
			self assert: transitionController diagramElement roassalShape color equals: darkTheme selectionColor.
			self assert: dataFlowController diagramElement roassalShape borderColor equals: darkTheme selectionColor.

			unhighlightShape value: participantShape roassalShape.
			unhighlightShape value: activityController diagramElement roassalShape.
			unhighlightShape value: transitionController diagramElement roassalShape.
			unhighlightShape value: dataFlowController diagramElement roassalShape.
			self assert: participantShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: activityController diagramElement roassalShape borderColor equals: darkTheme inkColor.
			self assert: transitionController diagramElement roassalShape color equals: darkTheme inkColor.
			self assert: dataFlowController diagramElement roassalShape borderColor equals: (darkTheme adaptFillColor: Color veryLightGray).

			participantShape modelElement type: BormParticipantType System.
			participantShape modelChanged.
			self deny: ((participantShape instVarNamed: #icon) isKindOf: RSBitmap) description: 'Updated participant icon must stay vector'.

			participantShape modelElement type: nil.
			participantShape modelChanged.
			self assert: (participantShape instVarNamed: #icon) shapes size equals: 1.

			dataFlowController model beOutput.
			dataFlowController diagramElement icon modelChanged.
			self
				deny: (dataFlowController diagramElement icon roassalShape isKindOf: RSBitmap)
				description: 'Flipped data flow icon must stay vector' ]
]

{ #category : 'tests' }
OPBormDiagramThemeTest >> testLiveThemeSwitchRecolorsWrappedMultilineNodeLabelWithoutFillingComposite [

	| multilineState nodeShape labelShape lightTheme darkTheme |
	lightTheme := OPDiagramTheme light.
	darkTheme := OPDiagramTheme dark.
	labelShape := nil.
	multilineState := BormState named: 'evaluating long loan application'.
	nodeShape := BormStateShape forModelElement: multilineState.

	OPDiagramTheme use: lightTheme during: [
			nodeShape renderIn: canvas.
			labelShape := (nodeShape instVarNamed: #labeled) labelShape.
			self assert: labelShape isComposite description: 'Wrapped BORM node label must be a composite shape'.
			self assert: labelShape shapes size > 1 description: 'Long label must wrap into multiple lines'.
			self assert: labelShape color equals: nil ].

	OPDiagramTheme use: darkTheme during: [
			nodeShape updateRenderFromTheme.
			self assert: labelShape color equals: nil.
			self
				assert: (labelShape shapes allSatisfy: [ :eachLine | eachLine color = darkTheme textColor ])
				description: 'Every wrapped label line must adopt dark theme textColor' ]
]

{ #category : 'tests' }
OPBormDiagramThemeTest >> testRenderedBormDiagramContainsZeroBitmaps [

	| allBitmaps |
	diagramController showAllElements.
	allBitmaps := canvas deepShapes select: [ :eachShape | eachShape isKindOf: RSBitmap ].
	self assertEmpty: allBitmaps
]

{ #category : 'tests' }
OPBormDiagramThemeTest >> testShapesAdaptToDarkThemeAndLiveSwitch [

	| participantShape initialStateShape activityShape finalStateShape transitionShape communicationShape dataFlowShape dataFlowIconShape dataFlowLabelShape constraintShape darkTheme lightTheme initialLabelShape |
	lightTheme := OPDiagramTheme light.
	darkTheme := OPDiagramTheme dark.

	OPDiagramTheme use: lightTheme during: [
			diagramController showAllElements.
			participantShape := (diagramController controllerForModel: (model participants detect: [ :each | each name = 'Customer' ]))
				                    diagramElement.
			initialStateShape := (diagramController controllerForModel: model @ 'Customer::Start') diagramElement.
			activityShape := (diagramController controllerForModel: model @ 'Customer::Process') diagramElement.
			finalStateShape := (diagramController controllerForModel: model @ 'Customer::Done') diagramElement.
			transitionShape := (diagramController controllers detect: [ :each | each model isKindOf: BormTransition ]) diagramElement.
			communicationShape := (diagramController controllers detect: [ :each | each model isKindOf: BormCommunication ]) diagramElement.
			dataFlowShape := (diagramController controllers detect: [ :each | each model isKindOf: BormDataFlow ]) diagramElement.
			dataFlowIconShape := dataFlowShape icon.
			dataFlowLabelShape := dataFlowShape label.
			constraintShape := (diagramController controllers detect: [ :each | each model isKindOf: BormConstraint ]) diagramElement.

			self assert: participantShape roassalShape color equals: (Color fromHexString: 'bce2fe').
			self assert: participantShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: initialStateShape roassalShape color equals: lightTheme surfaceColor.
			self assert: finalStateShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: (finalStateShape instVarNamed: #innerBox) borderColor equals: lightTheme inkColor.
			self assert: transitionShape roassalShape color equals: lightTheme inkColor.
			self assert: communicationShape roassalShape color equals: lightTheme inkColor.
			self assert: dataFlowShape roassalShape borderColor equals: Color veryLightGray.
			self assert: dataFlowLabelShape roassalShape color equals: lightTheme textColor.
			self assert: constraintShape roassalShape color equals: lightTheme textColor ].

	OPDiagramTheme use: darkTheme during: [
			diagram updateRenderFromTheme.

			self assert: participantShape roassalShape color equals: (darkTheme adaptFillColor: (Color fromHexString: 'bce2fe')).
			self assert: participantShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: (participantShape roassalShape propertyAt: #RSLabeled) color equals: darkTheme textColor.
			self assert: initialStateShape roassalShape color equals: darkTheme surfaceColor.
			self assert: initialStateShape roassalShape borderColor equals: darkTheme inkColor.
			initialLabelShape := (initialStateShape instVarNamed: #labeled) labelShape.
			self assert: initialLabelShape color equals: nil.
			self
				assert: (initialLabelShape shapes allSatisfy: [ :eachLine | eachLine color = darkTheme textColor ])
				description: 'Wrapped BORM node label lines must update to dark theme textColor'.
			self assert: activityShape roassalShape color equals: darkTheme surfaceColor.
			self assert: (finalStateShape instVarNamed: #innerBox) borderColor equals: darkTheme inkColor.
			self assert: transitionShape roassalShape color equals: darkTheme inkColor.
			self assert: communicationShape roassalShape color equals: darkTheme inkColor.
			self assert: dataFlowShape roassalShape borderColor equals: (darkTheme adaptFillColor: Color veryLightGray).
			self assert: dataFlowLabelShape roassalShape color equals: darkTheme textColor.
			self assert: constraintShape roassalShape color equals: darkTheme textColor.
			self deny: (dataFlowIconShape roassalShape isKindOf: RSBitmap) description: 'Data flow icon must be vector'.
			self
				assert: ((dataFlowIconShape roassalShape shapes reject: [ :each | each color isTransparent ]) allSatisfy: [ :each |
						 each color = darkTheme inkColor or: [ each hasBorder and: [ each borderColor = darkTheme inkColor ] ] ])
				description: 'Data flow vector icon must recolor to dark theme inkColor' ]
]

{ #category : 'tests' }
OPBormDiagramThemeTest >> testUnrenderedShapesAndStandaloneShapesFactoryHandleThemeSafely [

	| standaloneFactory unrenderedNode unrenderedState unrenderedParticipant unrenderedTransition unrenderedDataFlow unrenderedIcon |
	standaloneFactory := BormShapesFactory new.
	OPDiagramTheme use: OPDiagramTheme dark during: [
			self assert: standaloneFactory backgroundColor equals: OPDiagramTheme dark surfaceColor.
			self assert: standaloneFactory borderColor equals: OPDiagramTheme dark inkColor ].

	unrenderedNode := BormActivityShape forModelElement: (BormActivity named: 'Unrendered').
	unrenderedState := BormStateShape forModelElement: (BormState named: 'Unrendered').
	unrenderedParticipant := BormParticipantShape forModelElement: (BormParticipant named: 'Unrendered').
	unrenderedTransition := BormTransitionShape forModelElement: (BormTransition from: BormState new to: BormActivity new).
	unrenderedDataFlow := BormDataFlowShape forModelElement: (BormDataFlow named: 'Unrendered').
	unrenderedIcon := BormDataFlowIcon forModelElement: (BormDataFlow named: 'Unrendered').

	{
		unrenderedNode.
		unrenderedState.
		unrenderedParticipant.
		unrenderedTransition.
		unrenderedDataFlow.
		unrenderedIcon } do: [ :eachShape |
			eachShape updateRenderFromTheme.
			self deny: eachShape isRendered description: 'Unrendered shape must remain unrendered after updateRenderFromTheme' ]
]
