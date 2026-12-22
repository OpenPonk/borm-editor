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
BormAssociationShape >> updateOwnRenderFromTheme [

	self updateStrokeColorFromTheme.
	super updateOwnRenderFromTheme
]

{ #category : 'rendering' }
BormAssociationShape >> updateStrokeColorFromTheme [

	OPRSTheme use: self diagramTheme during: [ self roassalShape color: self diagramTheme inkColor ]
]
