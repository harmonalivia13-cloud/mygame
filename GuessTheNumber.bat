@echo off
title Guess The Number
color 0A

:: Initialize Variables
set /a min=1
set /a max=100
set /a guessCount=0

:: Generate a Random Number (between 1 and 100)
:: The %random% variable returns a number between 0 and 32767.
:: We use the modulus operator (%%) to get a number between 0 and 99, and add 1.
set /a target=(%random%%%100)+1

echo.
echo ==================================================
echo         ** WELCOME TO GUESS THE NUMBER **
echo ==================================================
echo.
echo I have picked a random number between %min% and %max%.
echo Try to guess what it is!
echo.

:GameLoop
    set /a guessCount+=1
    echo --------------------------------------------------
    set /p "userGuess=Guess #%guessCount%: Enter your number: "

    :: Check if the input is a valid number
    echo %userGuess% | findstr /R "[^0-9]" > nul
    if not errorlevel 1 (
        echo Invalid input. Please enter a number.
        goto GameLoop
    )

    :: Check the guess
    if %userGuess% LSS %target% (
        echo Too low! Try a higher number.
    ) else if %userGuess% GTR %target% (
        echo Too high! Try a lower number.
    ) else (
        goto Win
    )

    echo.
    goto GameLoop

:Win
    echo.
    echo **************************************************
    echo **** CONGRATULATIONS! You guessed the number! ****
    echo **************************************************
    echo.
    echo The secret number was **%target%**.
    echo It took you **%guessCount%** guesses.
    echo.
    pause
    exit