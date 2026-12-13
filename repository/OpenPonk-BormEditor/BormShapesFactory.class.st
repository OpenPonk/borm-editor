"
I am a utility factory that creates and styles basic Roassal shapes (such as colored boxes and borders) used in BORM diagram visualizations.
"
Class {
	#name : 'BormShapesFactory',
	#superclass : 'Object',
	#instVars : [
		'themeBlock'
	],
	#category : 'OpenPonk-BormEditor-DiagramElements',
	#package : 'OpenPonk-BormEditor',
	#tag : 'DiagramElements'
}

{ #category : 'accessing' }
BormShapesFactory >> backgroundColor [

	^ self diagramTheme surfaceColor
]

{ #category : 'accessing' }
BormShapesFactory >> borderColor [

	^ self diagramTheme inkColor
]

{ #category : 'accessing' }
BormShapesFactory >> diagramTheme [

	^ themeBlock ifNil: [ OPDiagramTheme current ] ifNotNil: [ themeBlock value ]
]

{ #category : 'instance creation' }
BormShapesFactory >> newBox [

	^ RSBox new
		  color: self backgroundColor;
		  borderColor: self borderColor;
		  yourself
]

{ #category : 'instance creation' }
BormShapesFactory >> newRoundedBox [

	^ RSBox new
		  color: self backgroundColor;
		  borderColor: self borderColor;
		  cornerRadius: 20;
		  yourself
]

{ #category : 'accessing' }
BormShapesFactory >> themeBlock: aBlock [

	themeBlock := aBlock
]
