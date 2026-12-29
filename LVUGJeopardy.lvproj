<?xml version='1.0' encoding='UTF-8'?>
<Project Type="Project" LVVersion="26008000">
	<Property Name="NI.LV.All.SaveVersion" Type="Str">26.0</Property>
	<Property Name="NI.LV.All.SourceOnly" Type="Bool">true</Property>
	<Item Name="My Computer" Type="My Computer">
		<Property Name="specify.custom.address" Type="Bool">false</Property>
		<Item Name="AppData" Type="Folder">
			<Item Name="game.json" Type="Document" URL="../game.json"/>
			<Item Name="Jeopardy Editor.html" Type="Document" URL="../Tools/Jeopardy Editor.html"/>
		</Item>
		<Item Name="IO" Type="Folder">
			<Item Name="Buzzer Poller.vi" Type="VI" URL="../IO/Buzzer Poller.vi"/>
			<Item Name="Detect Presses.vi" Type="VI" URL="../IO/Detect Presses.vi"/>
			<Item Name="List Category Problems.vi" Type="VI" URL="../IO/List Category Problems.vi"/>
			<Item Name="List Round Problems.vi" Type="VI" URL="../IO/List Round Problems.vi"/>
			<Item Name="Load Game File.vi" Type="VI" URL="../IO/Load Game File.vi"/>
			<Item Name="Open Buzzer Commands.vi" Type="VI" URL="../IO/Open Buzzer Commands.vi"/>
			<Item Name="Open Buzzer Task.vi" Type="VI" URL="../IO/Open Buzzer Task.vi"/>
			<Item Name="Read Buttons.vi" Type="VI" URL="../IO/Read Buttons.vi"/>
			<Item Name="Reopen Buzzer Task.vi" Type="VI" URL="../IO/Reopen Buzzer Task.vi"/>
			<Item Name="Report Buzz.vi" Type="VI" URL="../IO/Report Buzz.vi"/>
			<Item Name="Validate Game Config.vi" Type="VI" URL="../IO/Validate Game Config.vi"/>
			<Item Name="Wait for Buzzer Command.vi" Type="VI" URL="../IO/Wait for Buzzer Command.vi"/>
		</Item>
		<Item Name="Logic" Type="Folder">
			<Item Name="Advance Round.vi" Type="VI" URL="../Logic/Advance Round.vi"/>
			<Item Name="Close Clue.vi" Type="VI" URL="../Logic/Close Clue.vi"/>
			<Item Name="Defer Early Daily Double.vi" Type="VI" URL="../Logic/Defer Early Daily Double.vi"/>
			<Item Name="Find Daily Double Target.vi" Type="VI" URL="../Logic/Find Daily Double Target.vi"/>
			<Item Name="Get Board Display.vi" Type="VI" URL="../Logic/Get Board Display.vi"/>
			<Item Name="Get Round Clue Values.vi" Type="VI" URL="../Logic/Get Round Clue Values.vi"/>
			<Item Name="Init Game State.vi" Type="VI" URL="../Logic/Init Game State.vi"/>
			<Item Name="Judge Response.vi" Type="VI" URL="../Logic/Judge Response.vi"/>
			<Item Name="Register Buzz.vi" Type="VI" URL="../Logic/Register Buzz.vi"/>
			<Item Name="Score Final.vi" Type="VI" URL="../Logic/Score Final.vi"/>
			<Item Name="Select Clue.vi" Type="VI" URL="../Logic/Select Clue.vi"/>
			<Item Name="Set Daily Double Flag.vi" Type="VI" URL="../Logic/Set Daily Double Flag.vi"/>
			<Item Name="Start Daily Double.vi" Type="VI" URL="../Logic/Start Daily Double.vi"/>
		</Item>
		<Item Name="Typedefs" Type="Folder">
			<Item Name="Board References.ctl" Type="VI" URL="../Typedefs/Board References.ctl"/>
			<Item Name="Game Config.ctl" Type="VI" URL="../Typedefs/Game Config.ctl"/>
			<Item Name="Game Display.ctl" Type="VI" URL="../Typedefs/Game Display.ctl"/>
			<Item Name="Game Message.ctl" Type="VI" URL="../Typedefs/Game Message.ctl"/>
			<Item Name="Game Queue Message.ctl" Type="VI" URL="../Typedefs/Game Queue Message.ctl"/>
			<Item Name="Game Refs.ctl" Type="VI" URL="../Typedefs/Game Refs.ctl"/>
			<Item Name="Game State.ctl" Type="VI" URL="../Typedefs/Game State.ctl"/>
		</Item>
		<Item Name="UI" Type="Folder">
			<Item Name="Handlers" Type="Folder">
				<Item Name="Handle Buzz.vi" Type="VI" URL="../UI/Handlers/Handle Buzz.vi"/>
				<Item Name="Handle Init.vi" Type="VI" URL="../UI/Handlers/Handle Init.vi"/>
				<Item Name="Handle Judge.vi" Type="VI" URL="../UI/Handlers/Handle Judge.vi"/>
				<Item Name="Handle Next Round.vi" Type="VI" URL="../UI/Handlers/Handle Next Round.vi"/>
				<Item Name="Handle No Answer.vi" Type="VI" URL="../UI/Handlers/Handle No Answer.vi"/>
				<Item Name="Handle Reveal Answer.vi" Type="VI" URL="../UI/Handlers/Handle Reveal Answer.vi"/>
				<Item Name="Handle Score Final.vi" Type="VI" URL="../UI/Handlers/Handle Score Final.vi"/>
				<Item Name="Handle Select Clue.vi" Type="VI" URL="../UI/Handlers/Handle Select Clue.vi"/>
				<Item Name="Handle Show Final Clue.vi" Type="VI" URL="../UI/Handlers/Handle Show Final Clue.vi"/>
				<Item Name="Handle Start Daily Double.vi" Type="VI" URL="../UI/Handlers/Handle Start Daily Double.vi"/>
			</Item>
			<Item Name="Absorb Error.vi" Type="VI" URL="../UI/Absorb Error.vi"/>
			<Item Name="Draw Board.vi" Type="VI" URL="../UI/Draw Board.vi"/>
			<Item Name="End Game.vi" Type="VI" URL="../UI/End Game.vi"/>
			<Item Name="Find Board Controls.vi" Type="VI" URL="../UI/Find Board Controls.vi"/>
			<Item Name="Get Board References.vi" Type="VI" URL="../UI/Get Board References.vi"/>
			<Item Name="Order Board Controls.vi" Type="VI" URL="../UI/Order Board Controls.vi"/>
			<Item Name="Refresh Board.vi" Type="VI" URL="../UI/Refresh Board.vi"/>
			<Item Name="Start Game.vi" Type="VI" URL="../UI/Start Game.vi"/>
			<Item Name="Sync Buzzer.vi" Type="VI" URL="../UI/Sync Buzzer.vi"/>
			<Item Name="Tile Index.vi" Type="VI" URL="../UI/Tile Index.vi"/>
			<Item Name="Update Board.vi" Type="VI" URL="../UI/Update Board.vi"/>
			<Item Name="Update Category.vi" Type="VI" URL="../UI/Update Category.vi"/>
			<Item Name="Update Host Controls.vi" Type="VI" URL="../UI/Update Host Controls.vi"/>
			<Item Name="Update Scoreboard.vi" Type="VI" URL="../UI/Update Scoreboard.vi"/>
			<Item Name="Update Tile.vi" Type="VI" URL="../UI/Update Tile.vi"/>
		</Item>
		<Item Name="Main.vi" Type="VI" URL="../Main.vi"/>
		<Item Name="Dependencies" Type="Dependencies"/>
		<Item Name="Build Specifications" Type="Build">
			<Item Name="LabVIEWJeopardy" Type="EXE">
				<Property Name="App_copyErrors" Type="Bool">true</Property>
				<Property Name="App_INI_aliasGUID" Type="Str">{8B6196DA-50C0-4A7A-A698-C1F914E1C005}</Property>
				<Property Name="App_INI_GUID" Type="Str">{B5EB5A6A-29C0-4F1F-BCA1-8F24E6E4A9C1}</Property>
				<Property Name="App_serverConfig.httpPort" Type="Int">8002</Property>
				<Property Name="App_serverType" Type="Int">0</Property>
				<Property Name="Bld_buildCacheID" Type="Str">{868F328E-1557-4195-97AA-ED9EA32F14C7}</Property>
				<Property Name="Bld_buildSpecName" Type="Str">LabVIEWJeopardy</Property>
				<Property Name="Bld_excludeLibraryItems" Type="Bool">true</Property>
				<Property Name="Bld_excludePolymorphicVIs" Type="Bool">true</Property>
				<Property Name="Bld_excludeTypedefs" Type="Bool">true</Property>
				<Property Name="Bld_localDestDir" Type="Path">../.builds/[VersionNumber]</Property>
				<Property Name="Bld_localDestDirType" Type="Str">relativeToProject</Property>
				<Property Name="Bld_modifyLibraryFile" Type="Bool">true</Property>
				<Property Name="Bld_previewCacheID" Type="Str">{57489B50-B691-4F03-877C-BB0EBC934878}</Property>
				<Property Name="Bld_version.major" Type="Int">26</Property>
				<Property Name="Bld_version.minor" Type="Int">1</Property>
				<Property Name="Destination[0].destName" Type="Str">LabVIEWJeopardy.exe</Property>
				<Property Name="Destination[0].path" Type="Path">../.builds/[VersionNumber]/LabVIEWJeopardy.exe</Property>
				<Property Name="Destination[0].path.type" Type="Str">relativeToProject</Property>
				<Property Name="Destination[0].preserveHierarchy" Type="Bool">true</Property>
				<Property Name="Destination[0].type" Type="Str">App</Property>
				<Property Name="Destination[1].destName" Type="Str">Support Directory</Property>
				<Property Name="Destination[1].path" Type="Path">../.builds/[VersionNumber]</Property>
				<Property Name="Destination[1].path.type" Type="Str">relativeToProject</Property>
				<Property Name="DestinationCount" Type="Int">2</Property>
				<Property Name="Source[0].itemID" Type="Str">{40D6ED4D-47F7-4AD7-A48C-34B7DC948B44}</Property>
				<Property Name="Source[0].type" Type="Str">Container</Property>
				<Property Name="Source[1].destinationIndex" Type="Int">0</Property>
				<Property Name="Source[1].itemID" Type="Ref">/My Computer/Main.vi</Property>
				<Property Name="Source[1].sourceInclusion" Type="Str">TopLevel</Property>
				<Property Name="Source[1].type" Type="Str">VI</Property>
				<Property Name="Source[2].Container.applyDestination" Type="Bool">true</Property>
				<Property Name="Source[2].Container.applyInclusion" Type="Bool">true</Property>
				<Property Name="Source[2].Container.depDestIndex" Type="Int">0</Property>
				<Property Name="Source[2].destinationIndex" Type="Int">1</Property>
				<Property Name="Source[2].itemID" Type="Ref">/My Computer/AppData</Property>
				<Property Name="Source[2].sourceInclusion" Type="Str">Include</Property>
				<Property Name="Source[2].type" Type="Str">Container</Property>
				<Property Name="SourceCount" Type="Int">3</Property>
				<Property Name="TgtF_enableDebugging" Type="Bool">true</Property>
				<Property Name="TgtF_fileDescription" Type="Str">LabVIEWJeopardy</Property>
				<Property Name="TgtF_internalName" Type="Str">LabVIEWJeopardy</Property>
				<Property Name="TgtF_productName" Type="Str">LabVIEWJeopardy</Property>
				<Property Name="TgtF_targetfileGUID" Type="Str">{938ED7B5-3C94-4C1F-8CE4-70DDCAA96307}</Property>
				<Property Name="TgtF_targetfileName" Type="Str">LabVIEWJeopardy.exe</Property>
				<Property Name="TgtF_versionIndependent" Type="Bool">true</Property>
			</Item>
		</Item>
	</Item>
</Project>
