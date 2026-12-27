#pragma once

#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "VDWGameMode.generated.h"

UCLASS()
class VAMPIREDARKWORLD_API AVDWGameMode : public AGameModeBase
{
    GENERATED_BODY()

public:
    AVDWGameMode();

protected:
    virtual void BeginPlay() override;

private:
    void SpawnDynamicHDRSky();
};
