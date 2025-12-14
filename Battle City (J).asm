.segment "HEADER"
    .byte "NES", $1A        ; iNES header
    .byte $01               ; 1x 16KB PRG ROM
    .byte $01               ; 1x 8KB CHR ROM
    .byte $00, $00          ; Mapper and flags
    .res 8, $00             ; Padding

.segment "ZEROPAGE"
Temp:                       .res 1
Tmp_Pal:                    .res 1
CHR_Byte:                   .res 1
Mask_CHR_Byte:              .res 1
TSA_Pal:                    .res 1
PPU_Addr_Ptr:               .res 1
Joypad1_Buttons:            .res 1
Joypad2_Buttons:            .res 1
Joypad1_Differ:             .res 1
Joypad2_Differ:             .res 1
                            ; 1 = A, 2 = B, 4 = SELECT, 8 = START
                            ; 10 = UP, 20 = DOWN, 40 = LEFT, 80 = RIGHT
Seconds_Counter:            .res 1
Frame_Counter:              .res 1
ScrBuffer_Pos:              .res 1
SprBuffer_Position:         .res 1
Gap:                        .res 1
Random_Lo:                  .res 1
Random_Hi:                  .res 1
LowPtr_Byte:                .res 1
HighPtr_Byte:               .res 1
LowStrPtr_Byte:             .res 1
HighStrPtr_Byte:            .res 1
HiScore_1P_String:          .res 8
HiScore_2P_String:          .res 8
                            ; In Scr_Buffer string format: ends with $FF
Temp_1PPts_String:          .res 8  ; Flag for point counting for current tank type
Temp_2PPts_String:          .res 8
Num_String:                 .res 8
                            ; Numeric string. Used to display numbers on screen in string format (ends with $FF)
                            ; Number is stored in Little Endian format
HiScore_String:             .res 8
                            ; In Scr_Buffer string format: ends with $FF
HQArmour_Timer:             .res 1  ; Timer for armor around the HQ
Level_Mode:                 .res 1
                            ; 0 = normal mode
                            ; 1 = hard mode enabled if levels start being passed for the 2nd time (after stage 35)
                            ; (on the 3rd loop, the mode resets to normal (set to zero))
                            ; 2 = demo-level mode the Game Over message is not displayed, and
                            ; the positions of players 1 and 2 aren't processed in demo
                            ; there are always two players, and no score is added
                            ; No blinking from Friendly Fire
Spr_X:                      .res 1
Spr_Y:                      .res 1
Tank_Num:                   .res 1  ; Tank number of the player when processing bonus pickup
Joy_Counter:                .res 1
Construction_Flag:          .res 1  ; Set if entered Construction mode
                            ; If <>0, then:
                            ; -Demo sequence will not be shown
                            ; -Level data will not load (only tanks and bare HQ)
                            ; In Construction mode nothing will load at all
                            ; May be used as a counter (when outputting the secret message)
EnterGame_Flag:             .res 1  ; If 0, then can select level
                            ; If <>0, next level starts immediately after previous one
BkgPal_Number:              .res 1
                            ; 0= PaletteFrame2, 1= LevelPalette, 2= PaletteFrame1
                            ; 3= TitleScrPalette, 4= LevelSelPalette
                            ; 5= PaletteMisc1, 6= PaletteMisc2
                            ; If greater than $80, palettes are not reloaded during NMI
                            .res 1
Scroll_Byte:                .res 1
PPU_REG1_Stts:              .res 1
Player1_Lives:              .res 1
Player2_Lives:              .res 1
Spr_TileIndex:              .res 1
Temp_X:                     .res 1
Temp_Y:                     .res 1
Block_X:                    .res 1
Block_Y:                    .res 1
Tmp_Status1:                .res 1
Tmp_Status2:                .res 1
Counter:                    .res 1
Counter2:                   .res 1
TSA_BlockNumber:            .res 1
                            ; 16 possible TSA blocks. Last three TSA blocks are empty ($0D-$0F)
BrickChar_X:                .res 1
BrickChar_Y:                .res 1
String_Position:            .res 1
Char_Index_Base:            .res 1
                            .res 1
BonusPts_TimeCounter:       .res 1  ; Score display timer after pickup (0 = score display finished)
Iterative_Byte:             .res 1  ; Byte that fills large data arrays
AI_X_DifferFlag:            .res 1
AI_Y_DifferFlag:            .res 1
                            ; 1 - tank and target coordinates are equal - target reached
                            ; 0 - tank coordinate is greater than target coordinate
                            ; 2 - tank coordinate is less than target coordinate
AddLife_Flag:               .res 2  ; <>0 - player received extra life
                            ; Life can be obtained only once per game if player earns 200,000 points
HQ_Status:                  .res 1  ; 80=HQ target, if zero then destroyed
HQExplode_SprBase:          .res 1
EnemyRespawn_PlaceIndex:    .res 1  ; (0..2) - three possible respawn positions: left-center-right
Tmp_CharIndexBase:          .res 1
TanksOnScreen:              .res 1  ; Maximum number of all tanks on screen
Pause_Flag:                 .res 1  ; If not zero, it's pause mode
Spr_Attrib:                 .res 1
                            ; vhp00000  Attributes:
                            ; v = Vertical Flip (1=Flip)
                            ; h = Horizontal Flip (1=Flip)
                            ; p = Background Priority: 0 = In front, 1 = Behind
Player_Blink_Timer:         .res 2  ; Friendly fire timer
AI_X_Aim:                   .res 1
AI_Y_Aim:                   .res 1
                            ; Coordinates players move toward during demo-level
Enmy_KlledBy1P_Count:       .res 4  ; Count of enemies killed by player 1 (4 possible types)
Enmy_KlledBy2P_Count:       .res 4  ; Count of enemies killed by player 2 (4 possible types)
Joypad_Delay:               .res 1
EndCount_Flag:              .res 1  ; If 0, finish point counting for current enemy
TotalEnmy_KilledBy1P:       .res 1
TotalEnmy_KilledBy2P:       .res 1
Enemy_Reinforce_Count:      .res 1  ; Number of enemies in reserve
Enemy_Counter:              .res 1  ; Number of enemies on screen and in reserve
BkgOccurence_Flag:          .res 1
Respawn_Timer:              .res 1  ; Time until next respawn
CursorPos:                  .res 1
Respawn_Delay:              .res 1  ; Delay between enemy respawns
Level_Number:               .res 1  ; FF = bonus level
Bonus_X:                    .res 1
Bonus_Y:                    .res 1
Bonus_Number:               .res 1  ; Determines bonus type
Invisible_Timer:            .res 1  ; Force field around player after spawning
Tmp_Unused:                 .res 1
Enemy_Count:                .res 4  ; Enemy type counters on the level (4 possible types)
Enemy_TypeNumber:           .res 1
                            ; Current enemy type (of the 4 possible on this level)
                            ; When the first type runs out, the second starts respawning

; Tank attributes (coordinates, status, and type). Each attribute is a byte array:
; 1 byte - first player's attribute
; 2 bytes - second player's attribute
; 3-8 bytes - enemy tank attributes in reverse order of their appearance on screen
; (8 = the first appeared tank's attribute). 6 enemies appear only in case of two players

Tank_X:                     .res 8
Tank_Y:                     .res 8
Tank_Status:                .res 8
                            ; Tank statuses (byte format):
                            ; Upper four bits form a command index from TankStts_JumpTable (16 possible commands):
                            ; 0 - no tank
                            ; 1-7 - 8 explosion animation frames (if tank must explode, $73 is written into Status)
                            ; 8-D - normal tank:
                            ;   For enemies: 8=do not change, 9=receives random status,
                            ;   A=moves until obstacle, B=target HQ, C=target player 2, D=target player 1
                            ; Direction attributes (bits 0,1): 0=up, 1=left, 2=down, 3=right
                            ; E-F - respawn (bits 1,2 = frame index of respawn animation, 4 frames total)
Tank_Type:                  .res 8
                            ; Tank types (byte format):
                            ; Up to 4 tank types may appear on one level, but total tank types are 8
                            ; Bits 0,1 - armor level
                            ; Bit 2 - bonus tank flag
                            ; Bits 5,6,7 - tank type (8 possible types)
Track_Pos:                  .res 1
                            ; Tread-track position (if it changes, the tank is moving)
                            ; Possible 2 positions = 0 or 4 (each tank 4 tiles 16x16)
                            .res 7

; Bullet properties (10 possible on screen):
; First two elements correspond to players, next 6 for enemies,
; and last two for the extra bullet of each player (if player is 2nd bonus tank)

Bullet_X:                   .res 10
Bullet_Y:                   .res 10
Bullet_Status:              .res 10
                            ; Bullet status format:
                            ; Bits 0,1: frame counter per animation frame (up to 3)
                            ; Bits 4,5: ricochet animation frame counter (up to 3)
                            ; Bit 6: set = bullet in flight, direction (bits 0,1): 0=up, 1=left, 2=down, 3=right
Bullet_Property:            .res 10
                            ; Bullet property format:
                            ; Bit 0: set = bullet twice as fast
                            ; Bit 1: set = armor-piercing bullet
NTAddr_Coord_Lo:            .res 8
NTAddr_Coord_Hi:            .res 8
                            ; Tank coordinates converted to Name Table addresses (lo/hi bytes)
                            ; High byte stores only two lowest bits of real NT high address
                            ; First 2 bytes: players 1 and 2, next 6 bytes - enemies
Sound_CurrentData_Ptr:      .res 2
Sound_DataPtr:              .res 2
Sound_CurrentSlot:          .res 1
Sound_NumberOfSlots:        .res 1  ; Number of active sound slots (0x1C normally, 1 when paused)
Sound_LoopCounter0:         .res 1
Sound_LoopCounter1:         .res 1
Sound_LoopCounter2:         .res 1
SoundChannels:              .res 4
Sound_Temp:                 .res 1
Sound_Temp2:                .res 1
                            .res 1

.segment "BSS"
.org $100
EnemyFreeze_Timer:          .res 1
Player_Type:                .res 2  ; Player tank type (8 types). 0 = simple (format see Tank_Type)
Player_Ice_Status:          .res 2
                            ; High bit = flag that tank is on ice
                            ; Lower 5 bits = sliding timer on ice (0 = not sliding)
GameOverStr_X:              .res 1
GameOverStr_Y:              .res 1
GameOverScroll_Type:        .res 1  ; Determines type of movement message (0..3)
GameOverStr_Timer:          .res 1
ZeroPage_Offset:            .res 1  ; Offset from start of zero page
                            .res $110 - *
StaffString_RAM:            .res 16
                            .res $180 - *
Screen_Buffer:              .res $80
                            ; String buffer later output to screen:
                            ; Buffer size 128 bytes, heavily used in the game
                            ; Before the string stands a PPU address (hi/lo) where the string will be written
                            ; String output ends with byte $FF
SprBuffer:                  .res $100
                            ; Sprite buffer format:
                            ; Byte 0: YYYYYYYY - Y Coordinate - 1 (upper-left corner)
                            ; Byte 1: IIIIIIII - Tile Index
                            ; Byte 2: vhp000cc - Attributes (v=Vertical Flip, h=Horizontal Flip, p=Priority, c=Color)
                            ; Byte 3: XXXXXXXX - X Coordinate (upper-left corner)

; Sound playback array (28 total): to play a specific sound, write $01 into one of the cells
; If a sound uses several channels, each channel gets its own cell

Sound_PlaybackState:        .res 4
                            ; 0 - Inactive/empty, 1 - Trigger request, 2 - Just started, 3+ - Playing
Snd_Ancillary_Life1:        .res 1
Snd_Ancillary_Life2:        .res 1
Snd_BonusTaken:             .res 1
Snd_PlayerExplode:          .res 1
Snd_Unknown1:               .res 1
Snd_BonusAppears:           .res 1
Snd_EnemyExplode:           .res 1
Snd_HQExplode:              .res 1
Snd_Brick_Ricochet:         .res 1
Snd_ArmourRicochetWall:     .res 1
Snd_ArmourRicochetTank:     .res 1
Snd_Shoot:                  .res 1
Snd_Ice:                    .res 1
Snd_Move:                   .res 1
Snd_Engine:                 .res 1
Snd_PtsCount1:              .res 1
Snd_PtsCount2:              .res 1
Snd_RecordPts1:             .res 1
Snd_RecordPts2:             .res 1
Snd_RecordPts3:             .res 1
Snd_GameOver1:              .res 1
Snd_GameOver2:              .res 1
Snd_GameOver3:              .res 1
Snd_BonusPts:               .res 1
Sound_DataBlocks:           .res 1
Sound_Tmp_Unused:           .res 1
                            .res $400 - *
NT_Buffer:                  .res $400
; end of 'RAM'

.segment "REGISTERS"
; PPU Registers
PPU_CTRL_REG1       = $2000     ; PPU Control Register #1 (W)
PPU_CTRL_REG2       = $2001     ; PPU Control Register #2 (W)
PPU_STATUS          = $2002     ; PPU Status Register (R)
PPU_SPR_ADDR        = $2003     ; SPR-RAM Address Register (W)
PPU_SPR_DATA        = $2004     ; SPR-RAM I/O Register (W)
PPU_SCROLL_REG      = $2005     ; VRAM Address Register #1 (W2)
PPU_ADDRESS         = $2006     ; VRAM Address Register #2 (W2)
PPU_DATA            = $2007     ; VRAM I/O Register (RW)

; APU Registers
SND_SQUARE1_REG                     = $4000     ; pAPU Pulse #1 Control Register (W)
pAPU_Pulse1_Ramp_Control_Reg        = $4001     ; pAPU Pulse #1 Ramp Control Register (W)
pAPU_Pulse1__FT__Reg                = $4002     ; pAPU Pulse #1 Fine Tune (FT) Register (W)
pAPU_Pulse1__CT__Reg                = $4003     ; pAPU Pulse #1 Coarse Tune (CT) Register (W)
SND_SQUARE2_REG                     = $4004     ; pAPU Pulse #2 Control Register (W)
pAPU_Pulse2_Ramp_Control_Reg        = $4005     ; pAPU Pulse #2 Ramp Control Register (W)
pAPU_Pulse2__FT__Reg                = $4006     ; pAPU Pulse #2 Fine Tune Register (W)
pAPU_Pulse2__CT__Reg                = $4007     ; pAPU Pulse #2 Coarse Tune Register (W)
SND_TRIANGLE_REG                    = $4008     ; pAPU Triangle Control Register #1 (W)
pAPU_Triangle_Control_Reg2          = $4009     ; pAPU Triangle Control Register #2 (?)
pAPU_Triangle_Frequency_Reg1        = $400A     ; pAPU Triangle Frequency Register #1 (W)
pAPU_Triangle_Frequency_Reg2        = $400B     ; pAPU Triangle Frequency Register #2 (W)
SND_NOISE_REG                       = $400C     ; pAPU Noise Control Register #1 (W)
Unused                              = $400D     ; Unused (???)
pAPU_Noise_Frequency_Reg1           = $400E     ; pAPU Noise Frequency Register #1 (W)
pAPU_Noise_Frequency_Reg2           = $400F     ; pAPU Noise Frequency Register #2 (W)
SND_DELTA_REG                       = $4010     ; pAPU Delta Modulation Control Register (W)
pAPU_Delta_Modulation_DA_Reg        = $4011     ; pAPU Delta Modulation D/A Register (W)
pAPU_Delta_Modulation_Address_Reg   = $4012     ; pAPU Delta Modulation Address Register (W)
pAPU_Delta_Modulation_Data_Length_Reg = $4013   ; pAPU Delta Modulation Data Length Register (W)
SPR_DMA                             = $4014     ; Sprite DMA Register (W)
SND_MASTERCTRL_REG                  = $4015     ; pAPU Sound/Vertical Clock Signal Register (R)
JOYPAD_PORT1                        = $4016     ; Joypad #1 (RW)
JOYPAD_PORT2                        = $4017     ; Joypad #2/SOFTCLK (RW)
; end of 'Misc_Registers'

.segment "CODE"
.org $C000
.BYTE "COPYRIGHT 1981 1985 NAMCO LTD.",$D
.BYTE $A
.BYTE "ALL RIGHTS RESERVED           ",$D
.BYTE $A
StaffString:.BYTE "RYOUITI OOKUBO  TAKEFUMI HYOUDOU"
.BYTE "JUNKO OZAWA     "



RESET:
SEI
LDA	#%00010000
STA	PPU_CTRL_REG1	; Background of	second CHR generator
CLD
LDX	#2

Wait:			; PPU Status Register (R)
LDA	PPU_STATUS
BPL	Wait
LDA	#%00000110
STA	PPU_CTRL_REG2	; PPU Control Register #2 (W)
DEX
BNE	Wait
LDX	#$7F ;  Stack top
TXS
JSR	Reset_ScreenStuff
LDA	#0
STA	Scroll_Byte
STA	PPU_REG1_Stts
JSR	Set_PPU
; End of function RESET


BEGIN:
JSR	Draw_TitleScreen
LDA	#0
STA	Construction_Flag ; Until we entered Construction

New_Scroll:
JSR	Null_Upper_NT
JSR	Scroll_TitleScrn ; Take	level from upper (0(1))	tile map and scroll to title in	lower (2(3)) tile map.

Title_Loaded:
JSR	Title_Screen_Loop
JSR	Load_DemoLevel
JSR	BonusLevel_ButtonCheck ; Recursion
JMP	New_Scroll	; After	bonus level ends, scroll title screen again.



Construction:
LDA	Construction_Flag ; Set	if entered Construction	mode
BNE	Skip_LoadFrame	; If already entered Construction, frame already drawn
JSR	Screen_Off
JSR	Make_GrayFrame
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU

Skip_LoadFrame:
JSR	Null_Status
LDA	#$10
STA	Tank_X
LDA	#$18
STA	Tank_Y		; Initial tank position	on screen
LDA	#$84 
STA	Tank_Status	; Barrel up
LDA	#0
STA	Tank_Type
STA	Spr_Attrib
STA	Track_Pos
STA	BkgOccurence_Flag
STA	Joypad_Delay
STA	TSA_BlockNumber
STA	Scroll_Byte
STA	PPU_REG1_Stts
STA	Player_Blink_Timer ; Friendly fire timer
STA	Player_Blink_Timer+1 ; Friendly	fire timer
LDA	Construction_Flag ; Set	if entered Construction	mode
BNE	Construction_Loop
JSR	DraW_Normal_HQ	; If already entered Construction, HQ already drawn

Construction_Loop:	; Waits	for NMI
JSR	NMI_Wait
JSR	Move_Tank	; Moves	the tank depending on pressed buttons
JSR	Check_BorderReach ; Prevents tank from leaving the grey	frame boundary
LDA	Frame_Counter
AND	#$10
BEQ	Skip_Status_Handle
JSR	TanksStatus_Handle ; Processes statuses	of all 8 tanks

Skip_Status_Handle:
LDA	Joypad1_Buttons
AND	#$F0 
BNE	tsaNotFf
LDA	Joypad1_Differ
AND	#1
BEQ	loBitNotSet
LDA	BkgOccurence_Flag
BNE	occurenceNotZero
INC	BkgOccurence_Flag
JMP	Construct_Draw_TSA

occurenceNotZero:
INC	TSA_BlockNumber
LDA	TSA_BlockNumber
CMP	#$E
BNE	Construct_Draw_TSA
LDA	#0
STA	TSA_BlockNumber
JMP	Construct_Draw_TSA

loBitNotSet:
LDA	Joypad1_Differ
AND	#2
BEQ	tsaNotFf
LDA	BkgOccurence_Flag
BNE	occurenceNotZero_2
INC	BkgOccurence_Flag
JMP	Construct_Draw_TSA

occurenceNotZero_2:
DEC	TSA_BlockNumber
LDA	TSA_BlockNumber
CMP	#$FF
BNE	Construct_Draw_TSA
LDA	#$D		; $D - first empty block
STA	TSA_BlockNumber
JMP	Construct_Draw_TSA

tsaNotFf:
LDA	Joypad1_Buttons
AND	#3		; When A or B pressed, block is	drawn under tank
BEQ	Construct_StartCheck

Construct_Draw_TSA:	; Draws	TSA block under	the tank
JSR	Draw_TSA_On_Tank

Construct_StartCheck:
LDA	Joypad1_Differ
AND	#8
BNE	End_Construction ; If start pressed, exit
JMP	Construction_Loop

End_Construction:
LDA	#$20 
STA	Spr_Attrib
INC	Construction_Flag ; Mark that we entered Construction
JMP	Title_Loaded
; End of function Construction




Start_StageSelScrn:


JSR	NMI_Wait	; Waits	for NMI
JSR	Sound_Stop	; Stops	sound, enables channels	etc. (similar to Load in NSF format)
LDA	#$1C
STA	PPU_Addr_Ptr	; Write	will be	to upper NT
LDA	#0
STA	Scroll_Byte
STA	PPU_REG1_Stts
STA	Pause_Flag	; If not zero, it's pause mode
LDA	#4
STA	BkgPal_Number
JSR	FillNT_with_Grey ; Creates converging vertical shutters	effect

StageSelect_Loop:
JSR	Draw_StageNumString
LDA	EnterGame_Flag	; If 0,	then can select	level
BNE	Start_Level	; After	previous level,	immediately load next one
LDA	Joypad1_Differ
AND	#8		; Check	for start
BNE	Start_Level
LDA	Joypad1_Differ
AND	#1		; Check	for A
BNE	Inc_LevelNum	; Increase level number	when A pressed
LDA	Joypad1_Buttons
AND	#1
BEQ	Check_B
LDA	Frame_Counter
AND	#7
BNE	Check_B

Inc_LevelNum:		; Increase level number	when A pressed
LDA	#0
STA	Frame_Counter
INC	Level_Number
LDA	Level_Number
CMP	#$24 
BNE	StageSelect_Loop
LDA	#$23 
STA	Level_Number	; if LvlNum>=35	then LvlNum:=35
JMP	StageSelect_Loop

Check_B:
LDA	Joypad1_Differ
AND	#2		; Check	for B
BNE	Dec_LevelNum
LDA	Joypad1_Buttons
AND	#2
BEQ	StageSelect_Loop
LDA	Frame_Counter
AND	#7
BNE	StageSelect_Loop

Dec_LevelNum:
LDA	#0
STA	Frame_Counter
DEC	Level_Number
BNE	StageSelect_Loop
LDA	#1
STA	Level_Number	; If LvlNum <=1	then LvlNum:=1
JMP	StageSelect_Loop

Start_Level:
LDA	#1
STA	Sound_PlaybackState+1
STA	Sound_PlaybackState+2
STA	Sound_PlaybackState+3 ;	Play battle music
LDA	Construction_Flag ; Set	if entered Construction	mode
BNE	Skip_Lvl_Load	; If won in Construction, level	data won't load (it's already in NT_Buffer) (only tanks and HQ)
JSR	Make_GrayFrame
LDA	Level_Number
JSR	Load_Level
JSR	DraW_Normal_HQ	; Draws	HQ with	bricks
JMP	buildScreen

Skip_Lvl_Load:		; Even if HQ was drawn in Construction,	it will	be redrawn
JSR	Draw_Naked_HQ

buildScreen:
LDA	#0
STA	ScrBuffer_Pos
JSR	Copy_AttribToScrnBuff
JSR	FillNT_with_Black ; Creates diverging vertical shutters	effect
LDA	#0
STA	BkgPal_Number
JSR	NMI_Wait	; Waits	for NMI
JSR	SetUp_LevelVARs

Battle_Engine:		; Waits	for NMI
JSR	NMI_Wait
LDA	Pause_Flag	; If not zero, it's pause mode
BNE	Skip_Battle_Loop ; In pause mode, no need to process tanks, lives, etc.
JSR	Battle_Loop	; Main operations with tanks and bullets

Skip_Battle_Loop:	; Draws	empty tile, bonus, or bonus score
JSR	Bonus_Draw
JSR	Draw_All_BulletGFX ; Draws all bullets
JSR	TanksStatus_Handle ; Processes statuses	of all 8 tanks
LDA	Joypad1_Differ
AND	#8		; Check	for start press
BEQ	Skip_Pause_Switch
LDA	#1
EOR	Pause_Flag	; If not zero, it's pause mode
STA	Pause_Flag	; Toggle pause flag to opposite
STA	Sound_PlaybackState

Skip_Pause_Switch:	; Draws	blinking text if pause is active
JSR	Draw_Pause
JSR	LevelEnd_Check	; if ExitLevel then A=1
BEQ	Battle_Engine
LDA	#0
STA	Seconds_Counter
STA	Frame_Counter	; Stop timers
STA	Snd_Move
STA	Snd_Engine	; Stop sounds
LDA	GameOverStr_Timer
BEQ	AfterDeath_BattleRun
LDA	#$FE 
STA	Seconds_Counter

AfterDeath_BattleRun:	; Waits	for NMI
JSR	NMI_Wait
JSR	FreezePlayer_OnHQDestroy ; Deprives the	player of mobility if the HQ is	destroyed
JSR	Battle_Loop	; Main operations with tanks and bullets
JSR	Bonus_Draw	; Draws	empty tile, bonus, or bonus score
JSR	TanksStatus_Handle ; Processes statuses	of all 8 tanks
JSR	Draw_All_BulletGFX ; Draws all bullets
JSR	Swap_Pal_Colors	; Periodic blinking - water effect on palette 01
LDA	Seconds_Counter
CMP	#2		; 2 seconds holds still	GameOver message with frozen player
BNE	AfterDeath_BattleRun
JSR	Sound_Stop	; Stops	sound, enables channels	etc. (similar to Load in NSF format)
JSR	Draw_Pts_Screen
INC	Level_Number
LDA	Level_Number
CMP	#71
BNE	Ckeck_FirstFinish
LDA	#1
STA	Level_Number
LDA	#0
STA	Level_Mode	; If levels passed third cycle,	return to normal mode

Ckeck_FirstFinish:
LDA	Level_Number
CMP	#36
BNE	Check_GameOver
LDA	#1
STA	Level_Mode	; If levels passed 2nd cycle, make hard	mode

Check_GameOver:
LDA	Player1_Lives
CLC
ADC	Player2_Lives
BEQ	Make_GameOver	; If no	one has	lives left, game over
LDA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
CMP	#$80 
BNE	Make_GameOver	; If HQ	destroyed, game	over
JMP	Start_StageSelScrn ; If	we exited level	as winners, go to next level

Make_GameOver:		; Draws	the large brick	GameOver inscription
JSR	Draw_Brick_GameOver
JSR	Update_HiScore	; On exit A=$FF, meaning record	exists
TYA
BEQ	Skip_RecordShow
JSR	Draw_Record_HiScore ; Draws the	large brick high-score inscription
JSR	Clear_NT	; Clear	upper tile map (title will be in lower)

Skip_RecordShow:
JMP	BEGIN
; End of function Start_StageSelScrn




Clear_NT:
JSR	Screen_Off
JSR	Null_NT_Buffer
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
RTS
; End of function Clear_NT



; Deprives the player of mobility if the HQ is destroyed

FreezePlayer_OnHQDestroy:
LDA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
CMP	#$80 
BEQ	@_
LDA	#0
STA	Joypad1_Buttons
STA	Joypad2_Buttons
STA	Joypad1_Differ
STA	Joypad2_Differ

@_:
RTS
; End of function FreezePlayer_OnHQDestroy




Null_both_HiScore:
LDX	#HiScore_1P_String
JSR	Null_8Bytes_String
LDX	#HiScore_2P_String
JSR	Null_8Bytes_String
; End of function Null_both_HiScore




Init_Level_VARs:
LDA	#0
STA	Player_Type	; Player tank type
STA	Player_Type+1	; Player tank type
LDA	#0
STA	AddLife_Flag	; <>0 -	player received	extra life
STA	AddLife_Flag+1	; <>0 -	player received	extra life
STA	EnterGame_Flag	; If 0,	then can select	level
LDA	#3		; Initial number of lives
STA	Player1_Lives
STA	Player2_Lives
STA	EnemyRespawn_PlaceIndex
LDA	CursorPos
BNE	@_
LDA	#0		; If 2 players not present, reset his lives
STA	Player2_Lives

@_:
LDA	#1
STA	Level_Number
LDA	#0		; Game Over will be displayed
STA	Level_Mode
RTS
; End of function Init_Level_VARs



; Main operations with tanks and bullets

Battle_Loop:
JSR	Ice_Detect	; Processes player if on ice
JSR	Ice_Move	; Performs sliding if tank moves on ice
JSR	Motion_Handle	; Freezes enemies if needed (movement processing)
JSR	HideHiBit_Under_Tank
JSR	AllBulletsStatus_Handle	; Processes statuses of	all bullets
JSR	HQ_Handle	; Processes HQ status and armor
JSR	Invisible_Timer_Handle ; Draws force field if needed
JSR	Make_Player_Shot ; Performs player shot	if button is pressed
JSR	Make_Enemy_Shot	; Fires	using random numbers
JSR	Respawn_Handle
JSR	Bullet_Fly_Handle ; Processes bullet flight (collision etc.)
JSR	BulletToBullet_Impact_Handle ; Processes collision of two bullets if present
JSR	BulletToTank_Impact_Handle ; Processes bullet-tank collision
JSR	Bonus_Handle	; Processes bonus pickup if present
JSR	GameOver_Str_Move_Handle ; Outputs Game	Over when required
JSR	Play_Snd_Move	; Plays	and stops movement sound when needed
JSR	Draw_Player_Lives ; Draws IP/IIP and lives count in upper-right	corner
JSR	Swap_Pal_Colors	; Periodic blinking - water effect on palette 01
RTS
; End of function Battle_Loop



; Periodic blinking - water effect on palette 01

Swap_Pal_Colors:
LDA	Frame_Counter
AND	#$3F 
BEQ	@switch
CMP	#$20 
BNE	@exit
LDA	#1
STA	BkgPal_Number
RTS

@switch:
LDA	#2
STA	BkgPal_Number

@exit:
RTS
; End of function Swap_Pal_Colors




SetUp_LevelVARs:
JSR	Hide_All_Bullets ; Removes all bullets from screen
JSR	Null_Status
LDA	#$F0 
STA	GameOverStr_Y	; Move Game Over text off screen
LDA	#0
STA	GameOverStr_Timer
LDA	Player1_Lives	; If no	lives left, don't respawn anymore
BEQ	@_
LDX	#0
JSR	Make_Respawn

@_:
LDA	Player2_Lives
BEQ	Set_VARs
LDX	#1
JSR	Make_Respawn

Set_VARs:
LDA	#20
;20 enemies per	level
STA	Enemy_Reinforce_Count ;	Number of enemies in reserve
STA	Enemy_Counter	; Number of enemies on screen and in reserve
LDA	#0
STA	Enemy_TypeNumber
STA	Seconds_Counter
STA	Construction_Flag ; Set	if entered Construction	mode
STA	HQArmour_Timer	; Timer	for armor around the HQ
STA	Player_Blink_Timer ; Friendly fire timer
STA	Player_Blink_Timer+1 ; Friendly	fire timer
STA	Invisible_Timer	; Force	field around player after spawning
STA	Tmp_Unused
STA	Respawn_Timer	; Time until next respawn
STA	Bonus_X
STA	EnemyFreeze_Timer
STA	EnemyRespawn_PlaceIndex	; Start	respawning on left
JSR	Null_KilledEnms_Count ;	Resets the enemy kill counters array
JSR	Draw_Reinforcemets
JSR	NMI_Wait	; Waits	for NMI
JSR	Draw_IP
JSR	Draw_LevelFlag
JSR	Load_Enemy_Count
LDA	#$80 
STA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
LDA	#1
STA	Snd_Engine
STA	EnterGame_Flag	; If 0,	then can select	level
LDA	Level_Mode
CMP	#1
BNE	@__
LDA	#35
JMP	Respawn_Delay_Calc

@__:
LDA	Level_Number

Respawn_Delay_Calc:
ASL	A
ASL	A
STA	Temp
LDA	#190
SEC
SBC	Temp
STA	Respawn_Delay	; Delay	between	enemy respawns
LDA	CursorPos
BEQ	@exit
LDA	Respawn_Delay	; Delay	between	enemy respawns
SEC
SBC	#20
STA	Respawn_Delay	; Delay	between	respawns in frames can be calculated: 190 - (level)*4 -	(num_players - 1)*20

@exit:
RTS
; End of function SetUp_LevelVARs




Load_DemoLevel:
LDA	#1
STA	Pause_Flag	; If not zero, it's pause mode
LDA	#0
STA	BkgPal_Number
JSR	Init_Level_VARs
LDA	#3
STA	Player2_Lives	; Regardless of	player selection, second tank appears.
LDA	#0
STA	Scroll_Byte	; Thus,	screen will contain 0(1) tile maps. In 2(3) is always title, which allows not loading it each time we need to return (in this case 0(1)	tile maps are cleared and scroll to 2(3) happens, which	is also	marked for the player's eye)
STA	PPU_REG1_Stts
STA	Seconds_Counter
STA	Frame_Counter
JSR	Make_GrayFrame
LDA	#$FF
STA	Level_Number
JSR	Load_Level
LDA	#30
STA	Level_Number	; In right corner during bonus level shows exactly 30th	level number, although by content this isn't it
LDA	#2
STA	Level_Mode
JSR	Screen_Off
LDX	#$1A
STX	Block_X
LDY	#$46 
STY	Block_Y
LDA	#>aBattle
STA	HighStrPtr_Byte
LDA	#<aBattle
STA	LowStrPtr_Byte	; Load pointer for 'Brick' word 'BATTLE'
JSR	Draw_BrickStr
LDX	#$3C 
STX	Block_X
LDY	#$78 
STY	Block_Y
LDA	#>aCity
STA	HighStrPtr_Byte
LDA	#<aCity
STA	LowStrPtr_Byte	; Load pointer for 'Brick' word 'CITY'
JSR	Draw_BrickStr
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
JSR	SetUp_LevelVARs
JSR	DraW_Normal_HQ	; Draws	HQ with	bricks
JSR	NMI_Wait	; Waits	for NMI
LDA	#5
STA	TanksOnScreen	; Maximum number of all	tanks on screen
RTS
; End of function Load_DemoLevel




BonusLevel_ButtonCheck:


JSR	NMI_Wait	; Waits	for NMI
LDA	Joypad1_Differ
AND	#%1100		; Check	for select(4) or start(8) during title scroll or bonus level.
BNE	Button_Pressed

DemoLevel_Loop:		; Player tank control during demo level
JSR	Demo_AI
JSR	Battle_Loop	; Main operations with tanks and bullets
JSR	Bonus_Draw	; Draws	empty tile, bonus, or bonus score
JSR	TanksStatus_Handle ; Processes statuses	of all 8 tanks
JSR	Draw_All_BulletGFX ; Draws all bullets
JSR	LevelEnd_Check	; if ExitLevel then A=1
BEQ	BonusLevel_ButtonCheck

End_Demo:
LDA	#0
STA	ScrBuffer_Pos
RTS

Button_Pressed:
PLA
PLA			; Pop return point from	stack (by RTS everything will exit properly), but procedure at end calls itself	recursively - and stack	became unlimitedly filled
LDA	#0
STA	ScrBuffer_Pos
JSR	Null_Upper_NT
JMP	Title_Loaded
; End of function BonusLevel_ButtonCheck



; Draws	the large brick	high-score inscription

Draw_Record_HiScore:
JSR	Screen_Off
LDA	#$1C
STA	PPU_Addr_Ptr
LDA	#0
STA	Scroll_Byte
STA	PPU_REG1_Stts
JSR	Null_NT_Buffer
LDX	#$10
STX	Block_X
LDY	#$32 
STY	Block_Y
LDA	#>aHiscore	; Outputs as brick message, if record
STA	HighStrPtr_Byte
LDA	#<aHiscore	; Outputs as brick message, if record
STA	LowStrPtr_Byte
JSR	Draw_BrickStr
JSR	Draw_RecordDigit ; Displays high-score digit
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
LDA	#0
STA	Seconds_Counter
LDA	#1
STA	Snd_RecordPts1
STA	Snd_RecordPts2
STA	Snd_RecordPts3

@_:			; Waits	for NMI
JSR	NMI_Wait
LDA	Frame_Counter
AND	#3
CLC
ADC	#5
STA	BkgPal_Number	; Blinking message
LDA	Snd_RecordPts1
BNE	@_		; Wait until record melody finishes playing
LDA	#0
STA	BkgPal_Number
RTS
; End of function Draw_Record_HiScore




Show_Secret_Msg:
JSR	Screen_Off
LDA	#$1C
STA	PPU_Addr_Ptr
LDA	#0
STA	Scroll_Byte
STA	PPU_REG1_Stts
JSR	Null_NT_Buffer
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
JSR	Wait_1Second
JSR	Wait_1Second	; Secret message: 'THIS PROGRAM WAS WRITTEN BY OPEN-REACH WHO LOVES NORIKO' ..... after which green drop falls
LDA	#>aThisProgramWas ; Secret Message
STA	HighPtr_Byte
LDA	#<aThisProgramWas ; Secret Message
STA	LowPtr_Byte
LDX	#8		; X and	Y corresponding	message	coordinates
LDY	#8
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aWrittenBy	; Secret Message
STA	HighPtr_Byte
LDA	#<aWrittenBy	; Secret Message
STA	LowPtr_Byte
LDX	#8
LDY	#$A
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aOpenkreach	; Secret Message
STA	HighPtr_Byte
LDA	#<aOpenkreach	; Secret Message
STA	LowPtr_Byte
LDX	#8
LDY	#$C
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aWhoLovesNoriko ; Secret Message
STA	HighPtr_Byte
LDA	#<aWhoLovesNoriko ; Secret Message
STA	LowPtr_Byte
LDX	#8
LDY	#$E
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aDot		; Secret Message (.)
STA	HighPtr_Byte
LDA	#<aDot		; Secret Message (.)
STA	LowPtr_Byte
LDX	#8
LDY	#$10
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aDot		; Secret Message (.)
STA	HighPtr_Byte
LDA	#<aDot		; Secret Message (.)
STA	LowPtr_Byte
LDX	#9
LDY	#$10
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aDot		; Secret Message (.)
STA	HighPtr_Byte
LDA	#<aDot		; Secret Message (.)
STA	LowPtr_Byte
LDX	#$A
LDY	#$10
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aDot		; Secret Message (.)
STA	HighPtr_Byte
LDA	#<aDot		; Secret Message (.)
STA	LowPtr_Byte
LDX	#$B
LDY	#$10
JSR	String_to_Screen_Buffer
JSR	Wait_1Second
LDA	#>aDot		; Secret Message (.)
STA	HighPtr_Byte
LDA	#<aDot		; Secret Message (.)
STA	LowPtr_Byte
LDX	#$C
LDY	#$10
JSR	String_to_Screen_Buffer
JSR	Draw_Drop	; Draws	a falling green	droplet
JSR	Screen_Off
JSR	Make_GrayFrame
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
RTS
; End of function Show_Secret_Msg




Wait_1Second:
LDA	#0
STA	Frame_Counter

@_:			; Waits	for NMI
JSR	NMI_Wait
LDA	Frame_Counter
AND	#$3F 
BNE	@_
RTS
; End of function Wait_1Second



; Draws	a falling green	droplet

Draw_Drop:
LDA	#$78 
STA	Block_X
LDA	#$1E		; Initial drop coordinates
STA	Block_Y
LDA	#0
STA	Counter

@_:
JSR	Draw_RespawnPic
JSR	Draw_RespawnPic
JSR	Draw_RespawnPic
JSR	Draw_RespawnPic	; 4 frames each	animation frame	holds
INC	Counter
LDA	Counter
CMP	#7		; Outputs 8 different respawn animation	frames
BNE	@_

@__:			; Waits	for NMI
JSR	NMI_Wait
INC	Block_Y		; Drop one pixel lower
LDA	#$9D ;  Start of drop graphics in Pattern Table
STA	Spr_TileIndex
LDA	#1
STA	TSA_Pal
LDX	Block_X
LDY	Block_Y
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
LDA	Block_Y
CMP	#$F8 ;  If drop reached bottom of screen, exit
BNE	@__
RTS
; End of function Draw_Drop




Draw_RespawnPic:
JSR	NMI_Wait	; Waits	for NMI
LDA	#3
STA	TSA_Pal
LDA	#3
SEC
SBC	Counter
BPL	@_
EOR	#$FF
CLC
ADC	#1

@_:
STA	Temp
LDA	#3
SEC
SBC	Temp
ASL	A
ASL	A
CLC
ADC	#$A1 ;  Start in Pattern Table of respawn graphics
STA	Spr_TileIndex
LDX	Block_X
LDY	Block_Y
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
RTS
; End of function Draw_RespawnPic



; Draws	the large brick	GameOver inscription

Draw_Brick_GameOver:
JSR	Screen_Off
LDA	#$1C
STA	PPU_Addr_Ptr
LDA	#0
STA	Scroll_Byte
STA	PPU_REG1_Stts
JSR	Null_NT_Buffer
LDX	#$3C 
STX	Block_X
LDY	#$46
STY	Block_Y
LDA	#>aGame		; Outputs as brick message on whole screen
STA	HighStrPtr_Byte
LDA	#<aGame		; Outputs as brick message on whole screen
STA	LowStrPtr_Byte
JSR	Draw_BrickStr
LDX	#$3C 
STX	Block_X
LDY	#$78 
STY	Block_Y
LDA	#>aOver
STA	HighStrPtr_Byte
LDA	#<aOver
STA	LowStrPtr_Byte
JSR	Draw_BrickStr
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
LDA	#0
STA	Seconds_Counter
LDA	#1
STA	Snd_GameOver1
STA	Snd_GameOver2
STA	Snd_GameOver3

Next_Frame:		; Waits	for NMI
JSR	NMI_Wait
LDA	Joypad1_Differ
AND	#$C
BNE	End_Draw_Brick_GameOver	; If Select or Start pressed, exit
LDA	Snd_GameOver1
BNE	Next_Frame	; If melody finished playing, exit

End_Draw_Brick_GameOver:
JSR	Screen_Off
JSR	Null_NT_Buffer
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
JSR	Sound_Stop	; Stops	sound, enables channels	etc. (similar to Load in NSF format)
RTS
; End of function Draw_Brick_GameOver



; Player tank control during demo level

Demo_AI:
LDA	#1
STA	Counter		; Process both players

@loop:
LDX	Counter
LDA	Bonus_X
BEQ	@noBonus	; Bonus_X=0 - bonus shown off screen
LDA	BonusPts_TimeCounter
BNE	@noBonus	; If timer !=0,	bonus taken and	points shown for it. If	bonus on screen, first grab it

@take_Bonus:
LDA	Bonus_X
STA	AI_X_Aim
LDA	Bonus_Y
STA	AI_Y_Aim
JSR	Load_AI_Status
JMP	@load_Direction_DemoAI ; 4 directions

@noBonus:		; Either no bonus, or it's already taken. Further checks are made for tank viability for enemy tanks, and if they're alive, retarget them
LDA	Tank_Status+2,X
BPL	@__		; If <$80, enemy dying
CMP	#$E0 
BCS	@__		; A>$E0	(if greater, enemy spawning)
LDA	Tank_X+2,X
STA	AI_X_Aim
LDA	Tank_Y+2,X
STA	AI_Y_Aim
JSR	Load_AI_Status
JMP	@load_Direction_DemoAI ; 4 directions

@__:
LDA	Tank_Status+4,X
BPL	@___		; If <$80, enemy dying
CMP	#$E0 
BCS	@___		; A>$E0	(if greater, enemy spawning)
LDA	Tank_X+4,X
STA	AI_X_Aim
LDA	Tank_Y+4,X
STA	AI_Y_Aim
JSR	Load_AI_Status
JMP	@load_Direction_DemoAI ; 4 directions

@___:
LDA	Tank_Status+3,X
BPL	@enemiesNotActing ; If <$80, enemy dying
CMP	#$E0 
BCS	@enemiesNotActing ; A>$E0 (if greater, enemy spawning)
LDA	Tank_X+3,X
STA	AI_X_Aim
LDA	Tank_Y+3,X
STA	AI_Y_Aim
JSR	Load_AI_Status
JMP	@load_Direction_DemoAI ; 4 directions

@enemiesNotActing:	; If no	tanks, do nothing
LDA	#0
JMP	@saveButton_DemoAI

@load_Direction_DemoAI:	; 4 directions
AND	#3
TAY
LDA	Tank_Direction,Y ; Tank	direction in demo-level	(in joystick port format)

@saveButton_DemoAI:
LDX	Counter
STA	Joypad1_Buttons,X
STA	Joypad1_Differ,X
LDA	Tank_Y,X
CMP	#$C8 
BCC	@next_Demo_AI
LDA	Joypad1_Differ,X
AND	#$F0 
STA	Joypad1_Differ,X

@next_Demo_AI:
DEC	Counter
BPL	@loop
RTS
; End of function Demo_AI

Tank_Direction:.BYTE $13,$43,$23,$83 ; Tank direction in demo-level (in	joystick port format)


; Draws	TSA block under	the tank

Draw_TSA_On_Tank:
LDA	TSA_BlockNumber
AND	#$F
LDX	Tank_X
LDY	Tank_Y
JSR	Draw_TSABlock
RTS
; End of function Draw_TSA_On_Tank



; Moves	the tank depending on pressed buttons

Move_Tank:
LDA	Joypad1_Buttons
AND	#$F0 ;  Check for pressed control keys
BEQ	ArrowNotPressed
INC	Joypad_Delay
LDA	#0
STA	BkgOccurence_Flag
JMP	checkJoypad

ArrowNotPressed:
LDA	#0
STA	Joypad_Delay

checkJoypad:
LDA	Joypad_Delay
CMP	#$14
BEQ	delayEq14
LDA	Joypad1_Differ
AND	#$F0 ;  If direction buttons not pressed, tank doesn't move
BEQ	End_Move_Tank
LDA	Joypad1_Differ
JSR	Button_To_DirectionIndex ; $FF = no control buttons pressed
BMI	End_Move_Tank	; Reinsurance, in case direction buttons not pressed
JMP	moveTank

delayEq14:
LDA	#$F
STA	Joypad_Delay
LDA	Joypad1_Buttons
JSR	Button_To_DirectionIndex ; $FF = no control buttons pressed

moveTank:
TAY
LDA	Coord_X_Increment,Y
ASL	A
ASL	A
ASL	A
ASL	A		; Move tank 16 pixels (each TSA	block 16x16)
CLC
ADC	Tank_X
STA	Tank_X
LDA	Coord_Y_Increment,Y
ASL	A
ASL	A
ASL	A
ASL	A
CLC
ADC	Tank_Y
STA	Tank_Y

End_Move_Tank:
RTS
; End of function Move_Tank



; Resets the enemy kill	counters array

Null_KilledEnms_Count:
LDX	#7
;4 enemy types + 2 players = array of 8	bytes
LDA	#0

@_:
STA	Enmy_KlledBy1P_Count,X
DEX
BPL	@_
RTS
; End of function Null_KilledEnms_Count



; if ExitLevel then A=1

LevelEnd_Check:
LDA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
BEQ	Init_GameOverStr ; Procedure checks statuses: HQ, player lives,	remaining enemies count	and if need to exit level, at exit A returns 1,	if need	to continue level procedure, then 0
LDA	Enemy_Counter	; If no	enemies, exit
BEQ	ExitLevel
LDA	Player1_Lives
CLC
ADC	Player2_Lives	; If all players have no lives,	exit
BNE	PlayLevel

Init_GameOverStr:
LDA	#$70 
STA	GameOverStr_X
LDA	#$F0 
STA	GameOverStr_Y
LDA	#0
STA	GameOverScroll_Type ; Determines type of movement message (0..3)
LDA	#$11
STA	GameOverStr_Timer
LDA	#0		; Reset	counter, to correctly process Game Over	message	timer
STA	Frame_Counter

ExitLevel:
LDA	#1
RTS

PlayLevel:
LDA	#0
RTS
; End of function LevelEnd_Check



; Not used in game (allows viewing zero	memory)

Zero_Page_Viewer:
LDA	ZeroPage_Offset	; Not used in game (allows viewing zero	page memory)
JSR	Num_To_NumString ; Converts value in A to NumString
LDA	#$30 
STA	Char_Index_Base	; Digits
LDA	#0
STA	HighPtr_Byte
LDA	#Num_String+4
STA	LowPtr_Byte
LDX	#9
LDY	#2		; Message coordinates
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDX	ZeroPage_Offset	; Offset from start of zero page
LDA	0,X		; Display Zero Page contents
JSR	Num_To_NumString ; Converts value in A to NumString
LDA	#0
STA	HighPtr_Byte
LDA	#Num_String+4
STA	LowPtr_Byte
LDX	#$D
LDY	#2
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#0
STA	Char_Index_Base
LDA	Joypad1_Differ
AND	#4		; Select?
BEQ	SkipInc_Zero_Page_Viewer
INC	ZeroPage_Offset	; Show next byte

SkipInc_Zero_Page_Viewer:
LDA	Joypad1_Differ
AND	#2		; B?
BEQ	ScipDec_Zero_Page_Viewer
DEC	ZeroPage_Offset	; Show previous	byte

ScipDec_Zero_Page_Viewer:
LDA	Joypad1_Differ
AND	#1		; A?
BEQ	End_Zero_Page_Viewer
LDA	ZeroPage_Offset	; Offset from start of zero page
CLC
ADC	#$10		; Display contents every $10 bytes
STA	ZeroPage_Offset	; Offset from start of zero page

End_Zero_Page_Viewer:
RTS
; End of function Zero_Page_Viewer




Scroll_TitleScrn:
LDA	#0
STA	Scroll_Byte
STA	PPU_REG1_Stts

@_:			; Waits	for NMI
JSR	NMI_Wait
INC	Scroll_Byte
LDA	Joypad1_Differ
AND	#%1100		; Check	for Select or Start
BNE	@__		; Same as RTS (?)
LDA	Scroll_Byte
CMP	#$F0 
BNE	@_
RTS

@__:			; Same as RTS (?)
PLA
PLA
JMP	Title_Loaded
; End of function Scroll_TitleScrn



; Draws	IP/IIP and lives count in upper-right corner

Draw_Player_Lives:
LDA	#1
STA	Counter		; By default draw lives	of both	players
STA	Tmp_CharIndexBase
LDA	#$6E 
STA	Char_Index_Base	; From $6E in VRAM digits start
LDA	#>PlayerLives_Icon ; Player life icon
STA	HighPtr_Byte
LDA	#<PlayerLives_Icon ; Player life icon
STA	LowPtr_Byte
LDX	#$1D
LDY	#$12		; Message coordinates
JSR	String_to_Screen_Buffer
LDA	Level_Mode
CMP	#2
BEQ	Draw_2P_Lives	; Draw 2nd player life icon
LDA	CursorPos	; If one player	selected, don't draw 2nd player lives.
BNE	Draw_2P_Lives	; Draw 2nd player life icon
LDA	#0
STA	Counter		; 2nd player lives won't be drawn
JMP	Draw_1P_Lives

Draw_2P_Lives:		; Draw 2nd player life icon
LDA	#>PlayerLives_Icon
STA	HighPtr_Byte
LDA	#<PlayerLives_Icon ; Player life icon
STA	LowPtr_Byte
LDX	#$1D
LDY	#$15
JSR	String_to_Screen_Buffer

Draw_1P_Lives:
LDX	Counter
LDA	Player1_Lives,X
SEC
SBC	#1
BPL	Draw_LivesDigit
LDA	#0		; If lives negative, draw zero

Draw_LivesDigit:
JSR	ByteTo_Num_String
LDY	#$36 
LDX	#$19
JSR	PtrToNonzeroStrElem ; Will read	from numeric string
LDA	Counter
STA	Temp
ASL	A
CLC
ADC	Temp
CLC
ADC	#$12		; Y coordinate of lives	on screen
TAY
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
DEC	Counter
BPL	Draw_1P_Lives
LDA	#0
STA	Char_Index_Base
STA	Tmp_CharIndexBase
RTS
; End of function Draw_Player_Lives




Draw_IP:
LDA	#>I_p		; IP message directly above player lives
STA	HighPtr_Byte
LDA	#<I_p		; IP message directly above player lives
STA	LowPtr_Byte
LDX	#$1D
LDY	#$11
JSR	String_to_Screen_Buffer
LDA	Level_Mode
CMP	#2
BEQ	Draw_IIP	; If bonus level, always two players
LDA	CursorPos
BEQ	locret_C858

Draw_IIP:		; IIP message directly above player lives
LDA	#>II_p
STA	HighPtr_Byte
LDA	#<II_p		; IIP message directly above player lives
STA	LowPtr_Byte
LDX	#$1D
LDY	#$14
JSR	String_to_Screen_Buffer

locret_C858:
RTS
; End of function Draw_IP




Draw_LevelFlag:
JSR	NMI_Wait	; Waits	for NMI
LDA	#>LevelFlag_Upper_Icons	; Flag above level number in right part	of screen
STA	HighPtr_Byte
LDA	#<LevelFlag_Upper_Icons	; Flag above level number in right part	of screen
STA	LowPtr_Byte
LDX	#$1D
LDY	#$17
JSR	String_to_Screen_Buffer
LDA	#>LevelFlag_Lower_Icons
STA	HighPtr_Byte
LDA	#<LevelFlag_Lower_Icons
STA	LowPtr_Byte
LDX	#$1D
LDY	#$18
JSR	String_to_Screen_Buffer
LDA	#$6E 
STA	Char_Index_Base	; From $6E lives digits	start in Pattern Table
LDA	Level_Number
JSR	ByteTo_Num_String
LDY	#$36 
LDX	#$19
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#$19
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#0
STA	Char_Index_Base
RTS
; End of function Draw_LevelFlag




PointAt_RightScrnColumn:
PHA
AND	#1
CLC
ADC	#29		; 29 tiles from	line start to right info column	start
TAX
PLA
LSR	A		; Divide by 2 (info column has always two tiles)
CLC
ADC	#3		; Info column is 3 tiles from top screen border
TAY
;X and Y are now tile coordinates where	the next
;info-column icon will be written
RTS
; End of function PointAt_RightScrnColumn




ReinforceToRAM:
JSR	PointAt_RightScrnColumn
LDA	#>Reinforcement_Icons ;	Compose	list of	remaining enemies
STA	HighPtr_Byte
LDA	#<Reinforcement_Icons ;	Compose	list of	remaining enemies
STA	LowPtr_Byte
JSR	String_to_Screen_Buffer
RTS
; End of function ReinforceToRAM



; Draws	an empty tile in the enemy stock column	when they exit

Draw_EmptyTile:
JSR	PointAt_RightScrnColumn
LDA	#>Empty_Tile	; Replaces enemy icon when it spawns
STA	HighPtr_Byte
LDA	#<Empty_Tile	; Replaces enemy icon when it spawns
STA	LowPtr_Byte
JSR	String_to_Screen_Buffer
RTS
; End of function Draw_EmptyTile




Draw_Reinforcemets:
LDA	#18
STA	Counter		; In enemy reserve list	will be	20 enemy icons,	here's cycle with increment, so 18

@_:
LDA	Counter
JSR	ReinforceToRAM
DEC	Counter
DEC	Counter		; Two icons per	line, so decrease 2 times
BPL	@_
RTS
; End of function Draw_Reinforcemets



; Prevents tank	from leaving the grey frame boundary

Check_BorderReach:
LDA	Tank_X
CMP	#$D8 
BCC	@_
LDA	#$D8 
STA	Tank_X		; If right of frame, assign tank rightmost coordinate

@_:
LDA	Tank_X
CMP	#$18
BCS	@__
LDA	#$18
STA	Tank_X		; If left of frame, assign tank	leftmost coordinate

@__:
LDA	Tank_Y
CMP	#$D8 
BCC	@___
LDA	#$D8 
STA	Tank_Y		; If above frame, assign tank topmost coordinate

@___:
LDA	Tank_Y
CMP	#$18
BCS	End_Check_BorderReach
LDA	#$18
STA	Tank_Y		; If below frame, assign tank bottommost coordinate

End_Check_BorderReach:
RTS
; End of function Check_BorderReach



; Draws	blinking text if pause is active

Draw_Pause:
LDA	Pause_Flag	; If not zero, it's pause mode
BEQ	End_Draw_Pause	; If pause not set, exit
LDA	Frame_Counter
AND	#$10		; Creates blinking message once	per 16 frames
BEQ	End_Draw_Pause
;Crude method of rendering the "PAUSE" message on screen
LDA	#3
STA	TSA_Pal		; Pause	uses sprite palette 3
LDA	#0
STA	Spr_Attrib	; Message on top of form
LDX	#$64 ;  X coordinate of letter
LDY	#$80 ;  Y coordinate of letter
LDA	#$17		; P
STA	Spr_TileIndex
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
LDX	#$6C 
LDY	#$80 
LDA	#$19		; A
STA	Spr_TileIndex
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
LDX	#$74 
LDY	#$80 
LDA	#$1B		; U
STA	Spr_TileIndex
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
LDX	#$7C 
LDY	#$80 
LDA	#$1D		; S
STA	Spr_TileIndex
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
LDX	#$84 
LDY	#$80 
LDA	#$1F		; E
STA	Spr_TileIndex
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
LDA	#$20 
STA	Spr_Attrib

End_Draw_Pause:
RTS
; End of function Draw_Pause



; Draws	Game Over after	it has stopped moving

Draw_Fixed_GameOver:
LDA	#3
STA	TSA_Pal
LDA	#0
STA	Spr_Attrib
LDX	GameOverStr_X
LDY	GameOverStr_Y
LDA	#$79 ;  Start of first 16x16 sprite of Game Over message
STA	Spr_TileIndex
JSR	Draw_WholeSpr	; Draw left half of message
LDA	GameOverStr_X
CLC
ADC	#$10		; Move two tiles right (16 pixels)
TAX
LDY	GameOverStr_Y
LDA	#$7D ;  Start of second half graphics in Pattern Table
STA	Spr_TileIndex
JSR	Draw_WholeSpr	; Draw second half
LDA	#$20 
STA	Spr_Attrib
RTS
; End of function Draw_Fixed_GameOver



; Outputs Game Over when required

GameOver_Str_Move_Handle:
LDA	GameOverStr_Timer
BEQ	End_GameOver_Str_Move ;	If no message, exit
LDA	Level_Mode
CMP	#2		; On bonus level Game Over message not displayed
BEQ	End_GameOver_Str_Move
LDA	Frame_Counter
AND	#$F		; Counter decreases every 16 frames
BNE	Check_Motion
DEC	GameOverStr_Timer
BNE	Check_Motion

Hide_String:		; If time finished, hide message
LDA	#$F0 
STA	GameOverStr_Y

Check_Motion:
LDA	GameOverStr_Timer
CMP	#10		; After	10 cycles until	disappear message stops
BCC	Stopped_Motion
LDA	GameOverScroll_Type ; Determines type of movement message (0..3)
TAY
LDA	Coord_X_Increment,Y
CLC
ADC	GameOverStr_X
STA	GameOverStr_X
LDA	Coord_Y_Increment,Y
CLC
ADC	GameOverStr_Y
STA	GameOverStr_Y

Stopped_Motion:		; Draws	Game Over after	it has stopped moving
JSR	Draw_Fixed_GameOver

End_GameOver_Str_Move:
RTS
; End of function GameOver_Str_Move_Handle




Make_GrayFrame:
LDA	#2
STA	Block_X
STA	Block_Y		; Strip	2 tiles	wide vertically	and horizontally (then right info column is added to it). Actually, first whole	screen fills with gray,	then black square of play field	is drawn in it
LDA	#$1A
STA	Counter		; $19 -	width and height of play field (in procedure from $1A one is subtracted). Counter - will play role of height. Counter2 - width
STA	Counter2
JSR	Draw_GrayFrame
RTS
; End of function Make_GrayFrame




Title_Screen_Loop:
LDA	#3
STA	BkgPal_Number	; By RTS - loading demo-roll, exits by JMP to different	commands
JSR	Null_Status
LDA	#$48 ;  X on title won't change
STA	Tank_X
JSR	CurPos_To_PixelCoord
LDA	#$83
STA	Tank_Status	; Tank aimed barrel right
LDA	#0
STA	Seconds_Counter	; Timer	reset
STA	Tank_Type
STA	Track_Pos
STA	Player_Blink_Timer ; Friendly fire timer
STA	Player_Blink_Timer+1 ; Friendly	fire timer
STA	Scroll_Byte
STA	Joy_Counter
LDA	#2
STA	PPU_REG1_Stts

@loop:			; Waits	for NMI
JSR	NMI_Wait
LDA	Frame_Counter
AND	#3
BNE	@__		; Every	3 frames move track
LDA	Track_Pos
EOR	#4
STA	Track_Pos

@__:			; Processes statuses of	all 8 tanks
JSR	TanksStatus_Handle
LDA	Joypad1_Differ
AND	#4		; Check	for select
BEQ	@___
INC	CursorPos
LDA	#0
STA	Seconds_Counter

@___:
LDA	Joypad1_Buttons
AND	#$20 
BEQ	@____
LDA	Joypad2_Differ
AND	#1
BEQ	@____
LDA	#$10
CLC
ADC	Joy_Counter
STA	Joy_Counter

@____:
LDA	Joypad1_Buttons
AND	#$80 
BEQ	@check_Max_CurPos
LDA	Joypad2_Differ
AND	#2
BEQ	@check_Max_CurPos
DEC	Joy_Counter

@check_Max_CurPos:
LDA	CursorPos
CMP	#3
BCC	@plus
LDA	#0
STA	CursorPos

@plus:
JSR	CurPos_To_PixelCoord
LDA	Seconds_Counter
CMP	#10		; Check	for demo-roll start time (10 seconds)
BNE	@start_Check
LDA	Construction_Flag ; If were in Construction, don't show demo-level
BNE	@start_Check
RTS			; Load demo-roll

@start_Check:
LDA	Joypad1_Differ
AND	#8		; Check	for start
BEQ	@loop
LDA	Construction_Flag ; Set	if entered Construction	mode
CMP	#7
BNE	@start_Pressed
LDA	Joy_Counter
CMP	#$74 ;  CaH4e3 wrote: 1. At title select 'CONSTRUCTION', enter and exit (press START, START) in this mode and back 7 times. 2. Press DOWN on first joystick and press A button on second joystick 8 times. 3. Press RIGHT on first joystick and press B button on second joystick 12 times. 4. Press START again.
BNE	@start_Pressed
JSR	Show_Secret_Msg

@start_Pressed:
LDA	#0
STA	BkgPal_Number
PLA
PLA			; So stack doesn't overflow during recursion
LDA	CursorPos	; Depending on cursor position,	execute	commands
ASL	A		; x2 (two-byte pointers)
TAY
LDA	Title_JumpTable,Y
STA	LowPtr_Byte
LDA	Title_JumpTable+1,Y
STA	HighPtr_Byte
JMP	(LowPtr_Byte)
; End of function Title_Screen_Loop

;Loaded	by commands above
Title_JumpTable:.WORD Selected_1player ; If player 1, then 4 players cannot be on screen
.WORD Selected_2players	; If two players, screen can have 6 enemies
.WORD Selected_Construction


; If player 1, then 4 players cannot be	on screen

Selected_1player:
LDA	#5		; If 1 player, screen can have 4 enemies
JMP	accept

Selected_2players:	; If two players, screen can have 6 enemies
LDA	#7

accept:			; Maximum number of all	tanks on screen
STA	TanksOnScreen
JSR	Null_both_HiScore
JMP	Start_StageSelScrn
; End of function Selected_1player




Selected_Construction:
LDA	#7
STA	TanksOnScreen	; Why this - on	screen only player...
JMP	Construction
; End of function Selected_Construction




CurPos_To_PixelCoord:
LDA	CursorPos
ASL	A
ASL	A
ASL	A
ASL	A		; Multiply by 16 (between menu items 2 tiles 8 pixels each)
CLC
ADC	#$8B ;  From top screen border to first menu item vertically $88 pixels
STA	Tank_Y
RTS
; End of function CurPos_To_PixelCoord




Draw_StageNumString:
JSR	NMI_Wait	; Waits	for NMI
LDX	#$C		; Coordinates in tiles of line placement on screen
LDY	#$E
JSR	CoordTo_PPUaddress
LDX	ScrBuffer_Pos
CLC
ADC	#$1C
STA	Screen_Buffer,X	; High byte of PPU address
INX
TYA
STA	Screen_Buffer,X	; Low byte
INX
;Brutal	method of writing the string 'STAGE XX':
LDA	#$23 ;  S
STA	Screen_Buffer,X
INX
LDA	#$24 ;  T
STA	Screen_Buffer,X
INX
LDA	#$25 ;  A
STA	Screen_Buffer,X
INX
LDA	#$26 ;  G
STA	Screen_Buffer,X
INX
LDA	#$27 ; '''      ; E
STA	Screen_Buffer,X
INX
LDA	#$11		; _
STA	Screen_Buffer,X
INX
LDA	#$11		; _
STA	Screen_Buffer,X
INX
LDA	#$FF		; End of line
STA	Screen_Buffer,X
INX
STX	ScrBuffer_Pos
LDA	#$6E ;  From $6E in Pattern Table digit graphics start
STA	Char_Index_Base
LDA	Level_Number
JSR	ByteTo_Num_String
LDY	#Num_String+1
LDX	#$E		; X coordinate of output digit
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#$E		; Y coordinate of output digit
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#0
STA	Char_Index_Base
RTS
; End of function Draw_StageNumString



; Draws	HQ with	bricks

DraW_Normal_HQ:
LDA	#>Normal_HQ_TSA
STA	HighPtr_Byte
LDA	#<Normal_HQ_TSA
STA	LowPtr_Byte
LDX	#$C
LDY	#$18
JSR	String_to_Screen_Buffer
LDA	#>NormalLine2
STA	HighPtr_Byte
LDA	#<NormalLine2
STA	LowPtr_Byte
LDX	#$C
LDY	#$19
JSR	String_to_Screen_Buffer
LDA	#>NormalLine3
STA	HighPtr_Byte
LDA	#<NormalLine3
STA	LowPtr_Byte
LDX	#$C
LDY	#$1A
JSR	String_to_Screen_Buffer
LDA	#>Normalline4
STA	HighPtr_Byte
LDA	#<Normalline4
STA	LowPtr_Byte
LDX	#$C
LDY	#$1B
JSR	String_to_Screen_Buffer	; Output HQ through Line Buffer
LDX	ScrBuffer_Pos
LDA	#$23 
STA	Screen_Buffer,X
INX
LDA	#$F3 
STA	Screen_Buffer,X	; Write	to PPU memory $23F3 (HQ	attributes)
INX
LDA	#0
STA	NT_Buffer+$3F3
STA	Screen_Buffer,X
INX
LDA	NT_Buffer+$3F4
AND	#$CC 
STA	NT_Buffer+$3F4
STA	Screen_Buffer,X	; Set HQ attributes
INX
LDA	#$FF
STA	Screen_Buffer,X	; End of line
INX
STX	ScrBuffer_Pos
RTS
; End of function DraW_Normal_HQ




Draw_Naked_HQ:
LDA	#>Naked_HQ_TSA_FirstLine
STA	HighPtr_Byte
LDA	#<Naked_HQ_TSA_FirstLine
STA	LowPtr_Byte
LDX	#$E
LDY	#$1A		; Coordinates of top line of bare HQ
JSR	String_to_Screen_Buffer
LDA	#>Naked_HQ_TSA_SecndLine
STA	HighPtr_Byte
LDA	#<Naked_HQ_TSA_SecndLine
STA	LowPtr_Byte
LDX	#$E
LDY	#$1B		; Coordinates of bottom	line of	bare HQ
JSR	String_to_Screen_Buffer

LDX	ScrBuffer_Pos
LDA	#$23 
STA	Screen_Buffer,X
INX
LDA	#$F3 
STA	Screen_Buffer,X	; Write	next string at PPU address $23F3 (upper	tile map attributes)
INX
LDA	NT_Buffer+$3F3
AND	#%111111
STA	NT_Buffer+$3F3	; HQ uses zero palette,	so high	three bits reset, though enough	to reset two (attribute	byte address is	hardcoded in operand, but for debugging	will do)
STA	Screen_Buffer,X
INX
LDA	#$FF
STA	Screen_Buffer,X	; End of line
INX
STX	ScrBuffer_Pos
RTS
; End of function Draw_Naked_HQ



; Draws	HQ with	armor

Draw_ArmourHQ:
LDA	#>Armour_HQ_TSA_Line1
STA	HighPtr_Byte
LDA	#<Armour_HQ_TSA_Line1
STA	LowPtr_Byte
LDX	#$C
LDY	#$18
JSR	String_to_Screen_Buffer
LDA	#>Armour_HQ_TSA_Line2
STA	HighPtr_Byte
LDA	#<Armour_HQ_TSA_Line2
STA	LowPtr_Byte
LDX	#$C
LDY	#$19
JSR	String_to_Screen_Buffer
LDA	#>Armour_HQ_TSA_Line3
STA	HighPtr_Byte
LDA	#<Armour_HQ_TSA_Line3
STA	LowPtr_Byte
LDX	#$C
LDY	#$1A
JSR	String_to_Screen_Buffer
LDA	#>Armour_HQ_TSA_Line4
STA	HighPtr_Byte
LDA	#<Armour_HQ_TSA_Line4
STA	LowPtr_Byte
LDX	#$C
LDY	#$1B
JSR	String_to_Screen_Buffer
LDX	ScrBuffer_Pos	; Output armored HQ through line buffer
LDA	#$23 
STA	Screen_Buffer,X
INX
LDA	#$F3 
STA	Screen_Buffer,X	; Will write to	attribute area ($23F3)
INX
LDA	#$3F 
STA	NT_Buffer+$3F3
STA	Screen_Buffer,X
INX
LDA	NT_Buffer+$3F4
AND	#$CC 
ORA	#$33 
STA	NT_Buffer+$3F4
STA	Screen_Buffer,X
INX
LDA	#$FF
STA	Screen_Buffer,X	; End of attribute line
INX
STX	ScrBuffer_Pos
RTS
; End of function Draw_ArmourHQ



; Draws	destroyed HQ

Draw_Destroyed_HQ:
LDA	#>DestroyedHQ_TSA_Line1
STA	HighPtr_Byte
LDA	#<DestroyedHQ_TSA_Line1
STA	LowPtr_Byte
LDX	#$E
LDY	#$1A
JSR	String_to_Screen_Buffer
LDA	#>DestroyedHQ_TSA_Line2
STA	HighPtr_Byte
LDA	#<DestroyedHQ_TSA_Line2
STA	LowPtr_Byte
LDX	#$E
LDY	#$1B
JSR	String_to_Screen_Buffer
RTS
; End of function Draw_Destroyed_HQ




Copy_AttribToScrnBuff:
LDY	#0
;Procedure copies attributes from NTBuffer to ScreenBuffer, converting to appropriate format
LDA	#$23 
STA	HighPtr_Byte
LDA	#$C0 
STA	LowPtr_Byte	; Write	will be	to upper NT attribute area

@_:			; Waits	for NMI
JSR	NMI_Wait
LDX	ScrBuffer_Pos
LDA	HighPtr_Byte
STA	Screen_Buffer,X
INX
LDA	LowPtr_Byte
STA	Screen_Buffer,X	; First	save to	buffer PPU address line, where write will be
INX
LDA	NT_Buffer+$3C0,Y
INY
STA	Screen_Buffer,X
INX
LDA	#$FF
STA	Screen_Buffer,X	; Save each attribute byte as line to sprite buffer
INX
STX	ScrBuffer_Pos
LDA	#1
JSR	Inc_Ptr_on_A
CPY	#$40 ;  Number of bytes in attribute table
BNE	@_
RTS
; End of function Copy_AttribToScrnBuff



; Fills	one tile row with Iterative_Byte

FillScr_Single_Row:
LDX	#0
JSR	CoordTo_PPUaddress
STA	HighPtr_Byte
STY	LowPtr_Byte
LDX	ScrBuffer_Pos
LDA	HighPtr_Byte
CLC
ADC	#$1C
STA	Screen_Buffer,X
INX
LDA	LowPtr_Byte
STA	Screen_Buffer,X
INX
LDY	#0

@_:			; Byte that fills large	data arrays
LDA	Iterative_Byte
BNE	@__
LDA	(LowPtr_Byte),Y

@__:
STA	Screen_Buffer,X
INX
INY
CPY	#$20 
BNE	@_
LDA	#$FF
STA	Screen_Buffer,X
INX
STX	ScrBuffer_Pos
RTS
; End of function FillScr_Single_Row



; Creates converging vertical shutters effect

FillNT_with_Grey:
LDA	#$11
STA	Iterative_Byte	; Empty	gray tile
LDA	#0
STA	Block_Y		; Start	filling	screen from beginning

@_:			; Delay	until screen draw: thanks to it, player	manages	to see screen filling process.
JSR	NMI_Wait
LDY	Block_Y
JSR	FillScr_Single_Row ; Fills one tile row	with Iterative_Byte
LDA	#$1D		; Screen 240 pixels (or	$1E tiles) high
SEC
SBC	Block_Y		; Fill screen one tile row from	top and	bottom,	creating effect	of converging vertical shutters
TAY
JSR	FillScr_Single_Row ; Fills one tile row	with Iterative_Byte
INC	Block_Y
LDA	Block_Y
CMP	#$10		; $10 passes fill $20 tile rows	or $400	bytes (i.e. tile map attributes	too)
BNE	@_		; Delay	until screen draw: thanks to it, player	manages	to see screen filling process.
RTS
; End of function FillNT_with_Grey



; Creates diverging vertical shutters effect

FillNT_with_Black:
LDA	#0
STA	Iterative_Byte	; Empty	black tile
LDA	#$F
STA	Block_Y		; Start	filling	screen from middle (from STAGE XX message)

@__:			; Delay	until screen draw: thanks to it, player	manages	to see screen filling process. In this procedure screen	line fills with	empty space, and during	NMI, level is dumped directly from buffer.
JSR	NMI_Wait
LDY	Block_Y
JSR	FillScr_Single_Row ; Fills one tile row	with Iterative_Byte
LDA	#$1D		; Screen 240 pixels (or	$1E tiles) high
SEC
SBC	Block_Y		; Fill screen one tile row from	top and	bottom,	creating effect	of diverging vertical shutters
TAY
JSR	FillScr_Single_Row ; Fills one tile row	with Iterative_Byte
DEC	Block_Y
LDA	Block_Y
CMP	#$FF		; Reach	end of screen
BNE	@__		; Delay	until screen draw: thanks to it, player	manages	to see screen filling process. In this procedure screen	line fills with	empty space, and during	NMI, level is dumped directly from buffer.
RTS
; End of function FillNT_with_Black




Draw_Pts_Screen:
JSR	Draw_Pts_Screen_Template ; Draws the general score screen for all levels
LDX	#$1E
JSR	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
LDA	Enmy_KlledBy1P_Count
CLC
ADC	Enmy_KlledBy1P_Count+1
CLC
ADC	Enmy_KlledBy1P_Count+2
CLC
ADC	Enmy_KlledBy1P_Count+3
STA	TotalEnmy_KilledBy1P
LDA	Enmy_KlledBy2P_Count
CLC
ADC	Enmy_KlledBy2P_Count+1
CLC
ADC	Enmy_KlledBy2P_Count+2
CLC
ADC	Enmy_KlledBy2P_Count+3
STA	TotalEnmy_KilledBy2P ; Calculate total number of points
LDA	#0
STA	Counter

DrawPtsScrn_NxtTank:	; Waits	for NMI
JSR	NMI_Wait
JSR	Draw_Tank_Column ; Draws a column of 4 enemy tanks
LDX	#Temp_1PPts_String ; Flag for point counting for current tank type
JSR	Null_8Bytes_String
LDX	#Temp_2PPts_String
JSR	Null_8Bytes_String
LDA	#0
STA	BrickChar_X
STA	BrickChar_Y

DrawPtsScrn_NxtCount:	; Waits	for NMI
JSR	NMI_Wait
JSR	Draw_Tank_Column ; Draws a column of 4 enemy tanks
LDA	#0
STA	EndCount_Flag	; If 0,	finish point counting for current enemy
LDX	Counter
LDA	TankKill_Pts,X	; Number of points for each killed enemy type
JSR	Num_To_NumString ; Converts value in A to NumString
LDX	Counter
LDA	Enmy_KlledBy1P_Count,X
BEQ	@_
LDA	#1
STA	Snd_PtsCount1
STA	Snd_PtsCount2
DEC	Enmy_KlledBy1P_Count,X
INC	BrickChar_X
LDX	#2
JSR	Add_Score	; Adds number from NumString to	player X's score
LDA	#1
STA	EndCount_Flag	; If 0,	finish point counting for current enemy
JSR	Add_Life	; Adds one life	if player earned 200K points

@_:
LDX	Counter
LDA	Enmy_KlledBy2P_Count,X
BEQ	@__
LDA	#1
STA	Snd_PtsCount1
STA	Snd_PtsCount2
DEC	Enmy_KlledBy2P_Count,X
INC	BrickChar_Y
LDX	#3
JSR	Add_Score	; Adds number from NumString to	player X's score
LDA	#1
STA	EndCount_Flag	; If 0,	finish point counting for current enemy
JSR	Add_Life	; Adds one life	if player earned 200K points

@__:
LDY	#HiScore_1P_String+1
LDX	#5
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#9
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDX	#1
LDY	#Temp_1PPts_String+1 ; Flag for	point counting for current tank	type
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDA	Counter
ASL	A
CLC
ADC	Counter
CLC
ADC	#$C
TAY
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDX	Counter
LDA	BrickChar_X
JSR	ByteTo_Num_String
LDX	#8
LDY	#Num_String+1
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDA	Counter
ASL	A
CLC
ADC	Counter
CLC
ADC	#$C
TAY
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	CursorPos
BEQ	@___		; If one player, don't output points
LDY	#HiScore_2P_String+1
LDX	#$17
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#9
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDX	#$13
LDY	#Temp_2PPts_String+1
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDA	Counter
ASL	A
CLC
ADC	Counter
CLC
ADC	#$C
TAY
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDX	Counter
LDA	BrickChar_Y
JSR	ByteTo_Num_String
LDX	#$E
LDY	#Num_String+1
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDA	Counter
ASL	A
CLC
ADC	Counter
CLC
ADC	#$C
TAY
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer

@___:
LDX	#8
JSR	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
LDA	EndCount_Flag	; If 0,	finish point counting for current enemy
BEQ	@_____
JMP	DrawPtsScrn_NxtCount

@_____:
INC	Counter
LDA	Counter
CMP	#4		; 4 tank types
BEQ	tanksProcessed
LDX	#$14
JSR	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
JMP	DrawPtsScrn_NxtTank

tanksProcessed:
LDX	#$1E
JSR	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
LDA	TotalEnmy_KilledBy1P
JSR	ByteTo_Num_String
LDY	#Num_String+1
LDX	#8
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#$17
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	CursorPos
BEQ	@______
LDA	TotalEnmy_KilledBy2P
JSR	ByteTo_Num_String
LDY	#Num_String+1
LDX	#$E
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#$17
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer

@______:
LDX	#$F
JSR	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
LDA	CursorPos
BNE	DrawPtsScrn_CheckHQ
JMP	End_Draw_Pts_Screen

DrawPtsScrn_CheckHQ:	; 80=HQ	target,	if zero	then destroyed
LDA	HQ_Status
BNE	DrawPtsScrn_CheckNum
JMP	End_Draw_Pts_Screen

DrawPtsScrn_CheckNum:
LDA	TotalEnmy_KilledBy2P
CMP	TotalEnmy_KilledBy1P
BCS	DrawPtsScrn_CheckLives
LDA	Player1_Lives
BEQ	DrawPtsScrn_CheckLives
LDA	#0		; Draw under IP	word BONUS! 1000PTS. If	player 1 points	count greater, and he stayed alive
JSR	Num_To_NumString ; Converts value in A to NumString
LDX	#0
JSR	Add_Score	; Adds number from NumString to	player X's score
LDY	#HiScore_1P_String+1
LDX	#5
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#9
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDY	#Num_String+1
LDX	#1
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#$1A
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#>aBonus
STA	HighPtr_Byte
LDA	#<aBonus
STA	LowPtr_Byte
LDX	#3
LDY	#$19
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#8
LDY	#$1A
JSR	String_to_Screen_Buffer
LDA	#1
STA	Snd_BonusPts
STA	Sound_DataBlocks
STA	Sound_Tmp_Unused
JSR	Add_Life	; Adds one life	if player earned 200K points
JMP	End_Draw_Pts_Screen

DrawPtsScrn_CheckLives:
LDA	TotalEnmy_KilledBy1P
CMP	TotalEnmy_KilledBy2P
BCS	End_Draw_Pts_Screen
LDA	Player2_Lives
BEQ	End_Draw_Pts_Screen
LDA	#0		; Draw under IIP word BONUS! 1000PTS. If player	2 points count greater,	and he stayed alive
JSR	Num_To_NumString ; Converts value in A to NumString
LDX	#1
JSR	Add_Score	; Adds number from NumString to	player X's score
LDY	#HiScore_2P_String+1
LDX	#$17
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#9
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDY	#Num_String+1
LDX	#$14
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#$1A
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#>aBonus
STA	HighPtr_Byte
LDA	#<aBonus
STA	LowPtr_Byte
LDX	#$16
LDY	#$19
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#$1B
LDY	#$1A
JSR	String_to_Screen_Buffer
LDA	#1
STA	Snd_BonusPts	; Play bonus music
STA	Sound_DataBlocks
STA	Sound_Tmp_Unused
JSR	Add_Life	; Adds one life	if player earned 200K points

End_Draw_Pts_Screen:
LDX	#Enmy_KlledBy2P_Count+1
JSR	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
LDA	#0		; Start	of level selection screen loading
STA	PPU_REG1_Stts
STA	Char_Index_Base
STA	Tmp_CharIndexBase
LDA	#0
STA	BkgPal_Number
RTS
; End of function Draw_Pts_Screen



; Draws	the general score screen for all levels

Draw_Pts_Screen_Template:
JSR	NMI_Wait	; Waits	for NMI
LDA	#1
STA	Tmp_CharIndexBase
LDA	#$24 
STA	PPU_Addr_Ptr
LDA	#0
STA	Scroll_Byte
LDA	#%10
STA	PPU_REG1_Stts
LDA	#$30 
STA	Char_Index_Base	; Start	of digit graphics
LDA	#3
STA	BkgPal_Number
JSR	Screen_Off
JSR	Null_NT_Buffer
JSR	Fill_Attrib_Table ; Saves certain attributes to	NT_Buffer
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
LDA	#>aHikscore	; k=tire
STA	HighPtr_Byte
LDA	#<aHikscore	; k=tire
STA	LowPtr_Byte
LDX	#8
LDY	#3
JSR	String_to_Screen_Buffer
LDY	#HiScore_String+1
LDX	#$12
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#3
JSR	Save_Str_To_ScrBuffer ;	Output Hi-score
LDA	#>aStage
STA	HighPtr_Byte
LDA	#<aStage
STA	LowPtr_Byte
LDX	#$C
LDY	#5
JSR	String_to_Screen_Buffer
LDA	Level_Number
JSR	ByteTo_Num_String
LDY	#Num_String+1
LDX	#$E
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#5
JSR	Save_Str_To_ScrBuffer ;	Draw level number
JSR	NMI_Wait	; Waits	for NMI
LDA	#>aKplayer	
STA	HighPtr_Byte
LDA	#<aKplayer	
STA	LowPtr_Byte
LDX	#3
LDY	#7
JSR	String_to_Screen_Buffer
LDY	#HiScore_1P_String+1
LDX	#5
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#9
JSR	Save_Str_To_ScrBuffer ;	Draw first player points
LDA	#>Arrow_Left
STA	HighPtr_Byte
LDA	#<Arrow_Left
STA	LowPtr_Byte
LDX	#$E
LDY	#$C
JSR	String_to_Screen_Buffer	; Draw arrow on	left 4 times
LDA	#>Arrow_Left
STA	HighPtr_Byte
LDA	#<Arrow_Left
STA	LowPtr_Byte
LDX	#$E
LDY	#$F
JSR	String_to_Screen_Buffer
LDA	#>Arrow_Left
STA	HighPtr_Byte
LDA	#<Arrow_Left
STA	LowPtr_Byte
LDX	#$E
LDY	#$12
JSR	String_to_Screen_Buffer
LDA	#>Arrow_Left
STA	HighPtr_Byte
LDA	#<Arrow_Left
STA	LowPtr_Byte
LDX	#$E
LDY	#$15
JSR	String_to_Screen_Buffer
LDA	CursorPos
BEQ	Skip_ScndPlayerDraw ; If one player, don't draw right arrow and II-Player
JSR	NMI_Wait	; Waits	for NMI
LDA	#>a_kplayer	
STA	HighPtr_Byte
LDA	#<a_kplayer	
STA	LowPtr_Byte
LDX	#$15
LDY	#7
JSR	String_to_Screen_Buffer
LDY	#HiScore_2P_String+1
LDX	#$17
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#9
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#>Arrow_Right	; Used in points count
STA	HighPtr_Byte
LDA	#<Arrow_Right	; Used in points count
STA	LowPtr_Byte
LDX	#$11
LDY	#$C
JSR	String_to_Screen_Buffer
LDA	#>Arrow_Right	; Used in points count
STA	HighPtr_Byte
LDA	#<Arrow_Right	; Used in points count
STA	LowPtr_Byte
LDX	#$11
LDY	#$F
JSR	String_to_Screen_Buffer
LDA	#>Arrow_Right	; Used in points count
STA	HighPtr_Byte
LDA	#<Arrow_Right	; Used in points count
STA	LowPtr_Byte
LDX	#$11
LDY	#$12
JSR	String_to_Screen_Buffer
LDA	#>Arrow_Right	; Used in points count
STA	HighPtr_Byte
LDA	#<Arrow_Right	; Used in points count
STA	LowPtr_Byte
LDX	#$11
LDY	#$15
JSR	String_to_Screen_Buffer

Skip_ScndPlayerDraw:	; Draw PTS before outputting points for	each tank type
JSR	NMI_Wait
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#8
LDY	#$C
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#8
LDY	#$F
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#8
LDY	#$12
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#8
LDY	#$15
JSR	String_to_Screen_Buffer
LDA	CursorPos
BEQ	Skip_ScndPlayerPtsDraw ; If one	player,	don't draw PTS
JSR	NMI_Wait	; Waits	for NMI
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#$1A
LDY	#$C
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#$1A
LDY	#$F
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#$1A
LDY	#$12
JSR	String_to_Screen_Buffer
LDA	#>aPts
STA	HighPtr_Byte
LDA	#<aPts
STA	LowPtr_Byte
LDX	#$1A
LDY	#$15
JSR	String_to_Screen_Buffer

Skip_ScndPlayerPtsDraw:	; Draw Total and line
JSR	NMI_Wait
LDA	#>aLine		; Dash above 'TOTAL' in points count
STA	HighPtr_Byte
LDA	#<aLine		; Dash above 'TOTAL' in points count
STA	LowPtr_Byte
LDX	#$C
LDY	#$16
JSR	String_to_Screen_Buffer
LDA	#>aTotal
STA	HighPtr_Byte
LDA	#<aTotal
STA	LowPtr_Byte
LDX	#6
LDY	#$17
JSR	String_to_Screen_Buffer
RTS
; End of function Draw_Pts_Screen_Template



; Draws	a column of 4 enemy tanks

Draw_Tank_Column:
LDA	#2
STA	TSA_Pal		; Tanks	will be	on sprite palette 2
LDY	#$64 ;  Only Y and tank type will change (initial tile index in Pattern Table)
LDA	#$80 ;  1st enemy tank type
JSR	Draw_Spr_InColumn ; Draws a 16x16 sprite with fixed X coordinate
LDY	#$7C 
LDA	#$A0 ;  2nd enemy tank type
JSR	Draw_Spr_InColumn ; Draws a 16x16 sprite with fixed X coordinate
LDY	#$94 
LDA	#$C0 ;  3rd enemy tank type
JSR	Draw_Spr_InColumn ; Draws a 16x16 sprite with fixed X coordinate
LDY	#$AC 
LDA	#$E0 ;  4th enemy tank type
JSR	Draw_Spr_InColumn ; Draws a 16x16 sprite with fixed X coordinate
RTS
; End of function Draw_Tank_Column



; Saves	certain	attributes to NT_Buffer

Fill_Attrib_Table:
LDA	#$50 
STA	NT_Buffer+$3C0
STA	NT_Buffer+$3C1
STA	NT_Buffer+$3C2
STA	NT_Buffer+$3C3
STA	NT_Buffer+$3C8
STA	NT_Buffer+$3C9
STA	NT_Buffer+$3CA
STA	NT_Buffer+$3CD
STA	NT_Buffer+$3CE
STA	NT_Buffer+$3CF
LDA	#$A0
STA	NT_Buffer+$3C4
STA	NT_Buffer+$3C5
STA	NT_Buffer+$3C6
STA	NT_Buffer+$3C7
LDA	#$A
STA	NT_Buffer+$3D0
STA	NT_Buffer+$3D1
STA	NT_Buffer+$3D2
STA	NT_Buffer+$3D5
STA	NT_Buffer+$3D6
STA	NT_Buffer+$3D7
LDA	#5
STA	NT_Buffer+$3F0
STA	NT_Buffer+$3F1
STA	NT_Buffer+$3F2
STA	NT_Buffer+$3F5
STA	NT_Buffer+$3F6
STA	NT_Buffer+$3F7
RTS
; End of function Fill_Attrib_Table



; Draws	a 16x16	sprite with fixed X coordinate

Draw_Spr_InColumn:
STA	Spr_TileIndex
LDX	#$81
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
RTS
; End of function Draw_Spr_InColumn



; Adds one life	if player earned 200K points

Add_Life:
LDA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
CMP	#$80
BNE	End_Add_Life	; If HQ	destroyed, don't check points
LDA	AddLife_Flag	; <>0 -	player received	extra life
BNE	@_
LDA	HiScore_1P_String+2
CMP	#2
BCC	@_
INC	Player1_Lives
INC	AddLife_Flag	; <>0 -	player received	extra life
JMP	Play_SndAncillaryLife

@_:
LDA	CursorPos
BEQ	End_Add_Life	; If one player, don't check second's points
LDA	AddLife_Flag+1	; <>0 -	player received	extra life
BNE	End_Add_Life
LDA	HiScore_2P_String+2
CMP	#2
BCC	End_Add_Life
INC	Player2_Lives
INC	AddLife_Flag+1	; <>0 -	player received	extra life

Play_SndAncillaryLife:
LDA	#1
STA	Snd_Ancillary_Life1 ; Play sound
STA	Snd_Ancillary_Life2

End_Add_Life:
RTS
; End of function Add_Life




Null_Upper_NT:
JSR	Screen_Off
LDA	#3
STA	BkgPal_Number
LDA	#$1C
STA	PPU_Addr_Ptr
JSR	Null_NT_Buffer
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
RTS
; End of function Null_Upper_NT




Draw_TitleScreen:
JSR	Screen_Off
LDA	#$24 
STA	PPU_Addr_Ptr
JSR	Null_NT_Buffer
LDX	#$1A
STX	Block_X
LDY	#$2E 
STY	Block_Y
LDA	#>aBattle	; Load pointer to string 'BATTLE'
STA	HighStrPtr_Byte
LDA	#<aBattle
STA	LowStrPtr_Byte
JSR	Draw_BrickStr
LDX	#$3C 
STX	Block_X
LDY	#$56 
STY	Block_Y
LDA	#>aCity	; Load pointer to string 'CITY'
STA	HighStrPtr_Byte
LDA	#<aCity
STA	LowStrPtr_Byte
JSR	Draw_BrickStr
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	Set_PPU
LDA	#$30		; Digits in CHR	generator start	at address $30 (not ASCII)
STA	Char_Index_Base
LDA	#>aK		; Load pointer to string 'I-'
STA	HighPtr_Byte
LDA	#<aK		; For points count screen: 'I-'
STA	LowPtr_Byte
LDX	#2		; X coordinate of future message
LDY	#3		; Y coordinate of future message
JSR	String_to_Screen_Buffer
LDY	#$16
LDX	#4
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#3
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	#>aHik		; Load pointer to string 'HI-'
STA	HighPtr_Byte
LDA	#<aHik		; HI-
STA	LowPtr_Byte
LDX	#$B
LDY	#3
JSR	String_to_Screen_Buffer
LDY	#$3E 
LDX	#$E
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#3
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer
LDA	CursorPos
BEQ	@_
LDA	#>a_k		; If cursor at RESET wasn't at 1 player position, need to draw 2nd player data. (interesting that this is fair even for construction)
STA	HighPtr_Byte
LDA	#<a_k		; For points count screen: 'II-'
STA	LowPtr_Byte
LDX	#$15
LDY	#3
JSR	String_to_Screen_Buffer
LDY	#$1E
LDX	#$17
JSR	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string
LDY	#3
JSR	Save_Str_To_ScrBuffer ;	Saves a	string into the	string buffer

@_:
LDA	#0
STA	Char_Index_Base
JSR	NMI_Wait	; Draw lower part of title:
LDA	#>a1Player
STA	HighPtr_Byte
LDA	#<a1Player
STA	LowPtr_Byte
LDX	#$B
LDY	#$11
JSR	String_to_Screen_Buffer
LDA	#>a2Players
STA	HighPtr_Byte
LDA	#<a2Players
STA	LowPtr_Byte
LDX	#$B
LDY	#$13
JSR	String_to_Screen_Buffer
LDA	#>aConstruction
STA	HighPtr_Byte
LDA	#<aConstruction
STA	LowPtr_Byte
LDX	#$B
LDY	#$15
JSR	String_to_Screen_Buffer
JSR	NMI_Wait	; Waits	for NMI
LDA	#>aNAMCOT	; Part of tile map for NAMCOT message
STA	HighPtr_Byte
LDA	#<aNAMCOT	; Part of tile map for NAMCOT message
STA	LowPtr_Byte
LDX	#$B
LDY	#$17
JSR	String_to_Screen_Buffer
LDA	#>Copyrights	; By the way, at ROM start first digit not 1980	but 1981
STA	HighPtr_Byte
LDA	#<Copyrights	; By the way, at ROM start first digit not 1980	but 1981
STA	LowPtr_Byte
LDX	#4
LDY	#$19
JSR	String_to_Screen_Buffer
JSR	NMI_Wait	; Waits	for NMI
LDA	#>aAllRightsReserved
STA	HighPtr_Byte
LDA	#<aAllRightsReserved
STA	LowPtr_Byte
LDX	#6
LDY	#$1B
JSR	String_to_Screen_Buffer
RTS
; End of function Draw_TitleScreen



; Draws	a column of 4 enemy tanks X times (delay X frames)

DrawTankColumn_XTimes:
JSR	NMI_Wait	; Waits	for NMI
TXA
PHA
JSR	Draw_Tank_Column ; Draws a column of 4 enemy tanks
PLA
TAX
DEX
BNE	DrawTankColumn_XTimes ;	Draws a	column of 4 enemy tanks	X times	(delay X frames)
RTS
; End of function DrawTankColumn_XTimes

;Next follow all strings and everything	rendered using strings:
;
;
aWrittenBy:.BYTE "WRITTEN BY" ; Secret Message
.BYTE $FF
aNAMCOT:.BYTE "`abcdefgh" ; Part of tile map for NAMCOT message
.BYTE $FF
aBattle:.BYTE "BATTLE"
.BYTE $FF
aCity:.BYTE "CITY"
.BYTE $FF
aK:.BYTE $5E,$6B,$FF	; For points count screen: 'I-'
a_k:.BYTE $5F,$6B,$FF	; For points count screen: 'II-'
I_p:.BYTE $58,$13,$FF	; IP message directly above player lives
II_p:.BYTE $5A,$13,$FF	; IIP message directly above player lives
aHik:.BYTE "HIk"        ; HI-
.BYTE $FF
aHiscore:.BYTE "HISCORE" ; Outputs as brick message, if record
.BYTE $FF
aHikscore:.BYTE "HIkSCORE" ; k=tire
.BYTE $FF
a1Player:.BYTE "1 PLAYER"
.BYTE $FF
a2Players:.BYTE "2 PLAYERS"
.BYTE $FF
aKplayer:.BYTE "^kPLAYER" 
.BYTE $FF
a_kplayer:.BYTE "_kPLAYER" 
.BYTE $FF
aConstruction:.BYTE "CONSTRUCTION"
.BYTE $FF
Copyrights:.BYTE "@ 1980 1985 NAMCO LTDi" ; By the way, at ROM start first digit not 1980 but 1981
.BYTE $FF
aThisProgramWas:.BYTE "THIS PROGRAM WAS" ; Secret Message
.BYTE $FF
aAllRightsReserved:.BYTE "ALL RIGHTS RESERVED"
.BYTE $FF
aOpenkreach:.BYTE "OPENkREACH" ; Secret Message
.BYTE $FF
aDot:.BYTE $69,$FF	; Secret Message (.)
PlayerLives_Icon:.BYTE $14 ; Player life icon
.BYTE $FF
aGame:.BYTE "GAME"      ; Outputs as brick message on whole screen
.BYTE $FF
aOver:.BYTE "OVER"
.BYTE $FF
aWhoLovesNoriko:.BYTE "WHO LOVES NORIKO" ; Secret Message
.BYTE $FF
aPts:.BYTE "PTS"
.BYTE $FF
Reinforcement_Icons:.BYTE $6A,$6A,$FF ;	Compose	list of	remaining enemies
LevelFlag_Upper_Icons:.BYTE $6C,$FC,$FF	; Flag above level number in right part	of screen
LevelFlag_Lower_Icons:.BYTE $6D,$FD,$FF
Empty_Tile:.BYTE $11,$FF ; Replaces enemy icon when it spawns

;HQ (base) is rendered via strings
Normal_HQ_TSA:.BYTE   0,  0,  0,  0,  0,  0,$FF
NormalLine2:.BYTE   0, $F, $F, $F, $F,	0,$FF
NormalLine3:.BYTE   0, $F,$C8,$CA, $F,	0,$FF
Normalline4:.BYTE   0, $F,$C9,$CB, $F,	0,$FF
Armour_HQ_TSA_Line1:.BYTE   0,	0,  0,	0,  0,	0,$FF
Armour_HQ_TSA_Line2:.BYTE   0,$10,$10,$10,$10,	0,$FF
Armour_HQ_TSA_Line3:.BYTE   0,$10,$C8,$CA,$10,	0,$FF
Armour_HQ_TSA_Line4:.BYTE   0,$10,$C9,$CB,$10,	0,$FF

Naked_HQ_TSA_FirstLine:.BYTE $C8,$CA,$FF
Naked_HQ_TSA_SecndLine:.BYTE $C9,$CB,$FF
DestroyedHQ_TSA_Line1:.BYTE $CC,$CE,$FF
DestroyedHQ_TSA_Line2:.BYTE $CD,$CF,$FF
Arrow_Left:.BYTE $5B,$FF
Arrow_Right:.BYTE $5D,$FF ; Used in points count
aTotal:.BYTE "TOTAL"
.BYTE $FF
aLine:.BYTE $5C,$5C,$5C,$5C,$5C,$5C,$5C,$5C,$FF	; Dash above 'TOTAL' in points count
aBonus:.BYTE "BONUS"
.BYTE $15
.BYTE $FF
aStage:.BYTE "STAGE"
.BYTE $FF
TankKill_Pts:.BYTE $10,	$20, $30, $40 ;	Number of points for each killed enemy type
;Coordinate increment values for the GameOver message and the tank in Construction mode:
;4 bytes for X and Y each allow	scrolling in any direction
;in any	direction
;In the	case of	the tank, these	are the	four possible directions:
;up, left, down, right
;(Negative numbers cause scrolling in the opposite direction)
;Same arrays are located at addresses $E46C, $EA49
Coord_X_Increment:.BYTE	0, $FF,	0, 1
Coord_Y_Increment:.BYTE	$FF, 0,	1, 0
;
;Padding to round number:
.res $D400 - *, $FF



NMI:
PHA
TXA
PHA
TYA
PHA
PHP			; Standard NMI start
LDA	#0
STA	PPU_SPR_ADDR	; Initialization for writing to	zero address SPR OAM
LDA	#2
STA	SPR_DMA		; Sprite buffer	will be	at address $200
LDA	PPU_STATUS	; Reset	VBlank Occurance
JSR	Update_Screen	; Transfer from	Screen_Buffer to PPU memory
LDA	BkgPal_Number
BMI	Skip_PalLoad
JSR	Load_Bkg_Pal

Skip_PalLoad:
LDA	PPU_REG1_Stts
ORA	#%10110000	; Typical BC PPU configuration (Sprites	always 8x16 (width x height))
STA	PPU_CTRL_REG1	; PPU Control Register #1 (W)
LDA	#0		; Scrolling processing
STA	PPU_SCROLL_REG	; VRAM Address Register	#1 (W2)
LDA	Scroll_Byte
STA	PPU_SCROLL_REG	; VRAM Address Register	#1 (W2)
LDA	#%00011110	; Enable background and	sprites
STA	PPU_CTRL_REG2	; PPU Control Register #2 (W)
JSR	Read_Joypads
JSR	Spr_Invisible	; Outputs sprite Y-coordinates to $F0
JSR	Play_Sound	; Similar to Play in NSF format
INC	Frame_Counter
LDA	Frame_Counter
AND	#63		; 64 frames in one second?
BNE	End_Interrupt
INC	Seconds_Counter

End_Interrupt:
PLP
PLA
TAY
PLA
TAX
PLA
RTI
; End of function NMI



; RNG, result in A

Get_Random_A:
TXA
;RNG not based on distribution laws,
;so it produces	non-random numbers. Uses two
;bytes:	Random_Hi depends partly on seconds timer,
;Random_Lo main	byte
PHA			; Save X
LDA	Random_Lo
ASL	A
ASL	A
ASL	A
SEC
SBC	Random_Lo
CLC
ADC	Seconds_Counter
INC	Random_Hi
LDX	Random_Hi
ADC	Temp,X		; Random zero page cell	selected with arbitrary	value for more 'randomness'
STA	Random_Lo
PLA
TAX			; Retrieve X
LDA	Random_Lo
RTS
; End of function Get_Random_A




Set_PPU:
JSR	VBlank_Wait
LDA	#%10110000
STA	PPU_CTRL_REG1	; CHR generator	- second; sprites 8x16;	execute	NMI at VBlank
RTS
; End of function Set_PPU




Screen_Off:
JSR	NMI_Wait	; Waits	for NMI
LDA	#%00010000
STA	PPU_CTRL_REG1	; For background second	CHR assigned, and for sprites -	first
LDA	#%00000110
STA	PPU_CTRL_REG2	; Background and sprites disabled
RTS
; End of function Screen_Off




Null_NT_Buffer:
LDA	#0
TAX

@_:
STA	NT_Buffer,X
STA	NT_Buffer+$100,X
STA	NT_Buffer+$200,X
STA	NT_Buffer+$300,X
INX
BNE	@_
RTS
; End of function Null_NT_Buffer




Reset_ScreenStuff:
LDA	#0
STA	Char_Index_Base
STA	Tmp_CharIndexBase
STA	ScrBuffer_Pos
STA	SprBuffer_Position
STA	Pause_Flag	; If not zero, it's pause mode
LDA	#$FF
STA	BkgPal_Number
JSR	Load_Pals
LDA	#4		; Fill sprite buffer every 4 bytes
STA	Gap
LDA	#$20 
STA	Spr_Attrib
JSR	Null_NT_Buffer
JSR	Spr_Invisible	; Move all sprites off screen
LDX	#HiScore_1P_String
JSR	Null_8Bytes_String
LDX	#HiScore_2P_String
JSR	Null_8Bytes_String
JSR	StaffStr_Check	; 0=no StaffString line	in RAM;	1=StaffString line exists in RAM
BNE	HotBoot		; Clear	both tile maps
LDX	#HiScore_String
JSR	Null_8Bytes_String
LDA	#2
STA	HiScore_String+2 ; Write 20000 to HiScore
LDA	#0
STA	CursorPos	; Set cursor to	'1 player' message

HotBoot:		; Clear	both tile maps
LDA	#$1C
STA	PPU_Addr_Ptr	; 1c+04=20 (write to $2000 VRAM)[NT#1]
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
LDA	#$24 
STA	PPU_Addr_Ptr	; 24+4=28 (to 2800)[NT#2]
JSR	Store_NT_Buffer_InVRAM ; Resets	NT_Buffer contents to screen
JSR	StaffStr_Store	; Remembers that the game was already powered on
			; (in case of RESET reload)
JSR	Sound_Stop	; Stops	sound, enables channels	etc. (similar to Load in NSF format)
RTS
; End of function Reset_ScreenStuff



; Remembers that the game was already powered on
; (in case of RESET reload)

StaffStr_Store:
LDX	#$F

@_:
LDA	StaffString,X
STA	StaffString_RAM,X
DEX
BPL	@_
RTS
; End of function StaffStr_Store



; If this string is not	in RAM,	game starts for	the first time
; (powered by POWER button)

StaffStr_Check:
LDX	#$F

@_:
LDA	StaffString_RAM,X
CMP	StaffString,X
BNE	ColdBoot
DEX
BPL	@_
LDA	#1
RTS

ColdBoot:
LDA	#0
RTS
; End of function StaffStr_Check




Load_Pals:
JSR	VBlank_Wait
JSR	Spr_Pal_Load
LDA	#0		; 16-color Frame palette number
JSR	Load_Bkg_Pal
RTS
; End of function Load_Pals




Load_Bkg_Pal:
ASL	A
ASL	A
ASL	A
ASL	A		; A*10
TAX
LDY	#$10
LDA	#$3F ;  Prepare to write 16-color palette to Background palette area
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
LDA	#0
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)

@_:
LDA	PaletteFrame2,X
STA	PPU_DATA	; VRAM I/O Register (RW)
INX
DEY
BNE	@_
LDA	#$FF
STA	BkgPal_Number
LDA	#$3F 
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
LDA	#0
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
STA	PPU_ADDRESS	; Reset	PPU address?
RTS
; End of function Load_Bkg_Pal




Spr_Pal_Load:
LDX	#0
LDY	#$10
LDA	#$3F ;  Prepare to write 16 colors to sprite palette area
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
STY	PPU_ADDRESS	; VRAM Address Register	#2 (W2)

@_:
LDA	SpritePalette,X
STA	PPU_DATA	; VRAM I/O Register (RW)
INX
DEY
BNE	@_
RTS
; End of function Spr_Pal_Load

;Palettes:
SpritePalette:.BYTE  $F,$18,$27,$38, $F, $A,$1B,$3B, $F, $C,$10,$20, $F,  4,$16,$20
PaletteFrame2:.BYTE  $F,$17,  6,  0, $F,$3C,$10,$12, $F,$29,  9, $B, $F,  0,$10,$20
LevelPalette:.BYTE  $F,$17,  6,	 0, $F,$3C,$12,$12, $F,$29,  9,	$B, $F,	 0,$10,$20
PaletteFrame1:.BYTE  $F,$17,  6,  0, $F,$12,$3C,$12, $F,$29,  9, $B, $F,  0,$10,$20
TitleScrPalette:.BYTE  $F,$16,$16,$30, $F,$3C,$10,$16, $F,$29,	9,$27, $F,  0,$10,$20
LevelSelPalette:.BYTE  $F,$17,	6,  0, $F,$3C,$10,  0, $F,$29,	9,  0, $F,  0,$10,  0
.BYTE  $F, $F,	6,  0, $F,$3C,$10,  0, $F,$29,	9,  0, $F,  0,$10,  0
PaletteMisc1:.BYTE  $F,$12,  6,	 0, $F,$3C,$10,	 0, $F,$29,  9,	 0, $F,	 0,$10,	 0
.BYTE  $F,  0,	6,  0, $F,$3C,$10,  0, $F,$29,	9,  0, $F,  0,$10,  0
PaletteMisc2:.BYTE  $F,$30,  6,	 0, $F,$3C,$10,	 0, $F,$29,  9,	 0, $F,	 0,$10,	 0



VBlank_Wait:
@_:			; PPU Status Register (R)
LDA	PPU_STATUS
BPL	@_
RTS
; End of function VBlank_Wait




CoordTo_PPUaddress:
LDA	#0
STA	Temp		; Screen $20 tiles wide. High address byte in NT increases by 1, if from screen	start will be $100 tiles or 8 tile rows	(Y=8). Thus, high byte can be calculated by formula: (Y	div 8) or (Y shr 3). Then in high byte bit #2 is set (high byte	now not	less than 4): further, to high byte will be added $1c, so in result shouldn't get address less than $2000 (1st NT). Low byte in this case, can be calculated by formula: (X + Y*($20)) or (X + (Y shl 5)). Or, in other words, three low bits of Y should go to three high bits of X, which is implemented in this procedure. At input X and Y: tile coordinates on screen. At output A: (high byte - $1c); Y: low byte
TYA
LSR	A
ROR	Temp
LSR	A
ROR	Temp
LSR	A		; Y div	8
ROR	Temp
PHA
TXA
ORA	Temp		; (X + (Y shl 5))
TAY
PLA
ORA	#4		; Set second bit
RTS
; End of function CoordTo_PPUaddress



; Copies attributes from NT_Buffer to screen

AttribToScrBuffer:
JSR	TSA_Pal_Ops
LDX	ScrBuffer_Pos
LDA	#$23 
STA	Screen_Buffer,X
INX
TYA
CLC
ADC	#$C0 
STA	Screen_Buffer,X	; Will write to	PPU attributes
INX
LDA	NT_Buffer+$3C0,Y
STA	Screen_Buffer,X
INX
LDA	#$FF
STA	Screen_Buffer,X	; End of line
INX
STX	ScrBuffer_Pos
RTS
; End of function AttribToScrBuffer




TSA_Pal_Ops:
LDA	TSA_Pal
JSR	OR_Pal		; A := (A * 4) OR TSA_Pal
JSR	OR_Pal		; A := (A * 4) OR TSA_Pal
JSR	OR_Pal		; A := (A * 4) OR TSA_Pal
STA	CHR_Byte
TYA
AND	#2
BNE	@_
TXA
AND	#2
BEQ	@__
LDA	#$F3 
JMP	End_TSA_Pal_Ops

@__:
LDA	#$FC 
JMP	End_TSA_Pal_Ops

@_:
TXA
AND	#2
BEQ	@___
LDA	#$3F 
JMP	End_TSA_Pal_Ops

@___:
LDA	#$CF 
End_TSA_Pal_Ops:
STA	Tmp_Pal
TYA
ASL	A
AND	#$F8 
STA	Temp
TXA
LSR	A
LSR	A
CLC
ADC	Temp
TAY
LDA	Tmp_Pal
EOR	#$FF
AND	CHR_Byte
STA	CHR_Byte
LDA	NT_Buffer+$3C0,Y ; Write to attributes
AND	Tmp_Pal
ORA	CHR_Byte
STA	NT_Buffer+$3C0,Y
RTS
; End of function TSA_Pal_Ops



; A := (A * 4) OR TSA_Pal

OR_Pal:
ASL	A
ASL	A
ORA	TSA_Pal
RTS
; End of function OR_Pal




Read_Joypads:
LDX	#1
STX	JOYPAD_PORT1	; Joypad #1 (RW)
LDY	#0
STY	JOYPAD_PORT1	; Strobe

@__:
STY	Temp
LDY	#8		; 8 buttons

@_:			; First	poll second joystick, then first
LDA	JOYPAD_PORT1,X
AND	#3
CMP	#1
ROR	Temp
DEY
BNE	@_		; First	poll second joystick, then first
LDA	Joypad1_Buttons,X
EOR	#$FF
AND	Temp
STA	Joypad1_Differ,X
LDA	Temp
STA	Joypad1_Buttons,X
DEX
BPL	@__
RTS			; 1 = A; 2 = B;	4 = SELECT; 8 =	START; 10 = UP;	20 = DOWN; 40 =	LEFT; 80 = RIGHT
; End of function Read_Joypads




String_to_Screen_Buffer:
JSR	CoordTo_PPUaddress
STA	HighStrPtr_Byte
CLC
ADC	PPU_Addr_Ptr
LDX	ScrBuffer_Pos
STA	Screen_Buffer,X
INX
TYA
STA	Screen_Buffer,X	; First	save PPU address, where	write will be for this line
INX
STA	LowStrPtr_Byte
LDY	#0

@_:			; Load needed string from ROM
LDA	(LowPtr_Byte),Y
STA	Screen_Buffer,X
INX
CMP	#$FF
BEQ	@__
STA	(LowStrPtr_Byte),Y
INY
JMP	@_		; Load needed string from ROM

@__:
STX	ScrBuffer_Pos
RTS
; End of function String_to_Screen_Buffer



; Saves	a string into the string buffer

Save_Str_To_ScrBuffer:
JSR	CoordTo_PPUaddress
CLC
ADC	PPU_Addr_Ptr
LDX	ScrBuffer_Pos
STA	Screen_Buffer,X
INX
TYA
STA	Screen_Buffer,X	; First	save to	buffer PPU address (hi/lo)
INX
LDY	#0

@_:
LDA	(LowPtr_Byte),Y
BMI	@__
CLC
ADC	Char_Index_Base

@__:
STA	Screen_Buffer,X
INX
CMP	#$FF		; Dump to buffer, until	end of line appears: $FF
BEQ	@___		; Save position	in buffer and exit
INY
JMP	@_

@___:			; Save position	in buffer and exit
STX	ScrBuffer_Pos
RTS
; End of function Save_Str_To_ScrBuffer



; Outputs X and	Y tile coordinates

GetCoord_InTiles:
JSR	XnY_div_8	; Divide Y and X by 8
; End of function GetCoord_InTiles




CoordsToRAMPos:
JSR	CoordTo_PPUaddress
STA	HighPtr_Byte
STY	LowPtr_Byte
LDY	#0
RTS
; End of function CoordsToRAMPos



; Divide Y and X by 8

XnY_div_8:
TYA
;Usually from pixel coordinates
;convert to tile coordinates
LSR	A
LSR	A
LSR	A
TAY
TXA
LSR	A
LSR	A
LSR	A
TAX
RTS
; End of function XnY_div_8



; Converts SPR_XY to tiles

Get_SprCoord_InTiles:
STX	Spr_X
STY	Spr_Y
JSR	GetCoord_InTiles ; Outputs X and Y tile	coordinates
; End of function Get_SprCoord_InTiles



; Transforms Temp depending on Spr_Coord

Temp_Coord_shl:
LDA	#1
STA	Temp
LDA	Spr_Y
AND	#4
BEQ	@_
ASL	Temp
ASL	Temp

@_:
LDA	Spr_X
AND	#4
BEQ	@__
ASL	Temp

@__:
RTS
; End of function Temp_Coord_shl



; Returns zero if tile is zero

Check_Object:
LDA	Temp
ORA	#$F0 
AND	(LowPtr_Byte),Y
RTS
; End of function Check_Object



; Draws	correct	hole in	brick wall

Draw_Destroyed_Brick:
LDA	Temp
EOR	#$FF
AND	(LowPtr_Byte),Y
JSR	Draw_Tile
RTS
; End of function Draw_Destroyed_Brick




NT_Buffer_Process_XOR:
LDA	(LowPtr_Byte),Y
AND	#%11110000
BNE	@_
LDA	Temp
EOR	#$FF
AND	(LowPtr_Byte),Y
STA	(LowPtr_Byte),Y

@_:
RTS
; End of function NT_Buffer_Process_XOR



; This is never	executed

DrawPtrTile:
LDA	Temp		; This is never	used
ORA	(LowPtr_Byte),Y
JSR	Draw_Tile
RTS
; End of function DrawPtrTile




NT_Buffer_Process_OR:
LDA	(LowPtr_Byte),Y
AND	#%11110000
BNE	@__
LDA	Temp
ORA	(LowPtr_Byte),Y
STA	(LowPtr_Byte),Y

@__:
RTS
; End of function NT_Buffer_Process_OR




Save_to_VRAM:
LDA	HighPtr_Byte
CLC
ADC	PPU_Addr_Ptr
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
LDA	LowPtr_Byte
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
LDA	(LowPtr_Byte),Y	; Thus,	RAM array is output to Name Table, at this time	entire operational memory space	$400-$7FF filled only with Battle City brick message tile map
STA	PPU_DATA	; Used for title output
RTS
; End of function Save_to_VRAM




Draw_Tile:
STA	(LowPtr_Byte),Y
STX	Spr_X
LDX	ScrBuffer_Pos
LDA	HighPtr_Byte
CLC
ADC	#$1C
STA	Screen_Buffer,X
INX
LDA	LowPtr_Byte
STA	Screen_Buffer,X
INX
LDA	(LowPtr_Byte),Y
STA	Screen_Buffer,X
INX
LDA	#$FF
STA	Screen_Buffer,X
INX
STX	ScrBuffer_Pos
LDX	Spr_X
RTS
; End of function Draw_Tile




Inc_Ptr_on_A:
CLC
ADC	LowPtr_Byte
STA	LowPtr_Byte
BCC	@_
INC	HighPtr_Byte

@_:
RTS
; End of function Inc_Ptr_on_A



; Resets NT_Buffer contents to screen

Store_NT_Buffer_InVRAM:
LDA	#0
STA	LowPtr_Byte
TAY
LDA	#4		; Tile map area	in RAM starts from $400
STA	HighPtr_Byte

@_:
JSR	Save_to_VRAM
LDA	#1
JSR	Inc_Ptr_on_A
LDA	HighPtr_Byte
CMP	#8		; Didn't we go beyond $400-$7FF area?
BNE	@_
RTS
; End of function Store_NT_Buffer_InVRAM




Draw_GrayFrame:
LDX	#0
LDA	#$11		; $11 -	gray tile in Pattern Table (gray frame)

Fill_NTBuffer:
STA	NT_Buffer,X
STA	NT_Buffer+$100,X
STA	NT_Buffer+$200,X
STA	NT_Buffer+$300,X
INX
BNE	Fill_NTBuffer
LDA	#0		; Whole	screen uses 0 palette.
LDX	#$C0		; Last $40 Name	Table bytes given for attributes

Fill_NTAttribBuffer:
STA	NT_Buffer+$300,X
INX
BNE	Fill_NTAttribBuffer
LDX	Block_X
LDY	Block_Y
JSR	CoordTo_PPUaddress
STA	HighPtr_Byte
STY	LowPtr_Byte	; Start	drawing	black play field from frame border, not	screen.

Draw_BlackRow:
LDY	Counter2
DEY

@__:			; Black	empty play field tile
LDA	#0
STA	(LowPtr_Byte),Y
DEY			; Fill field with black	tile from right	to left
BPL	@__		; Black	empty play field tile
DEC	Counter
BEQ	@_
LDA	#$20 ;  Move to next tile row
JSR	Inc_Ptr_on_A
JMP	Draw_BlackRow

@_:
RTS
; End of function Draw_GrayFrame




Draw_TSABlock:
PHA
STA	Temp
JSR	XnY_div_8	; Divide Y and X by 8
STX	Spr_X
STY	Spr_Y
LDY	Temp
LDA	TSABlock_PalNumber,Y
STA	TSA_Pal
LDY	Spr_Y
JSR	AttribToScrBuffer ; Copies attributes from NT_Buffer to	screen
LDA	Spr_Y
AND	#$FE
TAY
LDA	Spr_X
AND	#$FE 
TAX
JSR	CoordsToRAMPos
PLA
ASL	A
ASL	A		; Multiply by 4	(number	of tiles in one	block)
TAX
LDA	TSA_data_start,X
INX
JSR	Draw_Tile
LDA	#1		; Move to tile on right
JSR	Inc_Ptr_on_A
LDA	TSA_data_start,X
INX
JSR	Draw_Tile
LDA	#$1F		; One Name Table row size is $20 tiles,	i.e. move to row below and tile	on left
JSR	Inc_Ptr_on_A
LDA	TSA_data_start,X
INX
JSR	Draw_Tile
LDA	#1		; Move to tile on right
JSR	Inc_Ptr_on_A
LDA	TSA_data_start,X
INX
JSR	Draw_Tile
RTS
; End of function Draw_TSABlock




Draw_Char:
STX	BrickChar_X
TAX
TYA
CLC
ADC	#$20 
STA	BrickChar_Y
LDA	#0
STA	LowPtr_Byte	; Clear	pointer	low byte
LDA	#$10
STA	HighPtr_Byte	; Set high byte, so further reading is from second CHR generator (which	is set for background)

Add_10:			; Multiply ASCII letter	code by	$10
DEX
BMI	@_
LDA	#$10
JSR	Inc_Ptr_on_A
JMP	Add_10		; After	finishing this procedure, conditional jump to Ptr_Byte will be letter code in ASCII*$10+$1000; for example, for	A=$41: $1410

@_:
LDA	HighPtr_Byte
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
LDA	LowPtr_Byte
STA	PPU_ADDRESS	; Setting pointer to read from second CHR
LDA	PPU_DATA	; First	PPU read is 'illegal'
LDA	#8
STA	Counter

Read_CHRByte:		; VRAM I/O Register (RW)
LDA	PPU_DATA
PHA
DEC	Counter
BNE	Read_CHRByte	; Read all eight bytes from Pattern Table area,	which corresponds to dumping individual	letter graphics	in 1bpp	format
LDA	#8
STA	Counter		; 8 times will pull graphics from stack

NextByte:
PLA
STA	CHR_Byte
LDA	#$80 
STA	Mask_CHR_Byte

Next_Bit:		; Initially in $005D always $1A
LDX	BrickChar_X
LDY	BrickChar_Y	; Initially in $005e always $2e+$20=$4E
JSR	Get_SprCoord_InTiles ; Converts	SPR_XY to tiles
LDA	CHR_Byte
AND	Mask_CHR_Byte
BEQ	Empty_Pixel	; This pixel is	black
JSR	NT_Buffer_Process_OR
JMP	pixelProcessed

Empty_Pixel:		; This pixel is	black
JSR	NT_Buffer_Process_XOR

pixelProcessed:
LDA	BrickChar_X
CLC
ADC	#4
STA	BrickChar_X
LSR	Mask_CHR_Byte	; Move to next bit
BCC	Next_Bit	; Initially in $005D always $1A
LDA	BrickChar_X
SEC
SBC	#$20 
STA	BrickChar_X
LDA	BrickChar_Y
SEC
SBC	#4
STA	BrickChar_Y
DEC	Counter
BNE	NextByte
RTS
; End of function Draw_Char




Draw_BrickStr:
LDY	#0
STY	String_Position

New_Char:		; Strings are loading
LDA	(LowStrPtr_Byte),Y
CMP	#$FF
BEQ	EOS
INY
STY	String_Position
LDX	Block_X
LDY	Block_Y
CLC
ADC	Char_Index_Base
JSR	Draw_Char
LDA	Block_X
CLC
ADC	#$20 
STA	Block_X
LDY	String_Position
JMP	New_Char	; Strings are loading

EOS:
RTS
; End of function Draw_BrickStr



; Waits	for NMI

NMI_Wait:
LDA	Frame_Counter

@_:
CMP	Frame_Counter
BEQ	@_
RTS
; End of function NMI_Wait



; Transfer from	Screen_Buffer to PPU memory

Update_Screen:
LDX	ScrBuffer_Pos
LDA	#0
STA	Screen_Buffer,X
TAX

@_:			; Reached end of line buffer?
CPX	ScrBuffer_Pos
BEQ	Update_Screen_End
LDA	Screen_Buffer,X
INX
STA	PPU_ADDRESS	; VRAM Address Register	#2 (W2)
LDA	Screen_Buffer,X
INX
STA	PPU_ADDRESS	; At start of each line	in Screen_Buffer stand hi/lo address, where write will be

@__:
LDA	Screen_Buffer,X
INX
CMP	#$FF		; Check	for end	of line
BNE	@___		; Direct write to PPU memory
LDA	Screen_Buffer,X
CMP	#$FF
BNE	@_		; Reached end of line buffer?
LDA	$17F,X

@___:			; Direct write to PPU memory
STA	PPU_DATA
JMP	@__

Update_Screen_End:
LDA	#0
STA	ScrBuffer_Pos
RTS
; End of function Update_Screen



; Sets pointer to first	non-zero element of string

PtrToNonzeroStrElem:
LDA	0,Y
BNE	@_
INY
INX
JMP	PtrToNonzeroStrElem ; Sets pointer to first non-zero element of	string

@_:
CMP	#$FF
BNE	@___
LDA	Tmp_CharIndexBase
BNE	@__
DEX
DEY

@__:
DEX
DEY

@___:
LDA	#0
STA	HighPtr_Byte	; Lines	are located in zero page boundaries - high byte	always equals 0
STY	LowPtr_Byte	; Now pointer addresses	first non-zero line element
RTS
; End of function PtrToNonzeroStrElem



; Displays high-score digit

Draw_RecordDigit:
LDA	#$10
STA	Block_X
LDA	#$64 
STA	Block_Y
LDA	#$30 ;  Start of digit graphics
STA	Char_Index_Base
LDY	#HiScore_String

@_:
LDA	0,Y
BNE	@__
INY
LDA	Block_X
CLC
ADC	#$20 ;  $20 tiles in one line
STA	Block_X
JMP	@_

@__:
LDA	#0
STA	HighStrPtr_Byte
STY	LowStrPtr_Byte
JSR	Draw_BrickStr
LDA	#0
STA	Char_Index_Base
RTS
; End of function Draw_RecordDigit



; On exit A=$FF, meaning record	exists

Update_HiScore:
LDX	#0
LDY	#0

@_:
LDA	HiScore_1P_String,X
CMP	HiScore_String,X
BNE	@hiscoreFinished
INX
CPX	#7
BEQ	@continueProcess
JMP	@_

@hiscoreFinished:
BMI	@continueProcess
LDX	#0		; Didn't execute

@fillLoop:
LDA	HiScore_1P_String,X
STA	HiScore_String,X
INX
CPX	#7
BNE	@fillLoop
LDY	#1

@continueProcess:
LDX	#0

@loop_2:
LDA	HiScore_2P_String,X
CMP	HiScore_String,X
BNE	@continueProcess_2
INX
CPX	#7
BEQ	@exit
JMP	@loop_2

@continueProcess_2:
BMI	@exit
LDX	#0		; Didn't execute

@fillLoop_2:
LDA	HiScore_2P_String,X
STA	HiScore_String,X
INX
CPX	#7
BNE	@fillLoop_2
LDY	#$FF

@exit:
RTS
; End of function Update_HiScore



; Adds number from NumString to	player X's score

Add_Score:
TXA
ASL	A
ASL	A
ASL	A		; Multiply by 8	(line length)
CLC
ADC	#6
TAX
LDY	#6
CLC

@_:
LDA	Num_String,Y
ADC	HiScore_1P_String,X
CMP	#$A		; If > 10, then	move to	next digit
BMI	@__
SEC
SBC	#$A
SEC
JMP	@___

@__:
CLC

@___:
STA	HiScore_1P_String,X
DEX
DEY
BPL	@_
RTS
; End of function Add_Score



; Converts value in A to NumString

Num_To_NumString:
STA	Temp
LDX	#Num_String
JSR	Null_8Bytes_String
LDA	Temp
BEQ	@_		; If 0 is passed, set 1000 points
AND	#$F
STA	Num_String+5
LDA	Temp
LSR	A
LSR	A
LSR	A
LSR	A
STA	Num_String+4
RTS

@_:			; If 0 is passed, set 1000 points
LDA	#1
STA	Num_String+3	; Move to next digit
RTS
; End of function Num_To_NumString




Null_8Bytes_String:
LDA	#0
STA	0,X
STA	1,X
STA	2,X
STA	3,X
STA	4,X
STA	5,X
STA	6,X
LDA	#$FF
STA	7,X
RTS
; End of function Null_8Bytes_String




ByteTo_Num_String:
STA	Temp
LDX	#Num_String
JSR	Null_8Bytes_String
LDA	Temp

Check_Max:		; Numbers stored in decimal system - one digit 0-9. If number >= 10, then second digit appears.
CMP	#10
BCC	@exit
SEC
SBC	#10
INC	Num_String+5
JMP	Check_Max	; Numbers stored in decimal system - one digit 0-9. If number >= 10, then second digit appears.

@exit:
STA	Num_String+6
RTS
; End of function ByteTo_Num_String



; Resets one 8x16 sprite into sprite buffer

SaveSprTo_SprBuffer:
TXA
;In X and Y are	coordinates of the output sprite
STA	Spr_X
CLC
ADC	#3
TAX
TYA
SEC
SBC	#8
STA	Spr_Y
JSR	GetCoord_InTiles ; Convert from	pixel coordinates to tile coordinates
LDA	(LowPtr_Byte),Y
CMP	#$22 ;  Check for tank sprite intersecting forest: $22 in Pattern Table - forest tile. In sprite attribute in this case bit p = Background Priority must be set to 1
BNE	Skip_Attrib
LDA	TSA_Pal
ORA	Spr_Attrib
STA	TSA_Pal		; Add to palettes and attributes

Skip_Attrib:
LDX	SprBuffer_Position
LDA	Spr_Y
STA	SprBuffer,X
LDA	Spr_TileIndex
STA	SprBuffer+1,X
LDA	TSA_Pal
STA	SprBuffer+2,X
LDA	Spr_X
STA	SprBuffer+3,X
TXA
CLC
ADC	Gap		; Move to next sprite
STA	SprBuffer_Position
RTS
; End of function SaveSprTo_SprBuffer



; Resets 8x16 sprite with offset in A to SprBuffer

Indexed_SaveSpr:
ASL	A
CLC
ADC	Spr_TileIndex
STA	Spr_TileIndex
TXA
SEC
SBC	#5
TAX
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
RTS
; End of function Indexed_SaveSpr



; Spr_TileIndex	+ (A * 8)

Spr_TileIndex_Add:
ASL	A
ASL	A
ASL	A
CLC
ADC	Spr_TileIndex
STA	Spr_TileIndex
; End of function Spr_TileIndex_Add



; Resets 16x16 sprite into sprite buffer (X,Y coords)

Draw_WholeSpr:
STX	Temp_X
STY	Temp_Y
TXA
SEC
SBC	#8		; Move one tile	left
TAX
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
INC	Spr_TileIndex
INC	Spr_TileIndex	; In Pattern Table sprite tiles	stored in Raw Interleaved format: 13 24. This is due to	PPU working in tile mode, size 8x16. In	ROM between adjacent tiles in line lies	one more tile -	so increase index by 2
LDX	Temp_X		; Restore X - move to tile on right
LDY	Temp_Y
JSR	SaveSprTo_SprBuffer ; Resets one 8x16 sprite into sprite buffer
RTS
; End of function Draw_WholeSpr



; Outputs sprite Y-coordinates to $F0

Spr_Invisible:
LDX	SprBuffer_Position
LDA	Gap
EOR	#$FF
CLC
ADC	#1		; Gap := -Gap
STA	Gap

@_:
TXA
CLC
ADC	Gap		; Start	filling	from end
TAX
LDA	#$F0 
STA	SprBuffer,X
CPX	#4
BNE	@_
STX	SprBuffer_Position
RTS
; End of function Spr_Invisible



; If >0	returns	$1; if <0 returns $FF

Relation_To_Byte:
BEQ	End_RelationToByte
BCS	@_
LDA	#$FF
JMP	End_RelationToByte

@_:
LDA	#1

End_RelationToByte:
RTS
; End of function Relation_To_Byte

TSABlock_PalNumber:.BYTE 0, 0, 0, 0, 0,	3, 3, 3, 3, 3, 1, 2
.BYTE 3, 0, 0, 0
;Palettes for each TSA block (total 16)
;00 - brick color
;01 - water color
;02 - forest color
;03 - armor color
;
TSA_data_start:.BYTE   0, $F,  0, $F
.BYTE	0,  0, $F, $F
.BYTE  $F,  0, $F,  0
.BYTE  $F, $F,	0,  0
.BYTE  $F, $F, $F, $F
.BYTE $20,$10,$20,$10
.BYTE $20,$20,$10,$10
.BYTE $10,$20,$10,$20
.BYTE $10,$10,$20,$20
.BYTE $10,$10,$10,$10
.BYTE $12,$12,$12,$12
.BYTE $22,$22,$22,$22
.BYTE $21,$21,$21,$21
.BYTE	0,  0,	0,  0
.BYTE	0,  0,	0,  0
.BYTE	0,  0,	0,  0
;Contains tile indexes for each	TSA block.
;For example, the ice block ($0C) contains all 4
;tiles with indexes $21	(tile with this	index in
;Pattern Table is the ice tile)
;
;Numbering:
;1 2
;3 4
;
;16 possible TSA blocks. Last three TSA	blocks are empty ($0D $0F)



; Plays	and stops movement sound when needed

Play_Snd_Move:
LDA	Snd_Move
BEQ	No_MoveSound	; First	player
LDX	#0		; First	player
JSR	Detect_Motion	; If tank must move, returns 1
BNE	End_Play_Snd_Move
LDX	#1		; Second player
JSR	Detect_Motion	; If tank must move, returns 1
BNE	End_Play_Snd_Move
LDA	#0
STA	Snd_Move	; Mute movement	sound
RTS

No_MoveSound:		; First	player
LDX	#0
JSR	Detect_Motion	; If tank must move, returns 1
BNE	@_
LDX	#1		; Second player
JSR	Detect_Motion	; If tank must move, returns 1
BEQ	End_Play_Snd_Move

@_:
LDA	#1
STA	Snd_Move	; Play movement	sound

End_Play_Snd_Move:
RTS
; End of function Play_Snd_Move



; If tank must move, returns 1

Detect_Motion:
LDA	Joypad1_Buttons,X
AND	#$F0 
BEQ	End_Detect_Motion ; If direction keys not pressed, return zero
LDA	Tank_Status,X
BEQ	End_Detect_Motion ; If no tank,	return zero
LDA	#1
RTS

End_Detect_Motion:
LDA	#0
RTS
; End of function Detect_Motion




Respawn_Handle:
LDA	Respawn_Timer	; Time until next respawn
BEQ	@_		; If next respawn time hasn't come, exit
DEC	Respawn_Timer	; Time until next respawn
RTS

@_:			; Number of enemies in reserve
LDA	Enemy_Reinforce_Count
BEQ	End_Respawn_Handle ; If	no enemies in reserve, exit
LDA	TanksOnScreen	; Maximum number of all	tanks on screen
STA	Counter

nextPlayer:
LDX	Counter
LDA	Tank_Status,X
BNE	__		; Draw respawns	for tanks that aren't on screen anymore
LDA	Respawn_Delay	; Delay	between	enemy respawns
STA	Respawn_Timer	; Restore timer
JSR	Make_Respawn
DEC	Enemy_Reinforce_Count ;	Number of enemies in reserve
LDA	Enemy_Reinforce_Count ;	Number of enemies in reserve
JSR	Draw_EmptyTile	; Draws	an empty tile in the enemy stock column	when they exit
RTS

__:
DEC	Counter
LDA	Counter
CMP	#1		; Don't process both players
BNE	nextPlayer

End_Respawn_Handle:
RTS
; End of function Respawn_Handle



; Performs sliding if tank moves on ice

Ice_Move:
LDA	Frame_Counter
AND	#1
BNE	@_		; Process only players
LDA	Frame_Counter
AND	#3
BNE	End_Ice_Move	; Logic	not processing every 4th frame:	i.e. if	frame number 2,	4, 10, 14, 18

@_:			; Process only players
LDX	#1

@loop:
LDA	Tank_Status,X
BPL	@nextTank	; If tank exploded, move to next
CMP	#$E0 
BCS	@nextTank	; If tank spawning, move to next
LDA	Player_Blink_Timer,X ; Friendly	fire timer
BEQ	@____
DEC	Player_Blink_Timer,X ; Friendly	fire timer
JMP	@usual_Tank

@____:
LDA	Player_Ice_Status,X
BPL	@___		; Either tank not on ice, or it	finished sliding
AND	#$10
BNE	@usual_Tank

@___:			; Either tank not on ice, or it	finished sliding
LDA	Joypad1_Buttons,X
JSR	Button_To_DirectionIndex ; $FF = no control buttons pressed
STA	Temp
BPL	@iceStatus

@usual_Tank:
LDA	#$80 
JSR	Rise_TankStatus_Bit ; Tank_Status OR A
LDA	#8
ORA	Tank_Status,X
STA	Tank_Status,X
JMP	@nextTank	; Move to next tank

@iceStatus:
LDA	Player_Ice_Status,X
BPL	@_____
AND	#$1F
BNE	@_____		; If slide timer hasn't finished, don't restore it
LDA	#$9C		; $1c frames will slide	tank
STA	Player_Ice_Status,X
LDA	#1
STA	Snd_Ice		; Play sliding sound

@_____:
LDA	Tank_Status,X
AND	#3
CMP	Temp
BEQ	@skip
EOR	#2
CMP	Temp
BEQ	@skip
LDA	Tank_X,X
CLC
ADC	#4
AND	#$F8 
STA	Tank_X,X
LDA	Tank_Y,X
CLC
ADC	#4
AND	#$F8 
STA	Tank_Y,X

@skip:
LDA	Temp
ORA	#$A0
STA	Tank_Status,X

@nextTank:		; Move to next tank
DEX
BPL	@loop

End_Ice_Move:
RTS
; End of function Ice_Move



; Freezes enemies if needed (movement processing)

Motion_Handle:
LDA	#7
STA	Counter		; Total	8 tanks	possible
LDA	EnemyFreeze_Timer
BEQ	Skip_TimerOps
LDA	Frame_Counter
AND	#63		; Every	second decrease	freeze timer
BNE	Skip_TimerOps
DEC	EnemyFreeze_Timer

Skip_TimerOps:
LDX	Counter
CPX	#2
BCS	Enemy		; If > 2, this is enemy
LDA	Frame_Counter
AND	#1
BNE	JumpToStatusHandle
LDA	Frame_Counter
AND	#3
BNE	Motion_Handle_Next ; Process statuses on specific frames
JMP	JumpToStatusHandle

Enemy:
LDA	EnemyFreeze_Timer
BEQ	@_
LDA	Tank_Status,X
BPL	@_
CMP	#$E0 
BCC	Motion_Handle_Next

@_:
LDA	Tank_Type,X
AND	#$F0 
CMP	#$A0		; Enemy	#2 status processed 2 times more often,	so it moves faster
BEQ	JumpToStatusHandle
LDA	Counter
EOR	Frame_Counter
AND	#1
BEQ	Motion_Handle_Next

JumpToStatusHandle:	; Executes jumptable commands depending	on status
JSR	Status_Core

Motion_Handle_Next:
DEC	Counter
BPL	Skip_TimerOps
RTS
; End of function Motion_Handle



; Executes jumptable commands depending	on status

Status_Core:
LDA	Tank_Status,X
LSR	A
LSR	A
LSR	A
AND	#%11111110
TAY
LDA	TankStatus_JumpTable,Y
STA	LowPtr_Byte
LDA	TankStatus_JumpTable+1,Y
STA	HighPtr_Byte
JMP	(LowPtr_Byte)
; End of function Status_Core




Misc_Status_Handle:
CPX	#2		; Processes ice	statuses, track	position, etc.
BCS	LoadStts_Misc_Status_Handle
LDA	Player_Ice_Status,X
BPL	LoadStts_Misc_Status_Handle
AND	#$7F 
BEQ	LoadStts_Misc_Status_Handle
DEC	Player_Ice_Status,X
LDA	Track_Pos,X
EOR	#4
STA	Track_Pos,X
JMP	Check_Obj

LoadStts_Misc_Status_Handle:
LDA	Tank_Status,X
SEC
SBC	#4
STA	Tank_Status,X
AND	#$C
BNE	End_Misc_Status_Handle
LDA	#Tank_Status
JSR	Rise_TankStatus_Bit ; Tank_Status OR A

End_Misc_Status_Handle:
RTS

Check_TileReach:	; Enemy	will move until	meets obstacle
CPX	#2
BCC	Check_Obj
LDA	Tank_X,X
AND	#7
BNE	Check_Obj
LDA	Tank_Y,X
AND	#7
BNE	Check_Obj
JSR	Get_Random_A	; RNG, result in A
AND	#$F
BNE	Check_Obj
JSR	Get_RandomAim	; Sets target for enemy	tank
RTS

Check_Obj:
LDA	Tank_Status,X
AND	#3
TAY
LDA	Bullet_Coord_Y_Increment_1,Y
ASL	A
ASL	A
ASL	A
STA	Tmp_Status2
LDA	Bullet_Coord_Y_Increment_1,Y
CLC
ADC	Tank_Y,X
STA	Block_Y
LDA	Bullet_Coord_X_Increment_1,Y
ASL	A
ASL	A
ASL	A
STA	Tmp_Status1
LDA	Bullet_Coord_X_Increment_1,Y
CLC
ADC	Tank_X,X
STA	Block_X
CLC
ADC	Tmp_Status1
CLC
ADC	Tmp_Status2
JSR	Compare_Block_X	; Compares A with BlockX, subtracts 1 if greater
TAX
LDA	Block_Y
CLC
ADC	Tmp_Status1
CLC
ADC	Tmp_Status2
JSR	Compare_Block_Y	; Compares A with BlockY, subtracts 1 if greater
TAY
JSR	GetCoord_InTiles ; Outputs X and Y tile	coordinates
LDA	(LowPtr_Byte),Y
BMI	GetRnd_CheckObj
BEQ	CheckX_Check_Obj
CMP	#$20 
BCC	GetRnd_CheckObj

CheckX_Check_Obj:
LDA	Block_X
CLC
ADC	Tmp_Status1
SEC
SBC	Tmp_Status2
JSR	Compare_Block_X	; Compares A with BlockX, subtracts 1 if greater
TAX
LDA	Block_Y
CLC
ADC	Tmp_Status2
SEC
SBC	Tmp_Status1
JSR	Compare_Block_Y	; Compares A with BlockY, subtracts 1 if greater
TAY
JSR	GetCoord_InTiles ; Outputs X and Y tile	coordinates
LDA	(LowPtr_Byte),Y
BMI	GetRnd_CheckObj
BEQ	SaveCoord_Check_Obj
CMP	#$20 
BCC	GetRnd_CheckObj

SaveCoord_Check_Obj:
LDX	Counter
LDA	Block_X
STA	Tank_X,X
LDA	Block_Y
STA	Tank_Y,X
JMP	TrackHandle_CheckObj

GetRnd_CheckObj:
LDX	Counter
CPX	#2
BCC	TrackHandle_CheckObj
JSR	Get_Random_A	; RNG, result in A
AND	#3
BEQ	CheckTile_Check_Obj
LDA	#$80 
JSR	Rise_TankStatus_Bit ; Tank_Status OR A
LDA	#8
ORA	Tank_Status,X
STA	Tank_Status,X

TrackHandle_CheckObj:
LDA	Track_Pos,X
EOR	#4
STA	Track_Pos,X
RTS

CheckTile_Check_Obj:
LDA	Tank_X,X
AND	#7
BNE	Change_Direction_Check_Obj
LDA	Tank_Y,X
AND	#7
BNE	Change_Direction_Check_Obj
LDA	#$90 
JSR	Rise_TankStatus_Bit ; Tank_Status OR A

Change_Direction_Check_Obj:
LDA	Tank_Status,X
EOR	#2
STA	Tank_Status,X
RTS
; End of function Misc_Status_Handle




Get_RandomStatus:
JSR	Get_Random_A	; Basically, gets random status
AND	#1
BEQ	End_Get_RandomStatus
JSR	Get_Random_A	; RNG, result in A
AND	#1
BEQ	Sbc_Get_RandomStatus
LDA	Tank_Status,X
CLC
ADC	#1		; Change direction to greater
JMP	Save_Get_RandomStatus ;	Extract	direction and save it to status

Sbc_Get_RandomStatus:
LDA	Tank_Status,X
SEC
SBC	#1		; Change direction to lesser

Save_Get_RandomStatus:	; Extract direction and	save it	to status
AND	#3
ORA	#Tank_Status
STA	Tank_Status,X
RTS

End_Get_RandomStatus:	; Sets target for enemy	tank
JSR	Get_RandomAim
RTS
; End of function Get_RandomStatus



; Compares A with BlockX, subtracts 1 if greater

Compare_Block_X:
CMP	Block_X
BCC	@_
SEC
SBC	#1

@_:
RTS
; End of function Compare_Block_X



; Compares A with BlockY, subtracts 1 if greater

Compare_Block_Y:
CMP	Block_Y
BCC	@_
SEC
SBC	#1

@_:
RTS
; End of function Compare_Block_Y




Aim_FirstPlayer:
LDA	Tank_X		; Sets as target second	player enemy
STA	AI_X_Aim
LDA	Tank_Y
STA	AI_Y_Aim
JMP	Save_AI_ToStatus

Aim_ScndPlayer:		; Sets as target first player enemy
LDA	Tank_X+1
STA	AI_X_Aim
LDA	Tank_Y+1
STA	AI_Y_Aim
JMP	Save_AI_ToStatus

Aim_HQ:			; Sets HQ as target coordinates
LDA	#$78 
STA	AI_X_Aim
LDA	#$D8 
STA	AI_Y_Aim

Save_AI_ToStatus:
JSR	Load_AI_Status
STA	Tank_Status,X
RTS
; End of function Aim_FirstPlayer




Load_AI_Status:
LDA	AI_X_Aim
;Loads status from table depending on distance to target
SEC
SBC	Tank_X,X
JSR	Relation_To_Byte ; If >0 returns $1; if	<0 returns $FF
CLC
ADC	#1
STA	AI_X_DifferFlag
LDA	AI_Y_Aim
SEC
SBC	Tank_Y,X
JSR	Relation_To_Byte ; If >0 returns $1; if	<0 returns $FF
CLC
ADC	#1
STA	AI_Y_DifferFlag
ASL	A
CLC
ADC	AI_Y_DifferFlag
CLC
ADC	AI_X_DifferFlag
STA	AI_X_DifferFlag	; X = Y*3 + X
CPX	#2
BCS	Load_AIStatus_GetRandom	; If this is enemy, get	its command from first or second part depending	on GTE
TXA			; For player load from first or	second part depends only on time
ASL	A
EOR	Seconds_Counter
AND	#2
BEQ	checkDifferFlag
JMP	LoadSecondPart

Load_AIStatus_GetRandom: ; RNG,	result in A
JSR	Get_Random_A
AND	#1
BEQ	checkDifferFlag

LoadSecondPart:
LDA	#9
CLC
ADC	AI_X_DifferFlag	; Move to second part of table
TAY
JMP	End_Load_AIStatus

checkDifferFlag:
LDY	AI_X_DifferFlag

End_Load_AIStatus:
LDA	AI_Status,Y
RTS
; End of function Load_AI_Status




Explode_Handle:
DEC	Tank_Status,X	; Processes tank explosion (decreases lives, GameOver...)
LDA	Tank_Status,X
AND	#$F
BNE	End_Explode_Handle
LDA	Tank_Status,X
SEC
SBC	#$10
BEQ	Skip_Explode_Handle
CMP	#$10
BNE	SkipRiseBit_Explode_Handle
ORA	#6
JMP	SaveStts_Explode_Handle

SkipRiseBit_Explode_Handle:
ORA	#3

SaveStts_Explode_Handle:
STA	Tank_Status,X
RTS

Skip_Explode_Handle:
STA	Tank_Status,X
CPX	#2
BCS	Dec_Enemy_Explode_Handle
DEC	Player1_Lives,X
BEQ	CheckHQ_Explode_Handle
JSR	Make_Respawn
RTS

Dec_Enemy_Explode_Handle: ; Number of enemies on screen	and in reserve
DEC	Enemy_Counter
RTS

CheckHQ_Explode_Handle:	; 80=HQ	target,	if zero	then destroyed
LDA	HQ_Status
CMP	#$80 ;  HQ target? $80=target
BNE	End_Explode_Handle ; No
CPX	#1		; Yes
BEQ	Check1pLives_Explode_Handle
LDA	Player2_Lives
BEQ	End_Explode_Handle
LDA	#3		; If first player already gone,	but second has lives left, Game	Over comes out left to right
STA	GameOverScroll_Type ; Determines type of movement message (0..3)
LDA	#$20 
STA	GameOverStr_X
JSR	Init_GameOver_Properties
RTS

Check1pLives_Explode_Handle:
LDA	Player1_Lives
BEQ	End_Explode_Handle
LDA	#1		; If second player gone, but first has lives left, Game	Over comes out right to	left
STA	GameOverScroll_Type ; Determines type of movement message (0..3)
LDA	#$C0 
STA	GameOverStr_X
JSR	Init_GameOver_Properties

End_Explode_Handle:
RTS
; End of function Explode_Handle




Init_GameOver_Properties:
LDA	#$D
STA	GameOverStr_Timer ; Initialize timer
LDA	#$D8 ;  Start moving down
STA	GameOverStr_Y
LDA	#0
STA	Frame_Counter
RTS
; End of function Init_GameOver_Properties




Set_Respawn:
INC	Tank_Status,X	; Sets respawn in status
LDA	Tank_Status,X
AND	#$F
CMP	#$E
BNE	End_Set_Respawn
LDA	#$E0 
STA	Tank_Status,X

End_Set_Respawn:
RTS
; End of function Set_Respawn




Load_Tank:
INC	Tank_Status,X	; Loads	needed new tank	type, if needed
LDA	Tank_Status,X
AND	#$F
CMP	#$E
BNE	End_Load_Tank
JSR	Load_New_Tank	; Loads	necessary type of new tank

End_Load_Tank:
RTS
; End of function Load_Tank



; Sets target for enemy	tank

Get_RandomAim:
LDA	Respawn_Delay	; Delay	between	enemy respawns
LSR	A		; Less delay, angrier tanks (attack players)
LSR	A
CMP	Seconds_Counter
BCS	@____
LDA	#$B0 ;  Attack HQ
JMP	End_Get_RandomDirection

@____:
LSR	A
CMP	Seconds_Counter
BCC	@_
JSR	Get_Random_A	; RNG, result in A
AND	#3
ORA	#$A0 ;  Move in random direction
STA	Tank_Status,X
RTS

@_:
LDA	Tank_Status
BEQ	@__		; Attack 2 player
TXA
AND	#1		; Non-flashing enemies will attack 2 player. If	both players still alive
BEQ	@___		; Attack 1 player
LDA	Tank_Status+1
BEQ	@___		; Attack 1 player

@__:			; Attack 2 player
LDA	#$C0 
JMP	End_Get_RandomDirection

@___:			; Attack 1 player
LDA	#$D0 
End_Get_RandomDirection: ; Tank_Status OR A
JSR	Rise_TankStatus_Bit
RTS
; End of function Get_RandomAim



; Processes statuses of	all 8 tanks

TanksStatus_Handle:
LDA	#0
STA	Counter

@_:
LDX	Counter
JSR	SingleTankStatus_Handle	; Processes status of one tank
INC	Counter
LDA	Counter
CMP	#8		; Total	8 tanks	can be on screen
BNE	@_
RTS
; End of function TanksStatus_Handle



; Processes status of one tank

SingleTankStatus_Handle:
LDA	Tank_Status,X
LSR	A
LSR	A
LSR	A		; Take three low bits (tank movement direction)
AND	#$FE ;  And reset fourth, to align to 2 for further addressing in command pointer table. Thus 4 remaining used bits of status byte give us 16 possible commands
TAY
LDA	TankDraw_JumpTable,Y
STA	LowPtr_Byte
LDA	TankDraw_JumpTable+1,Y
STA	HighPtr_Byte
JMP	(LowPtr_Byte)
; End of function SingleTankStatus_Handle




Draw_Small_Explode2:
LDA	#0		; Dumps	to Spr_Buffer 16x16 explosion sprite
STA	Spr_Attrib
LDA	Tank_Status,X
PHA
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
PLA
JSR	Draw_Bullet_Ricochet ; Resets 16x16 ricochet sprite to sprite buffer
LDA	#$20 
STA	Spr_Attrib
RTS
; End of function Draw_Small_Explode2



; Resets 16x16 ricochet	sprite to sprite buffer

Draw_Bullet_Ricochet:
LSR	A
;In A =	Bullet_Status +	$40
LSR	A
LSR	A
LSR	A
SEC
SBC	#7
EOR	#$FF
CLC
ADC	#1
ASL	A
ASL	A		; Get offset to	needed ricochet	tile

Draw_Ricochet:		; Directly draws 16x16 explosion
CLC
ADC	#$F1 ;  Start of ricochet graphics
STA	Spr_TileIndex
LDA	#3
STA	TSA_Pal
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
RTS
; End of function Draw_Bullet_Ricochet




Draw_Kill_Points:
LDA	#0		; Draws	points at enemy	explosion location
STA	Spr_Attrib
LDA	Tank_Type,X
BEQ	Draw_PlayerKill	; For player kill, points not drawn
LDA	Tank_Type,X
LSR	A
LSR	A
LSR	A
AND	#$FC 
SEC
SBC	#$10
CLC			; Determine number of points depending on killed enemy type
ADC	#$B9 ;  Start of points graphics
STA	Spr_TileIndex
LDA	#3
STA	TSA_Pal
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
JMP	Draw_Kill_Points_Skip

Draw_PlayerKill:
LDA	Tank_Y,X
TAY
LDA	Tank_X,X
TAX
LDA	#0
JSR	Draw_Ricochet	; Draw the very	first explosion	type

Draw_Kill_Points_Skip:
LDA	#$20 
STA	Spr_Attrib
RTS
; End of function Draw_Kill_Points




Draw_Small_Explode1:
LDA	#0		; 16x16	explosion
STA	Spr_Attrib
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
LDA	#8
JSR	Draw_Ricochet	; Directly draws 16x16 explosion
LDA	#$20 
STA	Spr_Attrib	; Tank behind background (case when sprite intersects forest)
RTS
; End of function Draw_Small_Explode1




Draw_Big_Explode:
LDA	#3		; Dumps	to Spr_Buffer big explosion
STA	TSA_Pal
LDA	#0
STA	Spr_Attrib
JSR	Set_SprIndex
TXA
SEC
SBC	#8
TAX
TYA
SEC
SBC	#8
TAY
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
LDA	#1
JSR	Set_SprIndex
TXA
CLC
ADC	#8
TAX
TYA
SEC
SBC	#8
TAY
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
LDA	#2
JSR	Set_SprIndex
TXA
SEC
SBC	#8
TAX
TYA
CLC
ADC	#8
TAY
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
LDA	#3
JSR	Set_SprIndex
TXA
CLC
ADC	#8
TAX
TYA
CLC
ADC	#8
TAY
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
LDA	#$20 
STA	Spr_Attrib
RTS
; End of function Draw_Big_Explode




Set_SprIndex:
LDX	Counter
ASL	A
ASL	A
CLC
ADC	#$D1 
STA	Temp
LDA	Tank_Status,X
AND	#$F0 
SEC
SBC	#$30 
EOR	#$10
CLC
ADC	Temp
STA	Spr_TileIndex
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
RTS
; End of function Set_SprIndex




OperatingTank:
CPX	#2		; Directly sets	needed tank in Spr_Tile_Index
BCC	OperTank_Player
LDA	Tank_Type,X	; Enemy	tank
AND	#4		; Extract bonus	flag
BEQ	OperTank_NotBonus
LDA	Frame_Counter
LSR	A
LSR	A
LSR	A
AND	#1
CLC
ADC	#2
JMP	OperTank_Draw	; Ensures palette change for bonus tank

OperTank_NotBonus:
LDA	Frame_Counter
ASL	A
ASL	A
CLC
ADC	Tank_Type,X
AND	#7
TAY			; Calculates palette for current tank
LDA	TankType_Pal,Y	; 8 tank types use corresponding sprite	palettes
JMP	OperTank_Draw

OperTank_Player:	; Friendly fire	timer
LDA	Player_Blink_Timer,X
BEQ	OperTank_Skip
LDA	Frame_Counter
AND	#8		; Blinks 4 times per second
BEQ	OperTank_Skip
RTS

OperTank_Skip:
TXA

OperTank_Draw:
STA	TSA_Pal
LDA	Tank_Status,X
AND	#3
PHA
LDA	Tank_Type,X
AND	#$F0 
CLC
ADC	Track_Pos,X
STA	Spr_TileIndex
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
PLA
JSR	Spr_TileIndex_Add ; Spr_TileIndex + (A * 8)
RTS
; End of function OperatingTank

TankType_Pal:.BYTE 2, 0, 0, 1, 2, 1, 2,	2 ; 8 tank types use corresponding sprite palettes



Respawn:
LDA	Tank_Status,X
AND	#$F
SEC
SBC	#7
BPL	@skip
EOR	#$FF
CLC
ADC	#1

@skip:
ASL	A
AND	#$FC 
CLC
ADC	#$A1 ;  From $A0 in Pattern Table respawn graphics start
STA	Spr_TileIndex
LDA	#3
STA	TSA_Pal		; Respawn will be on 03	palette
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
RTS
; End of function Respawn



; Processes statuses of	all bullets

AllBulletsStatus_Handle:
LDA	#9
STA	Counter		; Process 10 bullets (8	+ 2 additional)

@_:
LDX	Counter
JSR	BulletStatus_Handle ; Updates bullet status based on bullet state
DEC	Counter
BPL	@_
RTS
; End of function AllBulletsStatus_Handle



; Updates bullet status	based on bullet	state

BulletStatus_Handle:
LDA	Bullet_Status,X
LSR	A
LSR	A
LSR	A
AND	#$FE ;  Kill three low bits and reset fourth
TAY
LDA	Bullet_Status_JumpTable,Y
STA	LowPtr_Byte
LDA	Bullet_Status_JumpTable+1,Y
STA	HighPtr_Byte
JMP	(LowPtr_Byte)
; End of function BulletStatus_Handle




Bullet_Move:
LDA	Bullet_Status,X	; Moves	bullet according to Bullet_Status
AND	#3		; Extract direction
TAY
JSR	Change_BulletCoord ; Updates bullet coordinate based on	direction
LDA	Bullet_Property,X ; Speed and armor
AND	#1
BEQ	End_Bullet_Move	; If flag set, change coordinate twice
JSR	Change_BulletCoord ; Updates bullet coordinate based on	direction

End_Bullet_Move:
RTS
; End of function Bullet_Move



; Updates bullet coordinate based on direction

Change_BulletCoord:
LDA	Bullet_Coord_X_Increment_1,Y
;Y = direction index
ASL	A
CLC
ADC	Bullet_X,X
STA	Bullet_X,X
LDA	Bullet_Coord_Y_Increment_1,Y
ASL	A
CLC
ADC	Bullet_Y,X
STA	Bullet_Y,X
RTS
; End of function Change_BulletCoord




Make_Ricochet:
DEC	Bullet_Status,X	; Changes bullet status	for ricochet animation
LDA	Bullet_Status,X	; Decrease one frame counter
AND	#$F
BNE	@exit		; If current frame doesn't need updating yet, exit
LDA	Bullet_Status,X
AND	#$F0 
SEC
SBC	#$10		; Move to next ricochet	frame
BEQ	@skip
ORA	#3		; 3 frames new frame will hold

@skip:
STA	Bullet_Status,X

@exit:
RTS
; End of function Make_Ricochet



; Fires	bullet (changes	its status and properties)

Make_Shot:
LDA	Bullet_Status,X
BNE	@exit		; If bullet already fired, exit
CPX	#2
BCS	@skip		; Enemy	shots don't sound
LDA	#1
STA	Snd_Shoot

@skip:
LDA	Tank_Status,X
AND	#3
TAY
ORA	#$40 
STA	Bullet_Status,X	; Set in bullet	status tank direction and flight status
LDA	Bullet_Coord_X_Increment_1,Y
ASL	A
ASL	A
ASL	A
CLC
ADC	Tank_X,X
STA	Bullet_X,X
LDA	Bullet_Coord_Y_Increment_1,Y
ASL	A
ASL	A
ASL	A
CLC
ADC	Tank_Y,X
STA	Bullet_Y,X	; Bullet draws outside tank
LDA	#0
STA	Bullet_Property,X ; Speed and armor
LDA	Tank_Type,X
AND	#$F0 
BEQ	@exit		; If simple tank, exit immediately
CMP	#$C0 
BEQ	@quickBullet_End_Make_Shot ; 6th tank type (enemy) shoots quickly
CMP	#$60 
BEQ	@lastType
AND	#$80 ;  If player bonus tank, it has fast bullets
BNE	@exit

@quickBullet_End_Make_Shot:
LDA	#1
STA	Bullet_Property,X ; Speed and armor
RTS

@lastType:
LDA	#3
STA	Bullet_Property,X ; If player became last type tank, it	has fast armored bullets

@exit:
RTS
; End of function Make_Shot



; Draws	all bullets

Draw_All_BulletGFX:
LDA	#9
STA	Counter		; 10 bullets

@_:
LDX	Counter
JSR	Draw_BulletGFX	; Draws	bullet depending on status
DEC	Counter
BPL	@_
RTS
; End of function Draw_All_BulletGFX



; Draws	bullet depending on status

Draw_BulletGFX:
LDA	Bullet_Status,X
LSR	A
LSR	A
LSR	A
AND	#$FE 
TAY
LDA	BulletGFX_JumpTable,Y
STA	LowPtr_Byte
LDA	BulletGFX_JumpTable+1,Y
STA	HighPtr_Byte
JMP	(LowPtr_Byte)
; End of function Draw_BulletGFX




Draw_Bullet:
LDA	Bullet_Status,X	; Dumps	to buffer bullet sprite
AND	#3
PHA			; Extract direction
LDY	Bullet_Y,X
LDA	Bullet_X,X
TAX
LDA	#2
STA	TSA_Pal
LDA	#$B1 ;  Start of bullet graphics
STA	Spr_TileIndex
PLA
JSR	Indexed_SaveSpr	; Resets 8x16 sprite with offset in A to SprBuffer
RTS
; End of function Draw_Bullet




Update_Ricochet:
LDA	Bullet_Status,X	; Draws	ricochet in needed place
PHA
LDY	Bullet_Y,X
LDA	Bullet_X,X
TAX
PLA
CLC
ADC	#$40 
JSR	Draw_Bullet_Ricochet ; Resets 16x16 ricochet sprite to sprite buffer
RTS
; End of function Update_Ricochet



; Performs player shot if button is pressed

Make_Player_Shot:
LDA	#1
;Accounts for bonus tank property
;to shoot two bullets in a row
STA	Counter		; Process only players

@loop:
LDX	Counter
LDA	Tank_Status,X
BPL	@next_Jump_Make_Shot ; If tank exploded, don't process it
CMP	#$E0 
BCS	@next_Jump_Make_Shot ; If tank respawning, don't process it
LDA	Joypad1_Differ,X
AND	#%11
BEQ	@next_Jump_Make_Shot ; If fire button not pressed, don't process player
LDA	Tank_Type,X
AND	#$C0 
CMP	#$40 
BNE	@__		; If player tank not second bonus, make	simple shot
LDA	Bullet_Status,X
BEQ	@__		; If no	bullets	on screen, make	simple shot
LDA	Bullet_Status+8,X
BNE	@next_Jump_Make_Shot ; If additional bullet already fired, don't fire one more
LDA	Bullet_Status,X
STA	Bullet_Status+8,X
LDA	Bullet_X,X
STA	Bullet_X+8,X
LDA	Bullet_Y,X
STA	Bullet_Y+8,X
LDA	Bullet_Property,X ; Speed and armor
STA	Bullet_Property+8,X ; Copy all bullet properties to additional bullet cell
LDA	#0
STA	Bullet_Status,X

@__:			; Fires	bullet (changes	its status and properties)
JSR	Make_Shot

@next_Jump_Make_Shot:
DEC	Counter
BPL	@loop
RTS
; End of function Make_Player_Shot



; Fires	using random numbers

Make_Enemy_Shot:
LDA	EnemyFreeze_Timer
BNE	@exit
LDX	#7		; Start	with first enemy tank

@loop:
LDA	Tank_Status,X
BPL	@next_Make_Enemy_Shot
CMP	#$E0 ;  If tank exploded or respawning, don't process it
BCS	@next_Make_Enemy_Shot
JSR	Get_Random_A	; RNG, result in A
AND	#$1F
BNE	@next_Make_Enemy_Shot
JSR	Make_Shot	; Fires	bullet (changes	its status and properties)

@next_Make_Enemy_Shot:
DEX
CPX	#1		; Don't process players
BNE	@loop

@exit:
RTS
; End of function Make_Enemy_Shot



; Processes player if on ice

Ice_Detect:
LDA	#7
STA	Counter		; Will process 8 tanks

@loop:
LDX	Counter
LDA	Tank_Status,X	; If tank exploded, don't process it
BPL	@next_Tank
CMP	#$E0 
BCS	@next_Tank	; If tank spawning, don't process it
LDA	Tank_Y,X
SEC
SBC	#8
TAY
LDA	Tank_X,X
SEC
SBC	#8
TAX
JSR	GetCoord_InTiles ; Outputs X and Y tile	coordinates
LDX	Counter
LDA	LowPtr_Byte
STA	NTAddr_Coord_Lo,X
LDA	HighPtr_Byte
AND	#3
STA	NTAddr_Coord_Hi,X
LDY	#$21 
CPX	#2
BCS	@___		; If this is enemy, don't process ice properties
LDA	(LowPtr_Byte),Y
CMP	#$21 ;  Check for ice under tank (reading from NT_Buffer)
BNE	@__
LDA	#$80 
ORA	Player_Ice_Status,X
STA	Player_Ice_Status,X ; Set ice flag
JMP	@___

@__:
LDA	Player_Ice_Status,X
AND	#$7F 
STA	Player_Ice_Status,X ; Clear ice	flag

@___:			; Sets high bit	for tile index in NT_Buffer
JSR	Rise_Nt_HighBit
LDA	Tank_X,X
AND	#7
BNE	@____
LDA	NTAddr_Coord_Hi,X
ORA	#$80 ;  Each tile toggles high bit
STA	NTAddr_Coord_Hi,X
LDY	#$20 
JSR	Rise_Nt_HighBit	; Sets high bit	for tile index in NT_Buffer

@____:
LDA	Tank_Y,X
AND	#7
BNE	@next_Tank
LDA	NTAddr_Coord_Hi,X
ORA	#$40 
STA	NTAddr_Coord_Hi,X
LDY	#1
JSR	Rise_Nt_HighBit	; Sets high bit	for tile index in NT_Buffer

@next_Tank:
DEC	Counter
BPL	@loop
RTS
; End of function Ice_Detect



; Sets high bit	for tile index in NT_Buffer

Rise_Nt_HighBit:
LDA	(LowPtr_Byte),Y
ORA	#$80 
STA	(LowPtr_Byte),Y
RTS
; End of function Rise_Nt_HighBit




HideHiBit_Under_Tank:
LDA	#7
STA	Counter		; 8 tanks processed

@_:
LDX	Counter
LDA	Tank_Status,X
BPL	@___
CMP	#$E0 
BCS	@___		; If tank exploded or respawning, move to next
LDA	NTAddr_Coord_Lo,X
STA	LowPtr_Byte
LDA	NTAddr_Coord_Hi,X
AND	#3
ORA	#4
STA	HighPtr_Byte
LDY	#$21 
JSR	HideHiBit_InBuffer ; Removes high bit from (LowPtrByte)
LDA	NTAddr_Coord_Hi,X
AND	#$80 
BEQ	@__
LDY	#$20 
JSR	HideHiBit_InBuffer ; Removes high bit from (LowPtrByte)

@__:
LDA	NTAddr_Coord_Hi,X
AND	#$40 
BEQ	@___
LDY	#1
JSR	HideHiBit_InBuffer ; Removes high bit from (LowPtrByte)

@___:
DEC	Counter
BPL	@_
RTS
; End of function HideHiBit_Under_Tank



; Removes high bit from	(LowPtrByte)

HideHiBit_InBuffer:
LDA	(LowPtr_Byte),Y
AND	#$7F 
STA	(LowPtr_Byte),Y
RTS
; End of function HideHiBit_InBuffer



; Draws	empty tile, bonus, or bonus score

Bonus_Draw:
LDA	Bonus_X
BEQ	End_Bonus_Draw	; If no	bonus, exit. In	procedure: if bonus not	taken (bonus shown) counter reset, if bonus taken (points shown), counter decreases from $32 to	zero
LDA	BonusPts_TimeCounter
BEQ	Bonus_NotTaken	; Bonus	not yet	taken
DEC	BonusPts_TimeCounter ; Bonus taken and points appeared for it
BNE	NotZeroCounter
LDA	#0
STA	Bonus_X		; Clear	points for bonus from screen
JMP	End_Bonus_Draw

NotZeroCounter:
LDA	#2
STA	TSA_Pal		; Points use sprite palette 2
LDA	#$3B ;  Bonus points tiles (500) equal $3A
STA	Spr_TileIndex
JMP	Draw_Bonus

Bonus_NotTaken:		; Bonus	not yet	taken
LDA	Frame_Counter
AND	#8
BEQ	End_Bonus_Draw
LDA	#2
STA	TSA_Pal		; Bonus	uses sprite palette 2
LDA	Bonus_Number	; Determines bonus type
ASL	A
ASL	A		; Multiply by 4	(bonus is 4 tiles)
CLC
ADC	#$81 ;  First bonus tile index equals $80
STA	Spr_TileIndex

Draw_Bonus:
LDX	Bonus_X
LDY	Bonus_Y
LDA	#0
STA	Spr_Attrib
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
LDA	#$20 
STA	Spr_Attrib

End_Bonus_Draw:
RTS
; End of function Bonus_Draw



; Draws	force field if needed

Invisible_Timer_Handle:
LDA	#1
STA	Counter		; Process only players

@loop:
LDX	Counter
LDA	Invisible_Timer,X ; Force field	around player after spawning
BEQ	@next_Invisible_Timer_Handle ; If tank has no field, don't process
LDA	Frame_Counter
AND	#63
BNE	@_		; Every	second decrease	timer
DEC	Invisible_Timer,X ; Force field	around player after spawning

@_:
LDA	#2
STA	TSA_Pal
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
LDA	Frame_Counter
AND	#2
ASL	A		; Every	2 frames change	field frame (converts frame number to first index of 16x16 force field tile)
CLC
ADC	#$29 ;  Initial tile index of force field graphics
STA	Spr_TileIndex
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)

@next_Invisible_Timer_Handle:
DEC	Counter
BPL	@loop
RTS
; End of function Invisible_Timer_Handle



; Processes HQ status and armor

HQ_Handle:
LDA	HQArmour_Timer	; Timer	for armor around the HQ
BEQ	HQ_Explode_Handle
LDA	Frame_Counter
AND	#$F
BNE	HQ_Explode_Handle ; Process 4 times per	second
LDA	Frame_Counter
AND	#63
BNE	Skip_DecHQTimer	; Every	second decrease	HQ armor timer
DEC	HQArmour_Timer	; Timer	for armor around the HQ
BEQ	Normal_HQ_Handle ; If timer finished, draw simple HQ

Skip_DecHQTimer:	; Timer	for armor around the HQ
LDA	HQArmour_Timer
CMP	#4
BCS	HQ_Explode_Handle ; 4 seconds before timer expires, armor starts blinking
LDA	Frame_Counter
AND	#$10		; Blinking with	frequency 16 frames (4 times per second)
BEQ	Normal_HQ_Handle
JSR	Draw_ArmourHQ	; Draws	HQ with	armor
JMP	HQ_Explode_Handle

Normal_HQ_Handle:	; Draws	HQ with	bricks
JSR	DraW_Normal_HQ

HQ_Explode_Handle:	; 80=HQ	target,	if zero	then destroyed
LDA	HQ_Status
BEQ	End_HQ_Handle	; If no	HQ, don't process its explosion
BMI	End_HQ_Handle	; If HQ	is target, don't process its explosion
LDA	#3
STA	TSA_Pal
DEC	HQ_Status	; 80=HQ	target,	if zero	then destroyed
LDA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
LSR	A
LSR	A		; 4 frames each	explosion animation frame holds
SEC
SBC	#5
BPL	@_
EOR	#$FF
CLC
ADC	#1

@_:
SEC
SBC	#5
BPL	@__		; Two-byte pointers
EOR	#$FF
CLC
ADC	#1		; Animation frames increase to 5, then decrease

@__:			; Two-byte pointers
ASL	A
TAY
LDA	HQExplode_JumpTable,Y
STA	LowPtr_Byte
LDA	HQExplode_JumpTable+1,Y
STA	HighPtr_Byte
JMP	(LowPtr_Byte)

End_HQ_Handle:
RTS
; End of function HQ_Handle

;Table for the HQ explosion sprites (five animation frames total)
HQExplode_JumpTable:.WORD End_Ice_Move
.WORD FirstExplode_Pic
.WORD SecondExplode_Pic	; Second 16x16 explosion frame
.WORD ThirdExplode_Pic	; Third	16x16 explosion	frame
.WORD FourthExplode_Pic	; 32x32	explosion smaller
.WORD FifthExplode_Pic	; The very biggest 32x32 explosion



FirstExplode_Pic:
LDA	#$F1 ;  First 16x16 explosion frame
JMP	Draw_HQSmallExplode

SecondExplode_Pic:	; Second 16x16 explosion frame
LDA	#$F5 
JMP	Draw_HQSmallExplode

ThirdExplode_Pic:	; Third	16x16 explosion	frame
LDA	#$F9 
Draw_HQSmallExplode:
LDX	#$78 
LDY	#$D8 ;  Coordinates of HQ explosion location
; End of function FirstExplode_Pic


Draw_SmallExplode:
STA	Spr_TileIndex
JSR	Draw_WholeSpr	; Resets 16x16 sprite into sprite buffer (X,Y coords)
RTS



Add_ExplodeSprBase:


CLC
ADC	HQExplode_SprBase
JMP	Draw_SmallExplode
; End of function Add_ExplodeSprBase



; 32x32	explosion smaller

FourthExplode_Pic:
LDA	#0
STA	HQExplode_SprBase
JSR	Draw_BigExplode	; Draws	32x32 explosion	sprite
RTS
; End of function FourthExplode_Pic



; The very biggest 32x32 explosion

FifthExplode_Pic:
LDA	#$10
STA	HQExplode_SprBase
JSR	Draw_BigExplode	; Draws	32x32 explosion	sprite
RTS
; End of function FifthExplode_Pic



; Draws	32x32 explosion	sprite

Draw_BigExplode:
LDX	#$70 
LDY	#$D0 
LDA	#$D1 
JSR	Add_ExplodeSprBase
LDX	#$80 
LDY	#$D0 
LDA	#$D5 
JSR	Add_ExplodeSprBase
LDX	#$70 
LDY	#$E0 
LDA	#$D9 
JSR	Add_ExplodeSprBase
LDX	#$80 
LDY	#$E0 
LDA	#$DD 
JSR	Add_ExplodeSprBase
RTS
; End of function Draw_BigExplode




Make_Respawn:
LDA	#0
;Initially the player tank is normal
STA	Tank_Type,X	; x = 0..1 - player type considered; x = 2..5 -	enemy types considered
CPX	#2
BCS	Enemy_Operations ; If >= 2, this is enemy
LDA	X_Player_Respawn,X
STA	Tank_X,X
LDA	Y_Player_Respawn,X
STA	Tank_Y,X
LDA	#0		; Player shouldn't blink during respawn
STA	Player_Blink_Timer,X ; Friendly	fire timer
JMP	exit		; Tank will spawn

Enemy_Operations:
INC	EnemyRespawn_PlaceIndex
LDY	EnemyRespawn_PlaceIndex
CPY	#3		; 3 possible respawn locations
BNE	@_
LDA	#0
STA	EnemyRespawn_PlaceIndex
TAY

@_:
LDA	X_Enemy_Respawn,Y
STA	Tank_X,X
LDA	Y_Enemy_Respawn,Y
STA	Tank_Y,X
LDA	Enemy_Reinforce_Count ;	Number of enemies in reserve
CMP	#3		; Bonus	tank appears when in reserve remains: 17, 10 or	3 enemy	tanks.
BEQ	Make_BonusEnemy
CMP	#10
BEQ	Make_BonusEnemy
CMP	#17
BNE	exit		; Tank will spawn

Make_BonusEnemy:
LDA	#4
STA	Tank_Type,X	; Make enemy bonus (ORA	$80 will be later)
LDA	#0
STA	Bonus_X		; Clear	bonus, since 2 bonuses on screen cannot	be

exit:			; Tank will spawn
LDA	#$F0
STA	Tank_Status,X
LDY	Tank_Y,X
LDA	Tank_X,X
TAX
LDA	#$F
JSR	Draw_TSABlock	; Draw empty space under tank. In case if level	was created from Construction and at respawn location of players or enemies are	some blocks.
RTS
; End of function Make_Respawn



; Loads	necessary type of new tank

Load_New_Tank:
LDA	Respawn_Status,X
STA	Tank_Status,X
CPX	#2
BCS	@load_NewEnemy	; Enemy
LDA	#3
STA	Invisible_Timer,X ; Force field	around player after spawning
LDA	Player_Type,X	; Player tank type
JMP	@checkTankType

@load_NewEnemy:		; Enemy
LDY	Enemy_TypeNumber
LDA	Enemy_Count,Y
BNE	@enemiesLeft
INC	Enemy_TypeNumber
JMP	@load_NewEnemy	; If current type (one of 4 per	level) finished, start respawning next type.

@enemiesLeft:
SEC
SBC	#1
STA	Enemy_Count,Y
LDA	Level_Mode
BEQ	@firstCycle	; If levels passed 2nd cycle, enemy set	always from 35th level
LDA	#35
JMP	@continueProcess

@firstCycle:
LDA	Level_Number

@continueProcess:
SEC
SBC	#1
ASL	A
ASL	A		; On level 4 enemy types
CLC
ADC	Enemy_TypeNumber
TAY			; Calculate enemy set depending	on level number
LDA	EnemyType_ROMArray,Y
CMP	#$E0
BNE	@checkTankType	; If enemy of last type, it has	the strongest armor
ORA	#3

@checkTankType:
ORA	Tank_Type,X
CMP	#$E7
BNE	@exit
LDA	#$E4

@exit:
STA	Tank_Type,X
LDA	#0
STA	Track_Pos,X
RTS
; End of function Load_New_Tank



; Removes all bullets from screen

Hide_All_Bullets:
LDX	#9
LDA	#0

@_:
STA	Bullet_Status,X
DEX
BPL	@_
RTS
; End of function Hide_All_Bullets




Null_Status:
LDA	#0
LDX	#7

@_:
STA	Tank_Status,X
STA	Player_Ice_Status,X
DEX
BPL	@_
RTS
; End of function Null_Status



; Tank_Status OR A

Rise_TankStatus_Bit:
STA	Temp
LDA	Tank_Status,X
AND	#$F
ORA	Temp
STA	Tank_Status,X
RTS
; End of function Rise_TankStatus_Bit




Load_Enemy_Count:
LDA	Level_Mode
BEQ	LevelModeZero
LDA	#35		; In bonus-level always	internally 35th
JMP	Save_Enemy_Count

LevelModeZero:
LDA	Level_Number

Save_Enemy_Count:
SEC
SBC	#1
ASL	A
ASL	A		; Multiply by 4	(number	of enemy types in level)
TAY
LDA	Enemy_Amount_ROMArray,Y
STA	Enemy_Count
LDA	Enemy_Amount_ROMArray+1,Y
STA	Enemy_Count+1
LDA	Enemy_Amount_ROMArray+2,Y
STA	Enemy_Count+2
LDA	Enemy_Amount_ROMArray+3,Y
STA	Enemy_Count+3
RTS
; End of function Load_Enemy_Count



; $FF =	no control buttons pressed

Button_To_DirectionIndex:
ASL	A
;Converts A to a number	based on upper 3 bits (3,1,2,0,FF)
;used to obtain	movement direction index
;depending on pressed joystick buttons
;If control buttons not	pressed, returns $FF
BCC	@_
LDA	#3		; Right
RTS

@_:
ASL	A
BCC	@__
LDA	#1		; Left
RTS

@__:
ASL	A
BCC	@___
LDA	#2		; Down
RTS

@___:
ASL	A
BCC	@____		; Direction keys not pressed
LDA	#0		; Up
RTS

@____:			; Direction keys not pressed
LDA	#$FF
RTS
; End of function Button_To_DirectionIndex

;Loaded	from $DCAC,$E063,$E0A2 (same array as at $D3D5)
Bullet_Coord_X_Increment_1:.BYTE 0, $FF, 0, 1
;Loaded	from $DC9C,$E06C,$E0AD
Bullet_Coord_Y_Increment_1:.BYTE $FF, 0, 1, 0
X_Enemy_Respawn:.BYTE $18, $78,	$D8
;X coordinate of left, center, and right enemy respawn
Y_Enemy_Respawn:.BYTE $18, $18,	$18
;Y coordinate of left, center, and right enemy respawn
X_Player_Respawn:.BYTE $58, $98
;X respawn coordinate of players 1 and 2
Y_Player_Respawn:.BYTE $D8, $D8
;Y respawn coordinate of players 1 and 2

Respawn_Status:.BYTE $A0, $A0, $A2, $A2, $A2, $A2, $A2
.BYTE $A2
;Statuses of players and enemies at respawn (players start facing up, enemies down)

AI_Status:.BYTE	$A0,$A0,$A0,$A1,$A0,$A3,$A2,$A2,$A2
.BYTE $A1,$A0,$A3,$A1,$A0,$A3,$A1,$A2,$A3

TankStatus_JumpTable:.WORD End_Ice_Move
.WORD Explode_Handle
.WORD Explode_Handle
.WORD Explode_Handle
.WORD Explode_Handle
.WORD Explode_Handle
.WORD Explode_Handle
.WORD Explode_Handle
.WORD Misc_Status_Handle
.WORD Get_RandomStatus
.WORD Check_TileReach	; Enemy	will move until	meets obstacle
.WORD Aim_HQ		; Sets HQ as target coordinates
.WORD Aim_ScndPlayer	; Sets as target first player enemy
.WORD Aim_FirstPlayer
.WORD Load_Tank
.WORD Set_Respawn

TankDraw_JumpTable:.WORD End_Ice_Move
.WORD Draw_Kill_Points
.WORD Draw_Small_Explode1
.WORD Draw_Big_Explode
.WORD Draw_Big_Explode
.WORD Draw_Small_Explode2
.WORD Draw_Small_Explode2
.WORD Draw_Small_Explode2
.WORD OperatingTank
.WORD OperatingTank
.WORD OperatingTank
.WORD OperatingTank
.WORD OperatingTank
.WORD OperatingTank
.WORD Respawn
.WORD Respawn
Bullet_Status_JumpTable:.WORD End_Ice_Move
.WORD Make_Ricochet
.WORD Make_Ricochet
.WORD Make_Ricochet	; Will be three	ricochet frames
.WORD Bullet_Move
BulletGFX_JumpTable:.WORD End_Ice_Move
.WORD Update_Ricochet
.WORD Update_Ricochet
.WORD Update_Ricochet
.WORD Draw_Bullet
;Enemy types (4	types per level	and 8 types total) by level
;Byte format:
;Bits:
;0,1 - armor level
;2 - bonus-tank	flag
;3,4 - unused
;5,6,7 - tank type (possibly 8 types)
;
EnemyType_ROMArray:.BYTE $80, $A0, $C0,	$E0
.BYTE $E0, $A0,	$C0, $80 ; 2
.BYTE $80, $A0,	$C0, $E0 ; 3
.BYTE $C0, $A0,	$80, $E0 ; 4
.BYTE $C0, $E0,	$80, $A0 ; 5
.BYTE $C0, $A0,	$80, $E0 ; 6
.BYTE $80, $A0,	$C0, $80 ; 7
.BYTE $C0, $E0,	$A0, $80 ; 8
.BYTE $80, $A0,	$C0, $E0 ; 9
.BYTE $80, $A0,	$C0, $E0 ; 10
.BYTE $A0, $E0,	$C0, $A0 ; 11
.BYTE $C0, $A0,	$80, $E0 ; 12
.BYTE $C0, $A0,	$80, $E0 ; 13
.BYTE $C0, $A0,	$80, $E0 ; 14
.BYTE $80, $C0,	$A0, $E0 ; 15
.BYTE $80, $C0,	$A0, $E0 ; 16
.BYTE $E0, $A0,	$C0, $80 ; 17
.BYTE $E0, $80,	$C0, $A0 ; 18
.BYTE $A0, $E0,	$80, $C0 ; 19
.BYTE $A0, $80,	$C0, $E0 ; 20
.BYTE $C0, $A0,	$80, $E0 ; 21
.BYTE $A0, $80,	$C0, $E0 ; 22
.BYTE $E0, $80,	$C0, $A0 ; 23
.BYTE $C0, $E0,	$A0, $80 ; 24
.BYTE $C0, $A0,	$80, $E0 ; 25
.BYTE $A0, $E0,	$80, $C0 ; 26
.BYTE $C0, $E0,	$A0, $80 ; 27
.BYTE $A0, $E0,	$80, $C0 ; 28
.BYTE $C0, $A0,	$80, $E0 ; 29
.BYTE $80, $A0,	$C0, $E0 ; 30
.BYTE $C0, $A0,	$E0, $C0 ; 31
.BYTE $E0, $80,	$C0, $A0 ; 32
.BYTE $A0, $E0,	$C0, $A0 ; 33
.BYTE $C0, $A0,	$80, $E0 ; 34
.BYTE $C0, $A0,	$80, $E0 ; 35 and Demo-level
;
;Number	of enemies (4 types, no	more than 20) per level:
Enemy_Amount_ROMArray:.BYTE $12, 2, 0, 0
.BYTE 2, 4, 0, $E	; 2
.BYTE $E, 4, 0,	2	; 3
.BYTE $A, 5, 2,	3	; 4
.BYTE 5, 2, 8, 5	; 5
.BYTE 7, 2, 9, 2	; 6
.BYTE 3, 4, 6, 7	; 7
.BYTE 7, 2, 4, 7	; 8
.BYTE 6, 4, 7, 3	; 9
.BYTE $C, 2, 4,	2	; 10
.BYTE 5, 6, 4, 5	; 11
.BYTE 8, 6, 0, 6	; 12
.BYTE 8, 8, 0, 4	; 13
.BYTE $A, 4, 0,	6	; 14
.BYTE 2, 0, $A,	8	; 15
.BYTE $10, 0, 2, 2	; 16
.BYTE 2, 2, 8, 8	; 17
.BYTE 4, 2, 6, 8	; 18
.BYTE 4, 8, 4, 4	; 19
.BYTE 8, 2, 2, 8	; 20
.BYTE 8, 2, 6, 4	; 21
.BYTE 8, 6, 2, 4	; 22
.BYTE 6, 0, 4, $A	; 23
.BYTE 4, 2, 4, $A	; 24
.BYTE 2, 8, 0, $A	; 25
.BYTE 6, 6, 4, 4	; 26
.BYTE 2, 8, 8, 2	; 27
.BYTE 2, 1, $F,	2	; 28
.BYTE $A, 4, 0,	6	; 29
.BYTE 4, 8, 4, 4	; 30
.BYTE 3, 8, 6, 3	; 31
.BYTE 8, 6, 2, 4	; 32
.BYTE 4, 8, 4, 4	; 33
.BYTE 4, $A, 0,	6	; 34
.BYTE 4, 6, 0, $A	; 35 and Demo-level


; Processes bullet flight (collision etc.)

Bullet_Fly_Handle:
LDA	#9
STA	Counter		; Process 10 bullets

@loop:
LDX	Counter
LDA	Bullet_Status,X
AND	#$F0 
CMP	#$40 
BNE	@next_Bullet_Fly_Handle	; If bullet not	flying,	move to	next
LDA	Bullet_Property,X ; Speed and armor
BNE	@__
TXA
EOR	Frame_Counter
AND	#1		; Slow bullets process every other frame
BEQ	@next_Bullet_Fly_Handle

@__:
LDA	Bullet_Status,X
AND	#3
TAY
LDA	Bullet_Coord_X_Increment_2,Y
BPL	@___
EOR	#$FF
CLC
ADC	#1

@___:
STA	Temp_X
ASL	A
ASL	A
STA	AI_X_DifferFlag
LDA	Bullet_Coord_Y_Increment_2,Y
BPL	@____
EOR	#$FF
CLC
ADC	#1

@____:
STA	Temp_Y
ASL	A
ASL	A
STA	AI_Y_DifferFlag
LDY	Bullet_Y,X
LDA	Bullet_X,X
TAX
JSR	GetSprCoord_InTiles ; Converts Spr_coord to tiles
BEQ	@getCoord_Bullet_Fly_Handle
LDX	Counter
LDA	Bullet_Y,X
CLC
ADC	AI_X_DifferFlag
STA	Spr_Y
LDA	Bullet_X,X
CLC
ADC	AI_Y_DifferFlag
STA	Spr_X
JSR	BulletToObject_Impact_Handle ; Processes bullet-object collision

@getCoord_Bullet_Fly_Handle:
LDX	Counter
LDA	Bullet_Y,X
SEC
SBC	Temp_X
TAY
LDA	Bullet_X,X
SEC
SBC	Temp_Y
TAX
JSR	GetSprCoord_InTiles ; Converts Spr_coord to tiles
BEQ	@next_Bullet_Fly_Handle
LDX	Counter
LDA	Bullet_Y,X
SEC
SBC	AI_X_DifferFlag
SEC
SBC	Temp_X
STA	Spr_Y
LDA	Bullet_X,X
SEC
SBC	AI_Y_DifferFlag
SEC
SBC	Temp_Y
STA	Spr_X
JSR	BulletToObject_Impact_Handle ; Processes bullet-object collision

@next_Bullet_Fly_Handle:
DEC	Counter
BMI	End_Bullet_Fly_Handle
JMP	@loop

End_Bullet_Fly_Handle:
RTS
; End of function Bullet_Fly_Handle



; Converts Spr_coord to	tiles

GetSprCoord_InTiles:
STX	Spr_X
STY	Spr_Y
JSR	GetCoord_InTiles ; Outputs X and Y tile	coordinates
; End of function GetSprCoord_InTiles



; Processes bullet-object collision

BulletToObject_Impact_Handle:
JSR	Temp_Coord_shl	; Transforms Temp depending on Spr_Coord
JSR	Check_Object	; Returns zero if tile is zero
BEQ	BulletToObject_Return0 ; If empty space	before bullet, exit with 0
LDA	(LowPtr_Byte),Y
AND	#$FC 
CMP	#$C8 ;  Compare with HQ tile index
BNE	@_
LDA	HQ_Status	; 80=HQ	target,	if zero	then destroyed
BEQ	@_		; If 0,	explode	HQ
LDA	#$27 ; '''      ; Explode HQ
STA	HQ_Status	; Initial explosion animation frame (7 frames 4	frames each)
LDA	#1
STA	Snd_HQExplode
STA	Snd_PlayerExplode
JSR	Draw_Destroyed_HQ ; Draws destroyed HQ
LDX	Counter
LDA	#$33 ;  Make ricochet on bullet
STA	Bullet_Status,X
JMP	BulletToObject_Return0

@_:
LDA	(LowPtr_Byte),Y
CMP	#$12		; If >$12 (water, forest, ice, etc.), bullets pass through (finish processing)
BCS	BulletToObject_Return0
LDX	Counter
LDA	#$33 
STA	Bullet_Status,X	; 3 ricochet animation frames, which hold 3 frames each
LDA	(LowPtr_Byte),Y
CMP	#$11		; Screen border
BEQ	Armored_Wall
LDA	Bullet_Property,X ; Speed and armor
AND	#2
BEQ	@__		; If armored, destroy object
LDA	#0
JSR	Draw_Tile	; Draw empty tile instead of brick
LDA	#1
STA	Snd_Brick_Ricochet
JMP	BulletToObject_Return0

@__:
LDA	(LowPtr_Byte),Y
CMP	#$10		; Armor	tile
BEQ	Armored_Wall
CPX	#2		; Collision with brick wall
BCS	BulletToObject_Return1 ; Sounds	only player hits
LDA	#1
STA	Snd_Brick_Ricochet

BulletToObject_Return1:	; Draws	correct	hole in	brick wall
JSR	Draw_Destroyed_Brick
LDA	#1
RTS

Armored_Wall:
CPX	#2
BCS	BulletToObject_Return0 ; Sound only player ricochets
LDA	#1
STA	Snd_ArmourRicochetWall

BulletToObject_Return0:
LDA	#0
RTS
; End of function BulletToObject_Impact_Handle



; Processes bullet-tank	collision

BulletToTank_Impact_Handle:
LDA	#1
STA	Counter		; First	process	only players (enemy hits player)

@loop:
LDX	Counter
LDA	Tank_Status,X
BPL	@jump_Next_Player_Tank_Impact ;	If tank	exploding, move	to next
CMP	#$E0 
BCC	@notRespawn	; If tank not respawning, move to next

@jump_Next_Player_Tank_Impact:
JMP	@next_Player_Tank_Impact

@notRespawn:
LDA	#7
STA	Counter2	; 8 possible enemy bullets

@loop_2:
LDY	Counter2
LDA	Bullet_Status,Y
AND	#$F0 
CMP	#$40 
BNE	@next_Bullet_Tank_Impact
LDA	Bullet_X,Y
SEC
SBC	Tank_X,X
BPL	@checkMinX_TankImpact
EOR	#$FF
CLC
ADC	#1		; Calculate distance between tank and bullet by	X

@checkMinX_TankImpact:
CMP	#$A
BCS	@next_Bullet_Tank_Impact
LDA	Bullet_Y,Y
SEC
SBC	Tank_Y,X
BPL	@checkMinY_TankImpact
EOR	#$FF
CLC
ADC	#1		; Calculate distance by	Y

@checkMinY_TankImpact:
CMP	#$A
BCS	@next_Bullet_Tank_Impact
LDA	#$33 
STA	Bullet_Status,Y	; Set ricochet status
LDA	Invisible_Timer,X ; Force field	around player after spawning
BEQ	@explode_Player_Tank_Impact
LDA	#0
STA	Bullet_Status,Y	; Clear	bullet
JMP	@next_Bullet_Tank_Impact

@explode_Player_Tank_Impact:
LDA	#$73 
STA	Tank_Status,X
LDA	#1
STA	Snd_PlayerExplode
LDA	#0
STA	Player_Type,X	; Player tank type
STA	Tank_Type,X
JMP	@next_Player_Tank_Impact

@next_Bullet_Tank_Impact:
DEC	Counter2
LDA	Counter2
CMP	#1		; Move to next bullet
BNE	@loop_2

@next_Player_Tank_Impact:
DEC	Counter
BPL	@loop
LDA	#7
STA	Counter		; After	processing player hit, start processing	enemies	(player	hits enemy)

@loop_3:
LDX	Counter
LDA	Tank_Status,X
BPL	@jumpNext_Enemy_Tank_Impact
CMP	#$E0 ;  If tank exploded or respawning, move to next
BCC	@notExploded

@jumpNext_Enemy_Tank_Impact:
JMP	@next_Enemy_Tank_Impact

@notExploded:
LDA	#9
STA	Counter2	; 10 bullets

@loop_4:
LDA	Counter2
AND	#6
BEQ	@conterEqual
JMP	@next_Bullet2_Tank_Impact

@conterEqual:
LDY	Counter2
LDA	Bullet_Status,Y
AND	#$F0 
CMP	#$40 
BEQ	@load_X_TankImpact
JMP	@next_Bullet2_Tank_Impact

@load_X_TankImpact:
LDA	Bullet_X,Y
SEC
SBC	Tank_X,X
BPL	@checkMinX2_TankImpact
EOR	#$FF
CLC
ADC	#1

@checkMinX2_TankImpact:
CMP	#$A
BCS	@next_Bullet2_Tank_Impact
LDA	Bullet_Y,Y
SEC
SBC	Tank_Y,X
BPL	@checkMinY2_TankImpact
EOR	#$FF
CLC
ADC	#1		; Calculate distance between tank and bullet by	both axes

@checkMinY2_TankImpact:
CMP	#$A
BCS	@next_Bullet2_Tank_Impact
LDA	#$33 ;  Make ricochet
STA	Bullet_Status,Y
LDA	Tank_Type,X
AND	#4
BEQ	@skip_BonusHandle_TankImpact ; If tank was bonus, output bonus
JSR	Bonus_Appear_Handle ; Outputs random bonus on screen
LDA	Tank_Type,X
CMP	#$E4 
BNE	@skip_BonusHandle_TankImpact
DEC	Tank_Type,X	; If tank armored, on hit decrease armor

@skip_BonusHandle_TankImpact:
LDA	Tank_Type,X
AND	#3
BEQ	@explode_Enemy_Tank_Impact
DEC	Tank_Type,X
LDA	#1
STA	Snd_ArmourRicochetTank ; Tank armored
JMP	@next_Bullet2_Tank_Impact

@explode_Enemy_Tank_Impact:
LDA	#$73 
STA	Tank_Status,X	; Blow up tank
LDA	#1
STA	Snd_EnemyExplode
LDA	Tank_Type,X
LSR	A
LSR	A
LSR	A
LSR	A
LSR	A
SEC
SBC	#4
TAX
LDA	Counter2
AND	#1
STA	Spr_X
BNE	@scndPlayerKll_Tank_Impact
INC	Enmy_KlledBy1P_Count,X
JMP	@score_TankImpact

@scndPlayerKll_Tank_Impact:
INC	Enmy_KlledBy2P_Count,X

@score_TankImpact:
LDA	Level_Mode
CMP	#2
BEQ	@next_Enemy_Tank_Impact	; During demo-level, points not	added
LDA	EnemyKill_Score,X ; Points*10 for killing each of 4 enemy types
JSR	Num_To_NumString ; Converts value in A to NumString
LDA	Spr_X
TAX
JSR	Add_Score	; Adds number from NumString to	player X's score
JSR	Add_Life	; After	frag, start counting points
JMP	@next_Enemy_Tank_Impact

@next_Bullet2_Tank_Impact:
DEC	Counter2
BMI	@next_Enemy_Tank_Impact
JMP	@loop_4

@next_Enemy_Tank_Impact:
DEC	Counter
LDA	Counter
CMP	#1
BEQ	@pvp
JMP	@loop_3

@pvp:
LDA	#1
STA	Counter		; This time consider player hitting player

@loop_5:
LDX	Counter
LDA	Tank_Status,X
BPL	@jump_Next_Player2_Tank_Impact
CMP	#$E0 ;  If player respawning, or exploded, move to other
BCC	@notRespawn_2

@jump_Next_Player2_Tank_Impact:
JMP	@next_Player2_Tank_Impact

@notRespawn_2:
LDA	#9
STA	Counter2	; 10 bullets

@loop_6:
LDA	Counter2
AND	#6
BNE	@next_Bullet3_Tank_Impact
LDY	Counter2
LDA	Bullet_Status,Y
AND	#$F0 
CMP	#$40 
BNE	@next_Bullet3_Tank_Impact
LDA	Counter
EOR	Counter2
AND	#1
BEQ	@next_Bullet3_Tank_Impact
LDA	Bullet_X,Y
SEC
SBC	Tank_X,X
BPL	@checkMinX3_TankImpact
EOR	#$FF
CLC
ADC	#1

@checkMinX3_TankImpact:
CMP	#$A
BCS	@next_Bullet3_Tank_Impact
LDA	Bullet_Y,Y
SEC
SBC	Tank_Y,X
BPL	@checkMinY3_TankImpact ; Calculate distances by	both axes between tank and bullet
EOR	#$FF
CLC
ADC	#1

@checkMinY3_TankImpact:	; Calculate distances by both axes between tank	and bullet
CMP	#$A
BCS	@next_Bullet3_Tank_Impact
LDA	#$33 
STA	Bullet_Status,Y	; Make ricochet
LDA	Invisible_Timer,X ; Force field	around player after spawning
BEQ	@checkBlink_TankImpact
LDA	#0
STA	Bullet_Status,Y	; Clear	bullet
JMP	@next_Bullet3_Tank_Impact

@checkBlink_TankImpact:	; Friendly fire	timer
LDA	Player_Blink_Timer,X
BNE	@next_Bullet3_Tank_Impact
LDA	Level_Mode
CMP	#2
BEQ	@next_Bullet3_Tank_Impact ; On demo level no Friendly Fire
LDA	#$C8 
STA	Player_Blink_Timer,X ; Reset timer
JMP	@next_Player2_Tank_Impact

@next_Bullet3_Tank_Impact:
DEC	Counter2
BPL	@loop_6

@next_Player2_Tank_Impact:
DEC	Counter
BPL	@loop_5
RTS
; End of function BulletToTank_Impact_Handle

EnemyKill_Score:.BYTE $10, $20,	$30, $40 ; Points*10 for killing each of 4 enemy types


; Outputs random bonus on screen

Bonus_Appear_Handle:
LDA	#1
STA	Snd_BonusAppears ; Play	bonus appearance music

@_:			; RNG, result in A
JSR	Get_Random_A
AND	#3		; 3 possible X coordinates of appearance
JSR	Multiply_Bonus_Coord ; A := ((A	* 6) + 6) * 8
STA	Bonus_X
JSR	Get_Random_A	; RNG, result in A
AND	#3		; 3 possible Y coordinates of appearance
JSR	Multiply_Bonus_Coord ; A := ((A	* 6) + 6) * 8
STA	Bonus_Y		; Bonus	appears	in random place
LDA	#$FF
STA	Bonus_Number	; Determines bonus type
LDA	#0
STA	BonusPts_TimeCounter
JSR	Bonus_Handle	; Processes bonus pickup if present
LDA	BonusPts_TimeCounter
BNE	@_
JSR	Get_Random_A	; RNG, result in A
AND	#7		; 8 bonus types
TAY
LDA	BonusNumber_ROM_Array,Y	; Bonus	numbers	(go in order)
STA	Bonus_Number	; Determines bonus type
LDA	#0
STA	BonusPts_TimeCounter ; Bonus not yet taken
LDX	Counter
LDY	Counter2
RTS
; End of function Bonus_Appear_Handle

;Upgrade indexes. 6 and	7 were planned but later replaced
;with 4	and 3, so these	upgrades appear	more frequently.
BonusNumber_ROM_Array:.BYTE 0, 1, 2, 3,	4, 5, 4, 3 ; Bonus numbers (go in order)


; A := ((A * 6)	+ 6) * 8

Multiply_Bonus_Coord:
STA	Temp
ASL	A
CLC
ADC	Temp
ASL	A
CLC
ADC	#6
ASL	A
ASL	A
ASL	A
RTS
; End of function Multiply_Bonus_Coord



; Processes collision of two bullets if	present

BulletToBullet_Impact_Handle:
LDA	#9
STA	Counter		; 10 bullets

@loop:
LDA	Counter
AND	#6
BNE	@next_Bullet_Bulllet_Impact
LDX	Counter
LDA	Bullet_Status,X
AND	#$F0 
CMP	#$40 
BNE	@next_Bullet_Bulllet_Impact ; If bullet	not flying, process next
LDA	#9
STA	Counter2	; 10 bullets

@loop_2:
LDA	Counter2
TAY
AND	#7
STA	Temp
LDA	Counter
AND	#7
CMP	Temp
BEQ	@next_Bullet2_Bulllet_Impact ; Bullet itself not checked for collision
LDA	Bullet_Status,Y
AND	#$F0 
CMP	#$40 
BNE	@next_Bullet2_Bulllet_Impact ; If bullet not flying, move to next
LDA	Bullet_X,Y
SEC
SBC	Bullet_X,X
BPL	@checkMinX_BulletImpact	; Determine X distance between 2 bullets
EOR	#$FF
CLC
ADC	#1

@checkMinX_BulletImpact:
CMP	#6
BCS	@next_Bullet2_Bulllet_Impact ; If >6, move to next
LDA	Bullet_Y,Y
SEC
SBC	Bullet_Y,X
BPL	@checkMinY_BulletImpact	; If < 6, then check Y distance	between	two bullets
EOR	#$FF
CLC
ADC	#1

@checkMinY_BulletImpact:
CMP	#6
BCS	@next_Bullet2_Bulllet_Impact ; If >6, then move	to next
LDA	#0
STA	Bullet_Status,X
STA	Bullet_Status,Y	; Destroy both bullets

@next_Bullet2_Bulllet_Impact:
DEC	Counter2
BPL	@loop_2

@next_Bullet_Bulllet_Impact:
DEC	Counter
BPL	@loop
RTS
; End of function BulletToBullet_Impact_Handle



; Processes bonus pickup if present

Bonus_Handle:
LDA	Bonus_X
BEQ	@exit
LDA	BonusPts_TimeCounter
BNE	@exit
LDA	#1		; Start	with second player
STA	Tank_Num	; Tank number of the player, when processing bonus pickup

@loop:			; Tank number of the player, when processing bonus pickup
LDX	Tank_Num
LDA	Tank_Status,X
BPL	@decNumber	; Move to next tank
CMP	#$E0 
BCS	@decNumber	; If tank exploded or respawning, don't consider it
LDA	Tank_X,X
SEC
SBC	Bonus_X
BPL	@skip
EOR	#$FF
CLC
ADC	#1		; Calculate distance from tank to bonus	by X

@skip:
CMP	#$C
BCS	@decNumber	; Move to next tank
LDA	Tank_Y,X
SEC
SBC	Bonus_Y
BPL	@skip_2
EOR	#$FF
CLC
ADC	#1		; Calculate distance from tank to bonus	by Y

@skip_2:
CMP	#$C
BCS	@decNumber	; Move to next tank
LDA	#$32 ;  Time of points display for bonus (frames)
STA	BonusPts_TimeCounter
LDA	Bonus_Number	; Determines bonus type
BMI	@exit
LDA	Level_Mode
CMP	#2		; In demo level	mode points not	added
BEQ	@bonus_Command	; Perform bonus	actions
LDA	#$50 ;  500 points given for bonus
JSR	Num_To_NumString ; Converts value in A to NumString
LDX	Tank_Num	; Tank number of the player, when processing bonus pickup
JSR	Add_Score	; Adds number from NumString to	player X's score
JSR	Add_Life	; Adds one life	if player earned 200K points
LDX	Tank_Num	; Tank number of the player, when processing bonus pickup
LDA	#1
STA	Snd_BonusTaken	; Play melody for taking bonus

@bonus_Command:		; Perform bonus	actions
LDA	Bonus_Number
ASL	A		; Two-byte pointer
TAY
LDA	Bonus_JumpTable,Y
STA	LowPtr_Byte
LDA	Bonus_JumpTable+1,Y
STA	HighPtr_Byte
PLA
PLA
JMP	(LowPtr_Byte)

@decNumber:		; Move to next tank
DEC	Tank_Num
BPL	@loop

@exit:
RTS
; End of function Bonus_Handle

Bonus_JumpTable:.WORD Bonus_Helmet
.WORD Bonus_Watch
.WORD Bonus_Shovel
.WORD Bonus_Star
.WORD Bonus_Grenade
.WORD Bonus_Life
.WORD Bonus_Pistol	; Not used and does nothing, however has its bonus icon



Bonus_Helmet:
LDA	#10		; Creates field	around tank
STA	Invisible_Timer,X ; Force field	around player after spawning
RTS
; End of function Bonus_Helmet




Bonus_Watch:
LDA	#10		; Stops	all enemies
STA	EnemyFreeze_Timer
RTS
; End of function Bonus_Watch




Bonus_Shovel:
LDA	HQ_Status	; Builds armor around HQ
BPL	End_Bonus_Shovel
JSR	Draw_ArmourHQ	; Draws	HQ with	armor
LDA	#20
STA	HQArmour_Timer	; Timer	for armor around the HQ

End_Bonus_Shovel:
RTS
; End of function Bonus_Shovel




Bonus_Star:
LDA	Player_Type,X	; Converts player to next type
CMP	#$60 
BEQ	End_Bonus_Star	; If reached maximum type, exit
CLC
ADC	#$20 ;  Make tank next type
STA	Player_Type,X	; Player tank type
STA	Tank_Type,X

End_Bonus_Star:
RTS
; End of function Bonus_Star




Bonus_Grenade:
LDA	#7		; Explodes all enemies
STA	Counter		; Start	with last enemy
LDA	#1
STA	Snd_EnemyExplode

Bonus_Grenade_Loop:
LDY	Counter
LDA	Tank_Status,Y
BPL	Explode_Next
CMP	#$E0 
BCS	Explode_Next	; If enemy exploding or	respawning, don't explode it
LDA	#$73 ;  Explode tank
STA	Tank_Status,Y
LDA	#0
STA	Tank_Type,Y

Explode_Next:
DEC	Counter
LDA	Counter
CMP	#1		; Don't explode players
BNE	Bonus_Grenade_Loop
RTS
; End of function Bonus_Grenade




Bonus_Life:
INC	Player1_Lives,X	; Has tank type. Adds one life
LDA	#1
STA	Snd_Ancillary_Life1
STA	Snd_Ancillary_Life2 ; Play sound through both channels

Bonus_Pistol:		; Not used and does nothing, however has its bonus icon
RTS
; End of function Bonus_Life

;Data associated with bullet rendering
;Loaded	from $E622 (same array as at $D3D5)
Bullet_Coord_X_Increment_2:.BYTE 0, $FF, 0, 1
;Loaded	from $E632
Bullet_Coord_Y_Increment_2:.BYTE $FF, 0, 1, 0


; Stops	sound, enables channels	etc. (similar to Load in NSF format)

Sound_Stop:
LDA	#%00001111
STA	SND_MASTERCTRL_REG ; Enable audio channels 0,1,2,3
LDA	#%11000000
STA	JOYPAD_PORT2	; Enable Vertical Clock	Signal (external) and disable internal
LDA	#28		; Fill with zeros area 300-31F (each byte) and 31F-3FC (every 8	bytes)
STA	Sound_CurrentData_Ptr
LDA	#3
STA	Sound_CurrentData_Ptr+1
LDX	#0
LDY	#0

@_:
TYA
STA	(Sound_CurrentData_Ptr),Y
STA	Sound_PlaybackState,X ;	Stop all sounds
CLC
LDA	Sound_CurrentData_Ptr
ADC	#8
STA	Sound_CurrentData_Ptr
BCC	@__
INC	Sound_CurrentData_Ptr+1

@__:
INX
CPX	#28		; 28 sound slots
BNE	@_
RTS
; End of function Sound_Stop



; Similar to Play in NSF format

Play_Sound:
LDA	Pause_Flag	; If not zero, it's pause mode
BNE	skip
LDA	#$1C
STA	Sound_NumberOfSlots ; Number of	active sound slots (0x1C normally, 1 when paused)
BPL	clearChannels

skip:
LDA	#1
STA	Sound_NumberOfSlots ; Number of	active sound slots (0x1C normally, 1 when paused)

clearChannels:
LDA	#0
LDX	#3

loopChannels:
STA	SoundChannels,X
DEX
BPL	loopChannels
LDA	#0
STA	Sound_CurrentSlot
LDA	#<Sound_DataBlocks
STA	Sound_CurrentData_Ptr
LDA	#>Sound_DataBlocks
STA	Sound_CurrentData_Ptr+1	; set pointer to 31C (Sound_DataBlocks)	table

playLoop:
LDX	Sound_CurrentSlot
LDA	Sound_PlaybackState,X
BEQ	endProcessing	; skip if not playing
LDY	#0
LDA	(Sound_CurrentData_Ptr),Y
BEQ	endProcessing	; next data
CMP	#5
BCC	gt5
SEC			; convert from adpcm to	normal channel
SBC	#5
TAX
LDA	#1
STA	SoundChannels,X
JMP	endProcessing	; next data

gt5:
TAX
DEX
LDA	SoundChannels,X
BNE	endProcessing	; next data
LDA	#1
STA	SoundChannels,X
TXA
TAY
CLC
ADC	#5
LDY	#0
STA	(Sound_CurrentData_Ptr),Y
TXA
ASL	A
ASL	A
TAX
LDA	#4
STA	Sound_Temp

writeToRegistersLoop:
INY
LDA	(Sound_CurrentData_Ptr),Y
STA	SND_SQUARE1_REG,X ; pAPU Pulse #1 Control Register (W)
INX
DEC	Sound_Temp
BNE	writeToRegistersLoop

endProcessing:		; next data
CLC
LDA	Sound_CurrentData_Ptr
ADC	#8
STA	Sound_CurrentData_Ptr
BCC	skip_2
INC	Sound_CurrentData_Ptr+1

skip_2:
INC	Sound_CurrentSlot
LDA	Sound_CurrentSlot
CMP	Sound_NumberOfSlots ; Number of	active sound slots (0x1C normally, 1 when paused)
BCC	playLoop
LDX	#0

SilencingLoop:
STX	Sound_Temp
LDA	SoundChannels,X
BNE	skipSilencing	; if active, don't silence
TXA
ASL	A
ASL	A
TAX
ASL	A
AND	#$10
EOR	#$10
STA	SND_SQUARE1_REG,X ; pAPU Pulse #1 Control Register (W)

skipSilencing:
LDX	Sound_Temp
INX
CPX	#4
BCC	SilencingLoop
LDY	#0
STY	Sound_CurrentSlot
LDA	#<Sound_DataBlocks
STA	Sound_CurrentData_Ptr
LDA	#>Sound_DataBlocks
STA	Sound_CurrentData_Ptr+1

mainProcessingLoop:	; process sound	bytecode
LDX	Sound_CurrentSlot
LDA	Sound_PlaybackState,X
BEQ	advanceToNextSlot ; if slot is inactive, skip process
CMP	#1		; is it	freshly	triggered?
BNE	handleDurationCountdown
INC	Sound_PlaybackState,X ;	mark as	initialized
JMP	initializeNewSound ; load sound	data and process bytecode

advanceToNextSlot:
CLC
LDA	Sound_CurrentData_Ptr
ADC	#8		; move pointer +8 bytes
STA	Sound_CurrentData_Ptr
BCC	nextSlot
INC	Sound_CurrentData_Ptr+1

nextSlot:
INC	Sound_CurrentSlot
LDA	Sound_CurrentSlot
CMP	Sound_NumberOfSlots ; Number of	active sound slots (0x1C normally, 1 when paused)
BCC	mainProcessingLoop ; process sound bytecode
RTS

handleDurationCountdown:
LDY	#7
LDA	(Sound_CurrentData_Ptr),Y ; load duration counter
SEC
SBC	#1		; decrement
STA	(Sound_CurrentData_Ptr),Y
BEQ	loadSoundPtr	; if expired, load next	command
BNE	advanceToNextSlot

initializeNewSound:	; load sound data and process bytecode
LDA	#0
LDY	#5
STA	(Sound_CurrentData_Ptr),Y
JSR	Load_Snd_Ptr	; load pointer to stream
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#0
STA	(Sound_CurrentData_Ptr),Y ; store to offsets in	sound block
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#1
STA	(Sound_CurrentData_Ptr),Y
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#2
STA	(Sound_CurrentData_Ptr),Y
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#4
STA	(Sound_CurrentData_Ptr),Y
LDY	#0
LDA	(Sound_CurrentData_Ptr),Y
CMP	#4
BNE	readNextCommandByte
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#3
STA	(Sound_CurrentData_Ptr),Y
BPL	readNextCommandByte

loadSoundPtr:
JSR	Load_Snd_Ptr

readNextCommandByte:	; Reads	next byte from sound data stream
JSR	Sound_LoadNextByte
CMP	#$E8 ;  is it special command?
BCS	specialCommand
CMP	#$60 ;  is it note data?
BEQ	handleNote
BCC	processFrequencyLookup
SBC	#$60 
LDY	#6
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte

processFrequencyLookup:
PHA
AND	#$F8 
LSR	A
LSR	A
TAX
LDA	Frequency_LUT,X	; Frequency lookup table that converts note values into	APU timer period values
STA	Sound_Temp
LDA	Frequency_LUT+1,X ; Frequency lookup table that	converts note values into APU timer period values
STA	Sound_Temp2
PLA
AND	#7
BEQ	skip_3
TAX

loopSoundTemp:
LSR	Sound_Temp
ROR	Sound_Temp2
DEX
BNE	loopSoundTemp

skip_3:
LDY	#4
LDA	(Sound_CurrentData_Ptr),Y
AND	#$F8 
ORA	Sound_Temp
STA	(Sound_CurrentData_Ptr),Y
LDA	Sound_Temp2
DEY
STA	(Sound_CurrentData_Ptr),Y
LDY	#0
LDA	(Sound_CurrentData_Ptr),Y
CMP	#5
BCC	handleNote
SEC
SBC	#4
STA	(Sound_CurrentData_Ptr),Y

handleNote:
LDY	#6
LDA	(Sound_CurrentData_Ptr),Y
INY
STA	(Sound_CurrentData_Ptr),Y
JMP	advanceToNextSlot

specialCommand:
SBC	#$E8 
JSR	Sound_DispatchCommand ;	Dispatches to command handlers via jump	table
; End of function Play_Sound

Sound_Command_JumpTable:.WORD Sound_Command_StopReset ;	Pointers to indirect jump in subroutines below (at enemy explosion $ECD9)
.WORD Sound_Command_SetDutyCycle ; read	next byte from stream
.WORD Sound_Command_SetVolume
.WORD Sound_Command_SetVolumeAlt
.WORD Sound_Command_SetSweep
.WORD Sound_Command_SetTimerHigh
.WORD Sound_Command_SetDutyVolume
.WORD Sound_Command_ClearCounters
.WORD Sound_Command_LoopCount0
.WORD Sound_Command_LoopCount1
.WORD Sound_Command_LoopCount2
.WORD Sound_Command_AdvancePointer ; increment data pointer offset
.WORD Sound_Command_AdvancePointer ; increment data pointer offset
.WORD Sound_Command_AdvancePointer ; increment data pointer offset
.WORD Sound_Command_AdvancePointer ; increment data pointer offset
.WORD Sound_Command_AdvancePointer ; increment data pointer offset
.WORD Sound_Command_AdvancePointer ; increment data pointer offset
.WORD Sound_Command_JumpToOffset


; Stop/reset sound slot

Sound_Command_StopReset:
LDX	Sound_CurrentSlot
LDA	#0
STA	Sound_PlaybackState,X
LDY	#0
STA	(Sound_CurrentData_Ptr),Y
LDY	#5
LDA	(Sound_CurrentData_Ptr),Y
SEC
SBC	#1
STA	(Sound_CurrentData_Ptr),Y
JMP	advanceToNextSlot
; End of function Sound_Command_StopReset



; read next byte from stream

Sound_Command_SetDutyCycle:
JSR	Sound_LoadNextByte ; Didn't execute
STA	Sound_Temp
LDY	#1
LDA	(Sound_CurrentData_Ptr),Y
AND	#%111111
ORA	Sound_Temp
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_SetDutyCycle




Sound_Command_SetVolume:
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
STA	Sound_Temp
LDY	#1
LDA	(Sound_CurrentData_Ptr),Y
AND	#$C0 
ORA	Sound_Temp
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_SetVolume




Sound_Command_SetVolumeAlt:
JSR	Sound_LoadNextByte ; Didn't execute
STA	Sound_Temp
LDY	#1
LDA	(Sound_CurrentData_Ptr),Y
AND	#Sound_CurrentData_Ptr
ORA	Sound_Temp
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_SetVolumeAlt




Sound_Command_SetSweep:
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#2
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_SetSweep




Sound_Command_SetTimerHigh:
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#4
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_SetTimerHigh




Sound_Command_SetDutyVolume:
JSR	Sound_LoadNextByte ; Reads next	byte from sound	data stream
LDY	#1
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_SetDutyVolume




Sound_Command_ClearCounters:
LDA	#0
LDX	#2

@_:
STA	Sound_LoopCounter0,X
DEX
BPL	@_
JMP	readNextCommandByte
; End of function Sound_Command_ClearCounters




Sound_Command_LoopCount0:
LDX	#0
BEQ	equal0

Sound_Command_LoopCount1:
LDX	#1
.BYTE $2C

Sound_Command_LoopCount2:
LDX	#2

equal0:			; Reads	next byte from sound data stream
JSR	Sound_LoadNextByte
INC	Sound_LoopCounter0,X
CMP	Sound_LoopCounter0,X
BNE	Sound_Command_JumpToOffset
LDA	#0
STA	Sound_LoopCounter0,X
BEQ	Sound_Command_AdvancePointer ; increment data pointer offset

Sound_Command_AdvancePointer: ;	increment data pointer offset
LDY	#5
LDA	(Sound_CurrentData_Ptr),Y
CLC
ADC	#1
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte

Sound_Command_JumpToOffset: ; Reads next byte from sound data stream
JSR	Sound_LoadNextByte
LDY	#5
STA	(Sound_CurrentData_Ptr),Y
JMP	readNextCommandByte
; End of function Sound_Command_LoopCount0




Load_Snd_Ptr:
LDA	Sound_CurrentSlot
ASL	A		; Since	pointer	is two-byte
TAX
LDA	Sound_PtrTbl,X
STA	Sound_DataPtr
LDA	Sound_PtrTbl+1,X
STA	Sound_DataPtr+1
RTS
; End of function Load_Snd_Ptr



; Reads	next byte from sound data stream

Sound_LoadNextByte:
LDA	Sound_CurrentSlot
LDY	#5
LDA	(Sound_CurrentData_Ptr),Y
TAY
LDA	(Sound_DataPtr),Y
PHA
INY
TYA
LDY	#5
STA	(Sound_CurrentData_Ptr),Y
PLA
RTS
; End of function Sound_LoadNextByte



; Dispatches to	command	handlers via jump table

Sound_DispatchCommand:
ASL	A
TAY
INY
PLA
STA	Sound_Temp
PLA
STA	Sound_Temp2
LDA	(Sound_Temp),Y
TAX
INY
LDA	(Sound_Temp),Y
STA	Sound_Temp2
STX	Sound_Temp
JMP	(Sound_Temp)
; End of function Sound_DispatchCommand

Frequency_LUT:.WORD $F207, $8007, $1407, $AE06,	$4306 ;	Frequency lookup table that converts note values into APU timer	period values
.WORD $F405, $9E05, $4E05, $205, $BA04,	$7604
.WORD $3604

;Pointers to sound data	(28 sounds)
Sound_PtrTbl:.WORD Sound_Pause
.WORD Sound_Battle1
.WORD Sound_Battle2
.WORD sound_Battle3
.WORD sound_Ancillary_Life1
.WORD sound_Ancillary_Life2
.WORD sound_BonusTaken
.WORD sound_PlayerExplode
.WORD sound_Unknown1
.WORD sound_BonusAppears
.WORD sound_EnemyExplode
.WORD sound_HQExplode
.WORD sound_BrickRicochet
.WORD sound_ArmourRicochetWall
.WORD sound_ArmourRicochetTank
.WORD sound_Shoot
.WORD sound_Ice
.WORD sound_Move
.WORD sound_Engine
.WORD sound_PtsCount1
.WORD sound_PtsCount2
.WORD sound_RecordPts1
.WORD sound_RecordPts2
.WORD sound_RecordPts3
.WORD sound_GameOver1
.WORD sound_GameOver2
.WORD sound_GameOver3
.WORD sound_BonusPts

;Sound data:
;$E8 - end of sound
;If the	sound is looped	(move, engine),	no end byte
Sound_Battle1:.BYTE   1,$81,$7F,$40,$EF,$68,$1B,$2B,$33,$F0,  2,  6,$33,$43,$53,$F0
.BYTE	2, $C,$43,$53,	4,$F0,	2,$12,$5B, $C,$1C,$F0,	2,$18,$78,$1C
.BYTE $68,$1C,$1C,$1C,$78,$1C,$E8
Sound_Battle2:.BYTE 3,$10,$7F,8,$78,$1A,$68,$1A,$F1,3,7,$78,$32,$68,$32,$F1
.BYTE 3,$E,$78,$42,$68,$42,$F1,3,$15,$5A,$F1,3,$19,$B,$F1,3
.BYTE $1D,$78,$52,$68,$52,$F1,3,$24,$78,$52,$E8
sound_Battle3:.BYTE   2,$81,$7F,$40,$78,$51,$68,$51,$F2,  3,  7,$78, $A,$68, $A,$F2
.BYTE	3, $E,$78,$1A,$68,$1A,$F2,  3,$15,$32,$F2,  3,$19,$42,$F2,  3
.BYTE $1D,$78,$3A,$68,$3A,$F2,	3,$24,$78,$3A,$E8
sound_PlayerExplode:.BYTE   4,$1F,$7F,$30, $A,$62,$49,$49,$EA,$1E,$49,$49,$EA,$1D,$49,$49
.BYTE $EA,$1C,$49,$49,$EA,$1B,$49,$49,$EA,$1A,$49,$EA,$19,$49,$EA,$18
.BYTE $49,$E8
sound_Unknown1:.BYTE   2,$1F,$7F,$30,$62,  0,  1,  0,$EA,$1E,  1,  0,$EA,$1D,  1,  0
.BYTE	1,  0,$EA,$1C,	1,$EA,$1B,  0,$EA,$1A,	1,$EA,$19,  0,$E8
sound_HQExplode:.BYTE	2,$20,$7F,$30,$63,$1A,$12,$51,$31,$19,$11,$50,$30,$18,$E8
sound_EnemyExplode:.BYTE   4,$1F,$7F,$40, $A,$62,$51,$EA,$1E,$51,$EA,  8,$6A,$51,$E8
sound_Shoot:.BYTE   1,$8F,$82,$10,$6F,$2C,$E8
sound_BonusTaken:.BYTE	 2,$80,$7F,$40,$63,$52,$1B,$3B,$53,$4A,$13,$33,$4B,$1B,$3B,$53
.BYTE $1C,$3C,$E8
Sound_Pause:.BYTE   2,$82,$7F,$40,$64,$1B,$2B,$3B,$1C,$2C,$3C,$6C,$53,$E8
sound_BonusPts:.BYTE   2,$82,$7F,$40,$63,$53,$1B,$1C,$3B,$3C,$53,$6A,$54,$E8
sound_BonusAppears:.BYTE   2,$60,$7F,$40,$64,$52,$3A,$52,  3,$52,  3,$13,$1B,$E8
sound_ArmourRicochetWall:.BYTE	 2,$D5,$7F,  0,$62,$1C,$1D,$E8
sound_BrickRicochet:.BYTE   3,	7,$7F,	8,$61,$3A,$13,$22,$E8
sound_ArmourRicochetTank:.BYTE	 2,$40,$7F,  0,$61,$3D,$62,$45,$EA,$10,$28,$E8
sound_PtsCount1:.BYTE	2,$80,$7F,$18,$61,$39,$E8
sound_PtsCount2:.BYTE	4,  0,$7F,$28, $A,$61,$28,$E8
sound_Engine:.BYTE   2,$8C,$94,$40,$61,$10,$64,$18,$F9,	 5
sound_Move:.BYTE   2,$80,$94,$48,$62,$40,$48,$F9,  5
sound_Ice:.BYTE	  1,$1F,$7F,$28,$61,$22,$42,$5A,$1B,$E8
sound_Ancillary_Life1:.BYTE   1,$A0,$7F,$40,$66,$1C,$3C,$1C,$53,$1C,$3C,  5,$72,$54,$E8
sound_Ancillary_Life2:.BYTE   2,$90,$7F,$40,$62,$38,$66,$EA,$20,$3B,$53,$3B,$1B,$3B,$53,$1C
.BYTE $6A,$14,$E8
sound_RecordPts1:.BYTE	 1,$B8,$7F,$40,$EF,$65,	$C,$53,$F0, $C,	 5, $C,$53,$F0,	$C, $B
.BYTE $34,$24,$F0,  8,$10,$EA,$30,$B0,$50,$EA,$20,$9C,$54,$E8
sound_RecordPts2:.BYTE	 2,$B8,$7F,$40,$65,$43,$33,$F1,	$C,  4,$43,$33,$F1, $C,	$A,$14
.BYTE $4B,$F1,	8, $F,$EA,$3A,$30,$50,	9,$29,$31,$51, $A,$2A,$32,$52
.BYTE  $B,$2B,$33,$53, $C,$2C,$9C,$EA,$20,$2C,$E8
sound_RecordPts3:.BYTE	 3,  0,$7F,  8,$A1,  1,	 1,$EE,$15,$6A,	$B, $B,	$B,$EE,$22,$6F
.BYTE $33,$65,$43,$7E,$EE,$33,$53,$6A,$EE,$15,$43,$33,$53,$6F,$EE,$22
.BYTE $13,$65,$23,$7E,$EE,$33,$33,$6A,$EE,$15,$23,$13,$4A,$9C,$EE,$FF
.BYTE $32,$E8
sound_GameOver1:.BYTE	1,$42,$7F,$40,$66,$1B, $B,$78,$1B,$68,$52,$42,$32,$1A,$1A,$1A
.BYTE $78,$1A,$E8
sound_GameOver2:.BYTE	2,$82,$7F,$40,$66,$52,$52,$78,$52,$68,$32,$2A,$12,$1A,$1A,$1A
.BYTE $78,$1A,$E8
sound_GameOver3:.BYTE	3,$10,$7F,  8,$66,$3B,$33,$78,$3B,$68,$1B, $B,$52,$52,$52,$52
.BYTE $78,$52,$E8
;Padding to round number:
.res $F000- *, $FF



Load_Level:
CMP	#$FF
BNE	@normalLevell
LDA	#$24 ;  Demo-level
JMP	@begin

@normalLevell:
CMP	#$24 
BCC	@begin		; Check	for maximum level
SEC
SBC	#$23 ;  Return to first level

@begin:
STA	Temp
LDA	#>Level_Data
STA	HighPtr_Byte
LDA	#<Level_Data	; High and low bytes of	pointer	to start of level block
STA	LowPtr_Byte

@_:
DEC	Temp
BEQ	@__
LDA	#$5B ;  5b-size of one level data
JSR	Inc_Ptr_on_A
JMP	@_

@__:
LDA	#0
STA	Counter
LDA	LowPtr_Byte
STA	LowStrPtr_Byte
LDA	HighPtr_Byte
STA	HighStrPtr_Byte
LDA	#$10
STA	Block_Y

@loop:			; Waits	for NMI
JSR	NMI_Wait
LDA	#$10
STA	Block_X

@loop_2:
LDA	Counter
LSR	A
TAY
LDA	Counter
AND	#1
BEQ	@shr4
LDA	(LowStrPtr_Byte),Y
AND	#$F
JMP	@drawTsa

@shr4:
LDA	(LowStrPtr_Byte),Y
LSR	A
LSR	A
LSR	A
LSR	A

@drawTsa:
LDX	Block_X
LDY	Block_Y
JSR	Draw_TSABlock
LDA	#0
STA	ScrBuffer_Pos
INC	Counter
LDA	Block_X
CLC
ADC	#$10
STA	Block_X
CMP	#$E0 
BNE	@loop_2
INC	Counter
LDA	Block_Y
CLC
ADC	#$10
STA	Block_Y
CMP	#$E0 
BNE	@loop
RTS
; End of function Load_Level

Level_Data:
.incbin "levels/1_level.bin"
.incbin "levels/2_level.bin"
.incbin "levels/3_level.bin"
.incbin "levels/4_level.bin"
.incbin "levels/5_level.bin"
.incbin "levels/6_level.bin"
.incbin "levels/7_level.bin"
.incbin "levels/8_level.bin"
.incbin "levels/9_level.bin"
.incbin "levels/10_level.bin"
.incbin "levels/11_level.bin"
.incbin "levels/12_level.bin"
.incbin "levels/13_level.bin"
.incbin "levels/14_level.bin"
.incbin "levels/15_level.bin"
.incbin "levels/16_level.bin"
.incbin "levels/17_level.bin"
.incbin "levels/18_level.bin"
.incbin "levels/19_level.bin"
.incbin "levels/20_level.bin"
.incbin "levels/21_level.bin"
.incbin "levels/22_level.bin"
.incbin "levels/23_level.bin"
.incbin "levels/24_level.bin"
.incbin "levels/25_level.bin"
.incbin "levels/26_level.bin"
.incbin "levels/27_level.bin"
.incbin "levels/28_level.bin"
.incbin "levels/29_level.bin"
.incbin "levels/30_level.bin"
.incbin "levels/31_level.bin"
.incbin "levels/32_level.bin"
.incbin "levels/33_level.bin"
.incbin "levels/34_level.bin"
.incbin "levels/35_level.bin"
.incbin "levels/demo level.bin"

;Padding so that the following ASCII
;graphics are aligned to a line:
.res $FD50 - *, $FF

;Ideograms in ASCII graphics (unused):
.BYTE "................"
.BYTE "...@.......@@@@."
.BYTE "@@@@@@@...@..@.."
.BYTE "...@.....@..@..."
.BYTE "..@.@......@.@.."
.BYTE "@@...@@..@@...@@"
.BYTE "................"
.BYTE ".....@.@@@@@@@.."
.BYTE "....@..@.....@.."
.BYTE "...@...@@@@@@@.."
.BYTE "..@.@.....@....."
.BYTE ".@..@.@@@@@@@@@."
.BYTE "....@...@.@.@..."
.BYTE "....@..@..@..@.."
.BYTE "....@.@...@...@."
.BYTE "................"
.BYTE "....@..........."
.BYTE "@@@@@@@@.@@@@@@@"
.BYTE "@......@.@..@..@"
.BYTE ".@@@@@@..@..@..@"
.BYTE "....@....@@@@@@@"
.BYTE ".@@@@@@..@..@..@"
.BYTE "....@....@..@..@"
.BYTE "..@@@....@@@@@@@"
.BYTE "................"
.BYTE "...@.........@.."
.BYTE "...@....@....@.."
.BYTE "...@....@....@.."
.BYTE "...@....@....@.."
.BYTE "...@....@....@.."
.BYTE "..@.....@....@.."
.BYTE ".@.........@@@.."
;Padding to end	of PRG bank:
.res $FFFA - *, $FF


.segment "VECTORS"
.WORD NMI		; Non-Maskable Interrupt Vector
.WORD RESET		; RESET	Interrupt Vector
.WORD RESET		; IRQ/BRK Interrupt Vector
; end of 'ROM'


.segment "CHR"
.incbin "graphics.chr"