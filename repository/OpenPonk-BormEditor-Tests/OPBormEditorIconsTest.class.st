"
Verifies theme-aware caching and dark-theme luminance adaptation of BORM editor icon forms.
"
Class {
	#name : 'OPBormEditorIconsTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-BormEditor-Tests-Icons',
	#package : 'OpenPonk-BormEditor-Tests',
	#tag : 'Icons'
}

{ #category : 'helpers' }
OPBormEditorIconsTest >> allIconSelectors [

	^ #( activity16Icon bormSystemIcon communication16Icon constraint16Icon dataFlow16Icon oRModel16Icon organizationIcon
	     participant16Icon personIcon state16Icon transition16Icon )
]

{ #category : 'helpers' }
OPBormEditorIconsTest >> averageOpaqueLuminanceOf: aForm [

	| opaqueCount luminanceSum |
	opaqueCount := 0.
	luminanceSum := 0.0.
	0 to: aForm width - 1 do: [ :column |
			0 to: aForm height - 1 do: [ :row |
					| pixelColor |
					pixelColor := aForm colorAt: column @ row.
					pixelColor alpha > 0.1 ifTrue: [
							opaqueCount := opaqueCount + 1.
							luminanceSum := luminanceSum + pixelColor luminance ] ] ].
	^ opaqueCount = 0
		  ifTrue: [ 0.0 ]
		  ifFalse: [ luminanceSum / opaqueCount ]
]

{ #category : 'helpers' }
OPBormEditorIconsTest >> monochromeIconSelectors [

	^ #( communication16Icon constraint16Icon transition16Icon )
]

{ #category : 'running' }
OPBormEditorIconsTest >> tearDown [

	OPIcons resetIcons.
	super tearDown
]

{ #category : 'tests' }
OPBormEditorIconsTest >> testAllIconsHave16x16And32x32FormSetsRegisteredInScalingCanvas [

	| formMapping |
	self assertCollection: OPBormEditorIcons iconSelectors hasSameElements: self allIconSelectors.
	formMapping := ScalingCanvas classPool at: #FormMapping.
	{
		PharoLightTheme new.
		PharoDarkTheme new.
		DarkBlueTheme new } do: [ :eachTheme |
			OPIconThemeAdapter useUITheme: eachTheme during: [
					OPIcons resetIcons.
					self allIconSelectors do: [ :eachSelector |
							| form1x formSet form2x |
							form1x := OPBormEditorIcons perform: eachSelector.
							formSet := OPBormEditorIcons formSetAt: eachSelector ifAbsent: [ nil ].
							self assert: form1x extent equals: 16 @ 16.
							self assert: formSet isNotNil description: (String streamContents: [ :stream |
										 stream nextPutAll: 'Cached FormSet must exist for '.
										 stream nextPutAll: eachSelector asString ]).
							self assertCollection: (formSet forms collect: #extent) hasSameElements: {
									(16 @ 16).
									(32 @ 32) }.
							form2x := formSet forms detect: [ :each | each extent = (32 @ 32) ].
							self assert: (formMapping at: form1x ifAbsent: [ nil ]) identicalTo: form2x ] ] ]
]

{ #category : 'tests' }
OPBormEditorIconsTest >> testDarkThemeLuminanceOfAllBormIcons [

	| lightForms |
	lightForms := Dictionary new.
	OPIconThemeAdapter useUITheme: PharoLightTheme new during: [
			OPIcons resetIcons.
			self monochromeIconSelectors do: [ :eachSelector | lightForms at: eachSelector put: (OPBormEditorIcons perform: eachSelector) ] ].
	OPIconThemeAdapter useUITheme: PharoDarkTheme new during: [
			self allIconSelectors do: [ :eachSelector |
					| formSet |
					OPBormEditorIcons perform: eachSelector.
					formSet := OPBormEditorIcons formSetAt: eachSelector ifAbsent: [ nil ].
					formSet forms do: [ :eachForm |
							| luminance |
							luminance := self averageOpaqueLuminanceOf: eachForm.
							self assert: luminance >= 0.4 description: (String streamContents: [ :stream |
										 stream nextPutAll: eachSelector asString.
										 stream nextPutAll: ' must remain readable in dark theme (luminance >= 0.4)' ]) ] ].
			self monochromeIconSelectors do: [ :eachSelector |
					| darkForm darkFormSet |
					darkForm := OPBormEditorIcons perform: eachSelector.
					darkFormSet := OPBormEditorIcons formSetAt: eachSelector ifAbsent: [ nil ].
					self deny: darkForm identicalTo: (lightForms at: eachSelector).
					darkFormSet forms do: [ :eachDarkForm |
							self assert: (self averageOpaqueLuminanceOf: eachDarkForm) > 0.65 description: (String streamContents: [ :stream |
										 stream nextPutAll: eachSelector asString.
										 stream nextPutAll: ' monochrome icon must brighten above 0.65 in dark theme' ]) ] ] ]
]

{ #category : 'tests' }
OPBormEditorIconsTest >> testIconsAreCachedPerThemePolarity [

	OPIcons resetIcons.
	[
		OPIconThemeAdapter useUITheme: PharoLightTheme new during: [
				self allIconSelectors do: [ :eachSelector |
						| firstLightForm secondLightForm |
						firstLightForm := OPBormEditorIcons perform: eachSelector.
						secondLightForm := OPBormEditorIcons perform: eachSelector.
						self assert: secondLightForm identicalTo: firstLightForm ] ].
		OPIconThemeAdapter useUITheme: PharoDarkTheme new during: [
				self allIconSelectors do: [ :eachSelector |
						| firstDarkForm secondDarkForm |
						firstDarkForm := OPBormEditorIcons perform: eachSelector.
						secondDarkForm := OPBormEditorIcons perform: eachSelector.
						self assert: secondDarkForm identicalTo: firstDarkForm ] ] ] ensure: [ OPIcons resetIcons ]
]

{ #category : 'tests' }
OPBormEditorIconsTest >> testMonochromeIconsAreRecognizedByThemeAdapter [

	| adapter |
	adapter := OPIconThemeAdapter forUITheme: PharoDarkTheme new.
	OPIconThemeAdapter useUITheme: PharoLightTheme new during: [
			OPIcons resetIcons.
			self monochromeIconSelectors do: [ :eachSelector |
					| formSet |
					OPBormEditorIcons perform: eachSelector.
					formSet := OPBormEditorIcons formSetAt: eachSelector ifAbsent: [ nil ].
					formSet forms do: [ :eachForm |
							self assert: (adapter isMonochromeDarkForm: eachForm) description: (String streamContents: [ :stream |
										 stream nextPutAll: eachSelector asString.
										 stream nextPutAll: ' must be recognized as a clean monochrome dark form' ]) ] ] ]
]

{ #category : 'tests' }
OPBormEditorIconsTest >> testParticipantTypeIconForMapsAllTypesAndReturnsNilForUnknown [

	self assert: (OPBormEditorIcons participantTypeIconFor: BormParticipantType Person) identicalTo: OPBormEditorIcons personIcon.
	self assert: (OPBormEditorIcons participantTypeIconFor: BormParticipantType System) identicalTo: OPBormEditorIcons bormSystemIcon.
	self
		assert: (OPBormEditorIcons participantTypeIconFor: BormParticipantType Organization)
		identicalTo: OPBormEditorIcons organizationIcon.
	self assert: (OPBormEditorIcons participantTypeIconFor: #Unknown) identicalTo: nil
]

{ #category : 'tests' }
OPBormEditorIconsTest >> testParticipantViewModelIconsHaveStandard16x16Extent [

	{
		BormParticipantType Person.
		BormParticipantType Organization.
		BormParticipantType System } do: [ :eachType |
			| participant viewModel |
			participant := BormParticipant new
				               type: eachType;
				               yourself.
			viewModel := OPBormParticipantViewModel forModel: participant.
			self assert: viewModel icon extent equals: 16 @ 16 ]
]
