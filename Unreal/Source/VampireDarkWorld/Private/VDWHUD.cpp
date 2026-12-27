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
    DrawRect(FLinearColor(0.008f, 0.006f, 0.009f, 0.96f), X, Y, Width, 18.0f);
    DrawRect(FillColor, X + 2.0f, Y + 2.0f, (Width - 4.0f) * Ratio, 14.0f);
    DrawText(FString::Printf(TEXT("%s  %.0f / %.0f"), *Label, Current, Maximum),
        FLinearColor::White, X + 5.0f, Y + 1.0f, GEngine ? GEngine->GetSmallFont() : nullptr, 0.82f, false);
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
    UFont* Font = GEngine ? GEngine->GetMediumFont() : nullptr;
    UFont* SmallFont = GEngine ? GEngine->GetSmallFont() : nullptr;

    FString ClassName = TEXT("Humano");
    FLinearColor ResourceColor(0.12f, 0.34f, 0.78f, 1.0f);
    FString AbilityName = TEXT("DISPARO TÁTICO");
    switch (Player->GetCharacterClass())
    {
    case EVDWCharacterClass::Vampire:
        ClassName = TEXT("Vampiro");
        ResourceColor = FLinearColor(0.62f, 0.035f, 0.12f, 1.0f);
        AbilityName = TEXT("TOQUE PREDATÓRIO");
        break;
    case EVDWCharacterClass::Werewolf:
        ClassName = TEXT("Lobisomem");
        ResourceColor = FLinearColor(0.72f, 0.31f, 0.055f, 1.0f);
        AbilityName = TEXT("RUPTURA FERAL");
        break;
    default:
        break;
    }

    // Diablo-inspired lower action dock: health/resource anchors, skill slots and consumables.
    const float Margin = 22.0f;
    const float DockY = ScreenH - 132.0f;
    const float DockH = 108.0f;
    DrawRect(FLinearColor(0.012f, 0.009f, 0.014f, 0.94f), Margin, DockY, ScreenW - Margin * 2.0f, DockH);
    DrawRect(FLinearColor(0.42f, 0.17f, 0.12f, 0.98f), Margin, DockY, ScreenW - Margin * 2.0f, 2.0f);
    DrawRect(FLinearColor(0.10f, 0.075f, 0.065f, 0.9f), Margin + 8.0f, DockY + 8.0f, ScreenW - Margin * 2.0f - 16.0f, 1.0f);

    DrawText(FString::Printf(TEXT("VAMPIRE  |  SANTA BRUMA     %s  |  NÍVEL %d"),
        *ClassName, Player->GetLevel()),
        FLinearColor(0.92f, 0.76f, 0.52f, 1.0f), Margin + 16.0f, DockY + 10.0f, SmallFont, 0.88f, false);

    const float HealthX = Margin + 16.0f;
    const float SideW = FMath::Clamp(ScreenW * 0.19f, 190.0f, 270.0f);
    const float HealthY = DockY + 39.0f;
    DrawRect(FLinearColor(0.075f, 0.018f, 0.025f, 1.0f), HealthX, HealthY, SideW, 48.0f);
    DrawRect(FLinearColor(0.52f, 0.045f, 0.075f, 1.0f), HealthX, HealthY, 5.0f, 48.0f);
    DrawStatusBar(TEXT("VIDA"), Player->GetHealth(), Player->GetMaxHealth(),
        HealthX + 12.0f, HealthY + 8.0f, SideW - 24.0f, FLinearColor(0.72f, 0.055f, 0.09f, 1.0f));
    DrawText(FString::Printf(TEXT("4  POÇÃO  %d"), Player->GetHealthPotionCount()),
        FLinearColor(0.92f, 0.82f, 0.75f, 1.0f), HealthX + 12.0f, HealthY + 29.0f, SmallFont, 0.78f, false);

    const float ResourceX = ScreenW - Margin - 16.0f - SideW;
    DrawRect(FLinearColor(0.018f, 0.035f, 0.075f, 1.0f), ResourceX, HealthY, SideW, 48.0f);
    DrawRect(ResourceColor, ResourceX + SideW - 5.0f, HealthY, 5.0f, 48.0f);
    DrawStatusBar(Player->GetResourceName().ToString(), Player->GetResource(), Player->GetMaxResource(),
        ResourceX + 12.0f, HealthY + 8.0f, SideW - 24.0f, ResourceColor);
    DrawText(FString::Printf(TEXT("5  POÇÃO  %d"), Player->GetResourcePotionCount()),
        FLinearColor(0.82f, 0.88f, 1.0f, 1.0f), ResourceX + 12.0f, HealthY + 29.0f, SmallFont, 0.78f, false);

    const float SkillW = 48.0f;
    const float SkillGap = 9.0f;
    const float SkillCount = 4.0f;
    const float SkillsTotalW = SkillCount * SkillW + (SkillCount - 1.0f) * SkillGap;
    const float SkillsX = (ScreenW - SkillsTotalW) * 0.5f;
    const float SkillY = HealthY + 1.0f;
    const FLinearColor SlotFill(0.065f, 0.052f, 0.055f, 1.0f);
    const FLinearColor SlotEdge(0.48f, 0.34f, 0.22f, 1.0f);

    for (int32 Slot = 0; Slot < 4; ++Slot)
    {
        const float X = SkillsX + Slot * (SkillW + SkillGap);
        DrawRect(SlotFill, X, SkillY, SkillW, SkillW);
        DrawRect(SlotEdge, X, SkillY, SkillW, 2.0f);
        DrawRect(SlotEdge, X, SkillY + SkillW - 2.0f, SkillW, 2.0f);
        DrawRect(SlotEdge, X, SkillY, 2.0f, SkillW);
        DrawRect(SlotEdge, X + SkillW - 2.0f, SkillY, 2.0f, SkillW);
        const TCHAR* KeyLabel = Slot == 0 ? TEXT("F") : Slot == 1 ? TEXT("Q") : Slot == 2 ? TEXT("1") : TEXT("2");
        DrawText(KeyLabel, FLinearColor(0.95f, 0.83f, 0.63f, 1.0f),
            X + 5.0f, SkillY + 4.0f, SmallFont, 0.75f, false);
        DrawText(Slot == 1 ? TEXT("PODER") : Slot == 0 ? TEXT("GOLPE") : TEXT("ITEM"),
            FLinearColor(0.86f, 0.82f, 0.76f, 1.0f), X + 4.0f, SkillY + 29.0f, SmallFont, 0.55f, false);
    }
    DrawText(*AbilityName, FLinearColor(0.92f, 0.76f, 0.52f, 1.0f),
        SkillsX - 16.0f, SkillY + SkillW + 5.0f, SmallFont, 0.72f, false);

    // XP progression is anchored to the same lower HUD, not a floating top-left panel.
    const float XPX = Margin + 16.0f;
    const float XPY = DockY + DockH - 12.0f;
    const float XPW = ScreenW - Margin * 2.0f - 32.0f;
    DrawRect(FLinearColor(0.10f, 0.085f, 0.065f, 1.0f), XPX, XPY, XPW, 3.0f);
    DrawRect(FLinearColor(0.72f, 0.48f, 0.12f, 1.0f), XPX, XPY, XPW * FMath::Clamp(Player->GetExperience() / 100.0f, 0.0f, 1.0f), 3.0f);
    DrawText(FString::Printf(TEXT("XP %d / 100"), Player->GetExperience()),
        FLinearColor(0.83f, 0.76f, 0.62f, 1.0f), ScreenW * 0.5f - 32.0f, DockY + DockH - 27.0f, SmallFont, 0.65f, false);

    if (Player->GetCameraMode() == EVDWCameraMode::FirstPerson)
    {
        const float CenterX = ScreenW * 0.5f;
        const float CenterY = ScreenH * 0.5f;
        const FLinearColor ReticleColor(0.96f, 0.82f, 0.72f, 0.92f);
        DrawRect(ReticleColor, CenterX - 1.0f, CenterY - 10.0f, 2.0f, 7.0f);
        DrawRect(ReticleColor, CenterX - 1.0f, CenterY + 3.0f, 2.0f, 7.0f);
        DrawRect(ReticleColor, CenterX - 10.0f, CenterY - 1.0f, 7.0f, 2.0f);
        DrawRect(ReticleColor, CenterX + 3.0f, CenterY - 1.0f, 7.0f, 2.0f);
        DrawText(TEXT("1ª PESSOA / FPS  |  MOUSE: OLHAR    CLIQUE: GOLPE    Q/DIR: PODER    V: ISOMÉTRICA"),
            FLinearColor(0.94f, 0.88f, 0.75f, 1.0f), ScreenW * 0.5f - 180.0f, 28.0f, SmallFont, 0.78f, false);
    }
    else
    {
        DrawText(TEXT("ARPG  |  CLIQUE: MOVER / ATACAR    Q/DIR: PODER    V: PRIMEIRA PESSOA"),
            FLinearColor(0.94f, 0.88f, 0.75f, 1.0f), ScreenW * 0.5f - 180.0f, 28.0f, SmallFont, 0.78f, false);
    }

    // Objective and compact enemy radar remain at the top-right in both camera modes.
    DrawRect(FLinearColor(0.02f, 0.015f, 0.02f, 0.82f), ScreenW - 290.0f, 178.0f, 266.0f, 82.0f);
    DrawText(TEXT("OBJETIVO"), FLinearColor(0.92f, 0.76f, 0.52f, 1.0f),
        ScreenW - 276.0f, 188.0f, Font, 0.85f, false);
    DrawText(TEXT("Elimine as aberrações"), FLinearColor::White,
        ScreenW - 276.0f, 216.0f, SmallFont, 0.95f, false);
    DrawText(TEXT("e sobreviva ao cemitério."), FLinearColor::White,
        ScreenW - 276.0f, 236.0f, SmallFont, 0.95f, false);

    const float RadarSize = 142.0f;
    const float RadarX = ScreenW - RadarSize - 24.0f;
    const float RadarY = 24.0f;
    const float RadarCenterX = RadarX + RadarSize * 0.5f;
    const float RadarCenterY = RadarY + RadarSize * 0.5f;
    DrawRect(FLinearColor(0.015f, 0.018f, 0.025f, 0.88f), RadarX, RadarY, RadarSize, RadarSize);
    DrawRect(FLinearColor(0.40f, 0.25f, 0.15f, 0.95f), RadarX, RadarY, RadarSize, 2.0f);
    DrawRect(FLinearColor(0.23f, 0.20f, 0.17f, 0.70f), RadarCenterX - 1.0f, RadarY + 13.0f, 2.0f, RadarSize - 26.0f);
    DrawRect(FLinearColor(0.23f, 0.20f, 0.17f, 0.70f), RadarX + 13.0f, RadarCenterY - 1.0f, RadarSize - 26.0f, 2.0f);
    DrawText(TEXT("N"), FLinearColor(0.92f, 0.76f, 0.52f, 1.0f),
        RadarCenterX - 4.0f, RadarY + 3.0f, SmallFont, 0.75f, false);
    DrawRect(FLinearColor(0.95f, 0.76f, 0.42f, 1.0f), RadarCenterX - 4.0f, RadarCenterY - 4.0f, 8.0f, 8.0f);

    TArray<AActor*> RadarActors;
    UGameplayStatics::GetAllActorsOfClass(GetWorld(), AVDWEnemyCharacter::StaticClass(), RadarActors);
    for (AActor* Actor : RadarActors)
    {
        const AVDWEnemyCharacter* Enemy = Cast<AVDWEnemyCharacter>(Actor);
        if (!IsValid(Enemy) || Enemy->IsDead())
        {
            continue;
        }
        const FVector Relative = Enemy->GetActorLocation() - Player->GetActorLocation();
        if (FMath::Abs(Relative.X) > 1900.0f || FMath::Abs(Relative.Y) > 1900.0f)
        {
            continue;
        }
        const float DotX = RadarCenterX + Relative.Y * 0.030f;
        const float DotY = RadarCenterY - Relative.X * 0.030f;
        DrawRect(FLinearColor(0.86f, 0.08f, 0.10f, 1.0f), DotX - 3.0f, DotY - 3.0f, 6.0f, 6.0f);
    }

    if (AVDWEnemyCharacter* Target = Player->GetCommandTarget())
    {
        DrawRect(FLinearColor(0.02f, 0.015f, 0.02f, 0.9f), ScreenW - 290.0f, 272.0f, 266.0f, 46.0f);
        const float Ratio = Target->GetMaxHealth() > 0.0f
            ? FMath::Clamp(Target->GetHealth() / Target->GetMaxHealth(), 0.0f, 1.0f) : 0.0f;
        DrawRect(FLinearColor(0.15f, 0.02f, 0.03f, 1.0f), ScreenW - 278.0f, 298.0f, 242.0f, 10.0f);
        DrawRect(FLinearColor(0.7f, 0.06f, 0.08f, 1.0f), ScreenW - 278.0f, 298.0f, 242.0f * Ratio, 10.0f);
        DrawText(TEXT("ABERRAÇÃO"), FLinearColor::White,
            ScreenW - 278.0f, 278.0f, SmallFont, 0.9f, false);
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
