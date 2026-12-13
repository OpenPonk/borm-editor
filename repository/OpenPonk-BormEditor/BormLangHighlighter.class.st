"
I extend the BormLang grammar to provide syntax highlighting rules for the BormLang textual DSL editor.
"
Class {
	#name : 'BormLangHighlighter',
	#superclass : 'BormLangGrammar',
	#instVars : [
		'uiTheme'
	],
	#category : 'OpenPonk-BormEditor-Dsl',
	#package : 'OpenPonk-BormEditor',
	#tag : 'Dsl'
}

{ #category : 'accessing' }
BormLangHighlighter class >> ignoredNames [

	^ super ignoredNames , #( uiTheme )
]

{ #category : 'accessing' }
BormLangHighlighter >> activity [
	^ activityStart , space , namePair
]

{ #category : 'accessing' }
BormLangHighlighter >> activityStart [

	^ super activityStart token ==> [ :token | token -> self keywordColor ]
]

{ #category : 'accessing' }
BormLangHighlighter >> diagramTheme [

	^ OPDiagramTheme forUITheme: self uiTheme
]

{ #category : 'accessing' }
BormLangHighlighter >> keywordColor [

	^ self diagramTheme adaptFontColor: Color purple
]

{ #category : 'accessing' }
BormLangHighlighter >> name [

	^ super name token ==> [ :token | token -> self nameColor ]
]

{ #category : 'accessing' }
BormLangHighlighter >> nameColor [

	^ self diagramTheme adaptFontColor: Color green muchDarker darker
]

{ #category : 'accessing' }
BormLangHighlighter >> participantType [

	^ super participantType token ==> [ :token | token -> self participantTypeColor ]
]

{ #category : 'accessing' }
BormLangHighlighter >> participantTypeColor [

	^ self diagramTheme adaptFontColor: Color blue
]

{ #category : 'accessing' }
BormLangHighlighter >> state [

	^ (stateType , space) optional , 'state' asParser token , space token , namePair ==> [ :n |
		  {
			  n first.
			  (n second -> self keywordColor).
			  n last } ]
]

{ #category : 'accessing' }
BormLangHighlighter >> stateType [

	^ super stateType token ==> [ :token | token -> self keywordColor ]
]

{ #category : 'accessing' }
BormLangHighlighter >> uiTheme [

	^ uiTheme ifNil: [ Smalltalk ui theme ]
]

{ #category : 'accessing' }
BormLangHighlighter >> uiTheme: aUITheme [

	uiTheme := aUITheme
]
