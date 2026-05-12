INCLUDE Irvine32.inc
.data
    ; --------------------------------------------------------------- LEADERBOARD FILE HANDLING----------------------------------------------------------------------------------------
    filename BYTE "highscores.txt", 0
    fileHandle HANDLE ?
    BUFFER_SIZE = 500
    buffer BYTE BUFFER_SIZE DUP(0)
    bytesRead DWORD ?
    bytesWritten DWORD ?
   
    leaderboardScores DWORD 10 DUP(0)
    leaderboardNames BYTE 10 DUP(20 DUP(0))  ;10 names,20 chars each size of my array is 10
    currentScore DWORD 0
    currentName BYTE 20 DUP(0)
    
    leaderboardTitleMsg BYTE "======================= TOP 10 HIGH SCORES ======================================", 0
    noScoresMsg BYTE "No scores yet! Be the first!", 0
    newHighScoreMsg BYTE "NEW HIGH SCORE! You made it to the leaderboard!", 0
    fileErrorMsg BYTE "Error accessing highscores file", 0
    rankMsg BYTE ". ", 0
    dashMsg BYTE " - ", 0
    
    gameMode byte 1              ; 1=Career, 2=Timer, 3=Endless
    timerEnabled byte 0          ; 0=No timer, 1=Timer enabled
    endlessEnabled byte 0        ; 0=Normal, 1=Endless mode
    ;------------------------------------------------------------------------------GRID DATA---------------------------------------------------------------------------------------------
    gridSize = 400
    rows = 20
    cols = 20
    roadColor dword gray + (black * 16)        
    buildingColor dword white + (black * 16) 
    passengerColor dword cyan + (black * 16)
    destinationColor dword green + (black * 16)
    carColor1 dword magenta + (black * 16)     
    treeColor dword green + (black * 16)       
    obstacleColor dword yellow + (black * 16) 
    boundaryColor dword white + (black * 16)  
    grid byte gridSize dup(?)
    ;------------------------------------------------------------------------------VARIABLES----------------------------------------------------------------------------------------------
    taxiX byte 0
    taxiY byte 0
    taxiChar byte 178 ;ascii
    prevX byte 0
    prevY byte 0
    prevTaxiX BYTE ?    
    prevTaxiY BYTE ?       
    taxiColorType byte 'Y'
    hasPassenger byte 0
    currentPassenger byte 0
    
    passengerCount = 5
    passengerX byte 5 dup(?)
    passengerY byte 5 dup(?)
    passengerActive byte 5 dup(1)
    
    destinationX byte 5 dup(?)
    destinationY byte 5 dup(?)
    destinationActive byte 5 dup(0)
    
    carCount byte 8
    carX byte 8 dup(?)
    carY byte 8 dup(?)
    
    treeCount byte 6
    treeX byte 6 dup(?)
    treeY byte 6 dup(?)
    
    obstacleCount byte 3
    obstacleX byte 3 dup(?)
    obstacleY byte 3 dup(?)
    obstacleChar byte 'X'
    
    bonusCount byte 5
    bonusX byte 4 dup(?)
    bonusY byte 4 dup(?)
    bonusActive byte 4 dup(1)
    bonusColor dword lightcyan + (black * 16)
    bonusChar byte 225  ;asscii
    
    score dword 0         ; GAME STATES 1 OR 0
    gamePaused byte 0
    currentScreen byte 0
 
    playerName byte 20 dup(?),0
    nameLength dword 0
    difficulty byte 1

    successfulDeliveries dword 0
    gameOverMsg byte "GAME OVER! Your score went negative!",0
    finalScoreMsg byte "Final Score: ",0
    bonusCollectedMsg byte "BONUS! +10 points!",0

    gameStartTime DWORD ?
    currentTime DWORD ?
    elapsedSeconds DWORD ?
    timeLimit DWORD 60    ;60 seconds for medium mode
    timeMsg BYTE "Time: ", 0
    timeOverMsg BYTE "TIME OVER! Game Ended!", 0
    youWonMsg BYTE "********** YOU WON! ALL PASSENGERS DELIVERED! **********", 0
    allPassengersMsg BYTE "Congratulations! You completed all deliveries!", 0
    totalPassengersDelivered dword 0    ; Track total deliveries in endless mode
    totalDeliveriesMsg BYTE "Total Deliveries: ", 0

    pauseStartTime DWORD ?      ;Time when pause started
    totalPausedTime DWORD 0     
    asciiTitle1 byte "  ____  _   _ ____  _   _   _   _  ___  _   _ ____     ____    _    __  __ _____ ",0
    asciiTitle2 byte " |  _ \| | | / ___|| | | | | | | |/ _ \| | | |  _ \   / ___|  / \  |  \/  | ____|",0
    asciiTitle3 byte " | |_) | | | \___ \| |_| | | |_| | | | | | | | |_) | | |  _  / _ \ | |\/| |  _|  ",0
    asciiTitle4 byte " |  _ <| |_| |___) |  _  | |  _  | |_| | |_| |  _ <  | |_| |/ ___ \| |  | | |___ ",0
    asciiTitle5 byte " |_| \_\\___/|____/|_| |_| |_| |_|\___/ \___/|_| \_\  \____/_/   \_\_|  |_|_____|",0
    asciiTagline byte "           Rush Hour time! Puzzle your way out like a pro.           ",0

    letsBegin1 byte " _     ___  _____   ___ _____  ____  _____ ____ ___ _   _ ",0
    letsBegin2 byte "| |   | __| _   _| |_ _|_   _|| __ )| ____|/ ___|_ _| \ | |",0
    letsBegin3 byte "| |   | _|   | |    | |  | |  |  _ \| _| | |  _ | ||  \ | |",0
    letsBegin4 byte "| |___| |___ | |    | |  | |  | |_) | |___| |_| | || | \  |",0
    letsBegin5 byte "|_____|_____||_|   |___| |_|  |____/|_____|\____|___|_| \_|",0

    asciiRandom1 byte "   (\_/)   ",0
    asciiRandom2 byte "   ( . .)  ",0
    asciiRandom3 byte "  / >  >   ",0
    asciiRandom4 byte "           ",0
    asciiRandom5 byte "           ",0

    asciiCar1       byte "    ____   ",0
    asciiCar2       byte " __/  |_\__ ",0
    asciiCar3       byte "|  _     _`|",0
    asciiCar4       byte "'-(_)---(_)-'",0
    asciiCar5       byte "            ",0

    asciiTraffic1   byte "    ___    ",0
    asciiTraffic2   byte "   | R |   ",0
    asciiTraffic3   byte "   | Y |   ",0
    asciiTraffic4   byte "   | G |   ",0
    asciiTraffic5   byte "   '---'   ",0

    asciiCone1      byte "    /\    ",0
    asciiCone2      byte "   /  \   ",0
    asciiCone3      byte "  /____\  ",0
    asciiCone4      byte "   |  |   ",0
    asciiCone5      byte "   '  '   ",0

    mainMenuTitle byte "MAIN MENU",0
    option1 byte "1. Start New Game",0
    option2 byte "2. Continue Game",0
    option3 byte "3. Change Difficulty Level",0
    option4 byte "4. View Leaderboard",0
    option5 byte "5. Instructions",0
    option6 byte "6. Exit",0
    
    taxiSelectTitle byte "SELECT YOUR TAXI",0
    taxiOption1 byte "1. Yellow Taxi (Faster: -4 buildings, -2 cars)",0
    taxiOption2 byte "2. Red Taxi (Slower: -2 buildings, -3 cars)",0
    taxiOption3 byte "3. Random Selection",0
    
    difficultyTitle byte "SELECT DIFFICULTY LEVEL",0
    diffOption1 byte "1. Easy (5 cars, 4 trees, 2 obstacles)",0
    diffOption2 byte "2. Medium (8 cars, 6 trees, 3 obstacles)",0
    diffOption3 byte "3. Hard (12 cars, 9 trees, 5 obstacles)",0
    
    gameModeTitle byte "SELECT GAME MODE",0
    modeOption1 byte "1. Career Mode (Complete all 5 passengers)",0
    modeOption2 byte "2. Timer Mode (Race against time)",0
    modeOption3 byte "3. Endless Mode (Infinite passengers)",0
    
    gameTitle byte "RUSH HOUR GAME",0
    leaderboardTitle byte "TOP 10 SCORES",0
    instructionsTitle byte "GAME INSTRUCTIONS",0
    enterNameMsg byte "Enter your name: ",0
    scoreMsg byte "Score: ",0
    helpMsg byte "Arrow Keys: Move ,Space: Pickup or Drop , P: Pause | ESC: Menu",0
    
    buildingCollisionMsg byte "CRASH! Hit a building! Points deducted!",0
    carCollisionMsg byte "CRASH! Collided with another car! Points deducted!",0
    obstacleCollisionMsg byte "CRASH! Hit an obstacle! Points deducted!",0
    treeCollisionMsg byte "CRASH! Hit a tree! Points deducted!",0
    pickupMsg byte "Passenger picked up! +5 points! Go to green destination (D)",0
    dropoffMsg byte "SUCCESS! Passenger delivered! +10 points!",0
    hitPedestrianMsg byte "Hit pedestrian! -5 points!",0
    pausedMsg byte " GAME PAUSED - Press any key to resume ",0
    stuckMsg byte "TAXI STUCK! Restarting game...",0
    pressAnyKey byte "Press any key to continue...",0
    
    instr1 byte "GAME RULES:",0
    instr2 byte "- Yellow Taxi: Faster but -4 for buildings, -2 for cars",0
    instr3 byte "- Red Taxi: Slower but -2 for buildings, -3 for cars",0
    instr4 byte "- Hit pedestrian: -5 points",0
    instr5 byte "- Pickup passenger: +5 points",0
    instr6 byte "- Successful delivery: +10 points (Total: +15)",0
    instr7 byte "- Avoid purple cars, green trees (*) and yellow obstacles (X)",0
    instr8 byte "- Press P to pause game",0
    instr10 byte "- Game ends if score goes negative!",0
    instr11 byte "- Destinations (D) appear ONLY after picking up passenger!",0
                   
    pauseMenuMsg1 byte "===== GAME PAUSED =====",0
    pauseMenuMsg2 byte "Press SPACE to Resume",0
    pauseMenuMsg3 byte "Press ESC for Main Menu",0
    pauseMenuMsg4 byte "Press Q to Quit Game",0
.code
;******************************************************************************  READ LEADER BOARD DATA PROC**************************************************************************************************
ReadLeaderboardFromFile PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
 
    mov edx, OFFSET filename  ; EDX highscores.txt ka address
    call OpenInputFile
    mov fileHandle, eax
    
    cmp eax, INVALID_HANDLE_VALUE
    je file_not_found
    
    mov eax, fileHandle       ;file handle=file can be used for all operation pen close read write 
    mov edx, OFFSET buffer    ; edx for buffer as ptr where data will be read
    mov ecx, BUFFER_SIZE     ;ecx is max no of data can be read
    call ReadFromFile ;readign frim buffer
    jc read_error
    
    mov bytesRead, eax
    mov eax, fileHandle
    call CloseFile

    call ParseLeaderboardData  ;organize data by seprating socres names in sep array by looking for commas etc if "1000" is string coverts it in number
    jmp read_done
    
file_not_found:
    jmp read_done
    
read_error:
    mov eax, fileHandle
    call CloseFile
    
read_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
ReadLeaderboardFromFile ENDP
;******************************************************************************  PARSE LEADER BOARD DATA PROC **************************************************************************************************
ParseLeaderboardData PROC ; separating string and names
    push eax   ;current pos offet
    push ebx   ;startof buffer
    push ecx  
    push edx
    push esi
    push edi
    mov esi, OFFSET buffer           ;current data ko pt kr raha       
    mov edi, 0                      ; Current entry index 0-9, max 10  counts entry
    
parse_loop:
    cmp edi, 10                     
    jge parse_done
    
    mov eax, esi   ; Check if we've reached end of buffer and have read all data
    mov ebx, OFFSET buffer
    sub eax, ebx            ;kitna data read kr lia ha 
    cmp eax, bytesRead
    jge parse_done
    
    mov al, [esi]   ; Check if current character is null or invalid
    cmp al, 0         ;al main current char aye gaa if 0 so null stop 
    je parse_done
    
    call ParseNumber                ; Returns number in EAX ; convert string to number score
    mov leaderboardScores[edi*4], eax  ;it is score array t o converted no score ban kr iss main ahaje gaa EACH SCORE IS 4 BYTES 
    
    call SkipToName
    
    push edi                        ; Save current entry counter Calculate where to store name in names array
    mov eax, edi                    ;eax= current index =012
    mov ebx, 20                        ; each name can have 20 char
    mul ebx                           ;ebx =index*20 pos in array of names
    mov edi, eax                    ; postion
    add edi, OFFSET leaderboardNames    ;entry 0= get "1000" and store in scores[0] get "maham" and  store in names[0]
    call CopyName                
    pop edi
    
    inc edi
    call SkipToNextLine
    
    jmp parse_loop
    
parse_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
ParseLeaderboardData ENDP
;******************************************************************************  PARSE NUMBER PROC **************************************************************************************************
ParseNumber PROC
    push ebx
    push ecx
    push edx
    
    mov eax, 0      ; Result 0 se shuru kr rhe hum
    mov ebx, 10     ; Base 10 decimal
    
parse_digit:
    mov cl, [esi]              ;cl= current char
    cmp cl, 0
    je parse_num_done               ;STOPING CHAR
    cmp cl, 13       ; Carriage return
    je parse_num_done
    cmp cl, 10                 
    je parse_num_done
    cmp cl, ','                 
    je parse_num_done
    cmp cl, ' '                    
    je parse_num_done
    
    cmp cl, '0'                    ;if char <0 so stop and als o >0 so stop
    jb parse_num_done
    cmp cl, '9'
    ja parse_num_done
   
    sub cl, '0'     ;coverts '5' to 5
    movzx ecx, cl
    
    push edx
    mov edx, 10   ;decimal
    mul edx
    pop edx
    add eax, ecx   ;add digit   eax=0 so eax=0*10=0+10 =10 no ah rhaa so on 1 2 3 basically if i need 1000 maham so yeh build hota hotaa 1000 pr chala jae gaa
    
    inc esi
    jmp parse_digit
    
parse_num_done:
    pop edx
    pop ecx
    pop ebx
    ret
ParseNumber ENDP
;******************************************************************************  SKIP TO NAME PROC **************************************************************************************************
SkipToName PROC
    push eax
skip_ws:
    mov al, [esi]    ;current char name
    cmp al, 0         ;null char
    je skip_done
    cmp al, ','
    je found_comma
    cmp al, ' '
    je skip_next
    cmp al, 9   ; Tab
    je skip_next
    jmp skip_done
skip_next:
    inc esi
    jmp skip_ws
found_comma:
    inc esi
    jmp skip_ws
skip_done:
    pop eax
    ret
SkipToName ENDP
;******************************************************************************  COPY TO NAME PROC **************************************************************************************************
CopyName PROC    ; copies name from esi(buffer) to edi(name array)
    push eax
    push ecx
    
    mov ecx, 19    ;max name length and null terminator
copy_char:
    mov al, [esi]
    
    cmp al, 0    ; Check for end of name
    je copy_done
    cmp al, 10                    
    je copy_done
    cmp al, 13       
    je copy_done
    
    mov [edi], al ; Copy char
    inc esi
    inc edi
    dec ecx          ;char counter
    jnz copy_char    ;char not 0 copy next char
    
copy_done:
    mov byte ptr [edi], 0 ; Null char
    
    pop ecx
    pop eax
    ret
CopyName ENDP
;******************************************************************************  SKIP TO NEXT LINE PROC **************************************************************************************************
SkipToNextLine PROC      ;next entry
    push eax
skip_line:
    mov al, [esi]
    cmp al, 0
    je skip_line_done
    cmp al, 10     ; next line   \n
    je found_newline
    inc esi
    jmp skip_line
found_newline:
    inc esi
skip_line_done:
    pop eax
    ret
SkipToNextLine ENDP
;******************************************************************************  BUILD LEADER BOARD BUFFER PROC **************************************************************************************************
BuildLeaderboardBuffer PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    
    mov edi, OFFSET buffer
    mov esi, 0                              ; Entry index
    mov bytesWritten, 0                     ;kitna data humne likh lia ha
    
build_loop:
    cmp esi, 10
    jge build_done
    
    mov eax, leaderboardScores[esi*4]      ; Check if score is 0 (empty entry)
    cmp eax, 0
    je skip_empty_entry                    ; Skip this entry but continue loop
    
    push esi
    call NumberToString                    ;Converts EAX to string at EDI  like 2000 to"2000"  Convert score to string
    pop esi
    
    mov byte ptr [edi], ','                ;Add comma separator
    inc edi
    inc bytesWritten
    mov byte ptr [edi], ' '
    inc edi
    inc bytesWritten
    
    push esi                               ;Copy name each name has max 20 char
    mov eax, esi
    mov ebx, 20
    mul ebx
    mov esi, eax
    add esi, OFFSET leaderboardNames       ;esi points to name
    
copy_name_loop:
    mov al, [esi]                          ;getting name char from esi 
    cmp al, 0                              ;checking for null
    je name_copied
    mov [edi], al                          ;copy to buffer
    inc esi
    inc edi
    inc bytesWritten
    jmp copy_name_loop
    
name_copied:
    pop esi                               ;restore entry counter
    
    mov byte ptr [edi], 13      ; CR  Add newline (CRLF)
    inc edi
    inc bytesWritten
    mov byte ptr [edi], 10       ; LF
    inc edi
    inc bytesWritten
    
skip_empty_entry:
    inc esi
    jmp build_loop
    
build_done:
    mov byte ptr [edi], 0 ;null buffer
    
    pop edi                            ;game end krne se phale hame saradata file main save krna ha 
    pop esi                           ;from arrays Scores: [1000, 850, 1200] Names:["maham", "alisha", "aimen"]  now we get   "1000, maham850, alisha  1200, aimen" 
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
BuildLeaderboardBuffer ENDP   
;******************************************************************************  NUMBER TO STRING PROC **************************************************************************************************
NumberToString PROC       ;opposite of parse no "1000" to 1000 cuz file main save krna ha score
    push ebx
    push ecx
    push edx
    push esi
    
    cmp eax, 0
    jne not_zero               
    mov byte ptr [edi], '0'     ; zero case what if zero comes  so just put'0'
    inc edi                   
    inc bytesWritten             ;count byte
    jmp convert_done
    
not_zero:
    mov ebx, 10            ;normal no ko decimal main krna by 10
    mov ecx, 0             ;couting digits
    mov esi, edi           ;save starting pos
    
count_digits:
    mov edx, 0          ;Clear remainder
    div ebx             ;EAX10  div EAX=quo EDX=rem
    push edx          
    inc ecx           
    test eax, eax       ;Check if quotient is zero
    jnz count_digits    ;If not zero get next digit   digits reverse order main ah jathe hain  4321

convert_digits:
    pop eax            
    add al, '0'         ;Convert to ascii 1 
    mov [edi], al         ;Store character in buffer
    inc edi           
    inc bytesWritten    ;Count bytes written
    loop convert_digits    ;Repeat for all digits ECX times 4 ans orignl 1234
    
convert_done:
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
NumberToString ENDP
;******************************************************************************  WRITING   WRITING TO LEADER BOARD DATA PROC **************************************************************************************************
WriteLeaderboardToFile PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    
    mov edx, OFFSET filename
    call CreateOutputFile
    mov fileHandle, eax
    
    cmp eax, INVALID_HANDLE_VALUE
    je write_error
    
    call BuildLeaderboardBuffer       ; Convert arrays to text 
    
 mov eax, fileHandle                  ;File to write to
mov edx, OFFSET buffer                ;Data to write
mov ecx, bytesWritten                 ;How many bytes to write
call WriteToFile                      
jc write_error          
    
    mov eax, fileHandle
    call CloseFile
    jmp write_done
    
write_error:
    mov eax, fileHandle
    call CloseFile
    
write_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
WriteLeaderboardToFile ENDP
;******************************************************************************  CHECK AND UPDATE LEADERBOARD PROC **************************************************************************************************
UpdateLeaderboard PROC
;--------phale jo current name score ha ussko display kia and new score lia usko shift kia and copy  ke display kia
    push eax
    push ebx
    push ecx
    push edx      ;Checks if current player's sucore is a high score and inserts it into the leaderboard at the correct position
    push esi
    push edi 
  
    mov esi, OFFSET playerName   ;Copy current player name to currentName
    mov edi, OFFSET currentName
    mov ecx, 20
copy_player_name:
    mov al, [esi]
    mov [edi], al
    inc esi
    inc edi
    cmp al, 0
    je copy_name_done
    loop copy_player_name
copy_name_done:
    
    mov eax, score ; Set current score
    mov currentScore, eax
    
    cmp eax, 0 ;neg score can't be stored in file 
    jle not_high_score
    
    mov ebx, 0                                  ;Index for checking from position 0 highest pos
    
check_position:
    cmp ebx, 10                                 ;10 scores 
    jge not_high_score
    mov ecx, leaderboardScores[ebx*4]           ; Get score at position ebx
    
    cmp ecx, 0                                  ; Check if this is an empty score = 0
    je found_position                           ;if score 0 emtpy so insert score here
   
    mov eax, currentScore
    cmp eax, ecx
    jg found_position                           ; if Current score is higher replace and display congrats message
    
    inc ebx
    jmp check_position
    
found_position:
    mov dh, 10
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET newHighScoreMsg
    call WriteString
    
    cmp ebx, 9                  ; Agar last position 9 par insert karna hai toh koi shift nahi karna directly insert krna
    jge insert_at_position
    
    mov esi, 8                  ;Kyunki humein last position 9 ko shift karna ha isliye 8 se start karte hain     
    
shift_loop:                     ;shift scores down to add new 
    cmp esi, ebx
    jl shift_done               ;Shift position 8 to9, 7 to 8, 6 to7,etc
    
    mov eax, leaderboardScores[esi*4]     ;current score
    mov leaderboardScores[esi*4+4], eax   ;next pos
    ;names 
    push esi
    push ebx                              ;insert pos
  
mov eax, esi                              ;Position number lo
mov ebx, 20                               ;20 bytes per name
mul ebx       
add eax, OFFSET leaderboardNames          ;Base address add karo
mov esi, eax                              ;ESI ab source name ko point kare
    
    add eax, 20
    mov edi, eax                          ;edi points to destination
    
    push ecx
mov ecx, 20                               ;20 bytes copy karne hain
manual_name_shift:
    mov al, [esi]                         ;Source se 1 byte li
    mov [edi], al                         ;Destination pr de
    inc esi        
    inc edi         
    dec ecx        
    jnz manual_name_shift                 ;20 times repeat
    pop ecx
    
    pop ebx
    pop esi
    
    dec esi
    jmp shift_loop
    
shift_done:
;=======================new entry-==========================
insert_at_position:
    mov eax, currentScore ;              ;Insert new score and name at position ebx
    mov leaderboardScores[ebx*4], eax
    
    mov esi, OFFSET currentName          ;Copy current name to position ebx
    
mov eax, ebx
push edx                                  ;calculating name address
push ebx
mov ebx, 20
mul ebx              
pop ebx
pop edx
    add eax, OFFSET leaderboardNames
    mov edi, eax
    
    mov ecx, 20
copy_current_name:
    mov al, [esi]
    mov [edi], al
    inc esi
    inc edi
    cmp al, 0
    je copy_current_done
    dec ecx
    jnz copy_current_name
    
copy_current_done:
    mov byte ptr [edi], 0                     ;Null-terminate if needed
    
    call WriteLeaderboardToFile  ;Save to file
    
    mov eax, 2000
    call Delay
    
not_high_score:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
UpdateLeaderboard ENDP
;******************************************************************************  DISPLAY- SHOW LEADER BOARD DATA PROC **************************************************************************************************
ShowLeaderboard PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    
    call Clrscr
    call ReadLeaderboardFromFile
    
    mov dh, 3              
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET leaderboardTitleMsg
    call WriteString
    
    mov eax, leaderboardScores[0]          ;Check if leaderboard is empty
    cmp eax, 0
    je show_empty
    
    mov ecx, 10                            ;Display scores
    mov esi, 0
    mov dh, 5                              ;Starting row
    
display_loop:
    push ecx
    
    mov dl, 25                             ;Set column for this entry
    call Gotoxy
    
    mov eax, leaderboardScores[esi*4]      ;Check if score exists
    cmp eax, 0
    je skip_this_entry                     ;if current sc0re 0 Skip but still move to next line
    
    mov eax, esi                           ;Display rank  like konse no pr konsa scpre
    inc eax
    call WriteDec
    mov edx, OFFSET rankMsg
    call WriteString
    
    mov eax, leaderboardScores[esi*4]      ;Display score
    call WriteDec
    
    mov edx, OFFSET dashMsg                ;Display separator
    call WriteString
    
    push esi                               ; Display name but first hum address cal kre gae
    mov eax, esi
    push edx
  
    mov ebx, 20
    mul ebx          
    add eax, OFFSET leaderboardNames
    mov edx, eax
    call WriteString
    pop edx
    pop esi
    
skip_this_entry:
    inc dh                                  ;always increment row har entry ke baad new line
    inc esi
    pop ecx
    loop display_loop
    
    jmp show_continue
    
show_empty:
    mov dh, 10
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET noScoresMsg
    call WriteString
    
show_continue:
    mov dh, 20
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET pressAnyKey
    call WriteString
    
    call ReadChar
    
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
ShowLeaderboard ENDP
;******************************************************************************  INITIAZLIZE LEADER BOARD DATA PROC **************************************************************************************************
InitializeLeaderboard PROC
    push eax
    push ecx                                 ;laderboard pr se names and score clear kr raha for new game
    push edi
    
    mov edi, OFFSET leaderboardScores          ; Clear all scores to 0
    mov ecx, 10
    mov eax, 0
clear_scores:
    mov [edi], eax
    add edi, 4
    loop clear_scores
    
    mov edi, OFFSET leaderboardNames          ; Clear all scores to 0
    mov ecx, 200                              ; 10 names * 20 bytes each
    mov al, 0
clear_names:
    mov [edi], al
    inc edi
    loop clear_names
    
    pop edi
    pop ecx
    pop eax
    ret
InitializeLeaderboard ENDP
;============================================================= RESET PASSNEGERS ARRAY==================================================
ResetPassengerArrays proc                                             ;RESTART LOGIC
    push eax
    push ecx
    push edi
    mov edi, 0                             ;making sure that all passenger active flags to 1
    mov ecx, passengerCount
reset_pass_active:
    mov passengerActive[edi], 1            ;sare 5 passnegrs ko availaale kr rhaha thake kiis ko pic kro
    inc edi
    loop reset_pass_active
   
    mov edi, 0                             ;making sure that all destination active flags to 1
    mov ecx, passengerCount
reset_dest_active:
    mov destinationActive[edi], 0          ;hide des sirf tb aye jab passenegr pick hu
    inc edi
    loop reset_dest_active
    
    mov edi, 0                             ;Reset bonus active flags to 1
    mov ecx, 4                             ;Maximum bonus 4 hain
reset_bonus_active:
    mov bonusActive[edi], 1                ;making all bonus items avaialable
    inc edi
    loop reset_bonus_active
    
    pop edi
    pop ecx
    pop eax
    ret
ResetPassengerArrays endp
;====================================================== WHEN ALL PASSS DROPPED GAME WINNNING CONDITION=====================================================
CheckAllPassengersDelivered PROC
    push eax
    push ebx
    push ecx
    
    cmp endlessEnabled, 1               ;in endless mode passenger keeps respawning
    je passengers_remaining
    
    mov ecx, passengerCount
    mov ebx, 0
    
check_all_loop:
    cmp passengerActive[ebx], 1
    je passengers_remaining

    cmp destinationActive[ebx], 1
    je passengers_remaining
    
    inc ebx
    loop check_all_loop
 
    call ShowVictoryScreen
    pop ecx
    pop ebx
    pop eax
    ret
    
passengers_remaining:
    pop ecx
    pop ebx
    pop eax
    ret
CheckAllPassengersDelivered ENDP
;=============================================================== SHOW TOTAL VICTORIES FOR HARD MODEE ==============================================================================
ShowVictoryScreen PROC
    call Clrscr
    call VictoryMusic
    
    mov eax, yellow + (green * 16)  
    call SetTextColor
    
    mov dh, 8
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET youWonMsg
    call WriteString
    
    mov dh, 10
    mov dl, 20
    call Gotoxy
    mov eax, lightCyan + (black * 16)
    call SetTextColor
    mov edx, OFFSET allPassengersMsg
    call WriteString
    
    mov dh, 12                       ;Show final score
    mov dl, 35
    call Gotoxy
    mov eax, white + (black * 16)
    call SetTextColor
    mov edx, OFFSET finalScoreMsg
    call WriteString
    mov eax, score
    call WriteInt
    
    mov dh, 14                      ;show player name
    mov dl, 35
    call Gotoxy
    mov edx, OFFSET playerName
    call WriteString
    
   
    cmp endlessEnabled, 1 ;Show total deliveries in endless mode
    jne show_time_check
    
    mov dh, 16
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET totalDeliveriesMsg
    call WriteString
    mov eax, totalPassengersDelivered
    call WriteDec
    
show_time_check:
    cmp timerEnabled, 1 ;Show time if timer mode
    jne skip_time_display
    
    mov dh, 18
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET timeMsg
    call WriteString
    mov eax, elapsedSeconds
    call WriteDec
    mov al, 's'
    call WriteChar
    
skip_time_display:
    mov dh, 22
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET pressAnyKey
    call WriteString
    
    call ReadChar
    
    call UpdateLeaderboard       ; Update leaderboard
    
    call ShowMainMenu            ; Reset and return to menu
    ret
ShowVictoryScreen ENDP
;====== UPDATED UpdateTimer PROC ======
UpdateTimer PROC
    push eax
    push edx
    push ecx
    
    cmp timerEnabled, 0  ; Only update if timer is enabled
    je timer_done
    
    call GetMseconds
    mov currentTime, eax

    mov eax, currentTime     ;jab game pause hu tb time 
    sub eax, gameStartTime
    sub eax, totalPausedTime    ; Subtract total paused time
    mov edx, 0
    mov ecx, 1000
    div ecx
    mov elapsedSeconds, eax
    
    call DrawTimer
    
    mov eax, elapsedSeconds  ;time up ?
    cmp eax, timeLimit
    jl timer_done
    
    call TimeOverScreen
    
timer_done:
    pop ecx
    pop edx
    pop eax
    ret
UpdateTimer ENDP
;-----------------------------------DRAW TIMER -----------------------------------------------------
DrawTimer PROC
    push eax
    push edx
    cmp timerEnabled, 0   ;Only draw if timer is enabled
    je timer_draw_done
    
    mov dh, 2
    mov dl, 30
    call Gotoxy
    
    mov ecx, 15
clear_timer:  ; clearr previous time by  prtiitng 15 spaces
    mov al, ' '
    call WriteChar
    loop clear_timer
    
    mov dh, 2
    mov dl, 30
    call Gotoxy
    
    mov eax, lightRed + (black * 16)  ;countdow timer ko showw krwana
    call SetTextColor
    mov edx, OFFSET timeMsg
    call WriteString
    
    mov eax, timeLimit   ; medium mode main time display
    sub eax, elapsedSeconds
    cmp eax, 0
    jge display_time
    mov eax, 0
    
display_time:
    call WriteDec
    mov al, 's'
    call WriteChar
    
timer_draw_done:
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
DrawTimer ENDP

TimeOverScreen PROC
    call Clrscr
    call GameOverMusic
    
    mov dh, 10
    mov dl, 25
    call Gotoxy
    mov eax, red + (black * 16)
    call SetTextColor
    mov edx, OFFSET timeOverMsg
    call WriteString
    
    mov dh, 12
    mov dl, 30
    call Gotoxy
    mov eax, white + (black * 16)
    call SetTextColor
    mov edx, OFFSET finalScoreMsg
    call WriteString
    mov eax, score
    call WriteInt
    
    mov dh, 14
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET playerName
    call WriteString
    
    mov dh, 18
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET pressAnyKey
    call WriteString
    
    call ReadChar
    
    mov eax, score                       ; Update leaderboard if score is positive
    cmp eax, 0
    jle skip_leaderboard_time
    call UpdateLeaderboard
    
skip_leaderboard_time:
    mov score, 0
    mov successfulDeliveries, 0          ;alll scores should be 0 beofre new game start
    mov totalPassengersDelivered, 0
    mov totalPausedTime, 0                ; Reset paused time
    call ResetPassengerArrays
    
    call ShowMainMenu
    ret
TimeOverScreen ENDP
;============= Add NEW SetTimerDuration PROC =============
SetTimerDuration proc
    push eax
    
    cmp difficulty, 1
    je timer_easy
    cmp difficulty, 2
    je timer_medium
    cmp difficulty, 3
    je timer_hard
    jmp timer_done

timer_easy:
    mov timeLimit, 60      ;1 minute for Easy
    jmp timer_done

timer_medium:
    mov timeLimit, 90       ;1.5 minutes for Medium
    jmp timer_done

timer_hard:
    mov timeLimit, 120     ;2 minutes for Hard

timer_done:
    pop eax
    ret
SetTimerDuration endp
; &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&    BONUS SYSTEMS    &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
CreateBonus proc
    mov ecx, 0
    mov cl, bonusCount
    cmp difficulty, 1
    je easy_bonus
    cmp difficulty, 2
    je medium_bonus
    mov ecx, 6
    jmp make_bonus
    
easy_bonus:
    mov ecx, 3
    jmp make_bonus
    
medium_bonus:
    mov ecx, 4
    
make_bonus:
    push ecx
    mov edi, 0
make_bonus_loop:
    call FindEmptyRoadPosition
    mov al, bh
    mov bonusX[edi], al
    mov al, bl
    mov bonusY[edi], al                    ;check x and y that is roadand givesbonusthere
    inc edi
    loop make_bonus_loop
    pop ecx
    mov bonusCount, cl
    ret
CreateBonus endp

DrawBonus proc
    mov ecx, 0
    mov cl, bonusCount                 ;loop will run on basis of bonus in modes 3 4 6
    mov edi, 0
draw_bonus_loop:
    cmp bonusActive[edi], 0            ;inactive skip bonus
    je skip_bonus                      ;when pass picks it so disappepar
    mov al, bonusY[edi]
    add al, 4                         ;row from 4 checks if bonus  ative if no net bonus else pick
    mov dh, al
    mov al, bonusX[edi]
    add al,al                         ; multiply by 2 aik cel 2 times
    add al, 1 ;left bound
    mov dl, al  
    call Gotoxy
    mov eax, bonusColor
    call SetTextColor
    mov al, bonusChar  
    call WriteChar
skip_bonus:
    inc edi
    loop draw_bonus_loop
    ret
DrawBonus endp

CheckBonusCollection proc
    push ebx
    push ecx
    
    mov ecx, 0
    mov cl, bonusCount
    mov ebx, 0                            ;array index
    
check_bonus_loop:
    cmp bonusActive[ebx], 0               ;Check kar raha hai kya current bonus active hai?
    je next_bonus                         ;if no so next bonus
    
    mov al, taxiX
    cmp al, bonusX[ebx]
    jne next_bonus
    mov al, taxiY
    cmp al, bonusY[ebx]                   ;cmp taxi and bonus pos
    jne next_bonus
    
    mov bonusActive[ebx], 0               ;Bonus collected!
    mov eax, score   
    add eax, 10
    mov score, eax
    
    call DrawGameUI  
    call DrawBonus
    push edx
    mov edx, offset bonusCollectedMsg 
    call ShowMessage
    pop edx
    
    call PickupSound
  
    pop ecx
    pop ebx
    ret
    
next_bonus:
    inc ebx
    loop check_bonus_loop
    
    pop ecx
    pop ebx
    ret
CheckBonusCollection endp
;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ MAIN CODE LOGIC ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
main proc
    call Randomize
    call InitializeLeaderboard     
    call ReadLeaderboardFromFile  
    call ShowMainMenu
    exit
main endp

PlayBackgroundMusic PROC
    ret
PlayBackgroundMusic ENDP

PickupSound PROC
    mov al, 7
    call WriteChar
    ret
PickupSound ENDP

DropSound PROC
    mov al, 7
    call WriteChar
    ret
DropSound ENDP

GameOverMusic PROC
    mov al, 7
    call WriteChar
    ret
GameOverMusic ENDP

CollisionSound PROC
    mov al, 7
    call WriteChar
    ret
CollisionSound ENDP

MenuClickSound PROC
    mov al, 7
    call WriteChar
    ret
MenuClickSound ENDP

VictoryMusic PROC
    mov al, 7
    call WriteChar
    ret
VictoryMusic ENDP
;###################################################   CREATING GRID ####################################################################################
CreateGrid proc    ;MAP    First, fill entire grid with roads  25% BUILDINGS, 75% ROADS IN ALL MODES
    mov ecx, gridSize
    mov esi, offset grid
fill_roads:
    mov byte ptr [esi], '-'
    inc esi
    loop fill_roads
    
    mov ecx, 100 ; Fixed at 100 buildings for 35% ratio 400 cells * 25% = 100 buildings exactly  400-100=remaining roads
    
place_buildings:
    push ecx
    
place_building_loop:
    mov eax, cols    ; Get random position
    call RandomRange
    mov bh, al
    
    mov eax, rows
    call RandomRange
    mov bl, al
    
    cmp bh, 0 ; at 0,0 only road 
    jne check_adjacent_roads
    cmp bl, 0
    je skip_this_building
    
check_adjacent_roads:
    call CountAdjacentRoads
    cmp al, 2  ; Need at least 2 adjacent roads to place building so that game taxi doesnt gets stuck bw buildings
    jl skip_this_building
    
    call GetGridCell ;placing building
    mov byte ptr [esi], '#'
    
skip_this_building:
    loop place_building_loop
    
    pop ecx
    
    mov esi, offset grid ;start pos always road
    mov byte ptr [esi], '-'
    
    ret
CreateGrid endp

CountAdjacentRoads proc
    push ebx
    push ecx
    push edx
    push esi
    
    mov cl, 0                              ; Counter for roads becuase we are counting ajacent rods
    
    cmp bl, 0 ;check up
    je skip_up
    push bx
    dec bl                                 ;bl =ycrd and bh= x so current pos  y-1
    call GetGridCell
    cmp byte ptr [esi], '-'                ;check if road
    jne check_up_done
    inc cl                                 ;so  increase counter
check_up_done:
    pop bx
skip_up:
    mov al, rows - 1 ; Check down
    cmp bl, al
    jge skip_down
    push bx
    inc bl
    call GetGridCell
    cmp byte ptr [esi], '-'
    jne check_down_done
    inc cl
check_down_done:
    pop bx

skip_down:
    cmp bh, 0 ; Check left
    je skip_left
    push bx
    dec bh
    call GetGridCell
    cmp byte ptr [esi], '-'
    jne check_left_done
    inc cl
check_left_done:
    pop bx
skip_left:
    ; Check right
    mov al, cols - 1
    cmp bh, al
    jge skip_right
    push bx
    inc bh
    call GetGridCell
    cmp byte ptr [esi], '-'
    jne check_right_done
    inc cl
check_right_done:
    pop bx
skip_right:
    
    mov al, cl ; Return count in AL
  
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
CountAdjacentRoads endp

FindEmptyRoadPosition proc
    push ecx
    
    mov ecx, 100                ;Maximum attempts
find_again:
    mov eax, cols               ;if nhi mila so again 0 to 19 check it
    call RandomRange
    mov bh, al
    
    mov eax, rows
    call RandomRange
    mov bl, al
   
    cmp bh, 0                    ;Don't place at taxi start
    jne check_cell_type
    cmp bl, 0
    je try_next_position
    
check_cell_type:                ;check if it i s road?Check karta hai kya kam se kam 1 adjacent road hai?
    call GetGridCell            ;Agar dono conditions satisfy so valid position
    cmp byte ptr [esi], '-'
    jne try_next_position
    
    call CountAdjacentRoads
    cmp al, 1                    ;Need at least 1 adjacent road  Check if position is accessible has road neighbors
    jge position_valid
    
try_next_position:
    loop find_again
    
    mov bh, 1                    ;If we fail after 100 tries, place at (1,1) as fallback
    mov bl, 1
    
position_valid:
    pop ecx
    ret
FindEmptyRoadPosition endp
;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ now this is my graphics part^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ShowASCIITitle proc
    push eax
    push edx
    mov eax, magenta + (black * 16)
    call SetTextColor
    
    mov dh, 0
    mov dl, 10
    call Gotoxy
    mov edx, offset asciiTitle1
    call WriteString
    
    mov dh, 1
    mov dl, 10
    call Gotoxy
    mov edx, offset asciiTitle2
    call WriteString
    
    mov dh, 2
    mov dl, 10
    call Gotoxy
    mov edx, offset asciiTitle3
    call WriteString
    
    mov dh, 3
    mov dl, 10
    call Gotoxy
    mov edx, offset asciiTitle4
    call WriteString
    
    mov dh, 4
    mov dl, 10
    call Gotoxy
    mov edx, offset asciiTitle5
    call WriteString

    mov dh, 5
    mov dl, 11
    call Gotoxy
    mov edx, offset asciiTagline 
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
ShowASCIITitle endp

ShowLetsBegin proc
    push eax
    push edx
    mov eax, green + (black * 16)
    call SetTextColor
    
    mov dh, 7
    mov dl, 10
    call Gotoxy
    mov edx, offset letsBegin1
    call WriteString
    
    mov dh, 8
    mov dl, 10
    call Gotoxy
    mov edx, offset letsBegin2
    call WriteString
    
    mov dh, 9
    mov dl, 10
    call Gotoxy
    mov edx, offset letsBegin3
    call WriteString
    
    mov dh, 10
    mov dl, 10
    call Gotoxy
    mov edx, offset letsBegin4
    call WriteString
    
    mov dh, 11
    mov dl, 10
    call Gotoxy
    mov edx, offset letsBegin5
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
ShowLetsBegin endp

ShowBunnyArt proc
    push eax
    push edx
    mov eax, lightBlue + (black * 16)
    call SetTextColor
    
    mov dh, 15
    mov dl, 60
    call Gotoxy
    mov edx, offset asciiRandom1
    call WriteString
    
    mov dh, 16
    mov dl, 60
    call Gotoxy
    mov edx, offset asciiRandom2
    call WriteString
    
    mov dh, 17
    mov dl, 60
    call Gotoxy
    mov edx, offset asciiRandom3
    call WriteString
    
    mov dh, 18
    mov dl, 60
    call Gotoxy
    mov edx, offset asciiRandom4
    call WriteString
    
    mov dh, 19
    mov dl, 60
    call Gotoxy
    mov edx, offset asciiRandom5
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
ShowBunnyArt endp

ShowCarArt proc
    push eax
    push edx
    mov eax, red + (black * 16)
    call SetTextColor
    
    mov dh, 3
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiCar1
    call WriteString
    
    mov dh, 4
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiCar2
    call WriteString
    
    mov dh, 5
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiCar3
    call WriteString
    
    mov dh, 6
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiCar4
    call WriteString
    
    mov dh, 7
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiCar5
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
ShowCarArt endp

ShowTrafficArt proc
    push eax
    push edx
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dh, 18
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiTraffic1
    call WriteString
    
    mov dh, 19
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiTraffic2
    call WriteString
    
    mov dh, 20
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiTraffic3
    call WriteString
    
    mov dh, 21
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiTraffic4
    call WriteString
    
    mov dh, 22
    mov dl, 65
    call Gotoxy
    mov edx, offset asciiTraffic5
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
ShowTrafficArt endp

ShowConeArt proc
    push eax
    push edx
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dh, 18
    mov dl, 5
    call Gotoxy
    mov edx, offset asciiCone1
    call WriteString
    
    mov dh, 19
    mov dl, 5
    call Gotoxy
    mov edx, offset asciiCone2
    call WriteString
    
    mov dh, 20
    mov dl, 5
    call Gotoxy
    mov edx, offset asciiCone3
    call WriteString
    
    mov dh, 21
    mov dl, 5
    call Gotoxy
    mov edx, offset asciiCone4
    call WriteString
    
    mov dh, 22
    mov dl, 5
    call Gotoxy
    mov edx, offset asciiCone5
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
ShowConeArt endp
;+++++++++++++++++++++++++++++++++++++++++++++ MAIN MENU IMPLEMENTATION++++++++++++++++++++++++++++++++++++++++++++++++++++++
ShowMainMenu proc
    mov currentScreen, 0
main_menu:
    call Clrscr
    call ShowASCIITitle
    call ShowLetsBegin
    call ShowBunnyArt
    call ShowCarArt
    call ShowTrafficArt  
    call ShowConeArt
    
    mov dh, 12
    mov dl, 30
    call Gotoxy
    mov edx, offset mainMenuTitle
    call WriteString
    
    mov dh, 14
    mov dl, 30
    call Gotoxy
    mov edx, offset option1
    call WriteString
    
    mov dh, 15
    mov dl, 30
    call Gotoxy
    mov edx, offset option2
    call WriteString
    
    mov dh, 16
    mov dl, 30
    call Gotoxy
    mov edx, offset option3
    call WriteString
    
    mov dh, 17
    mov dl, 30
    call Gotoxy
    mov edx, offset option4
    call WriteString
    
    mov dh, 18
    mov dl, 30
    call Gotoxy
    mov edx, offset option5
    call WriteString
    
    mov dh, 19
    mov dl, 30
    call Gotoxy
    mov edx, offset option6
    call WriteString
    
    call ReadChar
    cmp al, '1'
    je start_new_game
    cmp al, '2'
    je continue_game
    cmp al, '3'
    je change_difficulty
    cmp al, '4'
    je view_leaderboard
    cmp al, '5'
    je show_instructions
    cmp al, '6'
    je exit_game
    call MenuClickSound
    jmp main_menu

start_new_game:
    call MenuClickSound
    call ShowDifficultyMenu
    jmp main_menu

continue_game:
    call MenuClickSound
    call ShowDifficultyMenu
    jmp main_menu

change_difficulty:
    call MenuClickSound
    call ShowDifficultyMenu
    jmp main_menu

view_leaderboard:
    call MenuClickSound
    call ShowLeaderboard
    jmp main_menu

show_instructions:
    call MenuClickSound
    call ShowInstructions
    jmp main_menu

exit_game:
    ret
ShowMainMenu endp
;==================================================== ShowDifficultyMenu PROC =============================================================
ShowDifficultyMenu proc
    mov currentScreen, 5
difficulty_menu:
    call Clrscr
    mov dh, 5
    mov dl, 25
    call Gotoxy
    mov edx, offset difficultyTitle
    call WriteString
    
    mov dh, 7
    mov dl, 20
    call Gotoxy
    mov edx, offset diffOption1
    call WriteString
    
    mov dh, 8
    mov dl, 20
    call Gotoxy
    mov edx, offset diffOption2
    call WriteString
    
    mov dh, 9
    mov dl, 20
    call Gotoxy
    mov edx, offset diffOption3
    call WriteString
    
    mov dh, 11
    mov dl, 30
    call Gotoxy
    mov edx, offset pressAnyKey
    call WriteString
    
    call ReadChar
    cmp al, '1'
    je set_easy
    cmp al, '2'
    je set_medium
    cmp al, '3'
    je set_hard
    call MenuClickSound
    jmp difficulty_menu

set_easy:
    call MenuClickSound
    mov difficulty, 1
    call ShowGameModeMenu  ; Now select game mode after difficulty
    ret

set_medium:
    call MenuClickSound
    mov difficulty, 2
    call ShowGameModeMenu
    ret

set_hard:
    call MenuClickSound
    mov difficulty, 3
    call ShowGameModeMenu
    ret
ShowDifficultyMenu endp
;============================================== Add NEW ShowGameModeMenu PROC ==========================================================================
ShowGameModeMenu proc
    mov currentScreen, 6        ;total 6 options so track which mode will be displayed 
mode_menu:
    call Clrscr
    mov dh, 5
    mov dl, 30
    call Gotoxy
    mov edx, offset gameModeTitle
    call WriteString
    
    mov dh, 7
    mov dl, 15   ;career
    call Gotoxy
    mov edx, offset modeOption1
    call WriteString
    
    mov dh, 8   ;timer
    mov dl, 15
    call Gotoxy
    mov edx, offset modeOption2
    call WriteString
    
    mov dh, 9   ;endless 
    mov dl, 15
    call Gotoxy
    mov edx, offset modeOption3
    call WriteString
    
    mov dh, 11
    mov dl, 30
    call Gotoxy
    mov edx, offset pressAnyKey  ;press 1 2 3 to select option 
    call WriteString
    
    call ReadChar
    cmp al, '1'
    je set_career
    cmp al, '2'
    je set_timer
    cmp al, '3'
    je set_endless
    call MenuClickSound
    jmp mode_menu           ;If input isnt 1,2,or3 plays sound and loops back

set_career:
    call MenuClickSound    
    mov gameMode, 1          ;Set mode to Career
    mov timerEnabled, 0       ;Disable timer
    mov endlessEnabled, 0      ;Disable endless mode
    call ShowTaxiSelectMenu  ;Proceed to vehicle selection

set_timer:
    call MenuClickSound      
    mov gameMode, 2          ;Set mode to Timer
    mov timerEnabled, 1          ;Enable timer
    mov endlessEnabled, 0     ;Disable endless mode
    call SetTimerDuration    ;set timer based on difficulty mode
    call ShowTaxiSelectMenu 

set_endless:
    call MenuClickSound      
    mov gameMode, 3          ; Set mode to Endless  
    mov timerEnabled, 0      ; Disable timer
    mov endlessEnabled, 1    ; Enable endless mode
    call ShowTaxiSelectMenu 

ShowGameModeMenu endp

ShowTaxiSelectMenu proc
    mov currentScreen, 4     ;we are screen 4 of taxi selection
  
    mov taxiX, 0  ;reset game state
    mov taxiY, 0
    mov prevX, 0
    mov prevY, 0
    mov prevTaxiX, 0         
    mov prevTaxiY, 0  
    mov hasPassenger, 0
    mov currentPassenger, 0
    mov successfulDeliveries, 0
    mov score, 0
    mov totalPassengersDelivered, 0
    mov totalPausedTime, 0  
    call ResetPassengerArrays
    
taxi_menu:
    call Clrscr
    mov dh, 5
    mov dl, 25
    call Gotoxy
    mov edx, offset taxiSelectTitle
    call WriteString
    mov dh, 7
    mov dl, 15
    call Gotoxy
    mov edx, offset taxiOption1
    call WriteString
    mov dh, 8
    mov dl, 15
    call Gotoxy
    mov edx, offset taxiOption2
    call WriteString
    mov dh, 9
    mov dl, 15
    call Gotoxy
    mov edx, offset taxiOption3
    call WriteString
    call ReadChar                  ;waiting for user input
    cmp al, '1'
    je select_yellow
    cmp al, '2'
    je select_red
    cmp al, '3'
    je select_random
    call MenuClickSound
    jmp taxi_menu
                 
select_yellow:
    call MenuClickSound
    mov taxiColorType, 'Y'
    jmp get_player_name
                     
select_red:
    call MenuClickSound
    mov taxiColorType, 'R'
    jmp get_player_name
                               
select_random:
    call MenuClickSound
    mov eax, 2
    call RandomRange
    cmp eax, 0
    je select_yellow
    jmp select_red
                               ; ADDING PLAYER NAME IN MENU AFTER SELECTING TAXI
get_player_name:
    call Clrscr
    mov dh, 10
    mov dl, 30
    call Gotoxy
    mov edx, offset enterNameMsg
    call WriteString
    mov edx, offset playerName
    mov ecx, sizeof playerName
    call ReadString
    mov nameLength, eax
    call StartGame
    ret
ShowTaxiSelectMenu endp
;##############################################     INSTRUCTIONS WILL BE DISPLAYED #############################################
ShowInstructions proc
    mov currentScreen, 2
    call Clrscr
    mov dh, 3
    mov dl, 35
    call Gotoxy
    mov edx, offset instructionsTitle
    call WriteString
    mov dh, 5
    mov dl, 10
    call Gotoxy
    mov edx, offset instr1
    call WriteString
    mov dh, 6
    mov dl, 10
    call Gotoxy
    mov edx, offset instr2
    call WriteString
    mov dh, 7
    mov dl, 10
    call Gotoxy
    mov edx, offset instr3
    call WriteString
    mov dh, 8
    mov dl, 10
    call Gotoxy
    mov edx, offset instr4
    call WriteString
    mov dh, 9
    mov dl, 10
    call Gotoxy
    mov edx, offset instr5
    call WriteString
    mov dh, 10
    mov dl, 10
    call Gotoxy
    mov edx, offset instr6
    call WriteString
    mov dh, 11
    mov dl, 10
    call Gotoxy
    mov edx, offset instr7
    call WriteString
    mov dh, 12
    mov dl, 10
    call Gotoxy
    mov edx, offset instr8
    call WriteString
    mov dh, 14
    mov dl, 10
    call Gotoxy
    mov edx, offset instr10
    call WriteString
    mov dh, 15
    mov dl, 10
    call Gotoxy
    mov edx, offset instr11
    call WriteString
    mov dh, 20
    mov dl, 30
    call Gotoxy
    mov edx, offset pressAnyKey
    call WriteString
    call ReadChar
    call MenuClickSound
    ret
ShowInstructions endp
;====================================================== StartGame PROC ====================================================================
StartGame proc
    mov currentScreen, 1
    
    cmp difficulty, 0                ; check kr rhe k difficulty mode konsa ha easy hard etc
    je set_default_difficulty
    jmp continue_start
    
set_default_difficulty:
    mov difficulty, 1                ; agr koi mode select nh ha tu easy hu slsect
    mov gameMode, 1
    mov timerEnabled, 0
    mov endlessEnabled, 0
    
continue_start:
    mov score, 0                     ; intiizlaing game variabls
    mov taxiX, 0
    mov taxiY, 0
    mov prevX, 0
    mov prevY, 0
    mov prevTaxiX, 0 
    mov prevTaxiY, 0
    mov hasPassenger, 0
    mov currentPassenger, 0
    mov successfulDeliveries, 0
    mov totalPassengersDelivered, 0 
    mov totalPausedTime, 0        
   
    cmp timerEnabled, 1             ; Initialize timer only if timer mode enabled
    jne skip_timer
    call GetMseconds
    mov gameStartTime, eax
    mov elapsedSeconds, 0
    
skip_timer:
    call CreateGrid
    call CreatePassengers
    call CreateCars
    call CreateTrees
    call CreateObstacles
    call CreateBonus
    call InitializeGameScreen
    call GameLoop
    
    mov eax, score                  ;When game ends, check for high score
    cmp eax, 0
    jle game_end
    call UpdateLeaderboard
    
game_end:
    ret
StartGame endp

InitializeGameScreen proc
    call Clrscr
    call DrawGameUI
    call DrawBoundary
    call DrawGrid
    call DrawPassengers
    call DrawDestinations
    call DrawCars
    call DrawTrees
    call DrawObstacles
    call DrawBonus
    call DrawTaxi
    call DrawHelp
    ret
InitializeGameScreen endp
;============================================gird ke kisi specific acell ka address le rhe ======================================================================
GetGridCell proc
    movzx eax, bl                       ;y cord main zero extend krta ha
    mov edx, cols
    mul edx                             ;edx into edx row start yaha se hoti ha
    movzx edx, bh                       ;x ocrd ko extend
    add eax, edx                        ;total index ah gaya
    mov esi, offset grid                ;grid ka index ab 
    add esi, eax                        ;spepcific cell ka  address nikal rhe
    mov al, [esi]                       ;address pr value letha road ya building
    ret
GetGridCell endp
;############################################   MAKING MY GIRD AND ITS BOUNDARY ###########################################
DrawBoundary proc
    mov dh, 3 ;row 3
    mov dl, 0 ;col 0
    call Gotoxy
    mov eax, boundaryColor
    call SetTextColor
    mov ecx, 42                      ;print 42 of these
    mov al, 205
top_line:
    call WriteChar                   ;= ascii 205
    loop top_line                    ;loop 42 times

    mov dh, 24
    mov dl, 0
    call Gotoxy
    mov ecx, 42
    mov al, 205
bottom_line:
    call WriteChar
    loop bottom_line

    mov dh, 4                       ;4 row to 20 row tk jana
    mov ecx, 20
left_line:
    push ecx
    mov dl, 0 ;col 0 hi 
    call Gotoxy
    mov al, 186
    call WriteChar
    pop ecx                         ; loop counter wapis le rhe
    inc dh
    loop left_line

    mov dh, 4
    mov ecx, 20
right_line:
    push ecx
    mov dl, 41
    call Gotoxy
    mov al, 186
    call WriteChar
    pop ecx
    inc dh
    loop right_line
    ;------------------------------------------------- CORNER CHAR -----------------------------------------------------
    mov dh, 3
    mov dl, 0
    call Gotoxy
    mov al, 201  ; ASCII 201 = top-left corner
    call WriteChar

    mov dl, 41
    call Gotoxy
    mov al, 187  ; ASCII 187 = top-right corner
    call WriteChar

    mov dh, 24
    mov dl, 0
    call Gotoxy
    mov al, 200 ; ASCII 200 =  bottom-left corner
    call WriteChar

    mov dl, 41
    call Gotoxy
    mov al, 188 ; ASCII 188 =  bottom-right corner
    call WriteChar

    ret
DrawBoundary endp
;================================================  CREATE EXACTLY 5 PASSENGERS IN ALL MODES EXCEPT ENDLESS =============================================================
CreatePassengers proc
    mov ecx, 5  ; Always 5 passengers
    mov edi, 0
make_passengers:
    call FindEmptyRoadPosition
    mov al, bh
    mov passengerX[edi], al
    mov al, bl
    mov passengerY[edi], al
    
find_different_destination:
    call FindEmptyRoadPosition
    
    mov al, bh
    cmp al, passengerX[edi]
    jne destination_ok
    mov al, bl
    cmp al, passengerY[edi]
    je find_different_destination
    
destination_ok:
    mov al, bh
    mov destinationX[edi], al
    mov al, bl
    mov destinationY[edi], al
    
    ; Make sure passenger is active
    mov passengerActive[edi], 1
    mov destinationActive[edi], 0  ; Destination inactive until pickup
    
    inc edi
    loop make_passengers
    ret
CreatePassengers endp
;-----------------------------------------NOW IN DIFF MODES WE ARE DECIDNG cars as OBSTACLES -------------------------------------------
CreateCars proc
    mov ecx, 0
    mov cl, carCount
    cmp difficulty, 1
    je easy_cars
    cmp difficulty, 2
    je medium_cars
    mov ecx, 12                 ; hard cars 12
    jmp make_cars
    
easy_cars:
    mov ecx, 5                  ; IN EASY MODE there will be 5 cars
    jmp make_cars
    
medium_cars:                    ; IN medium MODE there will be 8 cars
    mov ecx, 8
                                ; cars create aur place kar raha ha
make_cars:
    push ecx                    ;save car count 5,8,12
    mov edi, 0                  ; array index 0 se shuru
make_cars_loop:
    call FindEmptyRoadPosition  ; random road position dhoondo
    mov al, bh                  ; BH X coordinat ko AL main 
    mov carX[edi], al           ; Car ki X position array main store kar
    mov al, bl                  ; BL Y coordinateko AL main 
    mov carY[edi], al
    inc edi                     ;next index p
    loop make_cars_loop         ;repeat
    pop ecx
    mov carCount, cl            ;counter of car update
    ret
CreateCars endp
 ;-------------------------------------------------------------NOW IN DIFF MODES WE ARE DECIDNG   X  as OBSTACLES -------------------------------------------
CreateObstacles proc
    mov ecx, 0
    mov cl, obstacleCount
    cmp difficulty, 1
    je easy_obstacles
    cmp difficulty, 2
    je medium_obstacles
    mov ecx, 5
    jmp make_obstacles
    
easy_obstacles:
    mov ecx, 2
    jmp make_obstacles
    
medium_obstacles:
    mov ecx, 3
    
make_obstacles:
    push ecx
    mov edi, 0
make_obstacles_loop:
    call FindEmptyRoadPosition
    mov al, bh
    mov obstacleX[edi], al
    mov al, bl
    mov obstacleY[edi], al
    inc edi
    loop make_obstacles_loop
    pop ecx
    mov obstacleCount, cl
    ret
CreateObstacles endp
;------------------------------------------------NOW IN DIFF MODES WE ARE DECIDNG trees as OBSTACLES -------------------------------------------
CreateTrees proc
    mov ecx, 0
    mov cl, treeCount
    cmp difficulty, 1
    je easy_trees
    cmp difficulty, 2
    je medium_trees
    mov ecx, 9
    jmp make_trees
    
easy_trees:
    mov ecx, 4
    jmp make_trees
    
medium_trees:
    mov ecx, 6
    
make_trees:
    push ecx
    mov edi, 0
make_trees_loop:
    call FindEmptyRoadPosition
    mov al, bh
    mov treeX[edi], al
    mov al, bl
    mov treeY[edi], al
    inc edi
    loop make_trees_loop
    pop ecx
    mov treeCount, cl
    ret
CreateTrees endp
;------------------------------------------------------------------ DRAWING USER INTERFACE NOW------------------------------------------------------------------------------------------------------------------------------------------------------
DrawGameUI proc
    push eax                   ; values save kro
    push edx
    
    mov dh, 0
    mov dl, 0
    call Gotoxy
    mov edx, offset gameTitle ;0,0 pr rush hour gamek a title aye
    call WriteString
    
    mov dh, 1
    mov dl, 0
    call Gotoxy
    mov edx, offset scoreMsg ;score: 0 aye
    call WriteString
    
    mov ecx, 10
clear_score_area:
    mov al, ' '
    call WriteChar
    loop clear_score_area
    
    mov dh, 1
    mov dl, 7              ;sapcestore kro and then 1,7 pr hame new score du
    call Gotoxy
    mov eax, score
    call WriteInt
;==============================================================decidng taxi colour ===========================================================================================
    mov dh, 2
    mov dl, 0
    call Gotoxy
    cmp taxiColorType, 'Y'
    jne show_red_taxi
    mov eax, yellow + (black * 16)
    call SetTextColor
    mov al, 'Y'
    call WriteChar
    mov al, 'e'
    call WriteChar
    mov al, 'l'
    call WriteChar
    mov al, 'l'
    call WriteChar
    mov al, 'o'
    call WriteChar
    mov al, 'w'
    call WriteChar
    jmp ui_done
show_red_taxi:
    mov eax, red + (black * 16)
    call SetTextColor
    mov al, 'R'
    call WriteChar
    mov al, 'e'
    call WriteChar
    mov al, 'd'
    call WriteChar
ui_done:
    mov eax, white + (black * 16) 
    call SetTextColor
    
    pop edx
    pop eax
    ret
DrawGameUI endp

DrawHelp proc
    mov dh, 25
    mov dl, 0
    call Gotoxy
    mov edx, offset helpMsg            ;grid ke neeche pause arrow keys wala jo message ah raha yeh ussko print kr raha 
    call WriteString
    ret
DrawHelp endp
;==============================================================  DRAWING MY 20 BY 20 GRID========================================================================================
DrawGrid proc
    mov esi, offset grid               ;grid ka off set dia
    mov ecx, 0                         ;row 0
row_loop:
    push ecx
    mov ecx, 0                         ;col 0
col_loop:
    mov eax, [esp]                     ;Stack se row counter wapas lia
    add eax, 4                         ; Row + 4 kyunki screen pe grid row 4 se start hoti hai
    mov dh, al
    mov eax, ecx                       ;col counter
    add eax, eax                       ; col*2 by 2 space bi ha 
    add eax, 1                         ; +1 left boundary
    mov dl, al
    call Gotoxy
    mov al, [esi]
    cmp al, '-'                        ;setting road colour after if its road
    je draw_road
    mov eax, buildingColor             ;setting building colour
    jmp draw_cell
draw_road:
    mov eax, roadColor
draw_cell: 
    call SetTextColor
    mov al, [esi]
    call WriteChar
    inc esi                            ;grid ke next cells pr ah oa till row col 20
    inc ecx
    cmp ecx, cols
    jl col_loop
    pop ecx
    inc ecx
    cmp ecx, rows
    jl row_loop
    ret
DrawGrid endp

DrawTaxi proc
    mov al, prevX
    cmp al, taxiX
    jne redraw_prev
    mov al, prevY
    cmp al, taxiY 
    je skip_prev_redraw
     
redraw_prev:                           ;First check if there's a car at previous position
    mov ecx, 0
    mov cl, carCount
    mov edi, 0
check_car_at_prev:
    mov al, prevX
    cmp al, carX[edi]
    jne next_car_prev
    mov al, prevY
    cmp al, carY[edi]
    jne next_car_prev
     ; Car found at previous position so redraw it
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    mov eax, carColor1
    call SetTextColor
    mov al, 'C'
    call WriteChar
    jmp skip_prev_redraw
next_car_prev:
    inc edi
    loop check_car_at_prev
    
    mov ecx, 0                     ; Check for tree at previous position
    mov cl, treeCount
    mov edi, 0
check_tree_at_prev:
    mov al, prevX
    cmp al, treeX[edi]
    jne next_tree_prev
    mov al, prevY
    cmp al, treeY[edi]
    jne next_tree_prev
    ; Tree found  redraw it
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    mov eax, treeColor
    call SetTextColor
    mov al, '*'
    call WriteChar
    jmp skip_prev_redraw
next_tree_prev:
    inc edi
    loop check_tree_at_prev
    
    mov ecx, 0                               ; Check for obstacle at previous position
    mov cl, obstacleCount
    mov edi, 0
check_obstacle_at_prev:
    mov al, prevX
    cmp al, obstacleX[edi]
    jne next_obstacle_prev
    mov al, prevY
    cmp al, obstacleY[edi]
    jne next_obstacle_prev
    ; Obstacle found redraw it
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    mov eax, obstacleColor
    call SetTextColor
    mov al, 'X'
    call WriteChar
    jmp skip_prev_redraw
next_obstacle_prev:
    inc edi
    loop check_obstacle_at_prev
    
    mov ecx, 0                         ; Check for bonus at previous position
    mov cl, bonusCount
    mov edi, 0
check_bonus_at_prev:
    cmp bonusActive[edi], 0
    je next_bonus_prev
    mov al, prevX
    cmp al, bonusX[edi]
    jne next_bonus_prev
    mov al, prevY
    cmp al, bonusY[edi]
    jne next_bonus_prev
    ; Bonus found  redraw it
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    mov eax, bonusColor
    call SetTextColor
    mov al, bonusChar
    call WriteChar
    jmp skip_prev_redraw
next_bonus_prev:
    inc edi
    loop check_bonus_at_prev
    
    mov ecx, passengerCount                       ; Check for passenger at previous position
    mov edi, 0
check_passenger_at_prev:
    cmp passengerActive[edi], 0
    je next_passenger_prev
    mov al, prevX
    cmp al, passengerX[edi]
    jne next_passenger_prev
    mov al, prevY
    cmp al, passengerY[edi]
    jne next_passenger_prev
    ; Passenger found  redraw it
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    mov eax, passengerColor
    call SetTextColor
    mov al, 'P'
    call WriteChar
    jmp skip_prev_redraw
next_passenger_prev:
    inc edi
    loop check_passenger_at_prev
    
    mov ecx, passengerCount                     ; Check for destination at previous position
    mov edi, 0
check_dest_at_prev:
    cmp destinationActive[edi], 0
    je next_dest_prev
    mov al, prevX
    cmp al, destinationX[edi]
    jne next_dest_prev
    mov al, prevY
    cmp al, destinationY[edi]
    jne next_dest_prev
    ; Destination found  redraw it
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    mov eax, destinationColor
    call SetTextColor
    mov al, 'D'
    call WriteChar
    jmp skip_prev_redraw
next_dest_prev:
    inc edi
    loop check_dest_at_prev
    
    mov bh, prevX    ; No object found draw road or building
    mov bl, prevY
    call GetGridCell
    mov dh, prevY
    add dh, 4
    mov dl, prevX
    add dl, dl
    add dl, 1
    call Gotoxy
    cmp al, '-'
    je draw_road_prev
    mov eax, buildingColor
    jmp draw_prev_cell
draw_road_prev:
    mov eax, roadColor
draw_prev_cell:
    call SetTextColor
    mov al, [esi]
    call WriteChar

skip_prev_redraw:
    mov dh, taxiY                    ; Draw current taxi position
    add dh, 4
    mov dl, taxiX
    add dl, dl
    add dl, 1
    call Gotoxy
    cmp taxiColorType, 'Y'
    jne draw_red_taxi
    mov eax, yellow + (black * 16)
    jmp draw_taxi_char
draw_red_taxi:
    mov eax, red + (black * 16)
draw_taxi_char:
    call SetTextColor
    mov al, taxiChar
    call WriteChar
    
    mov al, taxiX                  ; Update previous position
    mov prevX, al
    mov al, taxiY
    mov prevY, al
    ret
DrawTaxi endp
;===========================================================================dDRAWING PASSENGERS =================================================================================
DrawPassengers proc
    mov ecx, passengerCount  ; Always 5
    mov edi, 0
draw_passengers_loop:
    cmp passengerActive[edi], 0
    je skip_passenger
    mov al, passengerY[edi]
    add al, 4
    mov dh, al
    mov al, passengerX[edi]
    add al, al
    add al, 1
    mov dl, al
    call Gotoxy
    mov eax, passengerColor
    call SetTextColor
    mov al, 'P'
    call WriteChar
skip_passenger:
    inc edi
    loop draw_passengers_loop
    ret
DrawPassengers endp

DrawDestinations proc
    mov ecx, passengerCount  ; Always 5
    mov edi, 0
draw_destinations_loop:
    cmp destinationActive[edi], 0
    je skip_destination
    mov al, destinationY[edi]
    add al, 4
    mov dh, al
    mov al, destinationX[edi]
    add al, al
    add al, 1
    mov dl, al
    call Gotoxy
    mov eax, destinationColor
    call SetTextColor
    mov al, 'D'
    call WriteChar
skip_destination:
    inc edi
    loop draw_destinations_loop
    ret
DrawDestinations endp

DrawCars proc
    mov ecx, 0
    mov cl, carCount
    mov edi, 0
draw_cars_loop:
    mov al, carY[edi]
    add al, 4
    mov dh, al
    mov al, carX[edi]
    add al, al
    add al, 1
    mov dl, al
    call Gotoxy
    mov eax, carColor1
    call SetTextColor
    mov al, 'C'
    call WriteChar
    inc edi
    loop draw_cars_loop
    ret
DrawCars endp

DrawTrees proc
    mov ecx, 0
    mov cl, treeCount
    mov edi, 0
draw_trees_loop:
    mov al, treeY[edi]
    add al, 4
    mov dh, al
    mov al, treeX[edi]
    add al, al
    add al, 1
    mov dl, al
    call Gotoxy
    mov eax, treeColor
    call SetTextColor
    mov al, '*'
    call WriteChar
    inc edi
    loop draw_trees_loop
    ret
DrawTrees endp

DrawObstacles proc
    mov ecx, 0
    mov cl, obstacleCount
    mov edi, 0
draw_obstacles_loop:
    mov al, obstacleY[edi]
    add al, 4
    mov dh, al
    mov al, obstacleX[edi]
    add al, al
    add al, 1
    mov dl, al
    call Gotoxy
    mov eax, obstacleColor
    call SetTextColor
    mov al, 'X'
    call WriteChar
    inc edi
    loop draw_obstacles_loop
    ret
DrawObstacles endp
;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&& COLLISION LOGIC &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
CheckCollision proc
    call GetGridCell                        ;checks if it is abuilding
    cmp al, '#'
    ret
CheckCollision endp
;========================================================= CheckCarCollision PROC ========================================================================
CheckCarCollision proc
    push eax
    push ecx
    push edx
    push edi
    
    mov ecx, 0
    mov cl, carCount                  ;count stroe kro car ka 
    mov edi, 0                        ;index 0
check_cars_loop:
    mov al, taxiX
    cmp al, carX[edi]
    jne next_car
    mov al, taxiY                    ;car ka x,y chck kro
    cmp al, carY[edi]
    jne next_car
    
    mov al, prevTaxiX                ;collision detected so revert pos
    mov taxiX, al
    mov al, prevTaxiY
    mov taxiY, al
    
    push edx
    mov edx, offset carCollisionMsg
    call ShowMessage
    pop edx
    call CollisionSound
    
    call ApplyCarPenalty
    call CheckNegativeScore
    
    mov eax, 500                     ;for msg
    call Delay
    
    pop edi
    pop edx
    pop ecx
    pop eax
    ret
    
next_car:
    inc edi
    loop check_cars_loop
    
    pop edi
    pop edx
    pop ecx
    pop eax
    ret
CheckCarCollision endp
;====================================================CheckTreeCollision PROC ===============================================================================
CheckTreeCollision proc
    push eax
    push ecx
    push edx
    push edi
    
    mov ecx, 0
    mov cl, treeCount
    mov edi, 0
check_trees_loop:
    mov al, taxiX
    cmp al, treeX[edi]
    jne next_tree
    mov al, taxiY
    cmp al, treeY[edi]
    jne next_tree
    
    mov al, prevTaxiX
    mov taxiX, al
    mov al, prevTaxiY
    mov taxiY, al
    
    mov edx, offset treeCollisionMsg
    call ShowMessage
    call CollisionSound
    
    call ApplyObstaclePenalty
    call CheckNegativeScore
    
    mov eax, 500
    call Delay
    
    pop edi
    pop edx
    pop ecx
    pop eax
    ret
    
next_tree:
    inc edi
    loop check_trees_loop
    
    pop edi
    pop edx
    pop ecx
    pop eax
    ret
CheckTreeCollision endp
;=====================================================CheckObstacleCollision PROC ==========================================================
CheckObstacleCollision proc
    push eax
    push ecx
    push edx
    push edi
    
    mov ecx, 0
    mov cl, obstacleCount
    mov edi, 0
check_obstacles_loop:
    mov al, taxiX
    cmp al, obstacleX[edi]
    jne next_obstacle
    mov al, taxiY
    cmp al, obstacleY[edi]
    jne next_obstacle
   
    mov al, prevTaxiX                    ;revert pos 
    mov taxiX, al
    mov al, prevTaxiY
    mov taxiY, al
    
    mov edx, offset obstacleCollisionMsg
    call ShowMessage
    call CollisionSound
    
    call ApplyObstaclePenalty
    call CheckNegativeScore
    
    mov eax, 500
    call Delay
    
    pop edi
    pop edx
    pop ecx
    pop eax
    ret
    
next_obstacle:
    inc edi
    loop check_obstacles_loop
    
    pop edi
    pop edx
    pop ecx
    pop eax
    ret
CheckObstacleCollision endp
;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&       PENALTY LOGIC     &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
ApplyPenalty proc
    push ebx
    
    cmp taxiColorType, 'Y'
    jne red_taxi_penalty
    
    cmp difficulty, 1
    je yellow_easy_penalty
    cmp difficulty, 2
    je yellow_medium_penalty
    mov eax, score
    sub eax, 6
    mov score, eax
    jmp penalty_done
    
yellow_easy_penalty:
    mov eax, score
    sub eax, 3
    mov score, eax
    jmp penalty_done
    
yellow_medium_penalty:
    mov eax, score
    sub eax, 4
    mov score, eax
    jmp penalty_done
    
red_taxi_penalty:
    cmp difficulty, 1
    je red_easy_penalty
    cmp difficulty, 2
    je red_medium_penalty
    mov eax, score
    sub eax, 4
    mov score, eax
    jmp penalty_done
    
red_easy_penalty:
    mov eax, score
    sub eax, 1
    mov score, eax
    jmp penalty_done
    
red_medium_penalty:
    mov eax, score
    sub eax, 2
    mov score, eax
    jmp penalty_done
    
penalty_done:
    call CheckNegativeScore
    pop ebx
    ret
ApplyPenalty endp

ApplyCarPenalty proc
    push ebx
    
    cmp taxiColorType, 'Y'
    jne red_taxi_car_penalty
    
    cmp difficulty, 1
    je yellow_easy_car_penalty
    cmp difficulty, 2
    je yellow_medium_car_penalty
    mov eax, score
    sub eax, 2
    mov score, eax
    jmp car_penalty_done
    
yellow_easy_car_penalty:
    mov eax, score
    sub eax, 2
    mov score, eax
    jmp car_penalty_done
    
yellow_medium_car_penalty:
    mov eax, score
    sub eax, 2
    mov score, eax
    jmp car_penalty_done
    
red_taxi_car_penalty:
    cmp difficulty, 1
    je red_easy_car_penalty
    cmp difficulty, 2
    je red_medium_car_penalty
    mov eax, score
    sub eax, 3
    mov score, eax
    jmp car_penalty_done
    
red_easy_car_penalty:
    mov eax, score
    sub eax, 3
    mov score, eax
    jmp car_penalty_done
    
red_medium_car_penalty:
    mov eax, score
    sub eax, 3
    mov score, eax
    
car_penalty_done:
    call DrawGameUI                                  ; Update score display
    pop ebx
    ret
ApplyCarPenalty endp

ApplyObstaclePenalty proc
    push ebx
    
    cmp taxiColorType, 'Y'
    jne red_taxi_obstacle_penalty
    
    cmp difficulty, 1
    je yellow_easy_obstacle_penalty
    cmp difficulty, 2
    je yellow_medium_obstacle_penalty
    mov eax, score
    sub eax, 4
    mov score, eax
    jmp obstacle_penalty_done
    
yellow_easy_obstacle_penalty:
    mov eax, score
    sub eax, 4
    mov score, eax
    jmp obstacle_penalty_done
    
yellow_medium_obstacle_penalty:
    mov eax, score
    sub eax, 4
    mov score, eax
    jmp obstacle_penalty_done
    
red_taxi_obstacle_penalty:
    cmp difficulty, 1
    je red_easy_obstacle_penalty
    cmp difficulty, 2
    je red_medium_obstacle_penalty
    mov eax, score
    sub eax, 2
    mov score, eax
    jmp obstacle_penalty_done
    
red_easy_obstacle_penalty:
    mov eax, score
    sub eax, 2
    mov score, eax
    jmp obstacle_penalty_done
    
red_medium_obstacle_penalty:
    mov eax, score
    sub eax, 2
    mov score, eax
    
obstacle_penalty_done:
    call DrawGameUI  ; Update score display
    pop ebx
    ret
ApplyObstaclePenalty endp

CheckNegativeScore proc
    mov eax, score
    cmp eax, 0
    jl game_over_negative
    ret
;$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$    IF SCORE NEG GAME OVER AND DISPLAY MESSAFES &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
game_over_negative:
    call GameOverNegative
    ret
CheckNegativeScore endp

GameOverNegative proc
    call Clrscr
    call GameOverMusic
    
    mov dh, 10
    mov dl, 30
    call Gotoxy
    mov eax, red + (black * 16)
    call SetTextColor
    mov edx, offset gameOverMsg
    call WriteString
    
    mov dh, 12
    mov dl, 30
    call Gotoxy
    mov edx, offset finalScoreMsg
    call WriteString
    mov eax, score
    call WriteInt
    
    mov dh, 14
    mov dl, 30
    call Gotoxy
    mov edx, offset playerName
    call WriteString
    
    mov dh, 16
    mov dl, 30
    call Gotoxy
    mov edx, offset difficultyTitle
    call WriteString
    mov al, ':'
    call WriteChar
    mov al, ' '
    call WriteChar
    mov al, difficulty
    add al, '0'
    call WriteChar
    
    mov dh, 18
    mov dl, 30
    call Gotoxy
    mov edx, offset pressAnyKey
    call WriteString
    
    call ReadChar
    
    mov score, 0                                 ;reset for new game
    mov successfulDeliveries, 0
    mov totalPassengersDelivered, 0
    mov totalPausedTime, 0                       ; Reset paused time
    call ResetPassengerArrays
    
    call ShowMainMenu
    ret
GameOverNegative endp
;======================================================== ShowMessage PROC ================================================================
ShowMessage proc
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    
    mov esi, edx
                                             ;TEMPORARY MESSAGES LIKE PICK UP SICESSS DROPPED ETC
    mov dh, 26                               ; Clear previous messages
    mov dl, 0
    call Gotoxy
    mov ecx, 80
clear_line1:
    push ecx
    mov al, ' '
    call WriteChar
    pop ecx
    loop clear_line1
    
    mov dh, 27
    mov dl, 0
    call Gotoxy
    mov ecx, 80
clear_line2:
    push ecx
    mov al, ' '
    call WriteChar
    pop ecx
    loop clear_line2
    
    mov dh, 26                              ; Display new message
    mov dl, 0
    call Gotoxy
    
    mov eax, yellow + (red * 16)
    call SetTextColor
    
    mov edx, esi
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov eax, 2000  
    call Delay
    
    mov dh, 26                               ;Clear message area again
    mov dl, 0
    call Gotoxy
    mov ecx, 80
clear_after1:
    push ecx
    mov al, ' '
    call WriteChar
    pop ecx
    loop clear_after1
    
    mov dh, 27
    mov dl, 0
    call Gotoxy
    mov ecx, 80
clear_after2:
    push ecx
    mov al, ' '
    call WriteChar
    pop ecx
    loop clear_after2
    
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
ShowMessage endp
;========================================================================== PICKING UP PASSENGER ========================================================================================
CheckPickup proc
    push ebx
    push ecx
    
    mov ecx, passengerCount                          ;5 passenegrs
    mov ebx, 0                                       ;index 0
    
check_passengers_loop:
    cmp passengerActive[ebx], 0                     ;passneegr ha?
    je next_passenger                               ;else skip
    
    mov al, taxiX 
    cmp al, passengerX[ebx]
    jne next_passenger
    mov al, taxiY
    cmp al, passengerY[ebx]
    jne next_passenger                              ;if x nd y cord match so passneger found ha
    
    mov hasPassenger, 1                             ; taxi main passneger ha ab Passeneger found pickup done
    mov al, bl                                      ; bl empty road pso x and y cord
    mov currentPassenger, al                        ;0 to 4
    mov passengerActive[ebx], 0                     ; passenger disappear
    
    mov destinationActive[ebx], 1                   ; Activate the destination for this passenger
   
    mov eax, score                                  ; Add 5 points
    add eax, 5
    mov score, eax
 
    call DrawGameUI
    call DrawPassengers
    call DrawDestinations
    
    push edx
    mov edx, offset pickupMsg
    call ShowMessage
    pop edx
    
    call PickupSound
    
    pop ecx
    pop ebx
    ret
    
next_passenger:
    inc ebx
    loop check_passengers_loop
    
    pop ecx
    pop ebx
    ret
CheckPickup endp
;-------------------------------------------------------------------------- DROP OFFF ---------------------------------------------------------------------------
CheckDropoff proc
    push ebx
    push ecx
    push edi
    
    cmp hasPassenger, 0            ;taxi main passneger ha ?
    je dropoff_done
    
    movzx ebx, currentPassenger    ;  current passneger ki pos dekh rhe ke active ha ya nhi yani destination
    
    cmp ebx, passengerCount       
    jge dropoff_done
    
    cmp destinationActive[ebx], 0
    je dropoff_done
    
    mov al, taxiX
    cmp al, destinationX[ebx]
    jne dropoff_done               ;matching x and y cordinate
    mov al, taxiY
    cmp al, destinationY[ebx]
    jne dropoff_done
    
    mov hasPassenger, 0            ;passenegr dropped sucess
    mov destinationActive[ebx], 0
    
    mov eax, score
    add eax, 10
    mov score, eax
    
    mov eax, successfulDeliveries  ;Increment delivery counters
    inc eax
    mov successfulDeliveries, eax
    
skip_difficulty_increase:
    cmp endlessEnabled, 1          ;Handle different game modes
    je endless_respawn
    
    call CheckAllPassengersDelivered
    jmp show_dropoff_message
    
endless_respawn:
    call RespawnPassenger
    
show_dropoff_message:
    call DrawGameUI
    call DrawDestinations
    call DrawPassengers    
    
    push edx
    mov edx, offset dropoffMsg
    call ShowMessage
    pop edx
    
    call DropSound
    
    mov eax, score
    cmp eax, 50
    jl dropoff_done                   ;score 50 se zaida ha tu music 
    call VictoryMusic
    
dropoff_done:
    pop edi
    pop ecx
    pop ebx
    ret
CheckDropoff endp
;---------------------------------------------------------------------------------- RESPAWN PASSENGER AT RANDOM LOCATION  IN HARD MODE ------------------------------------------------------------------
RespawnPassenger proc
    push eax
    push ebx                         ; ebx contains the passenger index to respawn
    push ecx
    push edx
    push edi
    
    mov edi, ebx                     ; Save current index
    
    call FindEmptyRoadPosition       ; Find new position for passenger
    mov al, bh
    mov passengerX[edi], al
    mov al, bl
    mov passengerY[edi], al 
    
find_new_destination:                 ; Find new position for destinationdifferent from passenger
    call FindEmptyRoadPosition
    
    mov al, bh
    cmp al, passengerX[edi]
    jne new_destination_ok
    mov al, bl
    cmp al, passengerY[edi]
    je find_new_destination            ;if passneegr and dest on same cell try again 
    
new_destination_ok:
    mov al, bh
    mov destinationX[edi], al
    mov al, bl
    mov destinationY[edi], al
    
    mov passengerActive[edi], 1      ; Reactivate the passenger
    mov destinationActive[edi], 0    ; Will activate when picked up
    
    pop edi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
RespawnPassenger endp
;------------------------------------------------    CHECK ADJACENT PROC------------------------------------------------------------------------------
CheckAdjacentPickup proc
    push ebx
    push ecx
    
    mov ecx, passengerCount
    mov ebx, 0
    
check_adjacent_loop:
    cmp passengerActive[ebx], 0
    je next_adjacent
    
    mov al, taxiX                ; Check left (taxiX - 1, taxiY)
    dec al
    cmp al, passengerX[ebx]      ; adjacent x match  JAB TAXI LEFT RIGHT DOWN UP OR PASSENEGR HU POS SAME SCORE INC
    jne check_right
    mov al, taxiY
    cmp al, passengerY[ebx]
    je pickup_adjacent
    
check_right:                     ; Check right (taxiX + 1, taxiY)
    mov al, taxiX
    inc al
    cmp al, passengerX[ebx]
    jne check_up
    mov al, taxiY
    cmp al, passengerY[ebx]
    je pickup_adjacent
    
check_up:                       ; Check up (taxiX, taxiY - 1)
    mov al, taxiY
    dec al
    cmp al, passengerY[ebx]
    jne check_down
    mov al, taxiX
    cmp al, passengerX[ebx]
    je pickup_adjacent
    
check_down:                     ; Check down (taxiX, taxiY + 1)
    mov al, taxiY
    inc al
    cmp al, passengerY[ebx]
    jne next_adjacent
    mov al, taxiX
    cmp al, passengerX[ebx]
    je pickup_adjacent
    
next_adjacent:
    inc ebx
    dec ecx
    jnz check_adjacent_loop
    
    pop ecx
    pop ebx
    ret
    
pickup_adjacent:
    mov hasPassenger, 1      ; Passenger found adjacent  PICKUP
    mov al, bl
    mov currentPassenger, al
    mov passengerActive[ebx], 0
   
    mov destinationActive[ebx], 1  ;Activate the destination for this passenger
                                   
    mov eax, score
    add eax, 5
    mov score, eax
    
    call DrawGameUI
    call DrawPassengers
    call DrawDestinations
    
    push edx
    mov edx, offset pickupMsg
    call ShowMessage
    pop edx
    
    call PickupSound
    
    pop ecx
    pop ebx
    ret
CheckAdjacentPickup endp
;================================================================================ PEDISTRIAN PROC ==========================================================================================
CheckPedestrianHit proc    ;same logic to pick up jut socre -5 pass ke upper taxi
    push ebx
    push ecx
    
    mov ecx, passengerCount
    mov ebx, 0
check_pedestrians_loop:
    cmp passengerActive[ebx], 0
    je next_pedestrian
    mov al, taxiX
    cmp al, passengerX[ebx]
    jne next_pedestrian
    mov al, taxiY
    cmp al, passengerY[ebx]
    jne next_pedestrian
    mov passengerActive[ebx], 0
    mov eax, score
    sub eax, 5
    mov score, eax
    push edx
    mov edx, offset hitPedestrianMsg
    call ShowMessage
    pop edx
    call CollisionSound
    call CheckNegativeScore
    
    pop ecx
    pop ebx
    ret
next_pedestrian:
    inc ebx
    loop check_pedestrians_loop
    
    pop ecx
    pop ebx
    ret
CheckPedestrianHit endp
;====================================   CHECK POSITION BLOKED   obstcles trres car for modes =====================================================================================
CheckPositionBlocked proc
    push ebx
    push ecx
    push edx
    
    call GetGridCell
    cmp al, '#'
    je position_blocked
    
    cmp bh, 0              ;x<0 left bound
    jl position_blocked
    cmp bh, cols           ; x>20 right boundary
    jge position_blocked
    cmp bl, 0               ;y<0 top boundary
    jl position_blocked
    cmp bl, rows           ;y>20 bottoom
    jge position_blocked
    
    mov ecx, 0
    mov cl, carCount         ; in modes 5 8 12
    mov edx, 0
check_cars_stuck:
    mov al, bh
    cmp al, carX[edx]       ; x match with car 
    jne next_car_stuck
    mov al, bl          
    cmp al, carY[edx]       ; y 
    jne next_car_stuck
    jmp position_blocked    ;if match tu car found  block kr du
next_car_stuck:
    inc edx
    loop check_cars_stuck
    
    mov ecx, 0
    mov cl, treeCount   ;4,6,9
    mov edx, 0
check_trees_stuck:
    mov al, bh
    cmp al, treeX[edx]
    jne next_tree_stuck
    mov al, bl
    cmp al, treeY[edx]
    jne next_tree_stuck
    jmp position_blocked
next_tree_stuck:
    inc edx
    loop check_trees_stuck
    
    mov ecx, 0
    mov cl, obstacleCount      ;2,3,5
    mov edx, 0
check_obstacles_stuck:
    mov al, bh
    cmp al, obstacleX[edx]
    jne next_obstacle_stuck
    mov al, bl
    cmp al, obstacleY[edx]
    jne next_obstacle_stuck
    jmp position_blocked
next_obstacle_stuck:
    inc edx
    loop check_obstacles_stuck
    
    pop edx
    pop ecx
    pop ebx
    mov al, 0
    ret
    
position_blocked:
    pop edx
    pop ecx
    pop ebx
    mov al, 1
    ret
CheckPositionBlocked endp
;================================================================== CHECKING IF MY TAXI IS STUCK============================================
CheckIfStuck proc
    push ebx
    
    mov bl, taxiY
    mov bh, taxiX
    ;block checking above taxi
    push bx
    cmp bl, 0                    ;is taxi on upper row 
    je up_blocked                ; yes tu upper nhi ja skathe
    dec bl                       ; check upper  row now y-1
    call CheckPositionBlocked    ;can we go here ?
    pop bx               
    cmp al, 0   ;0=yes,no=1
    je not_stuck                 ;if yes so taxi si not stuck
    jmp check_down_direction
up_blocked:
    pop bx
    
check_down_direction:
    push bx
    mov al, rows - 1            ;20-1 last row
    cmp bl, al                  ; is taxi on bottom road ?
    jge down_blocked            ;if yes so cant move 
    inc bl                      ;check neeche wali row y+1
    call CheckPositionBlocked
    pop bx
    cmp al, 0
    je not_stuck
    jmp check_left_direction
down_blocked:
    pop bx
    
check_left_direction:
    push bx
    cmp bh, 0                   ;left most col
    je left_blocked 
    dec bh   ;x-1
    call CheckPositionBlocked
    pop bx
    cmp al, 0
    je not_stuck
    jmp check_right_direction
left_blocked:
    pop bx
    
check_right_direction:
    push bx
    mov al, cols - 1
    cmp bh, al
    jge right_blocked
    inc bh                    ;x+1
    call CheckPositionBlocked
    pop bx
    cmp al, 0
    je not_stuck
    jmp taxi_stuck
right_blocked:
    pop bx
    
taxi_stuck:
    pop ebx
    mov  al, 1                 ;taxi is completley stuck so 1
    ret
    
not_stuck:
    pop ebx
    mov al, 0
    ret
CheckIfStuck endp
;=======================================================HOW WE HANDLED STUCK TAXI???????????????==========================================================
HandleStuckTaxi proc
    push edx
    mov edx, offset stuckMsg
    call ShowMessage
    pop edx
    call GameOverMusic
    
    mov eax, 2000
    call Delay
    
    mov taxiX, 0           ; Reset taxi position
    mov taxiY, 0
    mov prevX, 0
    mov prevY, 0
    mov prevTaxiX, 0  
    mov prevTaxiY, 0  
    mov hasPassenger, 0
    mov currentPassenger, 0
    mov successfulDeliveries, 0
    mov score, 0
    mov totalPassengersDelivered, 0
    mov totalPausedTime, 0  
  
    call ResetPassengerArrays
    
    call StartGame
    ret
HandleStuckTaxi endp
;=========================================================== HandlePause PROC ================================================================
HandlePause proc
    push eax
    push edx
    
    mov al, gamePaused
    xor al, 1
    mov gamePaused, al
    
    cmp gamePaused, 1
    je entering_pause
    jmp exiting_pause
    
entering_pause:
    cmp timerEnabled, 1             ; Store the time when pause started
    jne skip_pause_time_store
    call GetMseconds
    mov pauseStartTime, eax
    
skip_pause_time_store:
    mov eax, yellow + (red * 16)
    call SetTextColor
   
    mov dh, 10
    mov dl, 25
    call Gotoxy
    mov ecx, 30
draw_top_border:
    mov al, '='
    call WriteChar
    loop draw_top_border
    
    mov dh, 11
    mov dl, 25
    call Gotoxy
    mov edx, offset pauseMenuMsg1
    call WriteString
    
    mov dh, 13
    mov dl, 25
    call Gotoxy
    mov eax, lightGreen + (red * 16)
    call SetTextColor
    mov edx, offset pauseMenuMsg2
    call WriteString
   
    mov dh, 14
    mov dl, 25
    call Gotoxy
    mov eax, lightCyan + (red * 16)
    call SetTextColor
    mov edx, offset pauseMenuMsg3
    call WriteString
    
    mov dh, 15
    mov dl, 25
    call Gotoxy
    mov eax, lightRed + (red * 16)
    call SetTextColor
    mov edx, offset pauseMenuMsg4
    call WriteString
  
    mov dh, 17
    mov dl, 25
    call Gotoxy
    mov eax, yellow + (red * 16)
    call SetTextColor
    mov ecx, 30
draw_bottom_border:
    mov al, '='
    call WriteChar
    loop draw_bottom_border
    
pause_wait_input:
    call ReadChar
    
    cmp al, ' '
    je resume_game
    cmp al, 1Bh
    je goto_main_menu
    cmp al, 'q'
    je quit_game
    cmp al, 'Q'
    je quit_game
    
    jmp pause_wait_input
    
exiting_pause:                   ; Calculate how long we were paused and add to total
    cmp timerEnabled, 1
    jne skip_pause_time_calc
    
    call GetMseconds
    sub eax, pauseStartTime      ; Time spent in this pause
    add totalPausedTime, eax     ; Add to running total
    
skip_pause_time_calc:
    jmp pause_done
    
resume_game:
    mov gamePaused, 0
    
    cmp timerEnabled, 1          ;cal pause time
    jne skip_resume_time_calc
    
    call GetMseconds
    sub eax, pauseStartTime
    add totalPausedTime, eax
    
skip_resume_time_calc:
    mov eax, white + (black * 16)
    call SetTextColor
    call InitializeGameScreen
   
    jmp pause_done
    
goto_main_menu:
    mov gamePaused, 0
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov score, 0
    mov successfulDeliveries, 0
    mov totalPassengersDelivered, 0
    mov totalPausedTime, 0      ; Reset pause time
    
    pop edx
    pop eax
    call ShowMainMenu
    ret
    
quit_game:
    mov gamePaused, 0
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    
    exit   
    
pause_done:
    mov eax, white + (black * 16)
    call SetTextColor
    
    pop edx
    pop eax
    ret
HandlePause endp
;================================================  GAME FLOW AND  TIMER LOGIC =========================================================================
GameLoop proc
loop_start:
    cmp gamePaused, 1            ;if game is paused so stop timer no update
    je skip_timer_for_pause  
    
    cmp timerEnabled, 1          ; Update timer only if enabled
    jne skip_timer_update
    call UpdateTimer
    
skip_timer_update:
skip_timer_for_pause:
    cmp gamePaused, 1            ;agr game pasue so pause wale proc main joao
    je pause_loop
    
    call CheckIfStuck
    cmp al, 1
    je handle_stuck
    
    call ReadKey
    jz no_input
    
    cmp ah, 48h
    je move_up
    cmp ah, 50h
    je move_down
    cmp ah, 4Bh
    je move_left
    cmp ah, 4Dh
    je move_right
    cmp al, 1Bh
    je exit_loop
    cmp al, 'p'
    je toggle_pause
    cmp al, 'P'
    je toggle_pause
    cmp al, ' '
    je action_key
    jmp no_input

move_up: 
    cmp taxiY, 0
    je no_input
    
    ; Save current position BEFORE moving
    mov al, taxiX
    mov prevTaxiX, al
    mov al, taxiY
    mov prevTaxiY, al
    
    mov bh, taxiX
    mov bl, taxiY
    dec bl
    
    call CheckCollision                    ; Check if new position is a building
    jz collision_up
    
    call CheckPedestrianHit                ; Check pedestrian hit at CURRENT position before moving
    dec taxiY                              ; Now move the taxi
    
    call CheckCarCollision                 ; Check collisions at NEW position
    call CheckTreeCollision
    call CheckObstacleCollision
    call CheckBonusCollection
    call CheckAllPassengersDelivered
    
    call CheckIfStuck
    cmp al, 1
    je handle_stuck
    
    jmp update_screen

collision_up:
    call ApplyPenalty
    push edx
    mov edx, offset buildingCollisionMsg
    call ShowMessage
    pop edx
    call CollisionSound
    jmp no_input

move_down:
    mov al, rows - 1
    cmp taxiY, al
    je no_input
    
    mov al, taxiX                     ; Save current position BEFORE moving
    mov prevTaxiX, al
    mov al, taxiY
    mov prevTaxiY, al
    
    mov bh, taxiX
    mov bl, taxiY
    inc bl
    
    call CheckCollision
    jz collision_down
    
    call CheckPedestrianHit
    
    inc taxiY
    
    call CheckCarCollision
    call CheckTreeCollision
    call CheckObstacleCollision
    call CheckBonusCollection
    call CheckAllPassengersDelivered
    
    call CheckIfStuck
    cmp al, 1
    je handle_stuck
    
    jmp update_screen

collision_down:
    call ApplyPenalty
    push edx
    mov edx, offset buildingCollisionMsg
    call ShowMessage
    pop edx
    call CollisionSound
    jmp no_input

move_left:
    cmp taxiX, 0
    je no_input
   
    mov al, taxiX                 ; Save current position BEFORE moving
    mov prevTaxiX, al
    mov al, taxiY
    mov prevTaxiY, al
    
    mov bh, taxiX
    mov bl, taxiY
    dec bh
    
    call CheckCollision
    jz collision_left
    
    call CheckPedestrianHit
    
    dec taxiX
    
    call CheckCarCollision
    call CheckTreeCollision
    call CheckObstacleCollision
    call CheckBonusCollection
    call CheckAllPassengersDelivered
    
    call CheckIfStuck
    cmp al, 1
    je handle_stuck
    
    jmp update_screen

collision_left:
    call ApplyPenalty
    push edx
    mov edx, offset buildingCollisionMsg
    call ShowMessage
    pop edx
    call CollisionSound
    jmp no_input

move_right:
    mov al, cols - 1
    cmp taxiX, al
    je no_input
    
    mov al, taxiX                  ; Save current position BEFORE moving
    mov prevTaxiX, al
    mov al, taxiY
    mov prevTaxiY, al
    
    mov bh, taxiX
    mov bl, taxiY
    inc bh
    
    call CheckCollision
    jz collision_right
    
    call CheckPedestrianHit
    
    inc taxiX
    
    call CheckCarCollision
    call CheckTreeCollision
    call CheckObstacleCollision
    call CheckBonusCollection
    call CheckAllPassengersDelivered
    
    call CheckIfStuck
    cmp al, 1
    je handle_stuck
    
    jmp update_screen

collision_right:
    call ApplyPenalty
    push edx
    mov edx, offset buildingCollisionMsg
    call ShowMessage
    pop edx
    call CollisionSound
    jmp no_input

action_key:
    call CheckBonusCollection
    
    cmp hasPassenger, 0                  ;is there any passenegr
    je try_pickup_current                ;if no so pick
    call CheckDropoff                    ;and drop it
    call CheckAllPassengersDelivered
    jmp update_screen
try_pickup_current:
    call CheckPickup                     ;pick pass from current
    cmp hasPassenger, 0                  ;if yes so update
    jne update_screen
    call CheckAdjacentPickup             ;if no so check adjacent pass
    jmp update_screen

toggle_pause:
    call HandlePause                     ;show pause menu
    jmp no_input

handle_stuck:
    call HandleStuckTaxi
    ret

pause_loop:
    call ReadKey                         ;take input
    jz pause_loop                        ; if no input so wait
    
    cmp al, 'p'
    je toggle_pause_unpause              ;resume
    cmp al, 'P'
    je toggle_pause_unpause
    
    call HandlePause
    jmp no_input

toggle_pause_unpause:
    call HandlePause
    jmp no_input

no_input:
    mov eax,50
    call Delay
    jmp loop_start

update_screen:
    call DrawGameUI
    call DrawTaxi
    jmp loop_start

exit_loop:
    ret
GameLoop endp
end main