"
I serialize a BORM model into its textual domain-specific language (BormLang) representation, serving as the inverse operation to the BormLang parser.
"
Class {
	#name : 'BormLangSerializer',
	#superclass : 'Object',
	#category : 'OpenPonk-BormEditor-Dsl',
	#package : 'OpenPonk-BormEditor',
	#tag : 'Dsl'
}

{ #category : 'public-exporting' }
BormLangSerializer class >> export: aModel [

	^ self new export: aModel
]

{ #category : 'converting' }
BormLangSerializer >> activity: anActivity [
	^ 'activity ' , (self name: anActivity name)
]

{ #category : 'converting' }
BormLangSerializer >> activityNode: anActivity [
	^ (self activity: anActivity) , (self newLineIf: anActivity sent isNotEmpty), (self communications: anActivity sent)
]

{ #category : 'converting' }
BormLangSerializer >> communication: aCommunication [

	| receiverName inputFlow outputFlow |
	receiverName := self formattedReceiver: aCommunication receiver.
	inputFlow := aCommunication dataFlows detect: #isInput ifNone: [ nil ].
	outputFlow := aCommunication dataFlows detect: #isOutput ifNone: [ nil ].
	^ String streamContents: [ :stream |
			  self writeCommunicationInput: inputFlow to: receiverName on: stream.
			  outputFlow ifNotNil: [
					  stream nextPutAll: ' and receive '.
					  stream nextPutAll: (self name: outputFlow name) ] ]
]

{ #category : 'converting' }
BormLangSerializer >> communications: aCollection [
	^ (aCollection collect: [ :each | self tab , self tab , (self communication: each) ]) joinUsing: self newLine
]

{ #category : 'converting' }
BormLangSerializer >> constraint: aConstraint [
	^ aConstraint ifNil: [ '' ] ifNotNil: [ ' if ' , (self name: aConstraint name) ]
]

{ #category : 'exporting' }
BormLangSerializer >> export: aModel [
	^ self ormodel: aModel
]

{ #category : 'private' }
BormLangSerializer >> formattedReceiver: aReceiver [

	^ self name: (String streamContents: [ :stream |
				   stream nextPutAll: (aReceiver owner name ifNil: [ '' ]).
				   stream nextPutAll: '::'.
				   stream nextPutAll: (aReceiver name ifNil: [ '' ]) ])
]

{ #category : 'converting' }
BormLangSerializer >> name: aString [

	^ String streamContents: [ :stream |
			  stream nextPut: $".
			  (aString ifNil: [ '' ]) do: [ :eachCharacter |
					  ('"\' includes: eachCharacter) ifTrue: [ stream nextPut: $\ ].
					  stream nextPut: eachCharacter ].
			  stream nextPut: $" ]
]

{ #category : 'accessing' }
BormLangSerializer >> newLine [
	^ Character cr asString
]

{ #category : 'accessing' }
BormLangSerializer >> newLineIf: aBoolean [
	^ aBoolean
		ifTrue: [ self newLine ]
		ifFalse: [ '' ]
]

{ #category : 'converting' }
BormLangSerializer >> node: aNode [
	^ ((aNode isKindOf: BormActivity)
		ifTrue: [ self activityNode: aNode ]
		ifFalse: [ self state: aNode ]) , (self newLineIf: aNode outgoing isNotEmpty), (self transitions: aNode outgoing)
]

{ #category : 'converting' }
BormLangSerializer >> nodes: aCollection [
	^ (aCollection collect: [ :each | self tab , (self node: each) ]) joinUsing: self newLine , self newLine
]

{ #category : 'converting' }
BormLangSerializer >> ormodel: aModel [
	^ self participants: aModel participants
]

{ #category : 'converting' }
BormLangSerializer >> participant: aParticipant [
	^ (self participantType: aParticipant type) , ' ' , (self name: aParticipant name) , ' ' , '{' , self newLine
		, (self nodes: aParticipant nodes) , self newLine , '}'
]

{ #category : 'converting' }
BormLangSerializer >> participantType: aType [
	^ aType asString
]

{ #category : 'converting' }
BormLangSerializer >> participants: aCollection [
	^ (aCollection collect: [ :each | self participant: each ])
		joinUsing: self newLine , self newLine
]

{ #category : 'converting' }
BormLangSerializer >> state: aState [
	^ (self stateType: aState) , 'state' , ' ' , (self name: aState name)
]

{ #category : 'converting' }
BormLangSerializer >> stateType: aState [
	aState isInitial & aState isFinal
		ifTrue: [ ^ 'initial and final ' ].

	aState isInitial
		ifTrue: [ ^ 'initial ' ].

	aState isFinal
		ifTrue: [ ^ 'final ' ].

	^ ''
]

{ #category : 'accessing' }
BormLangSerializer >> tab [
	^ Character tab asString
]

{ #category : 'converting' }
BormLangSerializer >> transition: aTransition [
	^ 'go to ' , (self name: aTransition target name) , (self constraint: aTransition constraint)
]

{ #category : 'converting' }
BormLangSerializer >> transitions: aCollection [
	^ (aCollection collect: [ :each | self tab , self tab , (self transition: each) ]) joinUsing: self newLine
]

{ #category : 'private' }
BormLangSerializer >> writeCommunicationInput: inputFlow to: receiverName on: aStream [

	inputFlow
		ifNil: [
				aStream nextPutAll: 'talk to '.
				aStream nextPutAll: receiverName ]
		ifNotNil: [
				aStream nextPutAll: 'send '.
				aStream nextPutAll: (self name: inputFlow name).
				aStream nextPutAll: ' to '.
				aStream nextPutAll: receiverName ]
]
