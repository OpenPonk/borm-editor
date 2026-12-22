"
I render a BORM Participant as a Roassal bound node. I manage the participant's boundary, background, inner nested shapes (process nodes), and dynamic type icons.
"
Class {
	#name : 'BormParticipantShape',
	#superclass : 'OPBoundNode',
	#instVars : [
		'icon',
		'labeled'
	],
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'printing' }
BormParticipantShape class >> typeIconFor: aType [

	aType = BormParticipantType Person ifTrue: [ 
		^ OPBormEditorIcons personIcon ].
	aType = BormParticipantType System ifTrue: [ 
		^ OPBormEditorIcons bormSystemIcon ].
	aType = BormParticipantType Organization ifTrue: [ 
		^ OPBormEditorIcons organizationIcon ].
	^ nil
]

{ #category : 'layout' }
BormParticipantShape >> adaptBoundsToInnerBounds: anInnerRectangle [
	"Adapts participant shape extent and position with standard BORM margins."
	| newBounds |
	newBounds := anInnerRectangle expandBy: 40 @ 30.
	self roassalShape
		extent: newBounds extent;
		translateTo: newBounds center
]

{ #category : 'interactions' }
BormParticipantShape >> addSelectionDraggableInteraction [
	roassalShape @ (OPRSSelectionDraggable thatAlsoDragsShapesProvidedByBlock: [ self innerDraggableRoassalShapes ])
]

{ #category : 'accessing' }
BormParticipantShape >> attachedShapes [

	^ super attachedShapes , { icon }
]

{ #category : 'rendering' }
BormParticipantShape >> defaultCanonicalFillColor [

	^ Color fromHexString: 'bce2fe'
]

{ #category : 'testing' }
BormParticipantShape >> isContainer [
	^ true
]

{ #category : 'removing' }
BormParticipantShape >> removeRender [
	super removeRender.
	icon := nil.
	labeled := nil
]

{ #category : 'rendering' }
BormParticipantShape >> renderBasicShape [

	^ RSBox new
		  width: 200;
		  height: 300;
		  color: (self diagramTheme adaptFillColor: self defaultCanonicalFillColor);
		  cornerRadius: 2;
		  borderColor: self diagramTheme inkColor;
		  yourself
]

{ #category : 'rendering' }
BormParticipantShape >> renderShapeDetails [

	labeled := OPRSLabeled new.
	labeled color: self diagramTheme textColor.
	labeled location
		inner;
		left;
		top;
		offset: 5 @ 5.
	roassalShape @ labeled.

	icon := OPBormRoassalIconFactory participantIconForType: self modelElement type theme: self diagramTheme.
	RSLocation new
		top;
		right;
		offset: -5 @ 5;
		stick: icon on: self roassalShape.
	self canvas add: icon
]

{ #category : 'interactions' }
BormParticipantShape >> selectableInteraction [

	^ OPRSSelectable highlightBorderColorBlue
]

{ #category : 'interactions' }
BormParticipantShape >> shouldBeResizableByUser [

	^ true
]

{ #category : 'rendering' }
BormParticipantShape >> updateBorderColorFromTheme [

	self roassalShape borderColor: self diagramTheme inkColor
]

{ #category : 'rendering' }
BormParticipantShape >> updateOwnRenderFromTheme [

	roassalShape color: (self diagramTheme adaptFillColor: self defaultCanonicalFillColor).
	self updateBorderColorFromTheme.
	labeled ifNotNil: [ labeled color: self diagramTheme textColor ].
	roassalShape propertyAt: #RSLabeled ifPresent: [ :labelShape |
			labelShape
				color: self diagramTheme textColor;
				signalUpdate ].
	icon ifNotNil: [ OPBormRoassalIconFactory updateParticipantIcon: icon forType: self modelElement type theme: self diagramTheme ].
	super updateOwnRenderFromTheme
]

{ #category : 'rendering' }
BormParticipantShape >> updateRenderFromModel [

	| label |
	label := roassalShape propertyAt: #RSLabeled.
	label text: (self modelElement name ifNil: [ '' ]).
	labeled location move: label on: roassalShape.
	OPBormRoassalIconFactory updateParticipantIcon: icon forType: self modelElement type theme: self diagramTheme.
	super updateRenderFromModel.
	roassalShape signalUpdate
]
