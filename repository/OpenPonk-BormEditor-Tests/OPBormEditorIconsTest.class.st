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

	^ #( activity16Icon bormSystemIcon communication16Icon constraint16Icon dataFlow16Icon dataFlowLeftIcon dataFlowRightIcon
	     initialIcon oRModel16Icon organizationIcon participant16Icon personIcon state16Icon transition16Icon )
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

{ #category : 'tests' }
OPBormEditorIconsTest >> testDarkThemeLuminanceOfAllBormIcons [

	OPIcons resetIcons.
	[
		OPIconThemeAdapter useUITheme: PharoDarkTheme new during: [
				self allIconSelectors do: [ :eachSelector |
						| darkForm luminance |
						darkForm := OPBormEditorIcons perform: eachSelector.
						luminance := self averageOpaqueLuminanceOf: darkForm.
						self assert: luminance >= 0.4 description: eachSelector asString , ' must remain readable in dark theme (luminance >= 0.4)' ] ].
		#( communication16Icon constraint16Icon transition16Icon dataFlowLeftIcon dataFlowRightIcon ) do: [ :eachSelector |
				| lightForm darkForm |
				OPIconThemeAdapter useUITheme: PharoLightTheme new during: [ lightForm := OPBormEditorIcons perform: eachSelector ].
				OPIconThemeAdapter useUITheme: PharoDarkTheme new during: [ darkForm := OPBormEditorIcons perform: eachSelector ].
				self deny: darkForm identicalTo: lightForm.
				self
					assert: (self averageOpaqueLuminanceOf: darkForm) > 0.65
					description: eachSelector asString , ' monochrome icon must brighten above 0.65 in dark theme' ] ] ensure: [
		OPIcons resetIcons ]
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
			#( communication16Icon constraint16Icon transition16Icon dataFlowLeftIcon dataFlowRightIcon ) do: [ :eachSelector |
					| rawForm |
					rawForm := OPBormEditorIcons perform: eachSelector.
					self
						assert: (adapter isMonochromeDarkForm: rawForm)
						description: eachSelector asString , ' must be recognized as a clean monochrome dark form' ] ]
]
