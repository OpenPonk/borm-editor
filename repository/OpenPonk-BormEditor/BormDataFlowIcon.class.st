"
I am a small visual Roassal node shape representing a data flow marker, typically attached to a communication edge.
"
Class {
	#name : 'BormDataFlowIcon',
	#superclass : 'OPNode',
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'rendering' }
BormDataFlowIcon >> isPointingRight [

	| constraintShape right |
	constraintShape := self owningElement owningElement.
	right := constraintShape source position x < constraintShape target position x.
	self modelElement isOutput ifTrue: [ right := right not ].
	^ right
]

{ #category : 'rendering' }
BormDataFlowIcon >> renderBasicShape [

	^ OPBormRoassalIconFactory dataFlowArrowIconPointingRight: true color: self diagramTheme inkColor
]

{ #category : 'rendering' }
BormDataFlowIcon >> renderShapeDetails [

	super renderShapeDetails.

	RSLocation new
		inner;
		bottom;
		offset: 0 @ -5;
		stick: roassalShape on: self owningElement roassalShape.

	roassalShape
		when: RSPositionChangedEvent
		do: [ self updateRenderFromModel ]
		for: self
]

{ #category : 'rendering' }
BormDataFlowIcon >> updateRenderFromModel [

	super updateRenderFromModel.
	OPBormRoassalIconFactory
		updateDataFlowArrowIcon: roassalShape
		pointingRight: self isPointingRight
		color: self diagramTheme inkColor.
	roassalShape signalUpdate
]

{ #category : 'rendering' }
BormDataFlowIcon >> updateRenderFromTheme [

	self isRendered ifFalse: [ ^ self ].
	OPBormRoassalIconFactory
		updateDataFlowArrowIcon: roassalShape
		pointingRight: self isPointingRight
		color: self diagramTheme inkColor.
	super updateRenderFromTheme.
	roassalShape signalUpdate
]
