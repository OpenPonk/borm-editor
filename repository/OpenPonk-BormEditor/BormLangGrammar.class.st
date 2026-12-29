"
Define and parse the grammar of BORM Lang.

!! Synchronization
The inverse operation (taking a model and producing DSL text) is provided by BormLangSerializer.

!! Example

Also see OPBormExamples for additional examples.
[[[
('Person ""Customer"" {
    initial state ""wants pizza""
        go to ""order"" if ""hungry""
    
    activity ""order""
        send ""pizza choice"" to ""Operator::accepts order"" and receive ""confirmation""
        go to ""wait""
    
    state ""wait for pizza"" as ""wait""
        go to ""pay""
    
    activity ""accepts pizza and pays"" as ""pay""
        go to ""final""
    
    final state ""purchase completed"" as ""final""
}
System ""Operator"" {
    activity ""accepts order""
}
' asBorm: 'Pizza Delivery') open
]]]
"
Class {
	#name : 'BormLangGrammar',
	#superclass : 'PPCompositeParser',
	#instVars : [
		'participants',
		'participant',
		'participantType',
		'string',
		'space',
		'stateType',
		'state',
		'activity',
		'transition',
		'transitions',
		'communication',
		'communications',
		'node',
		'nodes',
		'namePair',
		'name',
		'constraint',
		'diagram',
		'activityStart'
	],
	#category : 'OpenPonk-BormEditor-Dsl',
	#package : 'OpenPonk-BormEditor',
	#tag : 'Dsl'
}

{ #category : 'accessing' }
BormLangGrammar >> activity [
	^ (activityStart , space , namePair) ==> [ :arr | arr last ]
]

{ #category : 'accessing' }
BormLangGrammar >> activityStart [
	^ 'activity' asParser
]

{ #category : 'accessing' }
BormLangGrammar >> communication [

	^ 'talk to ' asParser , name , (' and receive ' asParser , name) optional ==> [ :arr |
		  {
			  arr second.
			  nil.
			  (arr third ifNotNil: [ :received | received second ]) } ]
	  / ('receive ' asParser , name , ' from ' asParser , name ==> [ :arr |
			   {
				   arr fourth.
				   nil.
				   arr second } ])
	  / ('send ' asParser , name , ' to ' asParser , name , (' and receive ' asParser , name) optional ==> [ :arr |
			   {
				   arr fourth.
				   arr second.
				   (arr fifth ifNotNil: [ :received | received second ]) } ])
]

{ #category : 'accessing' }
BormLangGrammar >> communications [
	^ communication trim star
]

{ #category : 'accessing' }
BormLangGrammar >> constraint [
	^ (space , 'if' asParser , space , name) optional ==> [ :arr | arr ifNotNil: [ arr fourth ] ]
]

{ #category : 'accessing' }
BormLangGrammar >> diagram [
	^ participants
]

{ #category : 'accessing' }
BormLangGrammar >> name [
	^ ($" asParser , string , $" asParser) ==> [ :arr | arr second ]
]

{ #category : 'accessing' }
BormLangGrammar >> namePair [
	^ (name , ((space , 'as' asParser , space , name) ==> [ :arr | arr fourth ]) optional)
		==> [ :arr | arr first -> (arr second ifNil: [ arr first ]) ]
]

{ #category : 'accessing' }
BormLangGrammar >> node [
	^ activity / state , communications , transitions
]

{ #category : 'accessing' }
BormLangGrammar >> nodes [
	^ node trim star
]

{ #category : 'accessing' }
BormLangGrammar >> participant [
	^ (participantType , space , namePair , space , ${ asParser , #newline asParser , nodes
		, #newline asParser optional , $} asParser) map: [ :type :sp :pair :sp2 :bra :nl :vertices :nl2 :ket
 | { type . pair . vertices }
			  ]

]

{ #category : 'accessing' }
BormLangGrammar >> participantType [
	^ 'Person' asParser / 'Organization' asParser / 'System' asParser
]

{ #category : 'accessing' }
BormLangGrammar >> participants [
	^ participant trim star
]

{ #category : 'accessing' }
BormLangGrammar >> space [
	^ Character space asParser plus
]

{ #category : 'accessing' }
BormLangGrammar >> start [
	^ diagram end
]

{ #category : 'accessing' }
BormLangGrammar >> state [
	^ (stateType , space) optional , 'state' asParser , space , namePair
		map: [ :type :smb :sp :pair | 
			{(type ifNotNil: [ type first ]).
			pair} ]
]

{ #category : 'accessing' }
BormLangGrammar >> stateType [
	^ ('final' asParser / 'initial and final' asParser / 'initial' asParser) flatten
]

{ #category : 'accessing' }
BormLangGrammar >> string [

	^ ('\' asParser , ($" asParser / $\ asParser) ==> [ :pair | pair second ] / ($" asParser / #newline asParser) negate) star
	  ==> [ :chars | String withAll: chars ]
]

{ #category : 'accessing' }
BormLangGrammar >> transition [
	^ 'go to ' asParser , name , constraint
		map: [ :goTo :pair :condition | 
			{pair. condition} ]
]

{ #category : 'accessing' }
BormLangGrammar >> transitions [
	^ transition trim star
]
