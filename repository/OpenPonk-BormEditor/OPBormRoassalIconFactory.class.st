"
Factory building and updating theme-aware vector Roassal icon shapes for BORM diagram elements (data flow direction arrows, submodel plus indicators, initial state markers, and participant type symbols).
"
Class {
	#name : 'OPBormRoassalIconFactory',
	#superclass : 'Object',
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'building - common' }
OPBormRoassalIconFactory class >> compositeWith: aShapeCollection extent: anExtentPoint [

	| composite boundingBox |
	composite := RSComposite new.
	boundingBox := RSBox new
		               extent: anExtentPoint;
		               color: Color transparent;
		               border: nil;
		               yourself.
	composite
		propertyAt: #iconBoundingBox put: boundingBox;
		add: boundingBox;
		addAll: aShapeCollection;
		adjustToChildren.
	^ composite
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> dataFlowArrowIconPointingRight: aBoolean color: aColor [

	^ self compositeWith: (self dataFlowArrowShapesPointingRight: aBoolean color: aColor) extent: 35 @ 11
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> dataFlowArrowShapesPointingRight: aBoolean color: aColor [

	| circle shaft arrowHead |
	aBoolean
		ifTrue: [
				circle := RSEllipse new
					          size: 9;
					          color: aColor;
					          position: -12.5 @ 0;
					          yourself.
				shaft := RSLine new
					         startPoint: -8.5 @ 0;
					         endPoint: 7.5 @ 0;
					         border: (self strokeBorderColored: aColor width: 2);
					         yourself.
				arrowHead := RSPolygon new
					             points: {
							             (6.5 @ -5).
							             (17 @ 0).
							             (6.5 @ 5) };
					             color: aColor;
					             yourself ]
		ifFalse: [
				circle := RSEllipse new
					          size: 9;
					          color: aColor;
					          position: 12.5 @ 0;
					          yourself.
				shaft := RSLine new
					         startPoint: -7.5 @ 0;
					         endPoint: 8.5 @ 0;
					         border: (self strokeBorderColored: aColor width: 2);
					         yourself.
				arrowHead := RSPolygon new
					             points: {
							             (-6.5 @ -5).
							             (-17 @ 0).
							             (-6.5 @ 5) };
					             color: aColor;
					             yourself ].
	^ {
		  circle.
		  shaft.
		  arrowHead }
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> initialStateIconForTheme: aTheme [

	| triangle composite |
	triangle := RSPolygon new
		            points: {
				            (-6 @ -7).
				            (7 @ 0).
				            (-6 @ 7) };
		            color: aTheme errorColor;
		            border: (self strokeBorderColored: aTheme inkColor width: 1.2);
		            yourself.
	composite := self compositeWith: { triangle } extent: 18 @ 18.
	composite propertyAt: #initialTriangle put: triangle.
	^ composite
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> organizationIconShapesColored: aColor [

	| border roof walls doorway |
	border := self strokeBorderColored: aColor width: 1.8.
	roof := RSPolyline new
		        controlPoints: {
				        (-9 @ -1).
				        (0 @ -9).
				        (9 @ -1) };
		        border: border;
		        yourself.
	walls := RSPolyline new
		         controlPoints: {
				         (-7 @ -2).
				         (-7 @ 9).
				         (7 @ 9).
				         (7 @ -2) };
		         border: border;
		         yourself.
	doorway := RSPolyline new
		           controlPoints: {
				           (-2.5 @ 9).
				           (-2.5 @ 3).
				           (2.5 @ 3).
				           (2.5 @ 9) };
		           border: border;
		           yourself.
	^ {
		  roof.
		  walls.
		  doorway }
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> participantIconForType: aType theme: aTheme [

	^ self compositeWith: (self participantIconShapesForType: aType theme: aTheme) extent: 24 @ 24
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> participantIconShapesForType: aType theme: aTheme [

	aType = BormParticipantType Person ifTrue: [ ^ self personIconShapesColored: aTheme inkColor ].
	aType = BormParticipantType System ifTrue: [ ^ self systemIconShapesColored: aTheme inkColor ].
	aType = BormParticipantType Organization ifTrue: [ ^ self organizationIconShapesColored: aTheme inkColor ].
	^ #(  )
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> personIconShapesColored: aColor [

	| border head shoulders |
	border := self strokeBorderColored: aColor width: 1.8.
	head := RSEllipse new
		        size: 8;
		        color: Color transparent;
		        border: border;
		        position: 0 @ -5;
		        yourself.
	shoulders := RSPolyline new
		             controlPoints: {
				             (-8 @ 9).
				             (-7 @ 4).
				             (-4 @ 1.5).
				             (4 @ 1.5).
				             (7 @ 4).
				             (8 @ 9) };
		             border: border;
		             yourself.
	^ {
		  head.
		  shoulders }
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> plusActionIconColored: aColor [

	| border horizontal vertical composite |
	border := self strokeBorderColored: aColor width: 2.2.
	horizontal := RSLine new
		              startPoint: -5 @ 0;
		              endPoint: 5 @ 0;
		              border: border;
		              yourself.
	vertical := RSLine new
		            startPoint: 0 @ -5;
		            endPoint: 0 @ 5;
		            border: border;
		            yourself.
	composite := self
		             compositeWith: {
				             horizontal.
				             vertical }
		             extent: 16 @ 16.
	composite propertyAt: #plusBars put: {
			horizontal.
			vertical }.
	^ composite
]

{ #category : 'building - common' }
OPBormRoassalIconFactory class >> replaceChildrenOf: aComposite with: aShapeCollection [

	| boundingBox |
	boundingBox := aComposite propertyAt: #iconBoundingBox.
	aComposite shapes copy reject: [ :eachShape | eachShape == boundingBox ] thenDo: [ :eachShape | eachShape remove ].
	aComposite addAll: aShapeCollection.
	aComposite signalUpdate
]

{ #category : 'building - common' }
OPBormRoassalIconFactory class >> strokeBorderColored: aColor width: aNumber [

	^ RSBorder new
		  color: aColor;
		  width: aNumber;
		  capRound;
		  joinRound;
		  yourself
]

{ #category : 'building - icons' }
OPBormRoassalIconFactory class >> systemIconShapesColored: aColor [

	| outerRing innerRing toothBorder shapes |
	outerRing := RSEllipse new
		             size: 13;
		             color: Color transparent;
		             border: (self strokeBorderColored: aColor width: 1.8);
		             yourself.
	innerRing := RSEllipse new
		             size: 5;
		             color: Color transparent;
		             border: (self strokeBorderColored: aColor width: 1.5);
		             yourself.
	toothBorder := self strokeBorderColored: aColor width: 2.2.
	shapes := OrderedCollection with: outerRing with: innerRing.
	0 to: 315 by: 45 do: [ :degrees |
			| radians direction |
			radians := degrees degreesToRadians.
			direction := radians cos @ radians sin.
			shapes add: (RSLine new
					 startPoint: direction * 6.5;
					 endPoint: direction * 9.5;
					 border: toothBorder;
					 yourself) ].
	^ shapes asArray
]

{ #category : 'updating' }
OPBormRoassalIconFactory class >> updateDataFlowArrowIcon: aComposite pointingRight: aBoolean color: aColor [

	self replaceChildrenOf: aComposite with: (self dataFlowArrowShapesPointingRight: aBoolean color: aColor)
]

{ #category : 'updating' }
OPBormRoassalIconFactory class >> updateInitialStateIcon: aComposite forTheme: aTheme [

	aComposite propertyAt: #initialTriangle ifPresent: [ :triangle |
			triangle
				color: aTheme errorColor;
				borderColor: aTheme inkColor ].
	aComposite signalUpdate
]

{ #category : 'updating' }
OPBormRoassalIconFactory class >> updateParticipantIcon: aComposite forType: aType theme: aTheme [

	self replaceChildrenOf: aComposite with: (self participantIconShapesForType: aType theme: aTheme)
]

{ #category : 'updating' }
OPBormRoassalIconFactory class >> updatePlusActionIcon: aComposite color: aColor [

	aComposite propertyAt: #plusBars ifPresent: [ :bars | bars do: [ :eachBar | eachBar borderColor: aColor ] ].
	aComposite signalUpdate
]
