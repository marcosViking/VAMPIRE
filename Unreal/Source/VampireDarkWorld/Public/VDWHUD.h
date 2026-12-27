#pragma once

#include "CoreMinimal.h"
#include "GameFramework/HUD.h"
#include "VDWHUD.generated.h"

UCLASS()
class VAMPIREDARKWORLD_API AVDWHUD : public AHUD
{
    GENERATED_BODY()

public:
    virtual void DrawHUD() override;

private:
    void DrawStatusBar(const FString& Label, float Current, float Maximum,
        float X, float Y, float Width, const FLinearColor& FillColor);
};
