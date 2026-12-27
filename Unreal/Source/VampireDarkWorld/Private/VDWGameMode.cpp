#include "VDWGameMode.h"
#include "VDWCharacter.h"

AVDWGameMode::AVDWGameMode()
{
    DefaultPawnClass = AVDWCharacter::StaticClass();
}
