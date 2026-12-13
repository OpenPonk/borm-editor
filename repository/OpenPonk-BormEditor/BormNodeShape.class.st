"
I am the base Roassal shape for BORM process nodes (states and activities). I manage node backgrounds, text wrapping, and optional UI adornments.
"
Class {
	#name : 'BormNodeShape',
	#superclass : 'BormShape',
	#instVars : [
		'shapesFactory',
		'plusIcon',
		'plusIconAction',
		'labeled',
		'wrappedForWidth'
	],
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'accessing' }
BormNodeShape >> attachedShapes [

	^ {
		  plusIcon.
		  (labeled ifNotNil: [ :l | l labelShape ]) }
]

{ #category : 'rendering' }
BormNodeShape >> defaultBackgroundColor [

	^ self shapesFactory backgroundColor
]

{ #category : 'defaults' }
BormNodeShape >> defaultSize [
	^ 150 @ 60
]

{ #category : 'accessing' }
BormNodeShape >> plusIconAction: aBlock [

	plusIconAction := aBlock
]

{ #category : 'removing' }
BormNodeShape >> removeRender [

	super removeRender.
	plusIcon := nil.
	labeled := nil
]

{ #category : 'rendering' }
BormNodeShape >> renderBasicShape [

	^ self shapesFactory newRoundedBox
		  width: self defaultSize x;
		  height: self defaultSize y;
		  color: self defaultBackgroundColor;
		  yourself
]

{ #category : 'rendering' }
BormNodeShape >> renderShapeDetails [

	labeled := OPRSLabeled new.
	labeled color: self diagramTheme textColor.
	labeled shapeBuilder wrapStrategy: (RSWrapStrategy new wrapMaxWidth: self wrapMaxWidth).
	labeled location
		inner;
		center;
		middle;
		offset: self textOffset.
	roassalShape @ labeled.

	self roassalShape
		when: RSExtentChangedEvent
		do: [ :event | (event newExtent x closeTo: wrappedForWidth absolutePrecision: 0.99) ifFalse: [ self updateText ] ]
		for: self.

	plusIcon := (OPBormRoassalIconFactory plusActionIconColored: self diagramTheme inkColor)
		            when: RSMouseLeftClick do: [ plusIconAction ifNotNil: [ plusIconAction value ] ] for: self;
		            yourself.
	RSLocation new
		right;
		bottom;
		offset: -5;
		stick: plusIcon on: roassalShape
]

{ #category : 'interactions' }
BormNodeShape >> selectableInteraction [

	^ OPRSSelectable highlightBorderColorBlue
]

{ #category : 'accessing' }
BormNodeShape >> shapesFactory [

	^ shapesFactory ifNil: [
			  shapesFactory := BormShapesFactory new
				                   themeBlock: [ self diagramTheme ];
				                   yourself ]
]

{ #category : 'interactions' }
BormNodeShape >> shouldBeResizableByUser [

	^ true
]

{ #category : 'creating - subelements' }
BormNodeShape >> textOffset [
	^ 0 @ 0
]

{ #category : 'creating - subelements' }
BormNodeShape >> textPadding [

	^ 5
]

{ #category : 'rendering' }
BormNodeShape >> updateBorderColorFromTheme [

	| borderColor |
	borderColor := self shapesFactory borderColor.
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
BormNodeShape >> updateRenderFromModel [

	self modelElement submodel
		ifNil: [ plusIcon isInACanvas ifTrue: [ plusIcon remove ] ]
		ifNotNil: [ 
		plusIcon isInACanvas ifFalse: [ self canvas add: plusIcon ] ].
	self updateText.
	super updateRenderFromModel.
	roassalShape signalUpdate
]

{ #category : 'rendering' }
BormNodeShape >> updateRenderFromTheme [

	self isRendered ifFalse: [ ^ self ].
	roassalShape color: self defaultBackgroundColor.
	self updateBorderColorFromTheme.
	labeled ifNotNil: [
			labeled color: self diagramTheme textColor.
			labeled labelShape ifNotNil: [ :labelShape |
					labelShape
						color: self diagramTheme textColor;
						signalUpdate ] ].
	plusIcon ifNotNil: [ OPBormRoassalIconFactory updatePlusActionIcon: plusIcon color: self diagramTheme inkColor ].
	super updateRenderFromTheme.
	roassalShape signalUpdate
]

{ #category : 'rendering' }
BormNodeShape >> updateText [

	wrappedForWidth := roassalShape width.

	labeled
		wrapMaxWidth: self wrapMaxWidth;
		text: self modelElement name.

	labeled labelShape height > roassalShape height ifTrue: [
			roassalShape height:
				labeled labelShape height + (self textPadding * 2) ]
]

{ #category : 'hooks' }
BormNodeShape >> wrapMaxWidth [

	^ self width - (self textPadding * 2) max: 20
]
