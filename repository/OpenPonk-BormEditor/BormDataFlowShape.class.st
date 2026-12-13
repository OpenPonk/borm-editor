"
I am a visual node shape representing a BORM Data Flow. I act as an adornment attached to a communication edge, displaying the data flow label and directional indicators.
"
Class {
	#name : 'BormDataFlowShape',
	#superclass : 'OPBoundNode',
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'adding' }
BormDataFlowShape >> anchorToEdge [

	"inspired by OPEdgeLabel"

	OPRSAnchorConstraint new
		alwaysShowGuideLine;
		minDistanceToLine: self defaultMinDistance;
		positionReference: self defaultAnchorConstraintPosition;
		stick: roassalShape on: self owningElement roassalShape
]

{ #category : 'rendering' }
BormDataFlowShape >> borderColorForTheme [

	^ self diagramTheme adaptFillColor: Color veryLightGray
]

{ #category : 'initialization' }
BormDataFlowShape >> createOwnedElementsWithoutController [

	self ownedElements ifNotEmpty: [ ^ self ].
	BormDataFlowLabel in: self.
	BormDataFlowIcon in: self
]

{ #category : 'adding' }
BormDataFlowShape >> defaultAnchorConstraintPosition [

	^ OPRSAnchorConstraintBalanceReference balance: 0.5
]

{ #category : 'adding' }
BormDataFlowShape >> defaultMinDistance [

	^ 10
]

{ #category : 'accessing' }
BormDataFlowShape >> icon [

	^ self ownedElements second
]

{ #category : 'accessing' }
BormDataFlowShape >> label [

	^ self ownedElements first
]

{ #category : 'testing' }
BormDataFlowShape >> movesWithOtherShape [
	^ true
]

{ #category : 'rendering' }
BormDataFlowShape >> renderBasicShape [

	^ RSBox new
		  width: 40;
		  height: 35;
		  color: Color transparent;
		  borderColor: self borderColorForTheme
]

{ #category : 'rendering' }
BormDataFlowShape >> renderShapeDetails [

	super renderShapeDetails.

	self anchorToEdge
]

{ #category : 'interactions' }
BormDataFlowShape >> selectableInteraction [

	^ OPRSSelectable highlightBorderColorBlue
]

{ #category : 'rendering' }
BormDataFlowShape >> updateBorderColorFromTheme [

	| borderColor |
	borderColor := self borderColorForTheme.
	self roassalShape propertyAt: OPRSSelectable ifPresent: [ :selectable |
			| key |
			key := selectable copyKey , 'border'.
			self roassalShape properties at: key ifPresent: [ :savedBorders |
					savedBorders do: [ :eachBorder | eachBorder color: borderColor ].
					self roassalShape borderColor: self diagramTheme selectionColor.
					^ self ] ].
	self roassalShape borderColor: borderColor
]

{ #category : 'rendering' }
BormDataFlowShape >> updateRenderFromModel [

	super updateRenderFromModel.
	roassalShape width: (self label width max: self icon width) + 6
]

{ #category : 'rendering' }
BormDataFlowShape >> updateRenderFromSelf [

	self isRendered ifFalse: [ ^ self ].
	super updateRenderFromSelf.
	bounds ifNil: [ ^ self ].
	roassalShape propertyAt: OPRSAnchorConstraint ifPresent: [ :anchorConstraint | anchorConstraint saveShapePosition ]
]

{ #category : 'rendering' }
BormDataFlowShape >> updateRenderFromTheme [

	self isRendered ifFalse: [ ^ self ].
	self updateBorderColorFromTheme.
	super updateRenderFromTheme.
	roassalShape signalUpdate
]
