"
Spec presenter acting as a text-based Domain-Specific Language (DSL) editor. 
Integrates a parser, syntax highlighter, and automatic model updating mechanism to support text-to-model workflows.
"
Class {
	#name : 'OPDslEditor',
	#superclass : 'SpPresenter',
	#instVars : [
		'editor',
		'autoUpdate',
		'toolbar',
		'location',
		'model',
		'parser',
		'exporter',
		'modelClass',
		'highlighter',
		'diagramController',
		'applyButton',
		'statusLabel'
	],
	#category : 'OpenPonk-BormEditor-Dsl',
	#package : 'OpenPonk-BormEditor',
	#tag : 'Dsl'
}

{ #category : 'layout' }
OPDslEditor class >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: #toolbar expand: false;
		  add: #editor;
		  add: #statusLabel expand: false;
		  add: (SpBoxLayout newLeftToRight
				   spacing: 5;
				   add: #applyButton;
				   add: #autoUpdate;
				   yourself)
		  expand: false;
		  yourself
]

{ #category : 'accessing' }
OPDslEditor class >> registry [

	^ OPBormDslEditorRegistry default
]

{ #category : 'windows' }
OPDslEditor >> activate [

	self withWindowDo: [ :activeWindow | activeWindow adapter ifNotNil: [ :windowAdapter | windowAdapter widget activate ] ]
]

{ #category : 'accessing - spec' }
OPDslEditor >> applyButton [

	^ applyButton
]

{ #category : 'accessing - spec' }
OPDslEditor >> autoUpdate [
	^ autoUpdate
]

{ #category : 'initialization' }
OPDslEditor >> buildToolbar: aMenu [

	aMenu addGroup: [ :group |
			group
				addItem: [ :item |
						item
							name: 'New';
							description: 'New Diagram';
							icon: (self iconNamed: #add);
							action: [ self newConfiguredEditor open ] ];
				addItem: [ :item |
						item
							name: 'Save';
							description: 'Save Diagram';
							icon: (self iconNamed: #smallSave);
							action: [ self saveToFile: location ] ];
				addItem: [ :item |
						item
							name: 'Save as...';
							description: 'Save Diagram As...';
							icon: (self iconNamed: #smallSave);
							action: [ self saveToFile: nil ] ];
				addItem: [ :item |
						item
							name: 'Open';
							description: 'Open...';
							icon: (self iconNamed: #open);
							action: [ self openFromFile ] ];
				addItem: [ :item |
						item
							name: 'Open Editor';
							description: 'Open Editor';
							icon: (self iconNamed: #open);
							action: [ self openModelInWorkbench ] ] ]
]

{ #category : 'private' }
OPDslEditor >> clearClosedDiagramsIn: projectController excluding: openDiagrams trackingRemoved: removedElements [

	(projectController project diagramsOf: model)
		reject: [ :eachDiagram | openDiagrams includes: eachDiagram ]
		thenDo: [ :eachClosedDiagram |
				| staleElement |
				[
					staleElement := eachClosedDiagram ownedElements
						                detect: [ :eachDiagramElement | eachDiagramElement isDiagramOnly not ]
						                ifNone: [ nil ].
					staleElement isNotNil ] whileTrue: [
						staleElement modelElement ifNotNil: [ :eachModelElement | removedElements add: eachModelElement ].
						staleElement remove ] ]
]

{ #category : 'private' }
OPDslEditor >> clearOpenDiagramControllers: openDiagramControllers trackingDiagrams: openDiagrams andRemoved: removedElements [

	openDiagramControllers do: [ :eachDiagramController |
			| staleController |
			eachDiagramController deselectAll.
			eachDiagramController diagramElement ifExists: [ :activeDiagram | openDiagrams add: activeDiagram ].
			[
				staleController := eachDiagramController controllers
					                   detect: [ :eachController | eachController diagramElement isDiagramOnly not ]
					                   ifNone: [ nil ].
				staleController isNotNil ] whileTrue: [
					staleController model ifNotNil: [ :eachModelElement | removedElements add: eachModelElement ].
					staleController removeControllerAndDiagramElement ].
			eachDiagramController updateCanvas ]
]

{ #category : 'windows' }
OPDslEditor >> close [

	self withWindowDo: [ :activeWindow | activeWindow isOpen ifTrue: [ activeWindow close ] ]
]

{ #category : 'initialization' }
OPDslEditor >> connectPresenters [

	super connectPresenters.
	editor whenSubmitDo: [ :submittedText | self textUpdated: submittedText ]
]

{ #category : 'accessing' }
OPDslEditor >> diagramController [

	^ diagramController
]

{ #category : 'accessing' }
OPDslEditor >> diagramController: aDiagramController [

	diagramController := aDiagramController
]

{ #category : 'accessing - spec' }
OPDslEditor >> editor [
	^ editor
]

{ #category : 'event handling' }
OPDslEditor >> errorColor [

	^ (OPDiagramTheme forUITheme: self theme) errorColor
]

{ #category : 'accessing' }
OPDslEditor >> exporter [
	^ exporter
]

{ #category : 'accessing' }
OPDslEditor >> exporter: anExporter [
	exporter := anExporter
]

{ #category : 'event handling' }
OPDslEditor >> handleEditorClosed: anAnnouncement [

	(diagramController isNotNil and: [ anAnnouncement editor == diagramController editor ]) ifFalse: [ ^ self ].
	self close
]

{ #category : 'accessing - spec' }
OPDslEditor >> highlight: aText [

	| text parsed |
	text := aText asText.
	highlighter ifNil: [ ^ text ].
	parsed := highlighter parse: text.
	parsed isPetitFailure ifTrue: [ ^ text ].
	parsed flattened select: [ :each | each isAssociation ] thenDo: [ :each |
			(each key isAssociation and: [ each value isAssociation ])
				ifTrue: [
						text makeColor: each key value from: each key key start to: each key key stop.
						text makeColor: each value value from: each value key start to: each value key stop ]
				ifFalse: [ text makeColor: each value from: each key start to: each key stop ] ].
	^ text
]

{ #category : 'accessing' }
OPDslEditor >> highlighter [

	^ highlighter
]

{ #category : 'accessing - spec' }
OPDslEditor >> highlighter: aHighlighterParser [
	highlighter := aHighlighterParser
]

{ #category : 'initialization' }
OPDslEditor >> initializePresenters [

	toolbar := self newMenuBar.
	self buildToolbar: toolbar.
	(editor := self newText) whenBuiltDo: [ :builtAdapter | builtAdapter widget withLineNumbers ].
	statusLabel := self newLabel.
	statusLabel label: ''.
	(applyButton := self newButton)
		label: 'Apply';
		action: [ self updateModel ].
	(autoUpdate := self newButton)
		label: 'Refresh from Model';
		action: [ self updateFromModel ].
	self focusOrder
		add: editor;
		add: applyButton;
		add: autoUpdate
]

{ #category : 'initialization' }
OPDslEditor >> initializeWindow: aWindowPresenter [

	super initializeWindow: aWindowPresenter.
	self unsubscribeLifecycleAnnouncers.
	OPDiagramTheme announcer weak when: OPThemeChanged send: #refreshTheme to: self.
	(diagramController ifNotNil: [ :activeController | activeController workbenchAnnouncer ]) ifNotNil: [ :workbenchAnnouncer |
		workbenchAnnouncer weak when: OPEditorClosed send: #handleEditorClosed: to: self ].
	aWindowPresenter
		title: self title;
		whenClosedDo: [
				self unsubscribeLifecycleAnnouncers.
				self class registry unregister: self ]
]

{ #category : 'testing' }
OPDslEditor >> isOpen [

	^ self hasWindow and: [ self window isOpen ]
]

{ #category : 'accessing' }
OPDslEditor >> location [

	^ location
]

{ #category : 'accessing' }
OPDslEditor >> model [

	^ model
]

{ #category : 'accessing' }
OPDslEditor >> model: aModel [
	model := aModel
]

{ #category : 'accessing' }
OPDslEditor >> modelClass [
	^ modelClass
]

{ #category : 'accessing' }
OPDslEditor >> modelClass: aModelClass [
	modelClass := aModelClass
]

{ #category : 'instance creation' }
OPDslEditor >> newConfiguredEditor [

	^ (self class newApplication: self application)
		  parser: (self parser ifNotNil: [ :activeParser | activeParser class new ]);
		  exporter: (self exporter ifNotNil: [ :activeExporter | activeExporter class new ]);
		  highlighter: (self highlighter ifNotNil: [ :activeHighlighter | activeHighlighter class new ]);
		  modelClass: self modelClass;
		  yourself
]

{ #category : 'instance creation' }
OPDslEditor >> newModel [
	^ self modelClass new
]

{ #category : 'save/load' }
OPDslEditor >> openFromFile [

	StOpenFilePresenter new
		title: 'Choose a .txt file';
		extensions: #( 'txt' ) named: 'Text files';
		okAction: [ :selectedFile |
				selectedFile ifNotNil: [
							| text |
							location := selectedFile.
							text := location contents asText.
							self highlight: text.
							editor text: text ] ];
		open
]

{ #category : 'event handling' }
OPDslEditor >> openModelInWorkbench [

	model ifNil: [ self updateModel ].
	^ OPWorkbench openModel: model
]

{ #category : 'accessing' }
OPDslEditor >> parser [
	^ parser
]

{ #category : 'accessing' }
OPDslEditor >> parser: aParser [
	parser := aParser
]

{ #category : 'event handling' }
OPDslEditor >> refreshTheme [

	| text |
	self refreshToolbarIcons.
	text := editor text asText.
	text isEmpty ifTrue: [ ^ self ].
	text makeAllColor: self theme textColor.
	self highlight: text.
	editor text: text
]

{ #category : 'event handling' }
OPDslEditor >> refreshToolbarIcons [

	| iconNames |
	iconNames := Dictionary newFrom: {
			             ('New' -> #add).
			             ('Save' -> #smallSave).
			             ('Save as...' -> #smallSave).
			             ('Open' -> #open).
			             ('Open Editor' -> #open) }.
	toolbar menuGroups do: [ :eachGroup |
			eachGroup menuItems do: [ :eachItem |
				iconNames at: eachItem name ifPresent: [ :iconName | eachItem icon: (self iconNamed: iconName) ] ] ]
]

{ #category : 'save/load' }
OPDslEditor >> saveToFile: aPath [

	aPath ifNil: [
			StSaveFilePresenter new
				title: 'Save to .txt file';
				extensions: #( 'txt' ) named: 'Text files';
				okAction: [ :selectedFile | selectedFile ifNotNil: [ self saveToFile: selectedFile ] ];
				openModal.
			^ self ].
	location := aPath.
	location ensureDelete.
	location writeStreamDo: [ :stream | stream nextPutAll: editor text asString ].
	self updateModel
]

{ #category : 'accessing - spec' }
OPDslEditor >> statusLabel [

	^ statusLabel
]

{ #category : 'private' }
OPDslEditor >> synchronizeDiagramsRemovingElements: oldElements [

	| projectController openDiagrams openDiagramControllers removedElements |
	diagramController ifNil: [ ^ self ].
	projectController := diagramController projectController.
	projectController ifNil: [ ^ self ].

	openDiagrams := IdentitySet new.
	removedElements := IdentitySet withAll: oldElements.
	openDiagramControllers := projectController controllers select: [ :eachController | eachController model == model ].
	self clearOpenDiagramControllers: openDiagramControllers trackingDiagrams: openDiagrams andRemoved: removedElements.
	self clearClosedDiagramsIn: projectController excluding: openDiagrams trackingRemoved: removedElements.
	removedElements remove: model ifAbsent: [ ].
	removedElements do: [ :eachRemovedElement | projectController viewModelRegistry removeViewModelFor: eachRemovedElement ].

	(diagramController editor ifNotNil: [ :activeEditor | activeEditor workbench ]) ifNotNil: [ :activeWorkbench |
		activeWorkbench projectTree refresh ].
	openDiagramControllers do: [ :eachDiagramController |
			eachDiagramController showAllElements.
			eachDiagramController layouter defaultLayout ].
	projectController undoManager clear
]

{ #category : 'event handling' }
OPDslEditor >> textUpdated: aString [
	location ifNil: [ self updateModel ] ifNotNil: [ self saveToFile: location ]
]

{ #category : 'accessing - deprecated' }
OPDslEditor >> title [

	^ 'DSL Editor'
]

{ #category : 'accessing - spec' }
OPDslEditor >> toolbar [
	^ toolbar
]

{ #category : 'private' }
OPDslEditor >> unsubscribeLifecycleAnnouncers [

	OPDiagramTheme announcer unsubscribe: self.
	(diagramController ifNotNil: [ :activeController | activeController workbenchAnnouncer ]) ifNotNil: [ :workbenchAnnouncer |
		workbenchAnnouncer unsubscribe: self ]
]

{ #category : 'event handling' }
OPDslEditor >> updateFromModel [

	| text |
	model ifNil: [ ^ self ].
	text := (self exporter export: model) asText.
	self highlight: text.
	statusLabel label: ''.
	editor text: text
]

{ #category : 'event handling' }
OPDslEditor >> updateModel [

	| statements text |
	model ifNil: [ model := self newModel ].
	text := editor text asText.
	text makeAllColor: self theme textColor.
	statements := self parser parseStatements: text asString.
	statements isPetitFailure
		ifTrue: [
				statusLabel label: statements message.
				text ifNotEmpty: [
						| errorPosition |
						errorPosition := statements position + 1 min: text size.
						text asString lineIndicesDo: [ :start :endWithoutDelimiters :end |
							(errorPosition between: start and: end) ifTrue: [ text makeColor: self errorColor from: start to: end ] ] ] ]
		ifFalse: [
				| oldElements |
				oldElements := parser replacedElementsOf: model.
				parser replaceModel: model withStatements: statements.
				self synchronizeDiagramsRemovingElements: oldElements.
				self highlight: text.
				statusLabel label: ''.
				model announcer announce: (OPModelContentReplaced model: model) ].
	editor text: text
]
