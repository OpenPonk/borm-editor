"
I provide and cache specific UI icons (e.g., participants, states, data flows) used in the BORM editor palette and menus.
"
Class {
	#name : 'OPBormEditorIcons',
	#superclass : 'OPIcons',
	#category : 'OpenPonk-BormEditor-Icons',
	#package : 'OpenPonk-BormEditor',
	#tag : 'Icons'
}

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> activity16Icon [

	^ self darkColoredIconAt: #activity16Icon fromContents: self activity16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> activity16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABTklEQVR4XmMgBphW/lVgIAcYl/12AOL3JuV//gPp+SQbYFj8cz8Q/4fjop+kuUQ/7/t8IP4Pxe9JdoFO5pcC3ayv/6E4gWiNmikfE7RSP63XSvv0H45TP/UDxRXA4qmf7gPZAlg1ayR8WK+R+OE/AXxfMwmLAaoxbwvUYt/9B+L3QHweygbh/UB8H8perxb3DrvtypGv34OwStQbA+WI1+uB7P9QHACSB4o74PW7UugrBRBWCHphoBjy8j8cB7+8DxQjLhDl/J4JyPk/uy8f8Pw/OgaJAzHutCDt9VhAxvvJfhmfJ/9BWNb3qQEQKwDZ82FiQIzdG5KuDx2k3B7dl3J/9B+Epd0fw50MFFeAiWPVLO5030DC+cF/KH4v4fIAxb9AMQeo3HmsBog53BMQtb+7Hoj7QWx0eaB4ARD/B6khK1eK2NwRAOICEI0uBwBfSOZqQ7mpEwAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> bormSystemIcon [

	^ self iconAt: #bormSystemIcon fromContents: self bormSystemIconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> bormSystemIconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAADE0lEQVR4Xs1V60tTYRzuT9j/UNQ3G13ByEpLCCMLIrEPeb5IFEpQlAamq7Ag81aZ3WwWKSHFhlaWt5NuWKlrZuZt5rGhJd5OTU2zy9N51t6a5mmD9qEXXtjO4Pk957n8tui/OTuKeyXtWmLNLsv2oh4p5AMyaobkgqYx5D8dRWrlgBwKtgb/Z3e7JuQOz3e0jn9DsVOdM2BDVrMh4myTFCy4Ob6kD9ccqqp9NvKZJoukfVcI/nzkK3Ltw8rm862SD9yYct+tRp5rRnhmozkgc4I3DM6gdwq41z3BIcreO30obfd4wW3vv6BQk2rn1XZszG5RMuuG1Nsdn5BlH8X6M41YY2qQ/jbAQOYE53VNAjXuaQjmBK8dmEVl/2dY38ygoEkFwW+0TaHQOYl9d3rVVelPDIHewkjmBBeaE7zoxThOVA/i+KMB5NiHUdY9PQf8cLmb4MZgfVAE8/p3s0go6cGWCy/lqDynaVO2w6QZKsdeakWhw+MFN9UOY2WarAQFTkOpuWBO8OiLbX/oqhkqbc1rQX7zBLKeebDulA3LU6olXXOZc0aRaRGGUhYy1yOzOqNePmh1I9P+EYllCuKKupT4my454nSjvDSpXPIfYGGJ/DWnodScsugNWJFWZ9pj7kR6/Qek1qo4VDWOpIdjiM51YskBq8VfFgsbOj8tNJSa6w0wHqsx7b7+eg54YsUoIrMdWLzf8nsAdwvrz4ayRMw5o8i00FC9AWFHq2SptM8LHlfsQkzBK2XblU55rckmawMW9oMNZYmYc0aRaaGhC4BL4Sdtv5iHHXlMWYJbF2yoKBGjyLTQUGpOWcic4MkPRrzg8SVvCR5cTLlbRP1FiRhFpoWGUnMhi9Bcso4g5nKnqsliDARu4OLyB2eJmHNGcX5ayJzgCZafNyrHySH6q4Irl1uRi0vUnw1liZhzAU5DfZorZE7wXbf6sSy5Arrm+jXUzK3oW1zeV2ZDWSLBnGkRhlIWMveBm4PygSt3/lZkQ4XmjKL/b5QlIPNAh/VnQ1ki5jzk/8ncLaw/G/rPbEN5fgDIHw7x5tGYtQAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> communication16Icon [

	^ self iconAt: #communication16Icon fromContents: self communication16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> communication16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABD0lEQVR4XqXTL0/DQBgG8DNIsu+AGWoSUwwOicAhUGTJIJkjDRaFX2pgYh9gnwG7zOGWrCQsM0NgmsuVcmmP503eC7drK3o0+Ym7vM97f9oKY4wwAfCcwY0dDGABElK4awqVZUm1l7AFCp7QxBF8wg6eYQU5RDaY5zQUQ1hzkLzz4uIRFBzTRJZlNLeEeziAB25uPOe2wStsWs55Ci+gvfCbUyNm8KWUcoMTuiBnnHgNrtwGF3xmWukQbuEbnrgg5lDCO/nQWv8txkVz+IGSpUVRuOGY66Yw3jums5U+jOjVVFVVC3NNJKUUjQ28y6uFWz+o/4RrDbqG/TvoHHbfQlDYfgfXoWHboEdNTOBv/QvnCQwJs7bWPQAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> constraint16Icon [

	^ self iconAt: #constraint16Icon fromContents: self constraint16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> constraint16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAwklEQVR4XmP4//8/w38KMNEKP378yAAEy4B4BxKOAAlmAnEFNoxiEwODAxCDGB1QfASID4Ak1gPxCTR8jQHsOEwDkPgNYAOw+gtNMf0MAAKZf//+oSj+/v07iC9IrAG+QHwBiFdAA2waED8CYgmiDPj16xdI4hVUMwxvIykMgGASmgHhpBpggqT5AygMyImFB1ADZpIbjbOgBliTa4AaEN/HkZQtoHgOTgOgGuzQ+EqgMEEL4MkkZV1QNIMCFYZBiQ4AEqrujnPavYkAAAAASUVORK5CYII='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> dataFlow16Icon [

	^ self iconAt: #dataFlow16Icon fromContents: self dataFlow16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> dataFlow16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABTElEQVR4XtXS7yqDYRjHcWewh7xQkjTUXqwe/wppPalljHrQFi+w2rKQWY//svXImGY8DFkpTxRRzmGH8BzCDmGH8HU/eIXsUd643l+f3+++umv+z2RukbJ3KMcP6MYzpcILRtWl9TPkrQuM1DWWfgMC4ege8o9gPKE6St44x9y+hFQR9gRyYL4hFcfVtRNkgfAJMR0tLx6iJnJUBIKN7Fy9I+I5karLUZ1IfB+WsiAQtFOszQKWjaSLSN8uDUWRfdMoYY3k3C4IhA/EWskhiaNKosnX66vLSKFVSuE1GJmHvkkIRCEikJiOJRDpx7rjCcxYRiTlwUZ8U+BRIKQ5PFYwTnk2LdIEMpGEgTC4+6Heg+IIEImWXX10AQZnQB6Gxg5wtSI7AuQAamcQusfA64fmHqhrp/Srv97Si9rUhdXgpVzbhulyVzncX80rUA3qCCM2GkQAAAAASUVORK5CYII='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> dataFlowLeftIcon [

	^ self iconAt: #dataFlowLeftIcon fromContents: self dataFlowLeftIconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> dataFlowLeftIconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAACMAAAALCAYAAAD1JjQCAAABf0lEQVR4XrXUTShEURTA8bexURZ2JMlqpFnY+ChWPiIsZKGUbOwkrHwkhUKRLFBqrDQRkrJQssRCWdggJZthI5o3ZkaRec//vO7U6zXex8Kp3+rNOXPuPfdezTRNzfRgGIYlnU5rRAjtCJs+cu0SiYTk16ITrahMpVJWbfnuqwhRhA5MYA/naAzSCFGHBZzhHjfYxxDKXZshCtCGMWzjFp+Q7TkM2Eg9DpCEaWPgFdPW/zmSitGCYWziCu8qKVvgGaMBm1nDm6MRO9mlXvlhHmrQj1VcQHdJlKJRTGFcje4vk5jFg0s98a0Wr1VgDi8eCf9tR5rJRwMGsYVrfLgkxXGEFSx5WMY6njwa+UHEOdsydKkRRNUs444zE8NIJpMJcmYiOerY3WHArUChamxGbg8e1WzlNu0GPMDNOMFXjkbkfC5al8fPg0eUogfzOMaljDZgQ03YUDc0phZ3qqYQ8v3oSUMylmRSngktjG5UBX2BiRK1S31qcdW6rmvZkf8CsNN5Vsaif24AAAAASUVORK5CYII='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> dataFlowRightIcon [

	^ self iconAt: #dataFlowRightIcon fromContents: self dataFlowRightIconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> dataFlowRightIconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAACMAAAALCAYAAAD1JjQCAAABeUlEQVR4XrXUTygEYRjH8ffiohzcbJKcVnJwWRQnfyIc5KCUXNwknPxJCoUiOaDUOkmEpByUHHFQDntBSi7LRWTX7CiyM77P9qZtMzszytTnND3P/N7nfedVtm0ry7JUIpFQPGVoQhuq4vG4snnvB085WhA0TTPVW3iq1Q1K0I9dRHCDE8yi2meYOpxiB6NoRYHHWpWHCTzBgp3GwB5qfAbah4l3XGEDw2iW72UL06WnYTt4xrLPMEN4SOshi3zBBdYwgEYEMsPIy88sYcQtpjCmR+9kBOPY1Itw6hfDGZbQg0rkSJgtlyD/7RHTKJUwYXy5FNxjBQuYd7GIA7xm6feGS6yjD7XIlTC9uHYosnTTsNfzkkwmpecgor/0iegtlK1sR3HmmQlgTu9jZpgPHKHB5wHe1n+TnMU7/XdN6gD5bvdMUKc91sVRffJXUe8ziIz8HIeYQSeKvFx8P6ONxWQwKqSLu2UaKPzDDVyBDrmJDcNI9fZ6A38DWVx5VgjvXt4AAAAASUVORK5CYII='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> initialIcon [

	^ self darkColoredIconAt: #initialIcon fromContents: self initialIconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> initialIconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABQAAAAUCAYAAACNiR0NAAAAnElEQVR4XmOgCVAQEGgAYgdqGugAxP+BeD/VDAYZZiMk9F9PUBBk8H0gTqDYlSDDHiso/J8gKUkdg0GuBBn2X0np/0dFxf9zpaT+g1xNtsEwV4IMAxkKw6ulpck3GNmV6BjNYFDKECDblTgMfk+UwSAXgDThMhCGI0RF/0OTG8jFCvRxIVXDkOqxTNV0SPWcQtW8TPXShurl4aAGABIYy3eEvchlAAAAAElFTkSuQmCC'
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> oRModel16Icon [

	^ self iconAt: #oRModel16Icon fromContents: self oRModel16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> oRModel16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAACU0lEQVR4Xo2TXUiTURjHD5YYiFS2NGQSzcohQXQTssDZaNCW2CbSpOk7Ylsu2jfOeNlgmx/TvDBJdhFCjehiF5IXXiw/MGUXdZGI3QnC8kqIJsMxRDb9d3ZGo5dN6oEfPHDO+T3Pec77klwuR1yuGEZH1yirjGBwBYRGjq4dHx+fCEC3pdNpMjS0hlQKRXZ2DmAyzSIQWKLCzxgZERIKrRYLkGQySfz+FYHgX2xtpalknuYpQg8voK/vI8bGvvw3fn8cGs071gXxeBaQSKAs29vZE9fC4e8FgdMZw/o6yqLVmmnFKMvn5r7R3Fekt5dDv7kbxOGIYXERAlyuGSiVBigUetTU1MJqfYnpaUl+6EX4F9XQKkSgHXxCNAoBcrkBDkcUHDeJxsYbUKsvw+2uL2I0XkA4eAaT1msgg4NL9D4Q0NpqAM9v0DbfYmIiSSfeIqgejxPEXlfiVX8zSP4D8noPMDwMRiBwiKuSW9CozTDqfQyft7ZUMH4a41wLiMUyGzEYfsHpBGy2Q+gfPkBqmW78WmDjwyl4+YoSgV5eXXgFnp+PqFQ/6H2B+0paVXcRz7n6Io+7z2LURtClUaKnxwidzoC2tmbIbj8pCEKh5YhMtomODqCz0yKolMdtuYTEG4K7d+ahUmUgEt1DZeU51NXdLAh2d38SieQ9pNIY2tvVJQI7dx6bQxW4fmUYTU0zaGjwoKpKwgbNBJlMhvyJgQFlicDUVYNHCinsdjt9WgdDLBazw+xfODo6YpK9vT0mmZrqxd88e9oJUib29/dJNpslvwEwP4S2HM6EVgAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> organizationIcon [

	^ self darkColoredIconAt: #organizationIcon fromContents: self organizationIconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> organizationIconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAABK0lEQVR4XuXS30oCURAG8B7BIi2xbF3XrhcKQghZCMkkSgtLRWMfoUc4b+Aj9QgFERFBhEn0f7Atu5zmgJWdPLU721V98IN1+HYGZEf+V2Z3Xmwp9KJMo+cQ0WfImdV4tjPNHkjyOdQBq/4kCPY56ZpnW3UPPmYeyBn7QLr6KAhKZrW7S+Dt98AczO0u74i5BYLgT1IVgFTlIfgRY/NeEPQJjI27UqADM+XbFsFASjeur+XJtSs3uX6NLPTut8unVy9dgiENP5JY6bhTxQ7+Brnr8/JCO5IoXIh3y21kGdxBO7V/VTx/jhy+v6LJpTMcYk/xpeP7wIRziipOR5tY7gRVnI420cVjVHE62oxnj1DF6WgztnCIKk5Hm9H5A1RxOtpE5vaFitP5G3kFlCsMuFlqBlYAAAAASUVORK5CYII='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> participant16Icon [

	^ self iconAt: #participant16Icon fromContents: self participant16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> participant16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAACR0lEQVR4Xo2TbUhTcRTGLxUUZGomRgWrloKN0gKh9FMYvhB9yCwQii2IsEGB0cUEiSaNZiS5YQWyTMOXwmmpaLqBsKws6WWGBVpQFolJHwbGZFP01/5Xd3FtQQce/tx7zvO75557rgRILClasCwfTeEXwaio8eJ64cfeFuB/IBGAXP04m7K+Ie2cQnfE90/IwsJCOCAUuuwRpO0fkFK+KJCNB36rydnZWSkQCKi1fr9fCjOnZvWzcks/KzSvgpARVqWOsSbtK+n5PdEHFGpNRKOliHrzceST+ZScKKTg9DD3Gzuw2Zu51zOAte8dheYGtKZuysxWRYpxfn5eaq+9SH2xFCbbVSN3mx3I/ZMYnZNk1npIuvyEGLldgaoA8R7C4LHvDipdMXtuJvP0Vh51La3oO8fJbvqMzjpEYnl3dIDHmgKDheApgmcF0JGDp3IbDQ8c7KkeJPnGczZXuIgtfRQJEFN92XQKuvPAeQi6csGRzcNrB2nr6iGu9DFxlzpYFzTGLCkMMDc3J7W2lTHclAGuo4q+953D+jqTmts1SqEw/C0VIKJ4NIHqSQ11Q3uZuHIe968qyseTKOhNU4pEsSzLitHhcGAwGLBYLIuASnclOW9Wc2Y0HuOneHpLdtBs28XZsfXsf7tWfUqoE3GaTCblvs/nW0weex+D/mMQMLaB6pYEOi/Ecv2HBqM7Q+1g+befnp5W11lZT73zMIbRRKomtnJnSovtp5aSgX2E1lfMSZxCYm8ifiaR8Hq9YRs6MzMTURxNfwCDCTKSNr0LsAAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> personIcon [

	^ self iconAt: #personIcon fromContents: self personIconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> personIconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAEh0lEQVR4XpWWe1BUZRjGTxegQe53tgVWgaamP5pK/yhq5BIGCKItwUhoWhETchmTmimFYGxoKBx0nMYJQqqRSUOE2JVlASXEAJcIRNjltnIXGEVQQNO1nt7vLGdlXUA9M8/s9Ty/932+7z3ncGdGYKLa4f+4mkEdp+id4x52KLW3udqhf008BPFmD6pK+w9/clH6OhQlcEvqaLI9BEhlzywVdG9JL6MPNVRJ9cBdvfkyxg9KgFT13+bPXxlAVZzuvvnI5kyladbNDCBXT1NxuocBdI9VfV2mOxT7xYYulJfvLA9g7Skp++IkszJ2suIrZ9z8IxzojMNcfRQUmW5G5tr8l4CSQLQd8IUm/5U/GUDRN28SkxGA5XiUme9zBOo3Ay3RwKX3gI7t9LoNuLgVaJICZyMA+dsECADqojF9asNFPibNjMlimwBYdW15vnqTRjJrjdEbt5Na3gXOEbh6I/B7MHCCAGejcadG2iPEtCJAubA9J+UUTVUoVbcJOL9FD2Ji5rX02+kQ4GQgAfxxTRaOybIQzaMBaJHY0Zb/KqAkcwVBaqjaMxF6scpZNKeCeHPIwtD24zrDIrMdWLvcGjBVL+yiwj0S4K94vRGLQkamsg1AebChcl7NO3DkE4f7A0eTvyKAtSfX3OD/rKAtiAs7qWKK5LcAvQTjCuqs5SMoskQ4UP6CAbDiIvMd0KDIaGCkqjdR0i4Bg4xXhAGqDyn7KIpLyhuPV2xEJf1WoHLHD1fXYPeA27JdmCxyyPkYZI+K8dN1HxROeaPghD1+yXNB6Wc2OJlmjcoQDiq/Z4D5e/juihg5Y2J8M/Ys/Oq8jAZOmAejeFj1Hg1P4vCkFw6R8iY8kTvugW/JaHCmgTe9lZ6Fu7kH+fcZQ67YR/py0AWbL1kjoNFVKVz8ak0BOi6maQ/WNj2NHWpb7B9xR+awGzJIgolubh639mZg9utsHpDS74CkPnsk9tphe5ctxOUSQxdswxgAwhaNakjBepUZ/FXm2NZlg0+1jkglk2Qy2dVnh3Tty5glwBTHQX48Eu+rrbBTY42EbgL1OoGr40xi0l+iKR42xdL6JASSeVCLBYJJkW2WiO20IpgV4rpWIbbLEoWJZrguEuHXJAvEd9thd78LPte6Ye+AuxGA3VOY730AfSE9l4y1F8wR8bcltrSvQnSHNeI6bSkyO8RrHJDY44hjyZYYNjfHBHWRPihC1rAY2SO0TmOeRgAFFWwALJ5i54aneNMP1Pb4mFrf1eOElD5npGld8cVld+Q0uqLxNQsMmj2B3DEvHByX4PuJNQjvtMdbhRFLR6S/k+n4IQuiq+OmDhukCqbUesaQiBadtuOoB296aFiC42UiFFz1QdGUL1IHRPAsXb1o4G7wfsYAakfoIrRVkuPdbIGEXhfkjHriwBUJDk+sxpFJbxRe88HPU8+hePp5RGmc8KLKEv7HwrD4QYDddpmfEYDXwloIR6g8Fn6yNxDR6YDILke8oyaRqV/J61hfHIqtrT5yk6eMhWgEGQMWQeTqGe5xjkq6m7FYhMoF/Q8V6PgbPz7DCgAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> state16Icon [

	^ self darkColoredIconAt: #state16Icon fromContents: self state16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> state16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABhUlEQVR4XmOgKeg5/iuh/civBJI0zb/0R2DW+T8JU07/vt974tf/tiO//tcf+Hm/cs+PhJKdPwRwalx765/Aiut/GxZd/vN+9oU//6ec+f0fyYD/FXt+/C/c8eN99pbvDWkbv6Ea1L/vY8GG2//er7zx9/+iK3//4zHgf9aW7/+TN3x7795+swBugFH+hf2BXXf+12x8S9AAj6bL/1X81/3n05u6H26AeemV/UD8H4RdGm/+L1v3FsOAoM6r/2Wdl/0XNJ4FwwgDbKqv7wfi/8jYvfXO/6xlr/+HtF/6r+ix6r+w+Tx0jDDAsfH2fiD+jw2L2SzGhREGuLXf2w/E/7FhCYfluDDCAO/eR/uB+D82LO26BhdGGOA/8WmB/6Sn7wMmP/2PjmU9N2DD72U91hegpIXgac8FQqa/aAiZ8eJ96MyX/2FYwW8rAvtueS/vu6VB3mcz7hQZMee1QMTc1wmR897cj5r/5r9S0E4Qvq8YsD0BiAVIyhexi98lqITuSaBpjgUAo/eKEk+MKkkAAAAASUVORK5CYII='
]

{ #category : 'accessing - icons' }
OPBormEditorIcons class >> transition16Icon [

	^ self iconAt: #transition16Icon fromContents: self transition16IconContents
]

{ #category : 'private - contents' }
OPBormEditorIcons class >> transition16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAp0lEQVR4XmP4//8/w38yMBA4AnEqSZr+/v0L0hgCxI+BGGSKGVEav3//DtKYDsS3oRpB+C7YJQScyQrEVUD8AkkjDHsQY4ANEM8B4t9omi/C1RAZYNPQDIgm2gAgqIBqmgZ1yYPfv38zEGUAkuYKKH8uEOejqCFWM1TM+suXLwwEDcCmGadFlGjGMIBUzSgGkKMZbgC5mqF6GeLJ1QwzgB9kyH8yszUAarpl/I4H66IAAAAASUVORK5CYII='
]
