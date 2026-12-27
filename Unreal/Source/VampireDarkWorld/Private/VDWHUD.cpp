#include "VDWHUD.h"

#include "VDWCharacter.h"
#include "VDWEnemyCharacter.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "Kismet/GameplayStatics.h"

void AVDWHUD::DrawStatusBar(const FString& Label, float Current, float Maximum,
    float X, float Y, float Width, const FLinearColor& FillColor)
{
    const float Ratio = Maximum > 0.0f ? FMath::Clamp(Current / Maximum, 0.0f, 1.0f) : 0.0f;
    DrawRect(FLinearColor(0.015f, 0.012f, 0.018f, 0.95f), X, Y, Width, 18.0f);
    DrawRect(FillColor, X + 2.0f, Y + 2.0f, (Width - 4.0f) * Ratio, 14.0f);
    DrawText(FString::Printf(TEXT("%s  %.0f / %.0f"), *Label, Current, Maximum),
        FLinearColor::White, X + 5.0f, Y + 1.0f, GEngine ? GEngine->GetSmallFont() : nullptr, 0.85f, false);
}

void AVDWHUD::DrawHUD()
{
    Super::DrawHUD();

    AVDWCharacter* Player = Cast<AVDWCharacter>(GetOwningPawn());
    if (!Player || !Canvas)
    {
        return;
    }

    const float ScreenW = Canvas->SizeX;
    const float ScreenH = Canvas->SizeY;
    const float Left = 24.0f;
    const float Top = 24.0f;

    DrawRect(FLinearColor(0.025f, 0.018f, 0.025f, 0.92f), Left, Top, 350.0f, 154.0f);
    DrawRect(FLinearColor(0.45f, 0.16f, 0.12f, 1.0f), Left, Top, 350.0f, 3.0f);

    FString ClassName = TEXT("Humano");
    FLinearColor ResourceColor(0.16f, 0.42f, 0.82f, 1.0f);
    switch (Player->GetCharacterClass())
    {
    case EVDWCharacterClass::Vampire:
        ClassName = TEXT("Vampiro");
        ResourceColor = FLinearColor(0.55f, 0.08f, 0.15f, 1.0f);
        break;
    case EVDWCharacterClass::Werewolf:
        ClassName = TEXT("Lobisomem");
        ResourceColor = FLinearColor(0.72f, 0.36f, 0.08f, 1.0f);
        break;
    default:
        break;
    }

    UFont* Font = GEngine ? GEngine->GetMediumFont() : nullptr;
    UFont* SmallFont = GEngine ? GEngine->GetSmallFont() : nullptr;
    DrawText(TEXT("VAMPIRE  |  SANTA BRUMA"), FLinearColor(0.92f, 0.76f, 0.52f, 1.0f),
        Left + 12.0f, Top + 10.0f, Font, 0.9f, false);
    DrawText(FString::Printf(TEXT("%s   |   Nível %d"), *ClassName, Player->GetLevel()),
        FLinearColor::White, Left + 12.0f, Top + 37.0f, SmallFont, 1.0f, false);

    DrawStatusBar(TEXT("VIDA"), Player->GetHealth(), Player->GetMaxHealth(),
        Left + 12.0f, Top + 62.0f, 326.0f, FLinearColor(0.66f, 0.08f, 0.10f, 1.0f));
    DrawStatusBar(Player->GetResourceName().ToString(), Player->GetResource(), Player->GetMaxResource(),
        Left + 12.0f, Top + 86.0f, 326.0f, ResourceColor);

    DrawText(FString::Printf(TEXT("XP %d / 100    Poções: vida %d  |  recurso %d"),
        Player->GetExperience(), Player->GetHealthPotionCount(), Player->GetResourcePotionCount()),
        FLinearColor(0.88f, 0.82f, 0.72f, 1.0f), Left + 12.0f, Top + 116.0f, SmallFont, 0.9f, false);

    const float PanelW = 520.0f;
    const float PanelX = (ScreenW - PanelW) * 0.5f;
    const float PanelY = ScreenH - 76.0f;
    DrawRect(FLinearColor(0.02f, 0.015f, 0.02f, 0.88f), PanelX, PanelY, PanelW, 52.0f);
    DrawRect(FLinearColor(0.36f, 0.12f, 0.10f, 1.0f), PanelX, PanelY, PanelW, 2.0f);
    if (Player->GetCameraMode() == EVDWCameraMode::FirstPerson)
    {
        DrawText(TEXT("MOUSE: olhar / mirar    CLIQUE ESQ: golpe    DIR / Q: poder    4/5: poções    V: isométrica"),
            FLinearColor(0.94f, 0.88f, 0.75f, 1.0f), PanelX + 12.0f, PanelY + 16.0f, SmallFont, 0.86f, false);

        const float CenterX = ScreenW * 0.5f;
        const float CenterY = ScreenH * 0.5f;
        const FLinearColor ReticleColor(0.96f, 0.82f, 0.72f, 0.92f);
        DrawRect(ReticleColor, CenterX - 1.0f, CenterY - 10.0f, 2.0f, 7.0f);
        DrawRect(ReticleColor, CenterX - 1.0f, CenterY + 3.0f, 2.0f, 7.0f);
        DrawRect(ReticleColor, CenterX - 10.0f, CenterY - 1.0f, 7.0f, 2.0f);
        DrawRect(ReticleColor, CenterX + 3.0f, CenterY - 1.0f, 7.0f, 2.0f);

        DrawText(TEXT("1ª PESSOA"), FLinearColor(0.92f, 0.76f, 0.52f, 1.0f),
            ScreenW * 0.5f - 48.0f, 28.0f, SmallFont, 0.9f, false);
    }
    else
    {
        DrawText(TEXT("CLIQUE ESQ: mover / atacar    DIR: habilidade    F: golpe    4/5: poções    V: 1ª pessoa"),
            FLinearColor(0.94f, 0.88f, 0.75f, 1.0f), PanelX + 12.0f, PanelY + 16.0f, SmallFont, 0.86f, false);
    }

    DrawRect(FLinearColor(0.02f, 0.015f, 0.02f, 0.82f), ScreenW - 290.0f, 24.0f, 266.0f, 82.0f);
    DrawText(TEXT("OBJETIVO"), FLinearColor(0.92f, 0.76f, 0.52f, 1.0f),
        ScreenW - 276.0f, 34.0f, Font, 0.85f, false);
    DrawText(TEXT("Elimine as aberrações"), FLinearColor::White,
        ScreenW - 276.0f, 62.0f, SmallFont, 0.95f, false);
    DrawText(TEXT("e sobreviva ao cemitério."), FLinearColor::White,
        ScreenW - 276.0f, 82.0f, SmallFont, 0.95f, false);

    if (AVDWEnemyCharacter* Target = Player->GetCommandTarget())
    {
        DrawRect(FLinearColor(0.02f, 0.015f, 0.02f, 0.9f), ScreenW - 290.0f, 118.0f, 266.0f, 46.0f);
        const float Ratio = Target->GetMaxHealth() > 0.0f
            ? FMath::Clamp(Target->GetHealth() / Target->GetMaxHealth(), 0.0f, 1.0f) : 0.0f;
        DrawRect(FLinearColor(0.15f, 0.02f, 0.03f, 1.0f), ScreenW - 278.0f, 144.0f, 242.0f, 10.0f);
        DrawRect(FLinearColor(0.7f, 0.06f, 0.08f, 1.0f), ScreenW - 278.0f, 144.0f, 242.0f * Ratio, 10.0f);
        DrawText(TEXT("ABERRAÇÃO"), FLinearColor::White,
            ScreenW - 278.0f, 124.0f, SmallFont, 0.9f, false);
    }

    if (!Player->IsAlive())
    {
        DrawRect(FLinearColor(0.0f, 0.0f, 0.0f, 0.72f), 0.0f, 0.0f, ScreenW, ScreenH);
        DrawText(TEXT("VOCÊ FOI DERROTADO"), FLinearColor(0.85f, 0.08f, 0.10f, 1.0f),
            ScreenW * 0.5f - 160.0f, ScreenH * 0.42f, Font, 1.5f, false);
        DrawText(TEXT("F9: carregar o último salvamento   |   F5: salvar durante a missão"),
            FLinearColor::White, ScreenW * 0.5f - 220.0f, ScreenH * 0.50f, SmallFont, 1.0f, false);
    }
}
