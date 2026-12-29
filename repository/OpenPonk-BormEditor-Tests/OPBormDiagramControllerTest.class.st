"
Tests diagram-level controller operations, participant placement, and activity flows in BORM diagrams.
"
Class {
	#name : 'OPBormDiagramControllerTest',
	#superclass : 'OPAbstractDiagramControllerTest',
	#category : 'OpenPonk-BormEditor-Tests-Controllers',
	#package : 'OpenPonk-BormEditor-Tests',
	#tag : 'Controllers'
}

{ #category : 'accessing' }
OPBormDiagramControllerTest >> controllerClass [
	^ OPBormDiagramController
]

{ #category : 'accessing' }
OPBormDiagramControllerTest >> diagramModelClass [
	^ BormORModel
]

{ #category : 'accessing' }
OPBormDiagramControllerTest >> modelClass [
	^ BormORModel
]

{ #category : 'tests' }
OPBormDiagramControllerTest >> testAddParticipantAndNotePreserveExactBoundsAndPositionAcrossUndoRedo [

	| project projectController bormModel openDiagram bormDiagramController participantController createdParticipant noteController createdNote |
	project := OPProject named: 'BormPlacementTest'.
	bormModel := BormORModel named: 'BormPlacementModel'.
	project addModel: bormModel.
	openDiagram := OPOpenPonkDiagram new
		               modelElement: bormModel;
		               yourself.
	project addDiagram: openDiagram.
	projectController := OPProjectController forProject: project.
	bormDiagramController := OPBormDiagramController new
		                         projectController: projectController;
		                         model: bormModel;
		                         diagramElement: openDiagram;
		                         canvasPresenter: OPHeadlessCanvasPresenter new;
		                         yourself.
	projectController controllers add: bormDiagramController.
	bormDiagramController showAllElements.

	participantController := OPBormParticipantController new.
	bormDiagramController addAsTargetFor: participantController onPosition: 200 @ 200.
	createdParticipant := participantController model.
	self assert: participantController diagramElement bounds position equals: 200 @ 200.
	self assert: participantController diagramElement roassalShape position equals: 200 @ 200.

	projectController undoManager undo.
	projectController undoManager redo.
	self
		assert: (bormDiagramController controllerForModel: createdParticipant) diagramElement roassalShape position
		equals: 200 @ 200.
	self assert: (bormDiagramController controllerForModel: createdParticipant) diagramElement bounds position equals: 200 @ 200.

	noteController := OPNoteController new.
	bormDiagramController addAsTargetFor: noteController onPosition: 100 @ 100.
	createdNote := noteController model.
	self assert: noteController diagramElement bounds position equals: 100 @ 100.
	self assert: noteController diagramElement roassalShape position equals: 100 @ 100.

	projectController undoManager undo.
	projectController undoManager redo.
	self assert: (bormDiagramController controllerForModel: createdNote) diagramElement roassalShape position equals: 100 @ 100.
	self assert: (bormDiagramController controllerForModel: createdNote) diagramElement bounds position equals: 100 @ 100
]

{ #category : 'tests' }
OPBormDiagramControllerTest >> testControllerFactory [

	self deny: controller controllerFactory identicalTo: nil.
	self assert: controller controllerFactory class equals: OPControllerFactory
]

{ #category : 'tests' }
OPBormDiagramControllerTest >> testInitializePalette [

	| palette entries expectedToolClasses |
	palette := OPPalette new.
	controller initializePalette: palette.
	entries := palette items select: [ :eachItem | eachItem class == OPPaletteEntry ].
	expectedToolClasses := {
		                       ('Participant' -> OPBormParticipantController).
		                       ('State' -> OPBormStateController).
		                       ('Activity' -> OPBormActivityController).
		                       ('Transition' -> OPBormTransitionController).
		                       ('Communication' -> OPBormCommunicationController).
		                       ('Data Flow' -> OPBormDataFlowController).
		                       ('Constraint' -> OPBormConstraintController) }.
	self assert: (entries collect: #label as: Array) equals: { 'Select' } , (expectedToolClasses collect: #key).
	expectedToolClasses do: [ :eachPair |
			| entry createdController |
			entry := entries detect: [ :eachEntry | eachEntry label = eachPair key ].
			entry performAction.
			createdController := palette selectedTool instVarNamed: #controller.
			self assert: createdController class identicalTo: eachPair value ]
]
