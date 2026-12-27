#include "VDWGameMode.h"

#include "VDWCharacter.h"
#include "Engine/DirectionalLight.h"
#include "Engine/SkyAtmosphere.h"
#include "Engine/SkyLight.h"
#include "Kismet/GameplayStatics.h"
#include "Components/DirectionalLightComponent.h"
#include "Components/SkyLightComponent.h"

AVDWGameMode::AVDWGameMode()
{
    DefaultPawnClass = AVDWCharacter::StaticClass();
}

void AVDWGameMode::BeginPlay()
{
    Super::BeginPlay();
    SpawnDynamicHDRSky();
}

void AVDWGameMode::SpawnDynamicHDRSky()
{
    UWorld* World = GetWorld();
    if (!World)
    {
        return;
    }

    // Complete only missing parts: custom levels may already contain some sky actors.
    if (!UGameplayStatics::GetActorOfClass(World, ASkyAtmosphere::StaticClass()))
    {
        World->SpawnActor<ASkyAtmosphere>(
            ASkyAtmosphere::StaticClass(),
            FVector::ZeroVector,
            FRotator::ZeroRotator
        );
    }

    if (!UGameplayStatics::GetActorOfClass(World, ADirectionalLight::StaticClass()))
    {
        ADirectionalLight* Sun = World->SpawnActor<ADirectionalLight>(
            ADirectionalLight::StaticClass(),
            FVector::ZeroVector,
            FRotator(-35.0f, -25.0f, 0.0f)
        );

        if (Sun)
        {
            UDirectionalLightComponent* SunComponent = Sun->GetLightComponent();
            SunComponent->SetMobility(EComponentMobility::Movable);
            SunComponent->bAtmosphereSunLight = true;
            SunComponent->AtmosphereSunLightIndex = 0;
            SunComponent->SetIntensity(100000.0f);
            SunComponent->SetUseTemperature(true);
            SunComponent->SetTemperature(5500.0f);
        }
    }

    if (!UGameplayStatics::GetActorOfClass(World, ASkyLight::StaticClass()))
    {
        ASkyLight* Sky = World->SpawnActor<ASkyLight>(
            ASkyLight::StaticClass(),
            FVector::ZeroVector,
            FRotator::ZeroRotator
        );

        if (Sky)
        {
            USkyLightComponent* SkyComponent = Sky->GetLightComponent();
            SkyComponent->SetMobility(EComponentMobility::Movable);
            SkyComponent->SourceType = ESkyLightSourceType::SLS_CapturedScene;
            SkyComponent->bRealTimeCapture = true;
            SkyComponent->SetIntensity(1.0f);
            SkyComponent->RecaptureSky();
        }
    }
}
