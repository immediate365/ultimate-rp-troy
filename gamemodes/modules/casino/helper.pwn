#include <YSI_Coding\y_hooks>
new
	p_HideHelpDialogTimer[MAX_PLAYERS] = {-1, ...},
    PlayerText:p_HelpBoxTD[MAX_PLAYERS][2] = {PlayerText: INVALID_TEXT_DRAW, ...};

#define va_start<%0> (va_:(%0))
stock va_format(out[], size, const fmat[], va_:STATIC_ARGS)
{
	new
		num_args,
		arg_start,
		arg_end;
	// Get the pointer to the number of arguments to the last function.
	#emit LOAD.S.pri   0
	#emit ADD.C        8
	#emit MOVE.alt
	// Get the number of arguments.
	#emit LOAD.I
	#emit STOR.S.pri   num_args
	// Get the variable arguments (end).
	#emit ADD
	#emit STOR.S.pri   arg_end
	// Get the variable arguments (start).
	#emit LOAD.S.pri   STATIC_ARGS
	#emit SMUL.C       4
	#emit ADD
	#emit STOR.S.pri   arg_start
	// Using an assembly loop here screwed the code up as the labels added some
	// odd stack/frame manipulation code...
	while (arg_end != arg_start)
	{
		#emit MOVE.pri
		#emit LOAD.I
		#emit PUSH.pri
		#emit CONST.pri    4
		#emit SUB.alt
		#emit STOR.S.pri   arg_end
	}
	// Push the additional parameters.
	#emit PUSH.S       fmat
	#emit PUSH.S       size
	#emit PUSH.S       out
	// Push the argument count.
	#emit LOAD.S.pri   num_args
	#emit ADD.C        12
	#emit LOAD.S.alt   STATIC_ARGS
	#emit XCHG
	#emit SMUL.C       4
	#emit SUB.alt
	#emit PUSH.pri
	#emit MOVE.alt
	// This gets confused if you have a local variable of the same name as it
	// seems to factor in them first, so you get the offset of the local
	// variable instead of the index of the native.
	#emit SYSREQ.C     format
	// Clear the stack.
	#emit CONST.pri    4
	#emit ADD
	#emit MOVE.alt
	// The three lines above get the total stack data size, now remove it.
	#emit LCTRL        4
	#emit ADD
	#emit SCTRL        4
	// Now do the real return.
}

stock ShowPlayerHelpDialog(playerid, timeout, const header[], const format[], {Float,_}:...)
{
    static
		out[255]
	;

	if(!IsPlayerConnected(playerid))
		return 0;

	va_format(out, sizeof(out), format, va_start<3>);

    PlayerTextDrawSetString(playerid, p_HelpBoxTD[playerid][1], out);
	PlayerTextDrawSetString(playerid, p_HelpBoxTD[playerid][0], header);
    PlayerTextDrawShow(playerid, p_HelpBoxTD[playerid][0]);
    PlayerTextDrawShow(playerid, p_HelpBoxTD[playerid][1]);

    KillTimer(p_HideHelpDialogTimer[playerid]);
    p_HideHelpDialogTimer[playerid] = -1;

   	if (timeout != 0) {
   		p_HideHelpDialogTimer[playerid] = SetTimerEx("HidePlayerHelpDialog", timeout, false, "d", playerid);
   	}
	return 1;
}

forward HidePlayerHelpDialog(playerid);
public HidePlayerHelpDialog(playerid)
{
	p_HideHelpDialogTimer[playerid] = -1;
	PlayerTextDrawHide(playerid, p_HelpBoxTD[playerid][0]);
	PlayerTextDrawHide(playerid, p_HelpBoxTD[playerid][1]);
}


hook OnPlayerConnect(playerid)
{
	p_HelpBoxTD[playerid][0] = CreatePlayerTextDraw(playerid, 577.203491, 152.083297, "Casino_Helper");
	PlayerTextDrawLetterSize(playerid, p_HelpBoxTD[playerid][0], 0.230863, 1.232500);
	PlayerTextDrawTextSize(playerid, p_HelpBoxTD[playerid][0], 0.000000, 112.000000);
	PlayerTextDrawAlignment(playerid, p_HelpBoxTD[playerid][0], 2);
	PlayerTextDrawColor(playerid, p_HelpBoxTD[playerid][0], -1);
	PlayerTextDrawUseBox(playerid, p_HelpBoxTD[playerid][0], 1);
	PlayerTextDrawBoxColor(playerid, p_HelpBoxTD[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, p_HelpBoxTD[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, p_HelpBoxTD[playerid][0], 1);
	PlayerTextDrawBackgroundColor(playerid, p_HelpBoxTD[playerid][0], 255);
	PlayerTextDrawFont(playerid, p_HelpBoxTD[playerid][0], 2);
	PlayerTextDrawSetProportional(playerid, p_HelpBoxTD[playerid][0], 1);

	p_HelpBoxTD[playerid][1] = CreatePlayerTextDraw(playerid, 577.203491, 167.784255, "... Loading Help ...");
	PlayerTextDrawLetterSize(playerid, p_HelpBoxTD[playerid][1], 0.230863, 1.232500);
	PlayerTextDrawTextSize(playerid, p_HelpBoxTD[playerid][1], 0.000000, 112.000000);
	PlayerTextDrawAlignment(playerid, p_HelpBoxTD[playerid][1], 2);
	PlayerTextDrawColor(playerid, p_HelpBoxTD[playerid][1], -1);
	PlayerTextDrawUseBox(playerid, p_HelpBoxTD[playerid][1], 1);
	PlayerTextDrawBoxColor(playerid, p_HelpBoxTD[playerid][1], 255);
	PlayerTextDrawSetShadow(playerid, p_HelpBoxTD[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, p_HelpBoxTD[playerid][1], 1);
	PlayerTextDrawBackgroundColor(playerid, p_HelpBoxTD[playerid][1], 255);
	PlayerTextDrawFont(playerid, p_HelpBoxTD[playerid][1], 2);
	PlayerTextDrawSetProportional(playerid, p_HelpBoxTD[playerid][1], 1);

    return 1;
}
