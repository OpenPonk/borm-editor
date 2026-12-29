"
I am a unit test class verifying that the BormLang parser correctly maps textual DSL syntax strings into fully instantiated BORM semantic model objects.
"
Class {
	#name : 'BormLangParserTest',
	#superclass : 'BormLangGrammarTest',
	#category : 'OpenPonk-BormEditor-Tests-Dsl',
	#package : 'OpenPonk-BormEditor-Tests',
	#tag : 'Dsl'
}

{ #category : 'accessing' }
BormLangParserTest >> parserClass [
	^ BormLangParser
]

{ #category : 'running' }
BormLangParserTest >> setUp [
	super setUp.
	self parserInstance resetCache
]

{ #category : 'tests' }
BormLangParserTest >> testActivity [
	super testActivity.
	self assert: result name equals: 'name'
]

{ #category : 'tests' }
BormLangParserTest >> testCommunication [

	super testCommunication.
	self assert: result receiver equals: 'Org::a'.
	self assertEmpty: result dataFlows
]

{ #category : 'tests' }
BormLangParserTest >> testCommunication1 [

	super testCommunication1.
	self assert: result receiver equals: 'Org::a'.
	self assert: result dataFlows size equals: 1.
	self assert: result dataFlows first name equals: 'x'.
	self assert: result dataFlows first type equals: BormDataFlow inputType
]

{ #category : 'tests' }
BormLangParserTest >> testCommunication2 [

	super testCommunication2.
	self assert: result receiver equals: 'Org::a'.
	self assert: result dataFlows size equals: 2.
	self assert: result dataFlows first name equals: 'x'.
	self assert: result dataFlows first type equals: BormDataFlow inputType.
	self assert: result dataFlows second name equals: 'y'.
	self assert: result dataFlows second type equals: BormDataFlow outputType
]

{ #category : 'tests' }
BormLangParserTest >> testCommunicationOutputOnly [

	self parse: 'talk to "Org::a" and receive "y"' rule: #communication.
	self assert: result receiver equals: 'Org::a'.
	self assert: result dataFlows size equals: 1.
	self assert: result dataFlows first name equals: 'y'.
	self assert: result dataFlows first type equals: BormDataFlow outputType.

	self parse: 'receive "y" from "Org::a"' rule: #communication.
	self assert: result receiver equals: 'Org::a'.
	self assert: result dataFlows size equals: 1.
	self assert: result dataFlows first name equals: 'y'.
	self assert: result dataFlows first type equals: BormDataFlow outputType
]

{ #category : 'tests' }
BormLangParserTest >> testConstraint [

	super testConstraint.
	self assert: result identicalTo: nil
]

{ #category : 'tests' }
BormLangParserTest >> testConstraint1 [
	super testConstraint1.
	self assert: result name equals: 'condition'
]

{ #category : 'tests' }
BormLangParserTest >> testDiagram [

	super testDiagram.

	self assert: result participants size equals: 2.
	self assert: (result @ 'Src::a') sent size equals: 1.
	self assertEmpty: (result @ 'Src::a') received.
	self assertEmpty: (result @ 'Dst::a') sent.
	self assert: (result @ 'Dst::a') received size equals: 1.

	self assert: (result @ 'Src::a') sent first sender identicalTo: result @ 'Src::a'.
	self assert: (result @ 'Src::a') sent first receiver identicalTo: result @ 'Dst::a'
]

{ #category : 'tests' }
BormLangParserTest >> testDiagram2 [

	super testDiagram2.

	self assert: result participants size equals: 2.
	self assert: (result @ 'Src::a') sent size equals: 1.
	self assert: (result @ 'Src::a') received size equals: 1.
	self assert: (result @ 'Dst::a') sent size equals: 1.
	self assert: (result @ 'Dst::a') received size equals: 1.

	self assert: (result @ 'Src::a') sent first sender identicalTo: result @ 'Src::a'.
	self assert: (result @ 'Src::a') sent first receiver identicalTo: result @ 'Dst::a'.
	self assertEmpty: (result @ 'Src::a') sent first dataFlows.

	self assert: (result @ 'Src::a') received first sender identicalTo: result @ 'Dst::a'.
	self assert: (result @ 'Src::a') received first receiver identicalTo: result @ 'Src::a'.
	self assert: (result @ 'Src::a') received first dataFlows size equals: 2
]

{ #category : 'tests' }
BormLangParserTest >> testNode [

	super testNode.
	self assertEmpty: result outgoing
]

{ #category : 'tests' }
BormLangParserTest >> testNode1 [
	super testNode1.
	self assert: result outgoing size equals: 1.
	self assert: result outgoing first source equals: result
]

{ #category : 'tests' }
BormLangParserTest >> testNode2 [
	super testNode2.
	self assert: result outgoing size equals: 2.
	result outgoing do: [ :each | self assert: each source equals: result ]
]

{ #category : 'tests' }
BormLangParserTest >> testParseDirectRepeatedCallsOnSameInstanceResetCache [

	| bormParser firstModel secondModel |
	bormParser := BormLangParser new.
	firstModel := bormParser parse: 'Person "Src" {
	activity "Send"
		talk to "Dst::receive"
}

System "Dst" {
	activity "Receive" as "receive"
}'.
	self assert: (firstModel @ 'Src::Send') sent first receiver identicalTo: firstModel @ 'Dst::Receive'.

	secondModel := bormParser parse: 'Organization "Client" {
	activity "Request"
		send "payload" to "Server::handle"
}

System "Server" {
	activity "Handle" as "handle"
}'.
	self assert: (secondModel participants collect: #name as: Array) equals: #( 'Client' 'Server' ).
	self assert: (secondModel @ 'Client::Request') sent first receiver identicalTo: secondModel @ 'Server::Handle'
]

{ #category : 'tests' }
BormLangParserTest >> testParsePunctuationEmptyAndEscapedNames [

	| parsedModel |
	parsedModel := BormLangParser new parseStatements: 'Person "E-Shop (v2)" {
	initial state ""
		go to "Order? #1" if "x > 0 / ok"

	activity "Order? #1"
		talk to "He said \"hi\"::Handle (1)" and receive "ack/ok"
}

System "He said \"hi\"" {
	activity "Handle (1)"
}'.
	self deny: parsedModel isPetitFailure description: 'Punctuation, empty, and escaped names must parse cleanly'.
	self assert: (parsedModel participants collect: #name as: Array) equals: #( 'E-Shop (v2)' 'He said "hi"' ).
	self assert: (parsedModel @ 'E-Shop (v2)::') outgoing first target identicalTo: parsedModel @ 'E-Shop (v2)::Order? #1'.
	self assert: (parsedModel @ 'E-Shop (v2)::') outgoing first constraint name equals: 'x > 0 / ok'.
	self assert: (parsedModel @ 'E-Shop (v2)::Order? #1') sent first receiver identicalTo: parsedModel @ 'He said "hi"::Handle (1)'.
	self assert: (parsedModel @ 'E-Shop (v2)::Order? #1') sent first dataFlows first name equals: 'ack/ok'.
	self assert: (parsedModel @ 'E-Shop (v2)::Order? #1') sent first dataFlows first type equals: BormDataFlow outputType
]

{ #category : 'tests' }
BormLangParserTest >> testParseStatementsAfterSyntaxFailureAndSemanticFailureResetsCache [

	| bormParser syntaxFailure recoveredFromSyntaxFailure semanticFailure recoveredFromSemanticFailure |
	bormParser := BormLangParser new.
	syntaxFailure := bormParser parseStatements: 'Person "Broken" {
	activity "Order"
		talk to "Missing::target"
		go to "Later"
	invalidStatement
}'.
	self assert: syntaxFailure isPetitFailure description: 'Incomplete participant syntax must fail parsing'.

	recoveredFromSyntaxFailure := bormParser parseStatements: 'Organization "Clean" {
	activity "Work"
}'.
	self assert: (recoveredFromSyntaxFailure participants collect: #name as: Array) equals: #( 'Clean' ).
	self assertEmpty: (recoveredFromSyntaxFailure @ 'Clean::Work') outgoing.
	self assertEmpty: (recoveredFromSyntaxFailure @ 'Clean::Work') sent.

	semanticFailure := bormParser parseStatements: 'Person "Broken" {
	activity "Order"
		talk to "Missing::target"
}'.
	self assert: semanticFailure isPetitFailure description: 'Missing communication target must return a PetitParser failure'.

	recoveredFromSemanticFailure := bormParser parseStatements: 'System "Recovered" {
	state "Ready"
}'.
	self assert: (recoveredFromSemanticFailure participants collect: #name as: Array) equals: #( 'Recovered' ).
	self assert: (recoveredFromSemanticFailure @ 'Recovered::Ready') name equals: 'Ready'
]

{ #category : 'tests' }
BormLangParserTest >> testParseStatementsEmptyInput [

	| parsedModel |
	parsedModel := BormLangParser new parseStatements: ''.
	self assert: parsedModel class identicalTo: BormORModel.
	self assertEmpty: parsedModel participants
]

{ #category : 'tests' }
BormLangParserTest >> testParseStatementsInvalidSyntaxReturnsFailure [

	| failure |
	failure := BormLangParser new parseStatements: 'Person "Customer" {
	unknownStatement
}'.
	self assert: failure isPetitFailure description: 'Invalid BormLang syntax must return a PetitParser failure'.
	self assert: failure position > 0 description: 'Failure position must advance past the valid prefix'
]

{ #category : 'tests' }
BormLangParserTest >> testParseStatementsRepeatedCallsOnSameInstanceResetCache [

	| bormParser firstModel emptyModel soloModel missingTargetFailure |
	bormParser := BormLangParser new.
	firstModel := bormParser parseStatements: 'Person "Customer" {
	activity "Order" as "order"
		talk to "Operator::accept"
}

System "Operator" {
	activity "Accept" as "accept"
		send "receipt" to "Customer::order" and receive "ack"
}'.
	self assert: (firstModel participants collect: #name as: Array) equals: #( 'Customer' 'Operator' ).
	self assert: (firstModel @ 'Customer::Order') sent first receiver identicalTo: firstModel @ 'Operator::Accept'.
	self assert: (firstModel @ 'Operator::Accept') sent first receiver identicalTo: firstModel @ 'Customer::Order'.

	emptyModel := bormParser parseStatements: ''.
	self assert: emptyModel class identicalTo: BormORModel.
	self assertEmpty: emptyModel participants.

	soloModel := bormParser parseStatements: 'Organization "Solo" {
	activity "Work"
}'.
	self assert: (soloModel participants collect: #name as: Array) equals: #( 'Solo' ).
	self assertEmpty: (soloModel @ 'Solo::Work') sent.
	self assertEmpty: (soloModel @ 'Solo::Work') received.

	missingTargetFailure := bormParser parseStatements: 'Person "Customer" {
	activity "Order"
		talk to "Operator::accept"
}'.
	self
		assert: missingTargetFailure isPetitFailure
		description: 'Cache reset must prevent stale lookup of previous parse participants'
]

{ #category : 'tests' }
BormLangParserTest >> testParseStatementsSemanticErrorsReturnPetitFailureWithPosition [

	| bormParser badTransitionSource badTransitionFailure missingColonsSource missingColonsFailure missingParticipantSource missingParticipantFailure missingActivitySource missingActivityFailure commToStateSource commToStateFailure commFromStateSource commFromStateFailure |
	bormParser := BormLangParser new.

	badTransitionSource := 'Person "A" {
	state "S1"
		go to "NonExistent"
}'.
	badTransitionFailure := bormParser parseStatements: badTransitionSource.
	self assert: badTransitionFailure isPetitFailure description: 'Unknown transition target must return a PetitParser failure'.
	self assert: badTransitionFailure position equals: (badTransitionSource indexOfSubCollection: 'go to "NonExistent"') - 1.
	self
		assert: (badTransitionFailure message includesSubstring: 'NonExistent')
		description: 'Failure message must identify missing transition target'.

	missingColonsSource := 'Person "A" {
	activity "A1"
		talk to "MissingColons"
}'.
	missingColonsFailure := bormParser parseStatements: missingColonsSource.
	self assert: missingColonsFailure isPetitFailure description: 'Communication without :: must return a PetitParser failure'.
	self assert: missingColonsFailure position equals: (missingColonsSource indexOfSubCollection: 'talk to "MissingColons"') - 1.

	missingParticipantSource := 'Person "A" {
	activity "A1"
		talk to "NoSuchP::A1"
}'.
	missingParticipantFailure := bormParser parseStatements: missingParticipantSource.
	self
		assert: missingParticipantFailure isPetitFailure
		description: 'Communication to missing participant must return a PetitParser failure'.
	self
		assert: missingParticipantFailure position
		equals: (missingParticipantSource indexOfSubCollection: 'talk to "NoSuchP::A1"') - 1.

	missingActivitySource := 'Person "A" {
	activity "A1"
		talk to "A::NoSuchA"
}'.
	missingActivityFailure := bormParser parseStatements: missingActivitySource.
	self assert: missingActivityFailure isPetitFailure description: 'Communication to missing node must return a PetitParser failure'.
	self assert: missingActivityFailure position equals: (missingActivitySource indexOfSubCollection: 'talk to "A::NoSuchA"') - 1.

	commToStateSource := 'Person "A" {
	activity "A1"
		talk to "B::S1"
}
Person "B" {
	state "S1"
}'.
	commToStateFailure := bormParser parseStatements: commToStateSource.
	self assert: commToStateFailure isPetitFailure description: 'Communication targeting a state must return a PetitParser failure'.
	self assert: commToStateFailure position equals: (commToStateSource indexOfSubCollection: 'talk to "B::S1"') - 1.

	commFromStateSource := 'Person "A" {
	state "S1"
		talk to "B::A1"
}
Person "B" {
	activity "A1"
}'.
	commFromStateFailure := bormParser parseStatements: commFromStateSource.
	self assert: commFromStateFailure isPetitFailure description: 'Communication sent from a state must return a PetitParser failure'.
	self assert: commFromStateFailure position equals: (commFromStateSource indexOfSubCollection: 'talk to "B::A1"') - 1
]

{ #category : 'tests' }
BormLangParserTest >> testParseStatementsValidMultiParticipantModel [

	| parsedModel customerParticipant operatorParticipant startState orderActivity doneState acceptActivity |
	parsedModel := BormLangParser new parseStatements: 'Person "Customer" {
	initial state "Start"
		go to "order" if "hungry"

	activity "Order" as "order"
		talk to "Operator::accept"
		go to "Done"

	final state "Done"
}

System "Operator" {
	activity "Accept" as "accept"
		send "bill" to "Customer::order" and receive "payment"
}'.

	self assert: parsedModel class identicalTo: BormORModel.
	self assert: (parsedModel participants collect: #name as: Array) equals: #( 'Customer' 'Operator' ).
	customerParticipant := parsedModel @ 'Customer'.
	operatorParticipant := parsedModel @ 'Operator'.
	self assert: customerParticipant type equals: #Person.
	self assert: operatorParticipant type equals: #System.

	startState := parsedModel @ 'Customer::Start'.
	orderActivity := parsedModel @ 'Customer::Order'.
	doneState := parsedModel @ 'Customer::Done'.
	acceptActivity := parsedModel @ 'Operator::Accept'.
	self assert: startState isInitial description: 'Start state must be marked initial'.
	self assert: doneState isFinal description: 'Done state must be marked final'.
	self assert: startState outgoing first target identicalTo: orderActivity.
	self assert: startState outgoing first constraint name equals: 'hungry'.
	self assert: orderActivity sent first receiver identicalTo: acceptActivity.
	self assertEmpty: orderActivity sent first dataFlows.
	self assert: acceptActivity sent first receiver identicalTo: orderActivity.
	self assert: acceptActivity sent first dataFlows size equals: 2.
	self assert: acceptActivity sent first dataFlows first type equals: BormDataFlow inputType.
	self assert: acceptActivity sent first dataFlows second type equals: BormDataFlow outputType
]

{ #category : 'tests' }
BormLangParserTest >> testParticipant [

	super testParticipant.
	self assert: result type equals: BormParticipantType Person.
	self assert: result name equals: 'Customer'.
	self assertEmpty: result nodes
]

{ #category : 'tests' }
BormLangParserTest >> testParticipant1 [
	super testParticipant1.
	self assert: result type equals: BormParticipantType System.
	self assert: result name equals: 'Sys'.
	self assert: result nodes size equals: 1
]

{ #category : 'tests' }
BormLangParserTest >> testParticipant2 [
	super testParticipant2.
	self assert: result type equals: BormParticipantType Organization.
	self assert: result name equals: 'Org'.
	self assert: result nodes size equals: 2
]

{ #category : 'tests' }
BormLangParserTest >> testParticipant3 [

	super testParticipant3.
	self assert: result nodes size equals: 2.
	self assert: result nodes first outgoing first target identicalTo: result nodes second
]

{ #category : 'tests' }
BormLangParserTest >> testParticipantType [
	super testParticipantType.
	self assert: result equals: BormParticipantType Person
]

{ #category : 'tests' }
BormLangParserTest >> testParticipantType1 [
	super testParticipantType1.
	self assert: result equals: BormParticipantType Organization
]

{ #category : 'tests' }
BormLangParserTest >> testParticipants [

	super testParticipants.
	self assertEmpty: result
]

{ #category : 'tests' }
BormLangParserTest >> testParticipants1 [
	super testParticipants1.
	self assert: result size equals: 1.
	self assert: result first name equals: 'Sys'.
	self assert: result first nodes size equals: 1
]

{ #category : 'tests' }
BormLangParserTest >> testParticipants2 [
	super testParticipants2.
	self assert: result size equals: 2.
	self assert: result first name equals: 'Sys'.
	self assert: result first nodes size equals: 1.
	self assert: result second name equals: 'Org'.
	self assert: result second nodes size equals: 1
]

{ #category : 'tests' }
BormLangParserTest >> testParticipants3 [
	super testParticipants3.
	self assert: result size equals: 2.
	self assert: result first nodes size equals: 2.
	self assert: result first nodes first outgoing first target equals: result first nodes second.
	self assert: result second nodes size equals: 2.
	self assert: result second nodes first outgoing first target equals: result second nodes second
]

{ #category : 'tests' }
BormLangParserTest >> testReplaceModelWithEmptyStatementsClearsElements [

	| targetModel emptyParsedModel |
	targetModel := BormORModel named: 'Cleared Model'.
	targetModel add: (BormParticipant named: 'Temporary').
	emptyParsedModel := BormLangParser new parseStatements: ''.

	self parserInstance replaceModel: targetModel withStatements: emptyParsedModel.

	self assert: targetModel name equals: 'Cleared Model'.
	self assertEmpty: targetModel elements
]

{ #category : 'tests' }
BormLangParserTest >> testReplaceModelWithStatementsReplacesElementsPreservingModelIdentityAndName [

	| targetModel oldParticipant parsedModel newParticipants |
	targetModel := BormORModel named: 'Existing Model'.
	oldParticipant := BormParticipant named: 'Legacy'.
	targetModel add: oldParticipant.
	parsedModel := BormLangParser new parseStatements: 'Organization "Shop" {
	activity "Process" as "process"
		send "order" to "Warehouse::fulfill"
}

System "Warehouse" {
	activity "Fulfill" as "fulfill"
}'.

	self parserInstance replaceModel: targetModel withStatements: parsedModel.

	self assert: targetModel name equals: 'Existing Model'.
	newParticipants := targetModel participants.
	self assert: newParticipants size equals: 2.
	self assert: (newParticipants collect: #name as: Array) equals: #( 'Shop' 'Warehouse' ).
	self denyCollection: newParticipants includesAny: { oldParticipant }.
	newParticipants do: [ :each | self assert: each owner identicalTo: targetModel ].
	self assert: (targetModel @ 'Shop::Process') sent first receiver identicalTo: targetModel @ 'Warehouse::Fulfill'
]

{ #category : 'tests' }
BormLangParserTest >> testState [

	super testState.
	self assert: result name equals: 'hello'.
	self deny: result isInitial description: 'Regular state must not be initial'.
	self deny: result isFinal description: 'Regular state must not be final'
]

{ #category : 'tests' }
BormLangParserTest >> testState1 [

	super testState1.
	self assert: result name equals: 'hello'.
	self assert: result isInitial description: 'Initial state must be marked initial'.
	self deny: result isFinal description: 'Initial state must not be final'
]

{ #category : 'tests' }
BormLangParserTest >> testState2 [

	super testState2.
	self assert: result name equals: 'hello'.
	self deny: result isInitial description: 'Final state must not be initial'.
	self assert: result isFinal description: 'Final state must be marked final'
]

{ #category : 'tests' }
BormLangParserTest >> testState3 [

	super testState3.
	self assert: result name equals: 'hello'.
	self assert: result isInitial description: 'Initial and final state must be marked initial'.
	self assert: result isFinal description: 'Initial and final state must be marked final'
]

{ #category : 'tests' }
BormLangParserTest >> testTransition [
	super testTransition.
	self assert: result target equals: 'vertex'
]

{ #category : 'tests' }
BormLangParserTest >> testTransition1 [
	super testTransition1.
	self assert: result target equals: 'vertex'.
	self assert: result constraint name equals: 'condition'
]
