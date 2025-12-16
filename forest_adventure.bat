@echo off
setlocal enabledelayedexpansion

:Start
cls
echo.
echo ===================================
echo     THE FOREST OF SHADOWS
echo ===================================
echo.
echo You stand at the edge of an ancient, dark forest.
echo The air is still, and a low mist hangs between the trees.
echo You are searching for the legendary Sunstone, said to be
echo hidden deep within.
echo.
echo A path splits ahead of you.
echo.
echo 1. Take the **Left Path** (narrow and winding)
echo 2. Take the **Right Path** (wide and paved with old stones)
echo 3. **Turn Back** and go home
echo.
set /p choice=Enter 1, 2, or 3:

if "%choice%"=="1" goto PathLeft
if "%choice%"=="2" goto PathRight
if "%choice%"=="3" goto EndQuit
goto InvalidInput

:PathLeft
cls
echo.
echo ===================================
echo           THE CAVE
echo ===================================
echo.
echo The narrow path leads you down a slope until you find
echo yourself facing a dark, moss-covered cave entrance.
echo You hear a faint dripping sound from inside.
echo.
echo What do you do?
echo.
echo 1. **Enter the Cave** (brave, but risky)
echo 2. **Follow the stream** next to the cave (safer?)
echo.
set /p choice=Enter 1 or 2:

if "%choice%"=="1" goto CaveIn
if "%choice%"=="2" goto Stream
goto InvalidInput

:PathRight
cls
echo.
echo ===================================
echo         THE BROKEN BRIDGE
echo ===================================
echo.
echo The wide path ends abruptly at a deep gorge.
echo A rickety, half-destroyed wooden bridge spans the chasm.
echo You feel a faint tremor in the ground.
echo.
echo What do you do?
echo.
echo 1. **Attempt to cross** the broken bridge
echo 2. **Look for a way to climb down** into the gorge
echo.
set /p choice=Enter 1 or 2:

if "%choice%"=="1" goto Bridge
if "%choice%"=="2" goto Gorge
goto InvalidInput

:CaveIn
cls
echo.
echo ===================================
echo             TREASURE!
echo ===================================
echo.
echo You enter the cave. It's darker than you thought, but you push on.
echo After a slippery walk, you step into a small cavern.
echo There, resting on a pedestal, is the legendary **SUNSTONE!**
echo It pulses with a warm, golden light.
echo.
echo **YOU WIN!** You found the treasure and safely escape the forest.
echo.
goto EndGame

:Stream
cls
echo.
echo ===================================
echo            A BAD END
echo ===================================
echo.
echo You follow the stream, believing it will lead you to safety.
echo Unfortunately, the stream leads to a patch of thick, inescapable
echo mud. You are stuck and the shadows grow long.
echo.
echo **GAME OVER.** You failed to find the Sunstone.
echo.
goto EndGame

:Bridge
cls
echo.
echo ===================================
echo            A TERRIBLE END
echo ===================================
echo.
echo You carefully step onto the broken bridge. It creaks ominously.
echo Just as you reach the middle, the timbers give way!
echo You fall into the chasm below.
echo.
echo **GAME OVER.** You did not survive the fall.
echo.
goto EndGame

:Gorge
cls
echo.
echo ===================================
echo            THE HIDDEN PATH
echo ===================================
echo.
echo You climb down into the gorge. It's a difficult descent,
echo but you find a small, hidden trail at the bottom.
echo This trail leads you directly to the **CAVE** you avoided before.
echo.
REM This option loops the player back to the Cave entrance.
pause
goto PathLeft

:InvalidInput
cls
echo.
echo **Invalid choice.** Please enter the number next to your option.
echo.
pause > nul
goto Start

:EndGame
echo.
echo -----------------------------------
echo Press any key to play again...
pause > nul
goto Start

:EndQuit
cls
echo.
echo You decide the risk isn't worth it and return home.
echo A wise choice for another day, perhaps.
echo.
echo **Thanks for playing!**
pause > nul
exit