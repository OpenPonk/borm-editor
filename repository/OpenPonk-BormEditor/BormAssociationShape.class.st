"
I am the abstract base edge shape for BORM directional relationships (like transitions and communications), providing default rendering and marker logic.
"
Class {
	#name : 'BormAssociationShape',
	#superclass : 'OPEdge',
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'constants' }
BormAssociationShape >> marker [

	^ self subclassResponsibility
]

{ #category : 'rendering' }
BormAssociationShape >> renderBasicShape [

	^ OPRSTheme use: self diagramTheme during: [
			  OPRSPolyline new
				  markerEnd: self marker;
				  withBorderAttachPoint;
				  controlPointsController: OPRSDraggableCPController new;
				  addInteraction: OPRSDraggableControlPoints;
				  color: self diagramTheme inkColor;
				  from: self source roassalShape;
				  to: self target roassalShape;
				  yourself ]
]

{ #category : 'rendering' }
BormAssociationShape >> updateRenderFromTheme [

	self isRendered ifFalse: [ ^ self ].
	self updateStrokeColorFromTheme.
	super updateRenderFromTheme.
	self roassalShape signalUpdate
]

{ #category : 'rendering' }
BormAssociationShape >> updateStrokeColorFromTheme [

	OPRSTheme use: self diagramTheme during: [
			self roassalShape propertyAt: OPRSSelectable ifPresent: [ :selectable |
					| key |
					key := selectable copyKey , 'color'.
					self roassalShape properties at: key ifPresent: [
							self roassalShape properties at: key put: (OrderedCollection with: self diagramTheme inkColor).
							self roassalShape color: self diagramTheme selectionColor.
							^ self ] ].
			self roassalShape color: self diagramTheme inkColor ]
]
