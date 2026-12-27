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
    virtual void InitGame(const FString& MapName, const FString& Options, FString& ErrorMessage) override;
    virtual void BeginPlay() override;

private:
    void BuildPrototypeArena();
    void SpawnDynamicHDRSky();
};
