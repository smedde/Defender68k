#include <windows.h>
#include <winnt.h>
#include <intrin.h>

//#include <mmsystem.h>

#define OLC_PGE_APPLICATION
#define OLC_PGE_GAMEPAD

#include "C:\src\NKC-SMEDLIBS-master\olcPixelGameEngine.h"
#include "C:\src\NKC-SMEDLIBS-master\olcPGEX_Gamepad.h"
//#include "alogrithms.h"

//#include <iostream.h>

class Defender : public olc::PixelGameEngine
{
		
//#include "NKCFlipper.h"   //to be avoided - remeove need
#include "Defender.h"

public:
	Defender() {sAppName = "olcDefender";}

public:

	#define PLAY 1
	#define INTRO 0

	float gamepadXAxis, gamepadYAxis;
	int   gamepadFire;

	olc::GamePad player1, player2;
	std::vector<olc::GamePad> gamepads;

	bool OnUserCreate() override
	{
		olc::GamePad::init();
		gamepads = olc::GamePad::getGamepads();

		if (gamepads.size() > 0) {
			player1 = gamepads[0]; 
			player2 = gamepads[1];
		}

		// Called once at the start, so create things here
		prep();
		initLevel(3, 1); //lives, level

		gGameState = PLAY;

		return true;
	}

	bool OnUserUpdate(float fElapsedTime) override
	{
		if (player1.valid) {
			//player1 = olc::GamePad::selectWithButton(gamepads, olc::GPButtons::FACE_D);
			
			player1.poll();
			player2.poll();
			
			gamepadXAxis = 0.0f;
			gamepadXAxis += player1.getAxis(olc::GPAxes::RY);
			gamepadXAxis += player2.getAxis(olc::GPAxes::RY);

			gamepadYAxis = 0.0f;
			gamepadYAxis += player1.getAxis(olc::GPAxes::RX);
			gamepadYAxis += player2.getAxis(olc::GPAxes::RX);

			olc::HWButton button11 = player1.getButton(olc::GPButtons::DPAD_U);
			olc::HWButton button12 = player1.getButton(olc::GPButtons::DPAD_D);
			olc::HWButton button13 = player1.getButton(olc::GPButtons::DPAD_L);
			olc::HWButton button14 = player1.getButton(olc::GPButtons::DPAD_R);
			olc::HWButton button15 = player1.getButton(olc::GPButtons::FACE_D);
			olc::HWButton button16 = player1.getButton(olc::GPButtons::FACE_L);
			olc::HWButton button17 = player1.getButton(olc::GPButtons::FACE_R);
			olc::HWButton button18 = player1.getButton(olc::GPButtons::FACE_U);

			olc::HWButton button21 = player2.getButton(olc::GPButtons::DPAD_U);
			olc::HWButton button22 = player2.getButton(olc::GPButtons::DPAD_D);
			olc::HWButton button23 = player2.getButton(olc::GPButtons::DPAD_L);
			olc::HWButton button24 = player2.getButton(olc::GPButtons::DPAD_R);
			olc::HWButton button25 = player2.getButton(olc::GPButtons::FACE_D);
			olc::HWButton button26 = player2.getButton(olc::GPButtons::FACE_L);
			olc::HWButton button27 = player2.getButton(olc::GPButtons::FACE_R);
			olc::HWButton button28 = player2.getButton(olc::GPButtons::FACE_U);


			if (button11.bPressed || button12.bPressed || button13.bPressed || button14.bPressed ||
				button15.bPressed || button16.bPressed || button17.bPressed || button18.bPressed ||
				/*button11.bHeld || button12.bHeld || button13.bHeld || button14.bHeld ||
				button15.bHeld || button16.bHeld || button17.bHeld || button17.bHeld ||*/

				button21.bPressed || button22.bPressed || button23.bPressed || button24.bPressed ||
				button25.bPressed || button26.bPressed || button27.bPressed || button28.bPressed /*||
				button21.bHeld || button22.bHeld || button23.bHeld || button24.bHeld ||
				button25.bHeld || button26.bHeld || button27.bHeld || button28.bHeld*/) {
				gamepadFire = TRUE;
			}
			else {
				gamepadFire = FALSE;
			}
		}
		// called once per frame
		Sleep(25);  //PC to sleep 49ms of a 50ms cycle
		
		if (gGameState == EXIT) { 
			Sleep(2000);
			return false; 
		};

		if (gGameState == INTRO) {
		
			iterate2();
		} else {


			/*DebugPrintPos(300, 200 + (8 * 0), (char*)"OBJECT_TYPE_DEFENDER: ", sizeof(OBJECT_TYPE_DEFENDER), DEC);
			DebugPrintPos(300, 200 + (8 * 1), (char*)"DynVisObjDefender: ", sizeof(DynVisObjDefender), DEC);
			DebugPrintPos(300, 200 + (8 * 2), (char*)"byte: ", sizeof(byte), DEC);
			DebugPrintPos(300, 200 + (8 * 3), (char*)"word: ", sizeof(word), DEC);
			DebugPrintPos(300, 200 + (8 * 4), (char*)"int: ", sizeof(int), DEC);
			DebugPrintPos(300, 200 + (8 * 5), (char*)"u int: ", sizeof(unsigned int), DEC);*/
			
			iterate(); //PLAY or MOURN
		}
		
		return true;
	}
};

int main()
{
	Defender myDefender;
	if (myDefender.Construct(512, 256, 1, 2))
		myDefender.Start();

	return 0;
}