
#pragma once

#ifndef _WIN32
	#define NKC
#endif

//source Defender.h
#define CPU 2   //1=68008 2=68000 4=68020

#if defined(_WIN32)
	static inline int count = 0; //for profiling
#else
	static int count = 0; //for profiling
#endif

#if defined(NKC)

	//__asm__("dc.b 0x4e, 0xF9");	  // JMP to start
	//__asm__("dc.l 0x400 + _start"); // this will make below bibl header off 1k boarder and invisible for GP

	/*
	//NKC bibl header
	__asm__("dc.b 0x55, 0xAA, 0x01, 0x80");
	__asm__("dc.b 'D', 'E', 'F', 'E', 'N', 'D', 'E', 'R' ");
	__asm__("dc.l _start");  	//
	__asm__("dc.l _end");	//from likerscript
	__asm__("dc.b 0x01");
	__asm__("dc.b 0x01");
	__asm__("dc.b 0x00, 0x00");
	__asm__("dc.l 0x00");
	*/

	void static GDP_CLS();
	void static GDP_SYNC_POS(); 
	void static GDP_SYNC_NEG();
	void static WAIT_MS();


	//#include "C:\SysGCC\m68k-elf\nkc_common\nkc\nkc.h"


	//NKC libs, master versions
	#include "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h"
	//#include "C:\src\NKC-SMEDLIBS-master\NKC_SOUND.h"
	#include "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h"
	
	//fixes for bugs in libgcc.a wrt relocation, not sure if still needed with gcc 8.2.1 (yes, when compiling relocativ)
//	#include "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h"   
//	#include "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h"
//	#include "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h"

	//#include <stdlib.h>
	//#include <stdio.h>
	//#include <string.h>
	//#include <math.h>

#else
	//windows versions of NKC libs
	#include "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h"        //no olc version (?)
	#include "C:\src\NKC-SMEDLIBS-master\olcNKC_GDP64.h"    //emulates (essential) GDP64 comands in WINDOWS
	//#include "C:\src\NKC-SMEDLIBS-master\olcNKC_SOUND.h"  //does not exist yet 

#endif

//common libs
#include "C:\src\NKC-SMEDLIBS-master\NKC_FPGA_TIMER.h"
#include "C:\src\NKC-SMEDLIBS-master\NKC_SOUND.h"      

#ifdef NKC 
	
	#define MACRO_BEEP /**/

	#define MACRO_TIMER_LAP(name) benchmark_i = __COUNTER__; \
							strcpy(benchmark_txt[benchmark_i], (char*)name); \
							benchmark_us[benchmark_i] = Timer_lap(); \
							benchmark_count[benchmark_i] = count; \
							count = 0 

    #define MACRO_ATTRIBUTE_PACKED() /* __attribute__ ((__packed__)) */ /*DOES NOT WORK WITH GCC M68 -68000 NON RELOCATIVE*/	
				

#else

	#define MACRO_BEEP  std::cout << (char) 0x07 << std::endl;; 

	#define MACRO_TIMER_LAP(name) benchmark_i = __COUNTER__; \
							strcpy_s(benchmark_txt[benchmark_i], (char*)name); \
							benchmark_us[benchmark_i] = Timer_lap(); \
							benchmark_count[benchmark_i] = count; \
							count = 0 

	#define MACRO_ATTRIBUTE_PACKED() /* EMPTY - not a compiler option in MS VC*/	

#endif


#define MAX_NO_DYN_OBJ 150
#define MAX_NO_CYCLIC_SPRITES 2

word FPMM = 10;  //fixed-point math multiplier, 10 bits = 1024


//DEFENDER logo
byte logo[20] = { 
67,3,
160,71,
159,103,
155,107,
74,63,
69,53,
67,3,
0x00};

//DEFENDER logo
byte logo1[50] = {
159, 118,
159, 153,
156, 156,
140, 151,
140, 122,
130, 120,
129, 141,
107, 133,
106, 106,
98, 102,
94, 105,
94, 134,
68, 124,
69, 70,
159, 118,
0x00};


typedef enum { INTRO = 0, LEVELCHANGE = 1, PLAY = 2, MOURN = 3, PAUSE = 4, EXIT = 5 } MACRO_ATTRIBUTE_PACKED() GAMESTATE;
typedef enum { RIGHT = 0, LEFT = 1, UP = 2,    DOWN = 3 } MACRO_ATTRIBUTE_PACKED() DIRECTION;

typedef enum {

	UNDEFF     = 0x00,
	SPACESHIP  = 0x01,
	THRUST     = 0x02,
	LASERBEAM  = 0x03,
	ENEMYSHIP  = 0x04,
	DEBRIS     = 0x05,
	PEOPLE     = 0x06,
	FIRE       = 0x07
	
} OBJECT_TYPE_DEFENDER;

typedef enum {

	NO_PATH            = 0x00,
	DIAGONAL_PATH      = 0x01,
	VERTICAL_DOWN_PATH = 0x02,
	VERTICAL_UP_PATH   = 0x03,
	PATH_COMPLETED     = 0x04,
	FALLING            = 0x05,
	CARRIED			   = 0x06

} PATH_TYPE;

typedef struct GameStats
{
	int noOfLives;
	int level;
	int score;
	int highScore;
	int noOfEnemies;
	byte isDirty;      //flag if changes happend

} GameStats;

#ifdef NKC 
	typedef struct DynVisObjDefender DynVisObjDefender; //forward declaration as struct contains a ptr to same type
#endif

typedef struct DynVisObjDefender
{
	OBJECT_TYPE_DEFENDER type;

	int  ID;
	byte score;
	byte isDirty[2];
	byte alive[2];
	word xPos;
	word yPos;

	word dXPos;  //movement vector
	word dYPos;

	byte sizeY;  //size/2 of object in y direction, for accurate collision detection
	int  speed;
	byte phase; 
	byte amplitude;
	byte cycles;    //for movement pattern

	byte direction;   //for laserbeams

	byte isMothership;
	byte isSelfRemoving;  //has limited lifetime if > 0

	byte noOfHits;	//for multiple hits before perish

	byte isCyclic;
	word cyclicCounter;
	word cyclicCounterThreshold;
	byte actCmdListNo;    //index of cmd list (sprite) to draw
	byte* cmdList[6];     //up to 6 ptr to sprites

	PATH_TYPE onPath;
	word targetXPos;
	word targetYPos;

	word xPosPage[2];	  //store draw setup for a page
	word yPosPage[2];
	byte* cmdListPage[2]; //pointer to short vector list

	DynVisObjDefender* childObject; //for abducted people

} DynVisObjDefender;

DynVisObjDefender listDynDefender[MAX_NO_DYN_OBJ];

//profiling
#define MAX_NO_BENCHMARK 10

int  sum_us = 0;
int  sum_c = 0;
int  benchmark_i = 0;
int  benchmark_count[MAX_NO_BENCHMARK];
int  benchmark_us[MAX_NO_BENCHMARK];
int  benchmark_p[MAX_NO_BENCHMARK];
char benchmark_txt[MAX_NO_BENCHMARK][25];

//globals
int gGameState = INTRO;  //defines how program starts

int gXPosPlayer = 0;
int gYPosPlayer = 0;

int gMouseX = 1000;
int gMouseY = 1000;

int gDirection = RIGHT;

int gSpaceshipSpeed = 1;
int gMaxSlideFrames = 30; 

int gMaxSpaceshipSpeed = 10;
int gMaxGravity = 5;

int gMinSpaceShipSpeed = 2;  //doesnt work

int gLaserbeamSpeed = 50;

int gUpSpeed = 1;
int gFallSpeed = -1;

int gTick = 0;
int gFrame = 1;   //must starst at 1, for sprite change all 5 frames with % (mod)
int gLastMoveFrame = 0;

int gNoOfDynObj = 0;
int gNoOfDynUNDEFObj = 0;

int gNoOfMournFrames = 10; //no of frames to display perish graphics during mourn
int gLevel = 1;
int gNoOfLivesSpaceshipXPos = 140;

int gHooverDistance = 80;

int gNoOfEnemiesOnAbduction = 0;
int gMaxEnemiesOnAbduction = 1;
int gLastAbductionFrame = 0;
int gNoOfAbductionFramePause = 100;
int gNoOfAbductionsSaved = 0;

int gNoOfMonstersForLevelChange = 2;

int gFireFrequencyFrame = 20;

#if defined(_WIN32)
	static inline GameStats gGameStats;
	//static inline int count = 0; //for profiling

#else
	static GameStats gGameStats;
	//static int count = 0; //for profiling

	//forward declerations
	void laser();
	void prep();
#endif

int gXWorldSize = 4000; //world size is 2000 in each direction

int gXPosWorld = 10000;  //reference coordinate for visible world, game starts at world coordinate 10000
int gXPosWorldPrev[2] = { 10000, 10000};

int gXPosWorldMin =  8000; //10000 - (gXWorldSize / 2);
int gXPosWorldMax = 12000; //10000 + (gXWorldSize / 2);

word gTerrainOffsetY = 50;

int gRadarScreenPosX = 512 / 3;
int gRadarScreenPosY = 255-20;

int gRadarScreenSizeX = 512 / 3;
int gRadarScreenSizeY = 20;

int gTerrainIsDirty = TRUE;

byte text_score[8]        = { 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x00, 0x00 };
byte text_highScore[8]    = { 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x00, 0x00 };
byte text_score_blanks[8] = { 0x0a, 0x0a, 0x0a, 0x0a, 0x0a, 0x0a, 0x00, 0x00 };

byte numbers[22]  = { 0x30, 0x00, 0x31, 0x00, 0x32, 0x00, 0x33, 0x00, 0x34, 0x00, 0x35, 0x00, 0x36, 0x00, 0x37, 0x00, 0x38, 0x00, 0x39, 0x00, 0x40, 0x00 };
byte numbers2[22] = { 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x40, 0x00 };

/* SPRITES */ 

	//center
	byte SPRITE_PEOPLE_1[20] = { v3NN, v1WW, v1SW, v1NE, v2EE, v2NN, v1WW, v2EE, v1SW, v2SS, v1SE, v1SS, v3NN, v1EE, v1SE, 0x00 };

	//left
	byte SPRITE_PEOPLE_2[20] = { 0x03, v1WW, 0x02, v1NE, v1NW, v1NE, v1SE, v1NN, v1NE, v1NW, v2EE, v1SW, v2SS, v1NE, v1EE, v1NE, v2SW, v2SS, 0x00 };

	//right
	byte SPRITE_PEOPLE_3[20] = { v3NN, v1WW, v1NW, v1SE, v2EE, v2NN, v1WW, v2EE, v1SW, v2SS, v1NE, v1EE, v1SE, v1NW, v1SW, v1SS, v1SE, 0x00 };


	byte SPRITE_SPACESHIP_RIGHT[80] = { v3WW, v3WW, v3WW, v3WW, v2WW, v1NE, v1NW, v1NE, v1SS, v1NE, v2SS, v1EE, v3NN, v1EE, v3SS, v1EE, v3NN, v1EE,
										v3SS, v1EE, v2NN, v1EE, v2SS, v1EE, v1NN, v1EE, v1SS, v3EE, v3EE, v2EE, 0x03, v1EE, 0x02, v1EE, 0x03, v1EE,
										0x02, v2EE, v1SE, 0x03, v1EE, 0x02, v1EE, 0x03, v1EE, 0x02, v2EE, v2WW, 0x03, v1WW, 0x02, v1WW, 0x03, v1WW,
										0x02, v3WW, v3WW, v3WW, v1WW, 0x00 };

	byte SPRITE_SPACESHIP_LEFT[80] = { v3EE, v3EE, v3EE, v3EE, v3EE, v1NW, v1NE, v1WW, v1NN, v1WW, v2SS, v1WW, v3NN, v1WW, v3SS, v1WW, v3NN, v1WW,
									   v3SS, v1WW, v2NN, v1WW, v2SS, v1WW, v1NN, v1WW, v1SS, v3WW, v3WW, v2WW, v1SW, v1NW, v1SW, v1NW, v1WW, v1SW,
									   v1WW, v1NW, v1WW, v1NW, v1WW, 0x03, v3EE, v3EE, 0x02, v3EE, v3EE, v3EE, 0x00 };
	
	
	byte SPRITE_THRUST_RIGHT[8] =  { v3WW, v3WW, v3WW, v3NE, 0x00 };
	byte SPRITE_THRUST_LEFT[8] = { v3EE, v3EE, v3EE, v3NW, 0x00 };

	//byte SPRITE_DEBRIS_SMALL[4] = { colRND, v1EE, colWHITE, 0x00 };
	byte SPRITE_DEBRIS_SMALL[4] = { v1EE, 0x00 };

	byte SPRITE_FIRE[2] = { v3EE, 0x00 };

	byte SPRITE_EMPTY[2] = { 0x00, 0xFF };  //for debugging
	
	byte emptyList[2] = { 0x00, 0x00 };  //use this


	byte SPRITE_ENEMYSHIP_FINAL2[60] = { v3NN, v1NN, v1WW, v3SS, v3SS, v2SS, v1EE, v3NN, v1EE, v1SE, v1EE, v1SE, v1EE, v1SE, v1EE, 0x03,
										 v3WW, v3WW, v3WW, v3WW, v2WW, 0x02, v1WW, v2EE, v1NN, v1EE, v1NE, v1EE, v1NW, v2EE, v1NN, v3WW,
										 v1NW, v2EE, v1NW, v1EE, v1NN, v2EE, v1NW, v3EE, v2EE, v1SW, v2EE, v1SS, v1EE, v1SW, v2EE, v1SW,
										 v3WW, v1SE, v1EE, 0x00 };

	byte SPRITE_ENEMYSHIP_FINAL[60] = { v3SS, v1EE, v3NN, v3NN, v3EE, v1EE, v1SS, v2EE, v1SW, v1WW, v3EE, v1SW, v3WW, v2WW, v1SS, v3EE,
										v1SW, v1WW, v1EE, v1SE, v1EE, v1SE, v1EE, 0x03, v3WW, v3WW, v3WW, v3WW, v2WW, 0x02, v1WW, v1EE,
										v1NE, v1EE, v1NE, v1EE, v1NE, v3WW, v1WW, v1NW, v3EE, v2EE, v1NE, v2NN, v3WW, v1WW, v2SS, v3WW,
										v1NE, v1EE, 0x00 };



	/*byte SPRITE_ENEMYSHIP_1[54]   = {colRED, vUP, v1NN, vDOWN, v1SE, v2EE, v1WW, v1NW, v1NE, v1EE, v1NN, v3WW, v1NN, v3EE, v1NW, v2EE,
							v1NN, v2EE, v1NN, v3EE, v1SS, v2WW, v1SE, v3WW, v1EE, v2SS, v2WW, v3EE, v1SW, v3EE, v2NW,
							v2EE, v1SS, v3EE, v1SS, v1EE, v1SE, v1EE, v1SW, v2WW, vUP, v3NN, vDOWN, v3EE, v1NN, v3WW,
							v1NE, v3WW, v1WW, v1NE, v1EE, colWHITE, 0x00};

	byte SPRITE_ENEMYSHIP_2[54]   = {colRED, v1EE, v1NE, v1EE, v1SE, v1EE, v1NE, v3EE, v1SE, v1EE, v1NE, v1EE, v1SE, v1EE, vUP, v3NN,
							vDOWN, v3WW, v1SW, v1WW, v1NE, v3WW, v3WW, v1SS, v1WW, v1NN, v3WW, v1WW, v1NN, v3EE, v1NW,
							v2EE, v1NN, v1EE, v1SS, v1SE, v3EE, v1NE, v3EE, v1SE, v1EE, v3WW, v1NW, v1NN, v2WW, v1NN,
							v3WW, v2SS, v3EE, v1NW, v1WW, colWHITE, 0x00};*/


	//byte SPRITE_ENEMYSHIP_3[20] = { colRED,    vUP, v3NE, vDOWN, v3SS, v3SS, v3WW, v3WW, v3WW, v3WW, v3NN, v3NN, v3EE, v3EE, v3EE, 
	//									v3EE, colWHITE, 0x00 };//

	//13 x 13 pixel
	byte SPRITE_ENEMYSHIP_3[60] = { colRED, vDOWN, v3NN, v3NN, v3EE, v3EE, v3EE, v3EE, v3SS, v3SS, v3WW, v3WW, v3WW, v3WW,
												   v3SS, v3SS, v3EE, v3EE, v3EE, v3EE, v3NN, v3NN, v3WW, v3WW, v3WW, v3WW,
												   v3NN, v3NN, v3WW, v3WW, v3WW, v3WW, v3SS, v3SS, v3EE, v3EE, v3EE, v3EE,
												   v3SS, v3SS, v3WW, v3WW, v3WW, v3WW, v3NN, v3NN, colWHITE, 0x00 };

	byte SPRITE_ENEMYSHIP_1[60] = { colRED, vUP, v2SS, v3WW, v3WW, vDOWN,
									v3NN, v3NN, v3EE, v3EE, v3EE, v3EE, v1EE, v3SS, v3SS, v1WW, v3WW, v3WW, v3WW, v3WW, colWHITE,
									0x00 };

	byte SPRITE_ENEMYSHIP_2[60] = { colRED, vUP, v2NN, v2NN, vDOWN,
									v1EE, v1SE, v1EE, v1SE, v1EE, v1SE, v1EE, v1SE, v1EE,
									v1WW, v1SW, v1WW, v1SW, v1WW, v1SW, v1WW, v1SW, v1WW,
									v1NW, v1WW, v1NW, v1WW, v1NW, v1WW, v1NW, v1WW,
									v1EE, v1NE, v1EE, v1NE, v1EE, v1NE, v1EE, colWHITE, 0x00 };

	//byte SPRITE_PEOPLE1[10] = { v3NN, v3EE, v3SS, v3SS, v3WW, v3NN, 0x00 };

	//byte SPRITE_ENEMYSHIP_2[20] = { colYELLOW, vUP, v3NE, vDOWN, v3SS, v3SS, v3WW, v3WW, v3WW, v3WW, v3NN, v3NN, v3EE, v3EE, v3EE, v3EE, colWHITE, 0x00 };

//convinience pointers to spaceship and thrusts
DynVisObjDefender* gPlayer; 
DynVisObjDefender* gPlayerThrustRight;
DynVisObjDefender* gPlayerThrustLeft;

void drawLogo() {

	int idx = 0;

	GDP_MOVETO(logo[idx++], logo[idx++]);
	while (logo[idx+1] != 0x00) {
		GDP_DRAWTO(logo[idx++], logo[idx++]);	
	}

	idx = 0;
	GDP_MOVETO(logo1[idx++], logo1[idx++]);
	while (logo1[idx + 1] != 0x00) {
		GDP_DRAWTO(logo1[idx++], logo1[idx++]);
	}


}





void movePlayer(signed char x, signed char y) {

	//border checks
	if (x < 0) {
		if ((gXPosWorld - x) <= (gXPosWorldMin + 32)) {
			x = 0;
		}
	} else {
		if ((gXPosWorld + x) >= (gXPosWorldMax - 512)) {
			x = 0;
		}
	}

	gXPosWorld += x;  //for terrain
	
	if (x != 0) {
		gTerrainIsDirty = TRUE;
	}	

	gXPosPlayer -= x;
	gYPosPlayer += y;

	//thrust graphics
	if (gDirection == RIGHT) {
		gPlayer->actCmdListNo = 0;
		
		gPlayerThrustRight->actCmdListNo = 0;
		gPlayerThrustRight->isDirty[NKClib_page] = TRUE;
		gPlayerThrustLeft->actCmdListNo = 1;
		gPlayerThrustLeft->isDirty[NKClib_page] = TRUE;
	}
	else {
		gPlayer->actCmdListNo = 1;
		
		gPlayerThrustRight->actCmdListNo = 1;
		gPlayerThrustRight->isDirty[NKClib_page] = TRUE;
		gPlayerThrustLeft->actCmdListNo = 0;
		gPlayerThrustLeft->isDirty[NKClib_page] = TRUE;
	}

	//clip spaceship movement to screen
	if (gXPosPlayer <= 150) gXPosPlayer = 150;
	if (gXPosPlayer >= 512 - 150) gXPosPlayer = 512 - 150;

	if (gYPosPlayer <= 20) gYPosPlayer = 20;
	if (gYPosPlayer >= 256 - 40) gYPosPlayer = 256 - 40;

	gPlayerThrustLeft->xPos  = gXPosPlayer + 18;  //1
	gPlayerThrustRight->xPos = gXPosPlayer - 18;  //2
	
	gPlayerThrustRight->yPos = gYPosPlayer;
	gPlayerThrustLeft->yPos = gYPosPlayer;

	if ((gTick % 10) == 0) {
		if (gSpaceshipSpeed < gMaxSpaceshipSpeed) {

			//if (gSpaceshipSpeed < 4) {
			//	gSpaceshipSpeed += 2;
			//} else {
				gSpaceshipSpeed += 2;
			//}
		}
	}
}




void printDebug() {

#if defined(_WIN32)

	std::cout << "      gFrame: " << gFrame       << std::endl;
	std::cout << "       gTick: " << gTick        << std::endl;
	std::cout << " gNoOfDynObj: " << gNoOfDynObj  << std::endl;
	std::cout << "gNoOfEnemies: " << gGameStats.noOfEnemies << std::endl;

	std::cout << "no TY |A1A2D1D2 x    y  ID 0" << gNoOfDynObj << std::endl;

	for (int i = 0; i < gNoOfDynObj; i++) {

		std::cout << "#" << i << " " << listDynDefender[i].type << " | ";
		std::cout << listDynDefender[i].alive[0] + 0 << " ";
		std::cout << listDynDefender[i].alive[1] + 0 << " ";
		std::cout << listDynDefender[i].isDirty[0] + 0 << " ";
		std::cout << listDynDefender[i].isDirty[1] + 0 << " ";

		std::cout << listDynDefender[i].xPos << " ";
		std::cout << listDynDefender[i].yPos << " ";
		
		std::cout << listDynDefender[i].ID << " ";

		int xpos = listDynDefender[i].xPos;
		if ((xpos > gXPosWorld) && (xpos < gXPosWorld+512)) { std::cout << " *"; }

		std::cout << std::endl;
	}

	std::cout << "--- --- --- ---" << std::endl << std::endl;

#endif
}

void debugCheck() {

#if defined(_WIN32)

	for (int i = 0; i < 75; i++) {

		DynVisObjDefender* e = &listDynDefender[i];

		if (e->type == UNDEFF)    { std::cout << "u"; }
		if (e->type == SPACESHIP) { std::cout << "s"; }
		if (e->type == THRUST)    { std::cout << "t"; }
		if (e->type == LASERBEAM) { std::cout << "-"; }
		if (e->type == ENEMYSHIP) { std::cout << "o"; }
		if (e->type == DEBRIS)    { std::cout << "*"; }

		if (i == gNoOfDynObj) { std::cout << "|"; }
	}

	std::cout << gGameStats.noOfLives;
	std::cout << std::endl;

#endif

	return;
}

int sine_table[256] = {
	0,   25,   50,   74,   99,  124,  148,  173,
  197,  222,  246,  270,  294,  318,  342,  366,
  389,  413,  436,  459,  482,  505,  527,  549,
  571,  593,  615,  636,  657,  678,  698,  718,
  738,  757,  776,  795,  813,  831,  848,  865,
  882,  898,  913,  929,  943,  957,  971,  984,
  996, 1008, 1019, 1029, 1039, 1049, 1058, 1066,
 1074, 1081, 1087, 1093, 1098, 1103, 1106, 1110,
 1112, 1114, 1115, 1115, 1115, 1114, 1112, 1110,
 1106, 1103, 1098, 1093, 1087, 1081, 1074, 1066,
 1058, 1049, 1039, 1029, 1019, 1008,  996,  984,
  971,  957,  943,  929,  913,  898,  882,  865,
  848,  831,  813,  795,  776,  757,  738,  718,
  698,  678,  657,  636,  615,  593,  571,  549,
  527,  505,  482,  459,  436,  413,  389,  366,
  342,  318,  294,  270,  246,  222,  197,  173,
  148,  124,   99,   74,   50,   25,    0,  -25,
  -50,  -74,  -99, -124, -148, -173, -197, -222,
 -246, -270, -294, -318, -342, -366, -389, -413,
 -436, -459, -482, -505, -527, -549, -571, -593,
 -615, -636, -657, -678, -698, -718, -738, -757,
 -776, -795, -813, -831, -848, -865, -882, -898,
 -913, -929, -943, -957, -971, -984, -996,-1008,
-1019,-1029,-1039,-1049,-1058,-1066,-1074,-1081,
-1087,-1093,-1098,-1103,-1106,-1110,-1112,-1114,
-1115,-1115,-1115,-1114,-1112,-1110,-1106,-1103,
-1098,-1093,-1087,-1081,-1074,-1066,-1058,-1049,
-1039,-1029,-1019,-1008, -996, -984, -971, -957,
 -943, -929, -913, -898, -882, -865, -848, -831,
 -813, -795, -776, -757, -738, -718, -698, -678,
 -657, -636, -615, -593, -571, -549, -527, -505,
 -482, -459, -436, -413, -389, -366, -342, -318
};

#define X_START 12000
#define X_END   8000
#define HEIGHT  256
#define STEP    10        // step size for x
#define AMPLITUDE 80     // wave amplitude
#define TABLE_SIZE 256    // sine lookup table size
#define CYCLES 4         // number of sine oscillations

void doSinTest() {

	int range = X_START - X_END;

	for (int x = X_START; x >= X_END; x -= STEP) {

		// Map x into sine table index with CYCLES repetitions
		int idx = (((X_START - x) * CYCLES * TABLE_SIZE) / range) % TABLE_SIZE;
		int sine_val = sine_table[idx];   // -1115..+1115

		// Scale to screen coordinates
		int y = (HEIGHT / 2) + (AMPLITUDE * sine_val) / 1000;

		// Draw point
		GDP_MOVETO(x - gXPosWorld, y);  CMD(v1EE);
	}
}

int getSinPathY(int x, int phase, int amp, int cycles) {

	int range = X_START - X_END;

	// Map x into sine table index with CYCLES repetitions
	int idx = (((X_START - x + phase) * cycles * TABLE_SIZE) / range) % TABLE_SIZE;
	int sine_val = sine_table[idx];   // -1115..+1115

	// Scale to screen coordinates
	int y = (HEIGHT / 2) + (amp * sine_val) / 1000;

	return y;
}

int pointInDynOby(int x, int y, DynVisObjDefender* o) {

	int result = FALSE;

	int xsize = 8 * 2;
	int ysize = 10;

	if ((x >= (o->xPos - xsize)) && (x <= (o->xPos + xsize))) {
		if ((y >= (o->yPos - ysize)) && (y <= (o->yPos + ysize))) {
			result = TRUE;
		}
	}
	return result;
}

int gLastTickFired = -1;

int joystickAccel = 0;
int joystickAccelInc = 1;

int minJoystickAccel = 1;
int maxJoystickAccel = 1;
int joystickFireAllowed = TRUE;
int joystickRamp = 0;			//min iterations before joystick acc kicks in
int withFire = 0;		

//int doneJoystickMove = FALSE;  
int dauerfeuerprevent = 5;

//void doJoystickFire()      { laser(); 	addToSoundQueue(CHANNEL_C, sound_bing, sizeof(sound_bing) / sizeof(sound_bing[0]));  
//void doJoystickFire()      { laser(); 	addToSoundQueue(CHANNEL_B, captain, sizeof(captain) / sizeof(captain[0]));  }

void doJoystickFire()      { laser(); 	/*addToSoundBuffer(&soundBufferA, sound_upFire_ChannelB, sizeof(sound_upFire_ChannelB));*/ }

void doJoystickUp()        { movePlayer(0,  gSpaceshipSpeed * 1); /*addToSoundBuffer(&soundBufferA, sound_upFire_ChannelA, sizeof(sound_upFire_ChannelA)*/ }
	
void doJoystickDown()      { movePlayer(0,  gSpaceshipSpeed * -1); }

void doJoystickRight()     { gDirection = RIGHT; movePlayer( gSpaceshipSpeed * 2, 0); /*addToSoundQueue(CHANNEL_A, sound_bang0, sizeof(sound_bang0) / sizeof(sound_bang0[0]));*/ }

void doJoystickLeft()      { gDirection = LEFT;  movePlayer(-gSpaceshipSpeed * 2, 0); /*addToSoundQueue(CHANNEL_A, sound_bang0, sizeof(sound_bang0) / sizeof(sound_bang0[0]));*/ }

void doJoystickUpLeft()    { gDirection = LEFT;  movePlayer(-gSpaceshipSpeed * 2,   gSpaceshipSpeed * 1); /*addToSoundQueue(CHANNEL_A, sound_bang1, sizeof(sound_bang1) / sizeof(sound_bang1[0]));*/}
	
void doJoystickUpRight()   { gDirection = RIGHT; movePlayer( gSpaceshipSpeed * 2,   gSpaceshipSpeed * 1); /*addToSoundQueue(CHANNEL_A, sound_bang1, sizeof(sound_bang1) / sizeof(sound_bang1[0]));*/}
	
void doJoystickDownLeft()  { gDirection = LEFT;  movePlayer(-gSpaceshipSpeed * 2,   gSpaceshipSpeed * -1); /*addToSoundQueue(CHANNEL_A, sound_bang2, sizeof(sound_bang2) / sizeof(sound_bang2[0]));*/ }

void doJoystickDownRight() { gDirection = RIGHT; movePlayer( gSpaceshipSpeed * 2,   gSpaceshipSpeed * -1); /*addToSoundQueue(CHANNEL_A, sound_bang2, sizeof(sound_bang2) / sizeof(sound_bang2[0]));*/ }

void doJoystickNothing() {

	if ((gTick % 5) == 0) {
		if (gSpaceshipSpeed > 2) {
			gSpaceshipSpeed--;
		}
	}	

	gPlayerThrustRight->actCmdListNo = 1;
	gPlayerThrustRight->isDirty[NKClib_page] = TRUE;

	gPlayerThrustLeft->actCmdListNo = 1;
	gPlayerThrustLeft->isDirty[NKClib_page] = TRUE;

	//gravity
	//if ((gTick % 3) == 0) { movePlayer(0, -1); }

	//not entirely sure why
	//gTerrainIsDirty = TRUE;
}

#include "C:\src\NKC-SMEDLIBS-master\NKC_JOYSTICK.h"

void processKeyboard() {

	//pageFlip_2(); DebugPrintPos(10, 100, (char*)"   ", 0, NONE);
	//pageFlip_2(); DebugPrintPos(10, 100, (char*)"   ", 0, NONE);

	byte theKey = 0x00;
	byte done = FALSE;

#if defined(NKC)

	byte keyd = KEY_REG;
	byte keys = KEY_PORT_REG;  

	/*pageFlip_2(); DebugPrintPos(10, 200, "   ", 0, NONE); 
	pageFlip_2(); DebugPrintPos(10, 200, "   ", 0, NONE); 

	pageFlip_2(); DebugPrintPos(10, 200, "", keyd, HEX); 
	pageFlip_2(); DebugPrintPos(10, 200, "", keyd, HEX); */

	//cursortasten NKC
	/*if (keyd == 0x84) {keyd == 'd'}
	if (keyd == 0x93) {keyd == 's'}
	if (keyd == 0x85) {keyd == 'e'}
	if (keyd == 0x98) {keyd == 'x'}*/

	//hotkeys
	if (keyd == 0x9b) {gGameState = EXIT;}  //ESC
	if (keyd == 'm') { silence(); clearSoundQueue(); } //mute

	theKey = keyd;
	//theKey = readKey();

	if (theKey == 0) {
		theKey = readKey();
		theKey = theKey - 128;  //  && 0b01111111;  //mask STROBE
#else

	if (TRUE) {

		if (GetKey(olc::Key::S).bHeld) { theKey = 's'; }
		if (GetKey(olc::Key::D).bHeld) { theKey = 'd'; }
		if (GetKey(olc::Key::E).bHeld) { theKey = 'e'; }
		if (GetKey(olc::Key::X).bHeld) { theKey = 'x'; }

		if (GetKey(olc::Key::Z).bHeld) { theKey = 'z'; }
		if (GetKey(olc::Key::R).bHeld) { theKey = 'r'; }
		if (GetKey(olc::Key::C).bHeld) { theKey = 'c'; }
		if (GetKey(olc::Key::W).bHeld) { theKey = 'w'; }

		if (GetKey(olc::Key::Q).bHeld) { theKey = 'q'; }
		if (GetKey(olc::Key::M).bHeld) { theKey = 'm'; }

		if (GetKey(olc::Key::B).bHeld) { theKey = 'b'; }
		if (GetKey(olc::Key::P).bHeld) { theKey = 'p'; }

		if (GetKey(olc::Key::SPACE).bPressed) { theKey = ' '; } //avoid Dauerfeuer

#endif

		if ((theKey == 'd') || (theKey == 0x84)) { doJoystickRight(); done = TRUE; }
		if (theKey == 's') { doJoystickLeft();  done = TRUE; }
		if (theKey == 's') { doJoystickLeft();  done = TRUE; }
		if (theKey == 'e') { doJoystickUp();    done = TRUE; }
		if (theKey == 'x') { doJoystickDown();  done = TRUE; }

		if (theKey == ' ') { doJoystickFire();  done = FALSE; }
		if (theKey == 'q') { gGameState = EXIT; done = TRUE; }

		if (theKey == 'p') { 
			
			printDebug();
			
			/*done = TRUE; */
		
		
		}

		if (done) {
			gLastMoveFrame = gFrame;
		} else {
			doJoystickNothing();
		}
	}

	//pageFlip_2(); DebugPrintPos(10, 100, (char*)".", 0, NONE); 
	//pageFlip_2(); DebugPrintPos(10, 100, (char*)".", 0, NONE); 
	

	#if defined(NKC)  /*MOUSE test*/

		/*int mouse_dx = 0;
		int mouse_dy = 0;

		const int mouse_keys = gp_get_mouse(&mouse_dx, &mouse_dy);
	
		gMouseX += mouse_dx;
		gMouseY += mouse_dy;

		pageFlip_2(); DebugPrintPos(10, 150, (char*)"       ", 0, NONE);
		pageFlip_2(); DebugPrintPos(10, 130, (char*)"       ", 0, NONE);

		pageFlip_2(); DebugPrintPos(10, 150, (char*)"x: ", gMouseX, DEC);
		pageFlip_2(); DebugPrintPos(10, 130, (char*)"y: ", gMouseY, DEC);*/

	#endif
}


//void initMemory2() {
//
//#if defined (NKC)
//	
//	//clear BSS section
//	int* text_sta_i = &_text_sta;
//	int* bss_start_i = &_bss_sta;
//	int* bss_end_i = &_bss_end;
//
//	int size = bss_end_i - bss_start_i;
//	memset(bss_start_i, 0x00, size);
//
//
//	GDP_CSIZE(0x11);
//
//	int sta, end, siz;
//
//	sta = (int)&_text_sta;
//	end = (int)&_text_end;
//	siz = end - sta;
//	DebugPrintPos(0, 8 * 2, "text sta : $", sta , HEX); 
//	DebugPrintPos(0, 8 * 1, "text end : $", end , HEX); 
//	DebugPrintPos(0, 8 * 0, "text size:", siz, DEC); 
//
//	sta = (int)&_data_sta;
//	end = (int)&_data_end;
//	siz = end - sta;
//	DebugPrintPos(0, 8 * 6, "data sta : $", sta , HEX); 
//	DebugPrintPos(0, 8 * 5, "data end : $", end , HEX);
//	DebugPrintPos(0, 8 * 4, "data size:", siz, DEC);
//
//	sta = (int)&_bss_sta;
//	end = (int)&_bss_end;
//	siz = end - sta;
//	DebugPrintPos(0, 8 * 10, "bss sta : $", sta , HEX);
//	DebugPrintPos(0, 8 * 9,  "bss end : $", end , HEX);
//	DebugPrintPos(0, 8 * 8,  "bss size:", siz, DEC);
//
//	WAIT_MS(50 * 4);
//
//#endif
//
//}

void drawStaticGraphics() {


	for (int i = 0; i < 2; i++) {

		pageFlip_2();
		
		//draw Radar screen outline
		//GDP_SET_VECTOR_TYPE(VECTOR_TYPE_DOTTED);
		GDP_SET_COLOR(BLUE);

		//long line
		GDP_MOVETO(1, gRadarScreenPosY - 1); GDP_DRAWTO(512, gRadarScreenPosY - 1);
		
		//top border
		GDP_MOVETO(gRadarScreenPosX - 1, gRadarScreenPosY + gRadarScreenSizeY - 0); GDP_DRAWTO(gRadarScreenPosX + gRadarScreenSizeX + 1, gRadarScreenPosY + gRadarScreenSizeY - 0);
		
		//left border
		GDP_MOVETO(gRadarScreenPosX - 1, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX - 1, gRadarScreenPosY + gRadarScreenSizeY);
		GDP_MOVETO(gRadarScreenPosX - 2, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX - 2, gRadarScreenPosY + gRadarScreenSizeY);
		
		//right border
		GDP_MOVETO(gRadarScreenPosX + gRadarScreenSizeX + 1, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX + gRadarScreenSizeX + 1, gRadarScreenPosY + gRadarScreenSizeY);
		GDP_MOVETO(gRadarScreenPosX + gRadarScreenSizeX + 2, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX + gRadarScreenSizeX + 2, gRadarScreenPosY + gRadarScreenSizeY);

		GDP_SET_COLOR(WHITE);

		//GDP_SET_VECTOR_TYPE(VECTOR_TYPE_CONTINOUS);
		//DebugPrintPos(gRadarScreenPosX + 46, gRadarScreenPosY - 10, (char*)"S C A N N E R", 0, NONE);

		//DebugPrintPos(10, 20, (char*)"rel:", gXPosWorld-32768, DEC);
		//DebugPrintPos(10, 10, (char*)"abs:", gXPosWorld , DEC);

		//draw static terrain in radarscreen
		int step = 512 / 8;
		
		int x_scr = map(gXPosWorldMin, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
		int number = getRandomS(x_scr);
		int y_scr = map((number>>2)+15, 0, 100, gRadarScreenPosY, gRadarScreenPosY + gRadarScreenSizeY);
		GDP_MOVETO(x_scr, y_scr);
		
		GDP_SET_COLOR(YELLOW);

		for (int x = gXPosWorldMin; x <= gXPosWorldMax; x = x + step) {
			
			number = getRandomS(x);

			x_scr = map(x, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
			y_scr = map((number>>2)+15, 0, 100, gRadarScreenPosY, gRadarScreenPosY + gRadarScreenSizeY);

			GDP_DRAWTO(x_scr, y_scr);  //successive DRAWTOs
		}
		GDP_SET_COLOR(WHITE);

		//clear area
		CMD(0x01);
		for (int i = 0; i < 2; i++) {

			pageFlip_2();

			GDP_MOVETO(gNoOfLivesSpaceshipXPos - 14, gRadarScreenPosY + 1);
			GDP_CSIZE(0x63);
			CMD(cursor); //scaled 5 * 8 block

			GDP_MOVETO(430 + (6 * 6), gRadarScreenPosY + 8);
			GDP_CSIZE(0x31);
			CMD(cursor); //scaled 5 * 8 block
		}
		GDP_CSIZE(0x11); CMD(0x00);

		//draw new info (ships, level)
		for (int i = 0; i < 2; i++) {

			pageFlip_2();

			//spaceship lives
			for (int i = 0; i < gGameStats.noOfLives; i++) {
				CMDPRINT3(gNoOfLivesSpaceshipXPos, gRadarScreenPosY + 2 + (6 * i), SPRITE_SPACESHIP_RIGHT);
			}

			//level info 
			DebugPrintPos(430, gRadarScreenPosY + 8, (char*)"Level", gGameStats.level, DEC);
		}

		CMD(0x00); GDP_CSIZE(0x11);
	}
}

void initObj() {

	int size = sizeof(listDynDefender[0]);  // 96 byte

	//clean and prep dyn list
	for (int i = 0; i < MAX_NO_DYN_OBJ; i++) {

		listDynDefender[i].type = UNDEFF;
		listDynDefender[i].score = 0;
		listDynDefender[i].isDirty[0] = FALSE;
		listDynDefender[i].isDirty[1] = FALSE;
		listDynDefender[i].alive[0] = FALSE;
		listDynDefender[i].alive[1] = FALSE;
		listDynDefender[i].xPos = 0;
		listDynDefender[i].yPos = 0;
		listDynDefender[i].xPosPage[0] = 0;
		listDynDefender[i].yPosPage[0] = 0;
		listDynDefender[i].xPosPage[1] = 0;
		listDynDefender[i].yPosPage[1] = 0;

		listDynDefender[i].dXPos = 0;
		listDynDefender[i].dYPos = 0;
	
		listDynDefender[i].isCyclic = FALSE;
		listDynDefender[i].cyclicCounter = 0;
		listDynDefender[i].cyclicCounterThreshold = 0;
		listDynDefender[i].isSelfRemoving = FALSE;
		
		listDynDefender[i].actCmdListNo = 0;
		for (int i = 0; i < MAX_NO_CYCLIC_SPRITES; i++) {
			listDynDefender[i].cmdList[i] = (byte*)(&emptyList);
		}
		listDynDefender[i].cmdListPage[0] = (byte*)(&emptyList);
		listDynDefender[i].cmdListPage[1] = (byte*)(&emptyList);
	}
	gNoOfDynObj = 0;
}

int getNoOfEnemies() {
	
	int count = 0;

	for (int i = 0; i < gNoOfDynObj; i++) {
		if (listDynDefender[i].type == ENEMYSHIP) {
			count++;
		}
	}
	return count;
}

void consolidateDynObj() {

	int noOfListEntries = gNoOfDynObj;
	int listPos = 0;
	while (listPos < gNoOfDynObj-1) {
		if (listDynDefender[listPos].type == UNDEFF) {   //find hole
			//find next non UNDEFF entry
			int nextEntry = listPos + 1;
			while ((listDynDefender[nextEntry].type == UNDEFF) && (nextEntry <= gNoOfDynObj)) { 
				nextEntry++;
			}
		
			if (nextEntry >= gNoOfDynObj) {
				break;  //no more non UNDEFF in list
			} else {
				//and move it over
				memcpy(&listDynDefender[listPos], &listDynDefender[nextEntry], sizeof(listDynDefender[0]));
				memset(&listDynDefender[nextEntry], 0x00, sizeof(listDynDefender[0]));
			}
		}
		listPos++;
	}

	//find last element
	listPos = MAX_NO_DYN_OBJ-1;
	while (listDynDefender[listPos--].type == UNDEFF) {
		gNoOfDynObj = listPos + 1;
	}

	//printDebug();
}

DynVisObjDefender* addDynObj(OBJECT_TYPE_DEFENDER _type, word _xpos, word _ypos, word _dX, word _dY, byte* _cmd) {

	
	//finds first empty slot
	int pos = 0;
	while (pos < MAX_NO_DYN_OBJ) {
		if (listDynDefender[pos].type == UNDEFF) { break; }
		pos++;
	}
	
	//update max, if required 
	if (pos+1 > gNoOfDynObj) { 
		gNoOfDynObj = pos+1;
	}

	//debug
	if (gNoOfDynObj >= MAX_NO_DYN_OBJ) { DebugPrintPos(200, 100, (char*)"ERROR: MAX", 0, NONE);};

	//do object settings
	memset(&listDynDefender[pos], 0x00, sizeof(listDynDefender[0]));
	listDynDefender[pos].type = _type;
	listDynDefender[pos].xPos = _xpos;
	listDynDefender[pos].yPos = _ypos;
	listDynDefender[pos].cmdList[0] = _cmd;

	listDynDefender[pos].dXPos = _dX;
	listDynDefender[pos].dYPos = _dY;

	listDynDefender[pos].ID = gTick; //for debug

	//listDynDefender[pos].actCmdListNo = 0;
	listDynDefender[pos].isSelfRemoving = FALSE;
	listDynDefender[pos].isCyclic = FALSE;

	//listDynDefender[pos].noOfHits = 0;

	listDynDefender[pos].cmdListPage[0] = listDynDefender[pos].cmdListPage[1] = SPRITE_EMPTY;  //(2) and then this not needed
	listDynDefender[pos].isDirty[0] = listDynDefender[pos].isDirty[1] = TRUE;       //(1) maybe set to FALSE?
	listDynDefender[pos].alive[0] = listDynDefender[pos].alive[1] = TRUE;

	//for debug, count UNDEFS
	/*int count = 0;
	for (int i = 0; i < MAX_NO_DYN_OBJ; i++) {
		if (listDynDefender[i].type == UNDEFF) count++;
	}
	gNoOfDynUNDEFObj = count; */

	//return pointer to new element for detailed object settings
	return &listDynDefender[pos];
}

int getTerrainY(int xPos) {

	int step = 64;     //make global

	int yPos = 0;

	//find left vertex y
	//int distToVertexL = xPos % step;
    int distToVertexL = xPos & (64 - 1);// int distToVertexL = refXPos % 64;

	int vertexPosL = xPos - distToVertexL;
	int leftY = getRandomSeedCached(vertexPosL);

	//find right vertex y
	int rightY = getRandomSeedCached(vertexPosL + step);

	//interpolate
	int x_dist = step;
	int y_dist = leftY - rightY;

	int slopeFFPM = (y_dist << FPMM) / x_dist;
	int ysFFPM = (distToVertexL * slopeFFPM) >> FPMM;
	int intersec_y = leftY - ysFFPM;

	return intersec_y;
}

void doMovements() {

	/*std::cout << " gFrame: " << gFrame;
	std::cout << " gLastMoveFrame " << gLastMoveFrame;
	std::cout << " gSpaceshipSpeed " << gSpaceshipSpeed;
	std::cout << std::endl;*/

	int sign = 1;

	//move spaceship, sliding
	if ((gDirection == RIGHT) || (gDirection == LEFT)) {

		if (gDirection == LEFT) { sign = -1; };

		if ((gLastMoveFrame < gFrame) && ((gLastMoveFrame + gMaxSlideFrames) > gFrame)) {  
			movePlayer(gSpaceshipSpeed * 3 * sign, 0);  //was 2, 0

			//switch thrusts off while sliding
			gPlayerThrustRight->actCmdListNo = 1;
			gPlayerThrustRight->isDirty[NKClib_page] = TRUE;
			gPlayerThrustLeft->actCmdListNo = 1;
			gPlayerThrustLeft->isDirty[NKClib_page] = TRUE;

			//step on break
			if (gSpaceshipSpeed > gMinSpaceShipSpeed) { gSpaceshipSpeed--; }
		}
	}

	//move objects
	for (int i = 0; i < gNoOfDynObj; i++) {

		DynVisObjDefender* e = &listDynDefender[i];

		//check for auto death
		if (e->isSelfRemoving > 0) {
			e->isSelfRemoving--;
			if (e->isSelfRemoving == 0) {
				e->alive[NKClib_page] = FALSE;
				e->isDirty[0] = TRUE;
				e->isDirty[1] = TRUE;
			}
		}

		//alternate cyclic objects
		if (e->isCyclic == TRUE) {
			e->cyclicCounter++;
			if (e->cyclicCounter > e->cyclicCounterThreshold) {
				e->cyclicCounter = 0;
				e->actCmdListNo++;		
				if (e->actCmdListNo >= MAX_NO_CYCLIC_SPRITES) {
					e->actCmdListNo = 0;
				}
				e->isDirty[NKClib_page] = TRUE;
			}
		}

		switch (e->type) {

			case SPACESHIP:
				e->xPos = gXPosPlayer;
				e->yPos = gYPosPlayer;
				e->isDirty[NKClib_page] = TRUE;
				break;

		

			case PEOPLE:

				if (e->onPath != NO_PATH) { //no movement if not on path

					if (e->onPath == CARRIED) {
						e->xPos = (gXPosPlayer + gXPosWorld) + 5;  //clamped to spaceship
						e->yPos = gYPosPlayer - 2;				   // 
					} else {
						//all other path 
						if (gTick % 3) { //only do every 3rd frame, to slow movement
							e->yPos += e->dYPos;  
						}
					}				
					//e->isDirty[NKClib_page] = TRUE;
				}
				e->isDirty[NKClib_page] = TRUE;
				break;

			case ENEMYSHIP: 

				//fire?
				if ((gFrame % gFireFrequencyFrame) == 0) {  //fire frequency

					//pick an enemyship 
					int p = map(getRandom(), 0, 100, 0, gNoOfDynObj);

					DynVisObjDefender* o = &listDynDefender[p];

					if ((o->type == ENEMYSHIP) && !(o->onPath)) {  //only if not on path

						int dX = map(getRandom(), 0, 100, -15, 15);
						int dY = map(getRandom(), 0, 100, -2, 2);

						if (dY != 0) {
							if ((dX != 1) && (dX != -1)) {
								if ((dX != 0) && (dY != 0)) {
									DynVisObjDefender* ptr = addDynObj(FIRE, o->xPos, o->yPos, dX, dY, SPRITE_FIRE);
									//std::cout << dX << " " << dY << std::endl;
								}
							}
						}
					}
				}

				if (e->onPath == NO_PATH) {

					//follow default path = sin path
					e->xPos -= e->speed;
					e->yPos = getSinPathY(e->xPos, e->phase, e->amplitude, e->cycles);

				} else {

					if (e->onPath == VERTICAL_UP_PATH) {

						if (gTick % 3) { //only do every 3rd frame, to slow movement
							e->xPos += e->dXPos;
							e->yPos += e->dYPos;
						}

					}	else {

						e->xPos += e->dXPos;
						e->yPos += e->dYPos;
					}

				}

				//bounce 
				if ((e->xPos <  8200) || (e->xPos > 11800)) {
				  e->speed = e->speed * -1;
				};

				e->isDirty[NKClib_page] = TRUE;
				break;

			case DEBRIS:
				e->xPos += e->dXPos;
				e->yPos += e->dYPos;
				e->isDirty[NKClib_page] = TRUE;
				break;
		
			case FIRE:
				e->xPos += e->dXPos;
				e->yPos += e->dYPos;
				e->isDirty[NKClib_page] = TRUE;
				break;

			case LASERBEAM:
				e->xPos += e->dXPos;
				e->isDirty[NKClib_page] = TRUE;
				break;
		}
	}
}

void drawDynObj() {

	for (int i = 0; i < gNoOfDynObj; i++) {

		//catchSync();

		DynVisObjDefender* e = &listDynDefender[i];

		if (e->type != UNDEFF) {
			if (e->alive[NKClib_page] == TRUE) {
				if ((e->isDirty[NKClib_page] == TRUE)) {
					if (e->type != LASERBEAM) {

						//spaceship or enemy or debris or thrust or people or fire

						if (e->type == PEOPLE) {

							if (e->onPath == NO_PATH) {

								int debug = 1;
							}
						}

						if ((e->type == ENEMYSHIP) || (e->type == PEOPLE) || (e->type == FIRE)) {  //world coordinates
							if ((e->xPos > gXPosWorld - 60) && (e->xPos < gXPosWorld + 512 + 60)) {
								
								if (e->type == PEOPLE) {
									int test = 0;
								}


								CMDPRINT3(e->xPos - gXPosWorld, e->yPos, e->cmdList[e->actCmdListNo]);
								e->xPosPage[NKClib_page] = e->xPos - gXPosWorld;
								e->yPosPage[NKClib_page] = e->yPos;

								
							}
						}
						else {  //SPACESHIP or DEBRIS or THRUST

							if (e->type == DEBRIS) {
								int debug = 1;
							}

							//debug
							if (e->type == THRUST) {
								/*int test = e->ID;
								GDP_MOVETO(e->xPos, e->yPos);
								CMD('0' + e->ID);*/
							}

							CMDPRINT3(e->xPos, e->yPos, e->cmdList[e->actCmdListNo]);
							e->xPosPage[NKClib_page] = e->xPos;
							e->yPosPage[NKClib_page] = e->yPos;
						}

						if (e->cmdList[e->actCmdListNo] == NULL) {
							int debug = 0;
						}

						e->cmdListPage[NKClib_page] = e->cmdList[e->actCmdListNo];
						e->isDirty[NKClib_page] = FALSE;

					} else {
						
						//vector object, laserbeam
						int sign = 1;
						if (e->direction == LEFT) { sign = -1; }

						GDP_MOVETO(e->xPos - (15 * sign), e->yPos);
						GDP_SET_VECTOR_TYPE(VECTOR_TYPE_DOTTED);
						GDP_DRAWTO(e->xPos + (15 * sign), e->yPos);       //GDP_HLINE(e->xPos + (15 * sign));
						GDP_SET_VECTOR_TYPE(VECTOR_TYPE_DOTTED_DASHED);
						GDP_DRAWTO(e->xPos + (45 * sign), e->yPos);       //GDP_HLINE(e->xPos + (45 * sign));
						GDP_SET_VECTOR_TYPE(VECTOR_TYPE_DASHED);
						GDP_DRAWTO(e->xPos + (65 * sign), e->yPos);       //GDP_HLINE(e->xPos + (65 * sign));
						GDP_SET_VECTOR_TYPE(VECTOR_TYPE_CONTINOUS);
						GDP_DRAWTO(e->xPos + (85 * sign), e->yPos);       //GDP_HLINE(e->xPos + (85 * sign));   

						e->xPosPage[NKClib_page] = e->xPos;
						e->yPosPage[NKClib_page] = e->yPos;
						e->isDirty[NKClib_page] = FALSE;
						
					}
				}
			}
		}
	}
}

void clearDynObj() {

	CMD(0x01); 
	GDP_CSIZE(0x61);

	for (int i = 0; i < gNoOfDynObj; i++) {

		//catchSync();

		DynVisObjDefender* e = &listDynDefender[i];

		if (e->type != UNDEFF) {
			
				if (e->isDirty[NKClib_page] == TRUE) {
				
					//GDP_BLANK(e->xPosPage[NKClib_page], e->yPosPage[NKClib_page]);
					if (e->type != LASERBEAM) { //spaceship or enemy or debris or thrust
						if ((e->type != ENEMYSHIP) && (e->type != PEOPLE) && (e->type != FIRE)) {
							
							//SPACESHIP and DEBRIS - local screen coordinates
							GDP_MOVETO(e->xPosPage[NKClib_page]-14, e->yPosPage[NKClib_page]);
							CMD(cursor); //scaled (0x61) 5 * 8 block
							//CMDPRINT3(e->xPosPage[NKClib_page], e->yPosPage[NKClib_page], e->cmdListPage[NKClib_page]);
							if ((e->alive[NKClib_page] == FALSE) && (e->alive[!NKClib_page] == FALSE)) {
								memset(&listDynDefender[i], 0x00, sizeof(listDynDefender[0]));             
								//listDynDefender[i].type = UNDEFF; //not more needed 
							}
						} else {
							
							//ENEMY, etc - world coordinates
							if ((e->alive[NKClib_page] == FALSE) && (e->alive[!NKClib_page] == FALSE)) {
								CMDPRINT3(e->xPosPage[NKClib_page], e->yPosPage[NKClib_page], e->cmdListPage[NKClib_page]);
								memset(&listDynDefender[i], 0x00, sizeof(listDynDefender[0]));
							} else {
								if ((e->xPos > gXPosWorld - 100) && (e->xPos < gXPosWorld + (512 + 100))) {   // 100 is emperic to avoid stuffing on screen edges
									CMDPRINT3(e->xPosPage[NKClib_page], e->yPosPage[NKClib_page], e->cmdListPage[NKClib_page]);
								}
							}
						}	

					} else {

						//if ((e->xPos > (gXPosPlayer-256)) && (e->xPos < (gXPosPlayer+256))) {

							//vector object, laserbeam 
							int sign = 1;
							if (e->direction == LEFT) { sign = -1; }
							GDP_MOVETO(e->xPosPage[NKClib_page] - (15 * sign), e->yPosPage[NKClib_page]);
							GDP_DRAWTO(e->xPosPage[NKClib_page] + (100 * sign), e->yPosPage[NKClib_page]);      //GDP_HLINE(e->xPosPage[NKClib_page] + (100 * sign));
							if ((e->alive[NKClib_page] == FALSE) && (e->alive[!NKClib_page] == FALSE)) {
								memset(&listDynDefender[i], 0x00, sizeof(listDynDefender[0]));
								//listDynDefender[i].type = UNDEFF; //not more needed 
							}
						//}
					}
				}
				if (e->alive[NKClib_page] == FALSE) { e->alive[!NKClib_page] = FALSE; }
		}
	}
	GDP_CSIZE(0x11);
	CMD(0x00);
}

void laser() {

	//add laser 
	if (gDirection == RIGHT) {
		DynVisObjDefender* ptr = addDynObj(LASERBEAM, gXPosPlayer, gYPosPlayer,  gLaserbeamSpeed, 0, NULL);
		ptr->direction = RIGHT;
	} else {
		DynVisObjDefender* ptr = addDynObj(LASERBEAM, gXPosPlayer, gYPosPlayer, -gLaserbeamSpeed, 0, NULL);
		ptr->direction = LEFT;
	}

	//addToSoundBuffer(&soundBuffer, sound_upFire_ChannelA, sizeof(sound_upFire_ChannelA));
	//addToSoundBuffer(&soundBuffer, sound_Noise, sizeof(sound_Noise));

	//addToSoundQueue(CHANNEL_A, sound_bing, 1);
	//addToSoundQueue(CHANNEL_A, sound_bing, 1); 
	
	//addToSoundQueue(CHANNEL_B, sound_bang, 312);
	//addToSoundQueue(CHANNEL_C, sound_bang, 12);

	//debug_printSoundQueue();

	//updateGameScore(10);
}

void destroySpaceship() {

	return;

	//kill all objects
	for (int i = 0; i < gNoOfDynObj; i++) {   
		
		DynVisObjDefender* e = &listDynDefender[i];
		e->alive[NKClib_page] = FALSE;
		e->isDirty[NKClib_page] = TRUE;  //need?
	}
	
	//create perish debris
	for (int i = 0; i < 50; i++) {

		int veloX = map(getRandom(), 0, 100, -10, 10);
		int veloY = map(getRandom(), 0, 100, -5, 5);

		DynVisObjDefender* ptr = addDynObj(DEBRIS, gXPosPlayer, gYPosPlayer, veloX, veloY, SPRITE_DEBRIS_SMALL);
		ptr->isSelfRemoving = map(getRandom(), 0, 100, 10, 40);
	}

	gNoOfMournFrames = 40;
	gGameState = MOURN;

	gGameStats.noOfLives--;
	gGameStats.isDirty = TRUE;
}

void doCollisionsShort() {

	for (int i = 0; i < gNoOfDynObj; i++) {

		DynVisObjDefender* e = &listDynDefender[i];

		if (e->type == DEBRIS) {

			//kill debris when out-of-screen
			if ((e->xPos >= 512) || (e->xPos <= 0) || (e->yPos >= (256 - gRadarScreenSizeY - 15)) /*|| (e->yPos <= 120)*/ ) {
				e->alive[NKClib_page] = FALSE;
			}

		}
	}
}

void doCollisions() {

	static int done = FALSE;
	static int lastTick = 0;
	static int lastID = 0;
	
	for (int i = 0; i < gNoOfDynObj; i++) {

		DynVisObjDefender* e = &listDynDefender[i];

		if (e->type == FIRE) {
			
			//kill fire when out-of-world
			if (e->yPos >= (256 - gRadarScreenSizeY - 10)  || (e->yPos <= 20) || (e->xPos >= 12000) || (e->xPos <= 8000)) {
				e->alive[NKClib_page] = FALSE;
			} else {

				//FIRE vs. spaceship
				if (pointInDynOby(listDynDefender[0].xPos + gXPosWorld, listDynDefender[0].yPos, e)) {   // [0] is always spaceship

					destroySpaceship();
					return;
				}
			}
		}

		if (e->type == DEBRIS) {
			
			//kill debris when out-of-screen
			if ((e->xPos >= 512) || (e->xPos <= 0) || (e->yPos >= (256 - gRadarScreenSizeY - 25))  || (e->yPos <= 20)) {
				e->alive[NKClib_page] = FALSE;
			}
			
		}

		if (e->type == PEOPLE) {

			switch (e->onPath) {

			case FALLING:

				if (e->yPos <= e->targetYPos) {  //hit terrain ?
					e->alive[NKClib_page] = FALSE;
					e->onPath = NO_PATH;
					gNoOfEnemiesOnAbduction--;
					gLastAbductionFrame = gFrame;
				}
				break;  //check !

			case CARRIED:

				if (e->yPos <= gTerrainOffsetY + (getTerrainY(e->yPos) / 2)) {  //dropped on terrain?
					e->onPath = NO_PATH;
					gNoOfEnemiesOnAbduction--;
					//updateGameStats(gScoreSavedPeople);  //why not ???
					gLastAbductionFrame = gFrame;
					MACRO_BEEP
//extra points
				}
				break;  //check !
			}

		}

		if (e->type == ENEMYSHIP) {
			
			//top and bottom screen
			//if (e->yPos > 225) { e->yPos = 128; e->isDirty[NKClib_page] = TRUE; break; }
			//if (e->yPos < gHooverDistance - 10) { e->yPos = 128; e->isDirty[NKClib_page] = TRUE; break; }

			//ENEMYSHIP vs. SPACESHIP
			if (pointInDynOby(listDynDefender[0].xPos + gXPosWorld, listDynDefender[0].yPos, e)) {   // [0] is always spaceship

				destroySpaceship();
				return;
			}

			//remove if out of screen
			//if (e->xPos < 8000) {  //CHECK
			//	e->alive[NKClib_page] = FALSE;
			//}
			
			switch (e->onPath) {

				case DIAGONAL_PATH:

					//target reached?, its enough to ckeck y
					if (e->yPos <= (e->targetYPos-(e->dYPos/2))) {

						//new target position and path
						e->targetYPos = gTerrainOffsetY + (getTerrainY(e->targetXPos) / 2);
						e->dXPos = 0;
						e->dYPos = -1;
						e->onPath = VERTICAL_DOWN_PATH;

						e->xPos = e->targetXPos;  //fix: snap x pos, y is hoover distance
					}   
					break;

				case VERTICAL_DOWN_PATH:

					//target reached?, its enough to ckeck y
					if ((e->yPos <= e->targetYPos)) {

						//set a new target position and path and speed
						e->targetYPos = gRadarScreenPosY - e->sizeY -1; //check if sizeY is correct for final shape
						e->dXPos = 0;
						e->dYPos = gUpSpeed;
						e->onPath = VERTICAL_UP_PATH;
						e->childObject->onPath = VERTICAL_UP_PATH;
						
						//modify people's dY
						e->childObject->dYPos = gUpSpeed;
						e->childObject->isCyclic = TRUE;   //start wiggel
					}
					break;

				case VERTICAL_UP_PATH:

					if ((e->yPos >= e->targetYPos)) {

						//abduction completed		
						e->onPath = PATH_COMPLETED;
						e->alive[NKClib_page] = FALSE;

						e->childObject->onPath = PATH_COMPLETED;
						e->childObject->alive[NKClib_page] = FALSE;
						
						gNoOfEnemiesOnAbduction--;
						gLastAbductionFrame = gFrame;
						gGameStats.noOfEnemies--;    //Enemy gone with abduction
						
						//addToSoundBuffer(&soundBufferA, super_sonic_OFF, sizeof(super_sonic_OFF));
						//playSound(1);   //to get sonic_off processed 
				
						//std::cout << "diff final target xPos: " << (e->xPos) << std::endl;
						//std::cout << "diff final child  xPos: " << (e->childObject->xPos) << std::endl;

						//whats this ???
						//GDP_MOVETO(400, 245);
						//CMD(0x01); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x00);


						//TO DO: update game stats

					}
					break;
			}
		}

		if (e->type == SPACESHIP) {

			//int shipXPos = e->xPos + 7 + gXPosWorld;  // 7 is spaceship length/2
			//int terrainHeight = gTerrainOffsetY + (getTerrainY(shipXPos) / 2);

			//spaceship picks up falling people
			//if (e->childObject == NULL) {  //only if not carry any person yet   --no, can carry multiple people

				//look forfalling person
				for (int i = 0; i < gNoOfDynObj; i++) {

					DynVisObjDefender* o = &listDynDefender[i];

					if (o->type == PEOPLE) {

						if (o->onPath == FALLING) {

							//test for collision with Spaceship
							if (pointInDynOby(e->xPos + gXPosWorld, e->yPos, o)) {

								e->childObject = o;  //assign falling person to Spaceship
								o->dYPos = 0;  //stop falling
								e->onPath = CARRIED; //not sure
								o->onPath = CARRIED;

								gNoOfEnemiesOnAbduction--;
								gNoOfAbductionsSaved++;

								MACRO_BEEP;
//give points
							}
						}
					}
				}
			//}
		}

		if (e->type == LASERBEAM) {
			
			//remove if out of screen
			if (e->direction == RIGHT) {
				if (e->xPos > 500) {   //CHECK
					e->alive[NKClib_page] = FALSE;
				}
			} else {
				if (e->xPos < 90) {  //CHECK
					e->alive[NKClib_page] = FALSE;
				}
			}

			//laser vs enemyship
			for (int p = 0; p < gNoOfDynObj; p++) {

				DynVisObjDefender* o = &listDynDefender[p];

				if (o->type == ENEMYSHIP)  {

					int result = FALSE;
					int ysize = o->sizeY;    //up and down size of object

					//check if object is within lengh of laserbeam
					if ((o->xPos - gXPosWorld >= e->xPos) && (o->xPos - gXPosWorld <= e->xPos + 100)) {    //laser beam length = 100
						if ((e->yPos >= o->yPos - ysize) && (e->yPos <= o->yPos + ysize)) {
							result = TRUE;
						}
					}

					if (result == TRUE) {

						e->alive[NKClib_page] = FALSE;  //kill laserbeam
						e->isDirty[NKClib_page] = TRUE;
						o->noOfHits++;

						//update game score
						gGameStats.score += o->score;
						gGameStats.isDirty = TRUE;
						gGameStats.noOfEnemies--; //shot by laser

						#if defined(_WIN32) 
							std::cout << "no of Enemies: " << gGameStats.noOfEnemies << " Frame: " << gFrame << std::endl;
						#endif

						if (o->noOfHits >= 1) {

							//play explosion
							addToSoundBuffer(&soundBufferA, sound_upFire_ChannelB, sizeof(sound_upFire_ChannelB));

							//clean
							o->alive[NKClib_page] = FALSE;	//kill enemyship
							o->isDirty[NKClib_page] = TRUE;
							o->onPath = PATH_COMPLETED;

							if (o->childObject != NULL) {

								//drop child
								o->childObject->onPath = FALLING;
								o->childObject->dYPos = gFallSpeed;
								o->childObject->targetYPos = getTerrainY(o->childObject->targetXPos);
							}

							//perish graphics
							int noOfParticles = 6;
							int selfRemovingSteps = 6;

							if (o->isMothership) {
								noOfParticles = 10;
								selfRemovingSteps = 10;
							}

							for (int i = 0; i < noOfParticles; i++) {

								int veloX = (1+(getRandom() - 50));
								int veloY = (1+(getRandom() - 50) / 2);

								DynVisObjDefender* ptr = addDynObj(DEBRIS, o->xPos - gXPosWorld, o->yPos, veloX, veloY, SPRITE_DEBRIS_SMALL);
								ptr->isSelfRemoving = selfRemovingSteps;
							}
							break;  
						}
					}
				}
			}
		}
	}
}

void updateRadar() {

	//clean radar screen bottom and mid section
	CMD(0x01);

	//top lines
	for (int y = gRadarScreenPosY + gRadarScreenSizeY - 3; y < gRadarScreenPosY + gRadarScreenSizeY + 1; y++) {
		GDP_MOVETO(gRadarScreenPosX, y);
		GDP_HLINE(gRadarScreenSizeX);
	}

	//mid section
	for (int y = gRadarScreenPosY + gRadarScreenSizeY - 13; y <= gRadarScreenPosY + gRadarScreenSizeY - 3; y++) {
		GDP_MOVETO(gRadarScreenPosX, y);
		GDP_HLINE(gRadarScreenSizeX);
	}

	//bottom line
	for (int y = gRadarScreenPosY; y <= gRadarScreenPosY + 1; y++) {
		GDP_MOVETO(gRadarScreenPosX, y); 
		GDP_HLINE(gRadarScreenSizeX);
	}
	CMD(0x00);

	int offset = 1;
	int x1 = map(gXPosWorld      , gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
	int x2 = map(gXPosWorld + 512, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);

	int test = 0;

	//draw active radar windwos
	//GDP_SET_VECTOR_TYPE(VECTOR_TYPE_DASHED);
	GDP_MOVETO(x1, gRadarScreenPosY + gRadarScreenSizeY -1 );  CMD(v2SS);CMD(v2NN);    GDP_DRAWTO(x2, gRadarScreenPosY + gRadarScreenSizeY-1);   CMD(v2SS);
	GDP_MOVETO(x1, gRadarScreenPosY);  /*CMD(v2NN);CMD(v2SS);*/ GDP_DRAWTO(x2, gRadarScreenPosY); /*CMD(v2NN);*/
	//GDP_SET_VECTOR_TYPE(VECTOR_TYPE_CONTINOUS);

	//draw active dyn objects in radar screen
	for (int i = 0; i < gNoOfDynObj; i++) {

		DynVisObjDefender* e = &listDynDefender[i];

		switch (e->type) {
		
			int x, y;

			case ENEMYSHIP:

				x = map(e->xPos, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
				y = map(e->yPos, 0, 256, gRadarScreenPosY + 5, gRadarScreenPosY + gRadarScreenSizeY);

				if (x < gRadarScreenPosX) {

					DebugPrintPos(0, 210, (char*)"e", x, DEC);

				}

				GDP_MOVETO(x, y);

				if (e->onPath) {
					GDP_SET_COLOR(RED);
					CMD(v3EE); 
				} 	else {
					GDP_SET_COLOR(WHITE); 
					CMD(v1EE);
				}

				GDP_SET_COLOR(WHITE);
				break;

			case SPACESHIP:

				x = map(e->xPos + gXPosWorld, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
				y = map(e->yPos, 0, 256, gRadarScreenPosY + 5, gRadarScreenPosY + gRadarScreenSizeY);

				GDP_MOVETO(x, y);
				CMD(v1NN); CMD(v1EE); CMD(v1SS); //CMD(v1WW); //CMD('*');
				break;
		}
	}
}

void prep() {

	//initMemory();
	//initMemory2();

	initRandomSeedCache();

	initGraphics();
	pageFlip_2();	

#ifdef NKC
	initSound();
	//playBeep(440, 1000);

#endif 

	gGameStats.noOfLives = 3;
	gGameStats.level = 1;
	gGameStats.score = 0;
	gGameStats.highScore = 0;
	gGameStats.noOfEnemies = 0;   // 5 + (gGameStats.level * 3);
	gGameStats.isDirty = TRUE;

	text_score[0] = 0x30;
	text_score[1] = 0x30;
	text_score[2] = 0x30;
	text_score[3] = 0x30;
	text_score[4] = 0x30;
	text_score[5] = 0x30;
	text_score[6] = 0x30;
	text_score[7] = 0x00;

	//zero init variables;	
	gTick = 0;
	gFrame = 1;   //must start at 1, for sprite change all 5 frames with %

	initObj();

	GDP_CLS(); pageFlip_2();
	GDP_CLS(); pageFlip_2();
	drawStaticGraphics(); 

	GDP_SYNC_POS();  //sync game loop

	gXPosPlayer = 56;
	gYPosPlayer = 120;
	gDirection = RIGHT;

}

void prep2() {

	//initMemory();
	//initSound();   //OFF for WIN32
	initObj();
	
	initGraphics();

	GDP_CSIZE(0x11);

	//splash screen

	/*for (int i=0; i < 2; i++) {

		//GDP_SET_VECTOR_TYPE(VECTOR_TYPE_DOTTED);
		GDP_MOVETO(  0, 220);
		GDP_DRAWTO(512, 220);
		//GDP_SET_VECTOR_TYPE(VECTOR_TYPE_CONTINOUS);

		drawTerrainOverview();
		pageFlip_2();
	}*/	

	//DebugPrintPos(256 - 80, 128, (char*)"D E F E N D E R", 0, NONE);
}

void showSplashScreen() {


	DebugPrintPos(256 - 80, 128, (char*)"D E F E N D E R", 0, NONE);

	//processKeyboard();
	int fake = getRandom(); //cycle trough random numbers

	waitForJoystickOrKeyboardFire();

}

void iterate2() {

	//while splash screen is showing
	//processKeyboard();
	int fake = getRandom(); //cycle trough random numbers
}

void drawTerrain(int refXPos) {

	//word step = 512 >> 3;  //64
	
	//find first vertex offscreen left, in negative space
	
	
	int distToVertex = refXPos & (64 - 1);// int distToVertex = refXPos % 64;

	//int vertexPosOffScreen = refXPos - distToVertex;
	

	//int last = getRandomSeedCached(vertexPosOffScreen);
	/*int test = getRandomS(vertexPosOffScreen);*/


	//find y coordinate of intersect with x axis
	//int x_dist = step;
	//int y_dist = last - getRandomSeedCached(vertexPosOffScreen + step);
	
	//int slopeFFPM = (y_dist << FPMM) / x_dist;				//float slope = y_dist / (float)x_dist;
    //int ysFFPM = (distToVertex * slopeFFPM) >> FPMM;		//int ys = distToVertex * slope;
	//int intersec_y = last - ysFFPM;

	int intersec_y = getTerrainY(refXPos);


	//GDP_SET_COLOR(MAROON);
	GDP_MOVETO(0, gTerrainOffsetY + (intersec_y>>1));		
	
	//draw rest of terrain until right edge
	for (word x = -distToVertex + 64; x <= 511+64; x=x+64) {
			word number = getRandomSeedCached(refXPos + x);
			GDP_DRAWTO/*_SHORT_RIGHT*/(x, gTerrainOffsetY + (number>>1));  //successive DRAWTOs  8390, -> 6636  (-21%)
	}
	
	//add stars
	/*for (int x = -distToVertex + step; x <= 511 + step; x = x + step) {
		
		int number = getRandomSeedCached(refXPos + x); //sets the seed
		int yLevel = 50 + (number / 2);
			
		//for (int i = 0; i < 1; i++) {  //number of stars here

			int xStar = (step / 2) - (((step << FPMM) * getRandom() >> FPMM) / 100);
			int yStar = 50 + (getRandom() << 1);  //scaled to 50...250

			if (yStar > yLevel + 10) {
				GDP_MOVETO(x + xStar, yStar);
				GDP_SET_COLOR(number % 16);
				CMD(v1EE); 
			}
		//}
	}*/

	GDP_SET_COLOR(WHITE);
}

void initLevel(int noOfLives, int level) {

	gTick = 0;  //avoids abduction early in level, beware of side effects

	//place spaceship (and thrusts)
	gPlayer = addDynObj(SPACESHIP, gXPosPlayer, gYPosPlayer, 1, 0, SPRITE_SPACESHIP_RIGHT);
	gPlayer->cmdList[0] = SPRITE_SPACESHIP_RIGHT;
	gPlayer->cmdList[1] = SPRITE_SPACESHIP_LEFT;
	gPlayer->actCmdListNo = 0; //start with spceship facing to the right

	gPlayerThrustRight = addDynObj(THRUST, gXPosPlayer, gYPosPlayer-20, 1, 0, SPRITE_THRUST_RIGHT);
	gPlayerThrustRight->cmdList[0] = SPRITE_THRUST_RIGHT;
	gPlayerThrustRight->cmdList[1] = emptyList;
	gPlayerThrustRight->ID = 2;

	gPlayerThrustLeft  = addDynObj(THRUST, gXPosPlayer, gYPosPlayer-20, 1, 0, SPRITE_THRUST_LEFT);
	gPlayerThrustLeft->cmdList[0] = SPRITE_THRUST_LEFT;
	gPlayerThrustLeft->cmdList[1] = emptyList;
	gPlayerThrustLeft->ID = 1;

	DynVisObjDefender* ptr = NULL;

	gNoOfEnemiesOnAbduction = 0;
	gLastAbductionFrame = -999;
	gNoOfAbductionsSaved = 0;

	//for debugging
	/*gGameStats.noOfEnemies = 6;
	
	ptr = addDynObj(ENEMYSHIP, 10000 + 500, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;
	ptr->ID = 1;

	ptr = addDynObj(ENEMYSHIP, 10000 + 550, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;

	ptr = addDynObj(ENEMYSHIP, 10000 + 600, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;

	ptr = addDynObj(ENEMYSHIP, 10000 + 650, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;

	ptr = addDynObj(ENEMYSHIP, 10000 + 700, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;

	ptr = addDynObj(ENEMYSHIP, 10000 + 750, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;





	int x = 10000 + 400;   
	int y = getTerrainY(x);
	ptr = addDynObj(PEOPLE, x, gTerrainOffsetY + (y >> 1) - 10, 0, 0, SPRITE_PEOPLE);  */
	

	//add enemies
	gGameStats.noOfEnemies = 5 + (gGameStats.level * 4);    //9, 13, 17

	if (gGameStats.noOfEnemies > MAX_NO_DYN_OBJ) { gGameStats.noOfEnemies = MAX_NO_DYN_OBJ; }

	for (int i = 0; i < gGameStats.noOfEnemies; i++) {
		
		//int x = 11000 + (getRandom() * (10 - 2));  //start x for enemies
		
		int x = 8500 + (getRandom() * 35);  //start x for enemies


		//int x = 10000;

		int oneCycle = ((12000 - 8000) / 4); //x size of one cycle = 1000

		int phase = getRandom() * (oneCycle / 100);
		
		ptr = addDynObj(ENEMYSHIP, x, 128 - 30, 0, 0, SPRITE_ENEMYSHIP_FINAL); //8000...12000
		ptr->sizeY = 7;
		ptr->phase = phase;  //0..1000(size of one cycle)
		ptr->speed = 3 + getRandom() / 18;      //3...8
		ptr->amplitude = 10 + getRandom() / 3;  //10...43
		ptr->cycles = getRandom() / 12;          //0...8
		 
		ptr->isMothership = TRUE;
		ptr->score = 250;
	}


	/*gGameStats.noOfEnemies++;
	ptr = addDynObj(ENEMYSHIP, 9924, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
	ptr->sizeY = 7;
	ptr->isMothership = TRUE;
	ptr->score = 250;

	gGameStats.noOfEnemies = gGameStats.noOfEnemies * 2;   //for each GDP page
	*/

	//add 10 people
	for (int i = 0; i < 40; i++) {

		int x = 8100 + (getRandom() * 38);   //8100..11900
		
		//std::cout << i << ": " << x << std::endl;

		//int x = 8100 + (i * 100);

		int y = getTerrainY(x);

		ptr = addDynObj(PEOPLE, x, gTerrainOffsetY + (y >> 1) - 10, 0, 0, SPRITE_PEOPLE_1);
		ptr->cmdList[1] = SPRITE_PEOPLE_2;
		ptr->cmdList[2] = SPRITE_PEOPLE_1;
		ptr->cmdList[3] = SPRITE_PEOPLE_3;

		ptr->isCyclic = FALSE;
		ptr->cyclicCounter = 0; 
		ptr->cyclicCounterThreshold = 4;
		ptr->ID = i + 50;  //for debugging

		//std::cout << "x: " << x << std::endl;
	}

#if defined(_WIN32) 
	//std::cout << "START: no of Enemies: " << gGameStats.noOfEnemies << std::endl;
#endif

	//draw spaceships lives and level at top of screen
	drawStaticGraphics();
}

void doAbduction() {
	
	if (gTick < 50) { return; }  //no abduction during first 50 frames

	if (gNoOfEnemiesOnAbduction >= gMaxEnemiesOnAbduction) { return; }  //not too many # abductions

	//abduction
	if (gFrame > (gLastAbductionFrame + gNoOfAbductionFramePause)) {  //keep pause during abductions

		int p = map(getRandom(), 0, 100, 0, gNoOfDynObj);  //pick list item

		if (listDynDefender[p].type == ENEMYSHIP) {   //check if ENEMYSHIP
			
			int minDist = 999999;
			int minIndex = -1;

			if (listDynDefender[p].onPath == NO_PATH) {   //check if already abducting

				//std::cout << " p: " << p << " ";

				DynVisObjDefender* o = NULL;

				//find closest person
				for (int i = 0; i < gNoOfDynObj; i++) {

					o = &listDynDefender[i];

					if ((o->type == PEOPLE) && (o->onPath == NO_PATH)) {  //not sure about NO_PATH

						if (abs((listDynDefender[p].xPos - o->xPos)) < minDist) {

							minDist = abs((listDynDefender[p].xPos - o->xPos)); //thats correct
							minIndex = i;
						}
					}
				}
				if (minIndex == -1) { return; }  //no people found return;

				o = &listDynDefender[p]; //convinience ptr

				o->childObject = &listDynDefender[minIndex];
				o->targetXPos = o->childObject->xPos;
				o->targetYPos = gHooverDistance + 30;

				int xDiff = o->xPos - o->targetXPos;
				int yDiff = o->yPos - o->targetYPos;

				o->dYPos = -1;  //speed

				int inc = (yDiff + 1) / o->dYPos; //+1 is integer division rounding   	
				if (inc == 0) { inc = 1; }
				int incX = (xDiff + 1) / inc;

				//float incXf = (xDiff ) / (float)inc; std::cout << " step_f " << incXf << std::endl;

				o->dXPos = incX;
				o->onPath = DIAGONAL_PATH;

				gNoOfEnemiesOnAbduction++;

				//addToSoundBuffer(&soundBufferA, super_sonic, sizeof(super_sonic));
				//playSound(1); 

				/*std::cout << std::endl;
				std::cout << " minIndex: " << minIndex << " " << std::endl;
				std::cout << " Enemy ID: " << o->ID << " " << std::endl;
				std::cout << " Peopl ID: " << o->childObject->ID << " " << std::endl;
				std::cout << " Path : " << o->onPath << " " << std::endl;
				std::cout << " Path child: " << o->childObject->onPath << " " << std::endl;
				std::cout << std::endl;

				std::cout << " xDiff: " << xDiff << " XPos:" << o->xPos << " targetXPos:" << o->targetXPos << std::endl;
				std::cout << " X_forcast: " << (yDiff / o->dYPos) << " steps a" << o->dXPos << std::endl;

				std::cout << " miss_i: " << incX * (yDiff / o->dYPos) << std::endl;
				std::cout << " miss_f: " << (incXf * (float)(yDiff / o->dYPos)) << std::endl;
				std::cout << std::endl;*/

			}
			//debug
			/*GDP_MOVETO(listDynDefender[p].xPos - gXPosWorld, listDynDefender[p].yPos);
			GDP_DRAWTO(listDynDefender[p].targetXPos - gXPosWorld, listDynDefender[p].targetYPos);*/
			/*DebugPrintPos(400, 245, (char*)"                 ", NULL, NONE);

			GDP_MOVETO(400, 245); 
			CMD(0x01); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x0a); CMD(0x00);
			
			DebugPrintPos(400, 241, (char*)"ATTACK!", gNoOfEnemiesOnAbduction, DEC);*/
		}
	}
}

void doLevelchange() {
	
	//
	silence();
	clearSoundQueue();

	//remove all objects
	for (int i = 0; i < MAX_NO_DYN_OBJ; i++) {

		listDynDefender[i].alive[NKClib_page] = FALSE;
		listDynDefender[i].isDirty[NKClib_page] = TRUE;
		listDynDefender[i].isDirty[!NKClib_page] = TRUE;
	}
	clearDynObj();
	pageFlip_2();
	clearDynObj();
	//pageFlip_2();  
	
	//clearSoundQueue();
	//playSound(1);

GDP_PAGE_REG = 0b00000000;
	//display message
	CMD(0x00);
	GDP_CSIZE(0x42);
	DebugPrintPos(110, 180, (char*)"ATTACK WAVE", gGameStats.level, DEC);
	DebugPrintPos(110, 160, (char*)"  COMPLETED", 0, NONE);

	
gNoOfAbductionsSaved = 10;
	
	//display bonus
	int length = (gNoOfAbductionsSaved - 1) * 25;
	int x = 256 - (length / 2);

	//print saved people
	int y = 120;
	for (int i = 0; i < gNoOfAbductionsSaved; i++) {
		CMDPRINT3(x, y, SPRITE_PEOPLE_1);
		WAIT_MS(25);  
		//play sound
		x += 25;
	}

	DebugPrintPos(110, 135, (char*)" BONUS x ", gNoOfAbductionsSaved, DEC);
	WAIT_MS(5 * 15);
	
	CMD(0x01);
	DebugPrintPos(110, 135, (char*)" BONUS x ", gNoOfAbductionsSaved, DEC);
	WAIT_MS(5 * 15);

	CMD(0x00);
	DebugPrintPos(110, 135, (char*)" BONUS x ", gNoOfAbductionsSaved, DEC);
	WAIT_MS(5 * 15);
	
	CMD(0x01);
	DebugPrintPos(110, 135, (char*)" BONUS x ", gNoOfAbductionsSaved, DEC);
	WAIT_MS(5 * 15);
	
	pageFlip_2();

	//remove message
	CMD(0x01);
	for (int a = 0; a < 2; a++) {
		pageFlip_2();
		for (int i = 100; i < gRadarScreenPosY; i++) {
			GDP_MOVETO(0, i);
			GDP_HLINE(255); 
			GDP_HLINE(255);
		}
	}
	CMD(0x00);
	GDP_CSIZE(0x11);

	//shift to next level
	gGameStats.level++;
	gGameStats.isDirty = TRUE;
	initObj();  //clear objects array 

	initLevel(gGameStats.noOfLives, gGameStats.level);

	gXPosPlayer = 56;
	gYPosPlayer = 120;
	gDirection = RIGHT;
}


void iterate() {

	//GDP_MOVETO(0, 0);
	//GDP_DRAWTO(100, 200);

	//drawLogo();
	//pageFlip_2();
	//return;

	//WAIT_MS(5 * 20);


	if (gTick == 100) {
		//gGameState = LEVELCHANGE;
	}

	processKeyboard(); catchSync();

	Timer_load((word)0xFFFF);
	Timer_run();

#if defined(NKC)
	processJoystick(); /*catchSync();*/
	//processKeyboard(); /*catchSync();*/
	//asm("move.b 0x00, 0x1FFFF");  //NEG flank on A16 for benchmarking
#else
	//std::cout << "gXPosWorld: " << gXPosWorld << std::endl;
	//printDebug();
	//processKeyboard(); /*catchSync();*/
#endif
	
	if (gGameState == MOURN) {

		//show mourn frames / perish graphics 
		if (gNoOfMournFrames >= 0) {
		
			//only do minimal game loop
			doMovements();
			doCollisionsShort();
			clearDynObj();  
			drawDynObj();

			pageFlip_2(); //catchSync();
			gTick++;
			gFrame++;
		
			gNoOfMournFrames--;
			return;
		}

		//after mourn frames
		if (gGameStats.noOfLives >= 0) {
		
			//re-start level with new ship
			GDP_CLS();
			pageFlip_2();
			GDP_CLS();

			initObj();  //clear objects array 
			initLevel(gGameStats.noOfLives, gGameStats.level);

			gXPosPlayer = 56;
			gYPosPlayer = 120;
			gDirection = RIGHT;

			gGameState = PLAY;
			return;
		
		} else {

			//no lives left, game over
			GDP_CSIZE(0x42);
			GDP_SET_COLOR(RED);

			DebugPrintPos(52, 128, (char*)"G A M E   O V E R", 0, NONE);
			pageFlip_2();
			DebugPrintPos(52, 128, (char*)"G A M E   O V E R", 0, NONE);
			WAIT_MS(10 * 10);

			GDP_CLS();
			pageFlip_2();
			GDP_CLS();

			GDP_SET_COLOR(WHITE);

			gGameState = EXIT;	//kills game loop 
			return;
		}
	} //end MOURN handling

	if (gGameState == LEVELCHANGE) {
			
		doLevelchange();
		gGameState = PLAY;
		return;
	}	

	//normal game loop
	MACRO_TIMER_LAP("doJoystick");

	doAbduction();   /*catchSync();*/ MACRO_TIMER_LAP("doAbduction");
	doMovements();   /*catchSync();*/ MACRO_TIMER_LAP("doMovements");
	doCollisions();  /*catchSync();*/ MACRO_TIMER_LAP("doCollisions");

	//if ((gFrame % 4) == 0) {
		updateRadar(); 
	//}
	MACRO_TIMER_LAP("updateRadar");

	//std::cout << "Enemies: " << gGameStats.noOfEnemies;
	//std::cout << std::endl;

	//terrain  
	gTerrainIsDirty = TRUE;  //needed! - check why?

	if (gTerrainIsDirty == TRUE) {
		
		CMD(0x01); 
		drawTerrain(gXPosWorldPrev[NKClib_page]);   
		
		CMD(0x00);
		drawTerrain(gXPosWorld);					
		gXPosWorldPrev[NKClib_page] = gXPosWorld;   //WHY HERE ???
		
		gTerrainIsDirty = FALSE;

	} 
	MACRO_TIMER_LAP("drawTerrain");

	if (gGameStats.isDirty == TRUE) {
		
		text_score[0] = numbers2[((gGameStats.score / 100000) % 10)];
		text_score[1] = numbers2[((gGameStats.score / 10000) % 10)];
		text_score[2] = numbers2[((gGameStats.score / 1000) % 10)];
		text_score[3] = numbers2[((gGameStats.score / 100) % 10)];
		text_score[4] = numbers2[((gGameStats.score / 10) % 10)];
		text_score[5] = numbers2[((gGameStats.score / 1) % 10)];
		text_score[6] = 0x00;
		
		GDP_CSIZE(0x22);

		//update text score on screen
		for (int i = 0; i < 2; i++) {

			CMD(0x01);
			CMDPRINT3(10, gRadarScreenPosY + 2, text_score_blanks);
			CMD(0x00);
			CMDPRINT3(10, gRadarScreenPosY + 2, text_score);

			pageFlip_2();
		}

		GDP_CSIZE(0x11);
		gGameStats.isDirty = FALSE;
	}
	MACRO_TIMER_LAP("GameStats");

	//objects
	clearDynObj();  /*catchSync();*/  MACRO_TIMER_LAP("clearDynObj");
	drawDynObj();   /*catchSync();*/  MACRO_TIMER_LAP("drawDynObj");
	
	//ugly fix
	gGameStats.noOfEnemies = getNoOfEnemies();

	//Attack wave over?
	if (gGameStats.noOfEnemies == 0) {   //no Enemies left
		gGameState = LEVELCHANGE;
	}	

	//consolidateDynObj(); 
	playSound(1);
	countToVSYNC();
	
	
	pageFlip_2(); /*catchSync();*/
	gTick++;
	gFrame++;
}

int main(int argc, char* argv[]) {

	//only NKC - start routine for NKC

	/*prep2();
	while (gGameState == INTRO) {
		iterate2();
		waitForJoystickOrKeyboardFire();
	}*/
	
	//clear array
	/*for (int i=0; i < MAX_NO_BENCHMARK; i++) {

		strcpy(benchmark_txt[i], (char *)"*");
		benchmark_count[i] = 0;
		benchmark_us[i] = 0;
	}
	sum_us = 0;
	sum_c = 0;*/

	/*DebugPrintPos(100, 100 + (8 * 0), (char*)"OBJECT_TYPE_DEFENDER: ", sizeof(OBJECT_TYPE_DEFENDER), DEC);
	DebugPrintPos(100, 100 + (8 * 2), (char*)"DynVisObjDefender: ", sizeof(DynVisObjDefender), DEC);
	DebugPrintPos(100, 100 + (8 * 4), (char*)"byte: ", sizeof(byte), DEC);
	DebugPrintPos(100, 100 + (8 * 6), (char*)"word: ", sizeof(word), DEC);
	DebugPrintPos(100, 100 + (8 * 8), (char*)"int: ", sizeof(int), DEC);
	DebugPrintPos(100, 100 + (8 * 10), (char*)"u int: ", sizeof(unsigned int), DEC);*/
	
	GDP_CSIZE(0x11);

	//DebugPrintPos(0, 100, "Timer test running", 0, NONE);
	//Timer_test_interrupt();
	
	//game
	prep();
	initLevel(3, 1);   //3 lives, level 1

	while (gGameState != EXIT) {
		
		count = 0;
		iterate();	
		
		//profiling
		if ((gTick >= 1000) && FALSE) {

			/*GDP_CLS();
			pageFlip_2();
			GDP_CLS();
			pageFlip_2();
			GDP_CSIZE(0x11);*/

			int i = 0;
			int maxIterations = __COUNTER__ - 1;

			sum_us = 0;
			for (i=0; i <= maxIterations; i++) {    

				sum_us += benchmark_us[i];
				sum_c  += benchmark_count[i];
			}

			for (i=0; i <= maxIterations; i++) {

				DebugPrintPos(  0, 0 + (i * 9), (char*)benchmark_txt[i], (int)NULL, NONE);
				DebugPrintPos( 90, 0 + (i * 9), (char*)"", benchmark_us[i], DEC);
				DebugPrintPos(140, 0 + (i * 9), (char*)"", (benchmark_us[i] * 100) / sum_us, DEC); CMD('%');
				
				for (int y=0; y < 8; y++) {
					GDP_MOVETO(170, y + (i * 9)); GDP_HLINE(((benchmark_us[i] * 100) / sum_us)*2);
				}	
				DebugPrintPos(340, 0 + (i * 9), (char*)"", benchmark_count[i], DEC); 

			}

			i++; i++;
			DebugPrintPos(0, 0 + (i * 9), (char*)"Frame:", gTick, DEC);
			DebugPrintPos(0, 0 + (i * 9)-9, (char*)"  FPS:", 1000/(sum_us/1000), DEC);
			
			DebugPrintPos(90, 0 + (i * 9)-9-9, (char*)"  [uS]", (int)NULL, NONE);
			DebugPrintPos(80, 0 + (i * 9), (char*)  "Total:", sum_us/1000, DEC); CMD(' '); CMD('m'); CMD('s');
			
			DebugPrintPos(340, 0 + (i * 9)-9-9, (char*)" [#count]", (int)NULL, NONE);

			DebugPrintPos(200, 0 + (i * 9), (char*)"# objects:", gNoOfDynObj, DEC); 
			DebugPrintPos(340, 0 + (i * 9), (char*)" Total #count:", sum_c, DEC);

			/*CMD(0x01);
			GDP_MOVETO(gFrame % 500, 50); GDP_VLINE(50);
			GDP_MOVETO((gFrame+1) % 500, 50); GDP_VLINE(50);
			CMD(0x00);
			GDP_MOVETO(gFrame % 500, gSpaceshipSpeed * 2); 
			CMD(v1EE);*/

			//DebugPrintPos(0, 0, (char*)"             ", NULL       , NONE);
			//DebugPrintPos(0, 0, (char*)" "            , gNoOfDynObj, DEC);

			gGameState = EXIT;
		}

	}

	//clean up GDP before exit
	initGraphics();
	GDP_PAGE_REG = 0b1010000;
	CMD(0x06);
	GDP_PAGE_REG = 0b0101000;
	CMD(0x06);
	GDP_PAGE_REG = 0b1111000;
	CMD(0x06);
	GDP_PAGE_REG = 0b0000000;
	CMD(0x06);

	silence();
	//printf("smed, 2025 \n");
}