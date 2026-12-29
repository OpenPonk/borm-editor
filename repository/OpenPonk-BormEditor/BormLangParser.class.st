"
I extend the BormLang grammar to parse BormLang DSL text and instantiate actual BORM semantic model objects (like participants, activities, and transitions).
"
Class {
	#name : 'BormLangParser',
	#superclass : 'BormLangGrammar',
	#instVars : [
		'incompleteTransitions',
		'nodesLookup',
		'participantsLookup',
		'incompleteCommunications',
		'sourcePositions',
		'semanticFailure'
	],
	#category : 'OpenPonk-BormEditor-Dsl',
	#package : 'OpenPonk-BormEditor',
	#tag : 'Dsl'
}

{ #category : 'accessing' }
BormLangParser class >> ignoredNames [

	^ super ignoredNames
	  , #( incompleteTransitions nodesLookup incompleteCommunications participantsLookup sourcePositions semanticFailure )
]

{ #category : 'accessing' }
BormLangParser >> activity [
	^ super activity ==> [ :pair | nodesLookup at: pair value put: (BormActivity named: pair key) ]
]

{ #category : 'private' }
BormLangParser >> attachCommunications: parsedCommunications toNode: parsedNode [

	parsedCommunications ifEmpty: [ ^ self ].
	parsedNode isActivity ifFalse: [
			^ self
				  recordSemanticError:
				  (self quotedErrorPrefix: 'Only activities can send communications, not state ' value: parsedNode name suffix: '')
				  at: (sourcePositions at: parsedCommunications first) ].
	parsedCommunications do: [ :eachCommunication |
			eachCommunication sender: parsedNode.
			parsedNode send: eachCommunication ].
	incompleteCommunications addAll: parsedCommunications
]

{ #category : 'private' }
BormLangParser >> collectReplacedElementsOfNode: aNode into: aCollection [

	aCollection add: aNode.
	aNode outgoing do: [ :eachTransition |
			aCollection add: eachTransition.
			eachTransition constraint ifNotNil: [ :eachConstraint | aCollection add: eachConstraint ] ].
	aNode isActivity ifTrue: [
			aNode sent do: [ :eachCommunication |
					aCollection add: eachCommunication.
					aCollection addAll: eachCommunication dataFlows.
					eachCommunication constraint ifNotNil: [ :eachConstraint | aCollection add: eachConstraint ] ] ]
]

{ #category : 'accessing' }
BormLangParser >> communication [

	^ self withPosition: super communication do: [ :arr :startPosition |
			  | parsedCommunication |
			  parsedCommunication := BormCommunication new.
			  parsedCommunication receiver: arr first.
			  arr second ifNotNil: [ :inputFlowName | parsedCommunication addDataFlowNamed: inputFlowName ].
			  arr third ifNotNil: [ :outputFlowName | (parsedCommunication addDataFlowNamed: outputFlowName) beOutput ].
			  sourcePositions at: parsedCommunication put: startPosition.
			  parsedCommunication ]
]

{ #category : 'accessing' }
BormLangParser >> constraint [
	^ super constraint ==> [ :condition | condition ifNotNil: [ BormConstraint named: condition ] ]
]

{ #category : 'accessing' }
BormLangParser >> diagram [

	^ super diagram ==> [ :arr |
		  | parsedModel |
		  parsedModel := BormORModel new.
		  parsedModel addAll: arr.
		  incompleteCommunications
			  select: [ :eachCommunication | arr includes: eachCommunication sender owner ]
			  thenDo: [ :eachCommunication | self resolveCommunication: eachCommunication ].
		  semanticFailure ifNil: [ parsedModel ] ]
]

{ #category : 'initialization' }
BormLangParser >> initialize [
	super initialize.
	self resetCache
]

{ #category : 'accessing' }
BormLangParser >> node [

	^ super node map: [ :parsedNode :parsedCommunications :parsedTransitions |
			  parsedTransitions do: [ :eachTransition |
					  eachTransition source: parsedNode.
					  parsedNode addTransition: eachTransition ].
			  incompleteTransitions addAll: parsedTransitions.
			  self attachCommunications: parsedCommunications toNode: parsedNode.
			  parsedNode ]
]

{ #category : 'parsing' }
BormLangParser >> parseStatements: aString [
	^ self parse: aString
]

{ #category : 'context' }
BormLangParser >> parseWithContext: aPPContext [

	self resetCache.
	^ [
		  | result |
		  result := super parseWithContext: aPPContext.
		  (result isPetitFailure and: [ semanticFailure isNotNil ])
			  ifTrue: [ semanticFailure ]
			  ifFalse: [ result ] ] ensure: [ self resetCache ]
]

{ #category : 'accessing' }
BormLangParser >> participant [

	^ super participant ==> [ :arr |
		  | parsedParticipant |
		  parsedParticipant := BormParticipant new
			                       name: arr second key;
			                       type: arr first;
			                       yourself.
		  parsedParticipant addAll: arr third.
		  incompleteTransitions do: [ :eachTransition |
				  nodesLookup
					  at: eachTransition target
					  ifPresent: [ :targetNode |
							  targetNode addTransition: eachTransition.
							  eachTransition target: targetNode ]
					  ifAbsent: [
							  self
								  recordSemanticError: (self quotedErrorPrefix: 'Unknown transition target ' value: eachTransition target suffix: '')
								  at: (sourcePositions at: eachTransition) ] ].
		  incompleteTransitions removeAll.
		  participantsLookup at: arr second value put: nodesLookup.
		  nodesLookup := Dictionary new.
		  parsedParticipant ]
]

{ #category : 'accessing' }
BormLangParser >> participantType [
	^ super participantType ==> [ :str | BormParticipantType perform: str asSymbol ]
]

{ #category : 'private' }
BormLangParser >> quotedErrorPrefix: aPrefix value: aValue suffix: aSuffix [

	^ String streamContents: [ :stream |
			  stream nextPutAll: aPrefix.
			  stream nextPut: $".
			  stream nextPutAll: aValue.
			  stream nextPut: $".
			  stream nextPutAll: aSuffix ]
]

{ #category : 'private' }
BormLangParser >> recordSemanticError: aMessage at: aPosition [

	semanticFailure ifNil: [ semanticFailure := PPFailure message: aMessage at: aPosition ]
]

{ #category : 'parsing' }
BormLangParser >> replaceModel: aModel withStatements: parsedModel [

	aModel silentlyDo: [
			aModel elements reset.
			aModel addAll: parsedModel elements ]
]

{ #category : 'parsing' }
BormLangParser >> replacedElementsOf: aModel [

	| collected |
	collected := IdentitySet new.
	aModel participants do: [ :eachParticipant |
			collected add: eachParticipant.
			eachParticipant nodes do: [ :eachNode | self collectReplacedElementsOfNode: eachNode into: collected ] ].
	^ collected
]

{ #category : 'private' }
BormLangParser >> resetCache [

	nodesLookup := Dictionary new.
	participantsLookup := Dictionary new.
	incompleteTransitions := OrderedCollection new.
	incompleteCommunications := OrderedCollection new.
	sourcePositions := IdentityDictionary new.
	semanticFailure := nil
]

{ #category : 'private' }
BormLangParser >> resolveCommunication: aCommunication [

	| errorPosition splitName participantNodes receiverNode |
	errorPosition := sourcePositions at: aCommunication.
	splitName := aCommunication receiver splitOn: '::'.
	splitName size = 2 ifFalse: [
			^ self
				  recordSemanticError: (self
						   quotedErrorPrefix: 'Invalid communication receiver '
						   value: aCommunication receiver
						   suffix: ' (expected "Participant::Activity")')
				  at: errorPosition ].
	participantNodes := participantsLookup at: splitName first ifAbsent: [
			                    ^ self
				                      recordSemanticError:
				                      (self quotedErrorPrefix: 'Unknown communication participant ' value: splitName first suffix: '')
				                      at: errorPosition ].
	receiverNode := participantNodes at: splitName second ifAbsent: [
			                ^ self
				                  recordSemanticError: (String streamContents: [ :stream |
							                   stream nextPutAll: 'Unknown communication target "'.
							                   stream nextPutAll: splitName second.
							                   stream nextPutAll: '" in participant "'.
							                   stream nextPutAll: splitName first.
							                   stream nextPut: $" ])
				                  at: errorPosition ].
	receiverNode isActivity ifFalse: [
			^ self
				  recordSemanticError:
				  (self quotedErrorPrefix: 'Communication receiver ' value: aCommunication receiver suffix: ' must be an activity')
				  at: errorPosition ].
	receiverNode receive: aCommunication.
	aCommunication receiver: receiverNode
]

{ #category : 'accessing' }
BormLangParser >> state [
	^ super state
		map: [ :arr | 
			| s t |
			t := arr first.
			s := BormState named: arr second key.
			nodesLookup at: arr second value put: s.
			t
				ifNotNil: [ 
					t = 'initial'
						ifTrue: [ s beInitial ].
					t = 'final'
						ifTrue: [ s beFinal ].
					t = 'initial and final'
						ifTrue: [ 
							s
								beInitial;
								beFinal ] ].
			s ]
]

{ #category : 'accessing' }
BormLangParser >> transition [

	^ self withPosition: super transition do: [ :arr :startPosition |
			  | parsedTransition |
			  parsedTransition := BormTransition new.
			  arr second ifNotNil: [ :parsedConstraint | parsedTransition constraint: parsedConstraint ].
			  parsedTransition target: arr first.
			  sourcePositions at: parsedTransition put: startPosition.
			  parsedTransition ]
]

{ #category : 'private' }
BormLangParser >> withPosition: aParser do: aTwoArgBlock [

	^ [ :aPPContext |
		  | startPosition parsedValue |
		  startPosition := aPPContext position.
		  parsedValue := aParser parseOn: aPPContext.
		  parsedValue isPetitFailure
			  ifTrue: [ parsedValue ]
			  ifFalse: [ aTwoArgBlock value: parsedValue value: startPosition ] ] asParser
]
