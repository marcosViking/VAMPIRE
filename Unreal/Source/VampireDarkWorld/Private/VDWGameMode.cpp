#include "VDWGameMode.h"

#include "VDWCharacter.h"
#include "VDWEnemyCharacter.h"
#include "VDWHUD.h"
#include "VDWWorldPickup.h"
#include "Engine/DirectionalLight.h"
#include "Engine/ExponentialHeightFog.h"
#include "Engine/PointLight.h"
#include "Engine/SkyAtmosphere.h"
#include "Engine/SkyLight.h"
#include "Engine/StaticMeshActor.h"
#include "Engine/World.h"
#include "Engine/StaticMesh.h"
#include "Components/DirectionalLightComponent.h"
#include "Components/ExponentialHeightFogComponent.h"
#include "Components/PointLightComponent.h"
#include "Components/SkyLightComponent.h"
#include "Components/StaticMeshComponent.h"
#include "GameFramework/PlayerStart.h"
#include "Kismet/GameplayStatics.h"
#include "Materials/MaterialInstanceDynamic.h"
#include "UObject/UObjectGlobals.h"

namespace
{
    void SpawnBlock(UWorld* World, UStaticMesh* Mesh, const FVector& Location,
        const FVector& Scale, const FLinearColor& Tint, bool bCollidable = true,
        const FRotator& Rotation = FRotator::ZeroRotator)
    {
        if (!World || !Mesh)
        {
            return;
        }

        const FTransform Transform(Rotation, Location, Scale);
        AStaticMeshActor* Actor = World->SpawnActor<AStaticMeshActor>(
            AStaticMeshActor::StaticClass(), Transform);
        if (!Actor)
        {
            return;
        }

        UStaticMeshComponent* Component = Actor->GetStaticMeshComponent();
        Component->SetStaticMesh(Mesh);
        Component->SetMobility(EComponentMobility::Static);
        Component->SetCollisionEnabled(bCollidable ? ECollisionEnabled::QueryAndPhysics : ECollisionEnabled::NoCollision);
        Component->SetCanEverAffectNavigation(bCollidable);
        if (UMaterialInterface* BaseMaterial = LoadObject<UMaterialInterface>(
            nullptr, TEXT("/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial")))
        {
            Component->SetMaterial(0, BaseMaterial);
            if (UMaterialInstanceDynamic* DynamicMaterial = Component->CreateAndSetMaterialInstanceDynamic(0))
            {
                DynamicMaterial->SetVectorParameterValue(TEXT("Color"), Tint);
            }
        }
    }

    void SpawnTorch(UWorld* World, const FVector& Location)
    {
        if (!World)
        {
            return;
        }

        APointLight* Light = World->SpawnActor<APointLight>(
            APointLight::StaticClass(), Location, FRotator::ZeroRotator);
        if (Light)
        {
            UPointLightComponent* Component = Light->GetLightComponent();
            Component->SetMobility(EComponentMobility::Movable);
            Component->SetLightColor(FLinearColor(1.0f, 0.28f, 0.08f));
            Component->SetIntensity(2600.0f);
            Component->SetAttenuationRadius(1050.0f);
            Component->SetVolumetricScatteringIntensity(1.8f);
        }
    }
}

AVDWGameMode::AVDWGameMode()
{
    DefaultPawnClass = AVDWCharacter::StaticClass();
    HUDClass = AVDWHUD::StaticClass();
}

void AVDWGameMode::InitGame(const FString& MapName, const FString& Options, FString& ErrorMessage)
{
    Super::InitGame(MapName, Options, ErrorMessage);
    BuildPrototypeArena();
}

void AVDWGameMode::BeginPlay()
{
    Super::BeginPlay();
    SpawnDynamicHDRSky();
}

void AVDWGameMode::BuildPrototypeArena()
{
    UWorld* World = GetWorld();
    if (!World)
    {
        return;
    }

    // This GameMode is the playable prototype bootstrap. Replace it with a level-specific
    // GameMode when the authored campaign maps are introduced.
    TArray<AActor*> ExistingStarts;
    UGameplayStatics::GetAllActorsOfClass(World, APlayerStart::StaticClass(), ExistingStarts);
    for (AActor* ExistingStart : ExistingStarts)
    {
        if (IsValid(ExistingStart))
        {
            ExistingStart->Destroy();
        }
    }

    UStaticMesh* Cube = LoadObject<UStaticMesh>(nullptr, TEXT("/Engine/BasicShapes/Cube.Cube"));
    UStaticMesh* Cylinder = LoadObject<UStaticMesh>(nullptr, TEXT("/Engine/BasicShapes/Cylinder.Cylinder"));
    UStaticMesh* Sphere = LoadObject<UStaticMesh>(nullptr, TEXT("/Engine/BasicShapes/Sphere.Sphere"));
    if (!Cube)
    {
        return;
    }

    // Runtime blockout: open combat space, gothic perimeter walls and boundary columns.
    SpawnBlock(World, Cube, FVector(0.0f, 0.0f, -55.0f), FVector(55.0f, 55.0f, 1.1f),
        FLinearColor(0.075f, 0.065f, 0.07f, 1.0f));
    SpawnBlock(World, Cube, FVector(0.0f, 2750.0f, 280.0f), FVector(56.0f, 2.0f, 5.6f),
        FLinearColor(0.09f, 0.075f, 0.08f, 1.0f));
    SpawnBlock(World, Cube, FVector(0.0f, -2750.0f, 280.0f), FVector(56.0f, 2.0f, 5.6f),
        FLinearColor(0.09f, 0.075f, 0.08f, 1.0f));
    SpawnBlock(World, Cube, FVector(2750.0f, 0.0f, 280.0f), FVector(2.0f, 56.0f, 5.6f),
        FLinearColor(0.09f, 0.075f, 0.08f, 1.0f));
    SpawnBlock(World, Cube, FVector(-2750.0f, 0.0f, 280.0f), FVector(2.0f, 56.0f, 5.6f),
        FLinearColor(0.09f, 0.075f, 0.08f, 1.0f));

    if (Cylinder)
    {
        for (const FVector& P : {
            FVector(-2250.0f, -2150.0f, 260.0f), FVector(-2250.0f, 2150.0f, 260.0f),
            FVector(2250.0f, -2150.0f, 260.0f), FVector(2250.0f, 2150.0f, 260.0f)
        })
        {
            SpawnBlock(World, Cylinder, P, FVector(1.25f, 1.25f, 5.2f),
                FLinearColor(0.12f, 0.08f, 0.07f, 1.0f));
        }
    }

    // Gothic cathedral gate: dark stone piers, high lintel and a crimson rose-window.
    SpawnBlock(World, Cube, FVector(2200.0f, -1120.0f, 650.0f), FVector(2.4f, 2.2f, 13.0f),
        FLinearColor(0.075f, 0.062f, 0.065f, 1.0f));
    SpawnBlock(World, Cube, FVector(2200.0f, 1120.0f, 650.0f), FVector(2.4f, 2.2f, 13.0f),
        FLinearColor(0.075f, 0.062f, 0.065f, 1.0f));
    SpawnBlock(World, Cube, FVector(2200.0f, 0.0f, 1370.0f), FVector(2.5f, 15.0f, 1.4f),
        FLinearColor(0.11f, 0.075f, 0.07f, 1.0f));
    SpawnBlock(World, Cube, FVector(2150.0f, 0.0f, 1020.0f), FVector(0.20f, 4.8f, 2.8f),
        FLinearColor(0.62f, 0.025f, 0.045f, 1.0f), false);
    SpawnBlock(World, Cube, FVector(2235.0f, -1520.0f, 880.0f), FVector(3.0f, 2.6f, 9.0f),
        FLinearColor(0.055f, 0.047f, 0.055f, 1.0f));
    SpawnBlock(World, Cube, FVector(2235.0f, 1520.0f, 880.0f), FVector(3.0f, 2.6f, 9.0f),
        FLinearColor(0.055f, 0.047f, 0.055f, 1.0f));
    SpawnBlock(World, Cube, FVector(2175.0f, -1120.0f, 1490.0f), FVector(2.6f, 1.5f, 4.0f),
        FLinearColor(0.08f, 0.06f, 0.065f, 1.0f), true, FRotator(0.0f, 0.0f, 28.0f));
    SpawnBlock(World, Cube, FVector(2175.0f, 1120.0f, 1490.0f), FVector(2.6f, 1.5f, 4.0f),
        FLinearColor(0.08f, 0.06f, 0.065f, 1.0f), true, FRotator(0.0f, 0.0f, -28.0f));

    // Moon disc in the forward skyline gives the first-person view a readable night focal point.
    if (Sphere)
    {
        SpawnBlock(World, Sphere, FVector(3000.0f, -850.0f, 1450.0f), FVector(26.0f, 26.0f, 26.0f),
            FLinearColor(0.48f, 0.60f, 0.78f, 1.0f), false);
    }

    APointLight* MoonDiscGlow = World->SpawnActor<APointLight>(
        APointLight::StaticClass(), FVector(2970.0f, -850.0f, 1450.0f), FRotator::ZeroRotator);
    if (MoonDiscGlow)
    {
        UPointLightComponent* Glow = MoonDiscGlow->GetLightComponent();
        Glow->SetMobility(EComponentMobility::Movable);
        Glow->SetLightColor(FLinearColor(0.48f, 0.62f, 0.88f));
        Glow->SetIntensity(14500.0f);
        Glow->SetAttenuationRadius(2400.0f);
        Glow->SetCastShadows(false);
    }

    // Dark blue patches break up the floor and catch the warm torch palette as puddle-like marks.
    for (const FVector& Puddle : {
        FVector(520.0f, -260.0f, 1.0f), FVector(980.0f, 420.0f, 1.1f),
        FVector(1480.0f, -620.0f, 1.0f), FVector(-430.0f, 760.0f, 1.0f),
        FVector(1820.0f, 260.0f, 1.0f), FVector(-1050.0f, -880.0f, 1.0f)
    })
    {
        SpawnBlock(World, Cube, Puddle, FVector(1.8f, 1.05f, 0.006f),
            FLinearColor(0.035f, 0.055f, 0.075f, 1.0f), false);
    }

    APlayerStart* Start = World->SpawnActor<APlayerStart>(
        APlayerStart::StaticClass(), FVector(0.0f, 0.0f, 98.0f), FRotator(0.0f, 0.0f, 0.0f));

    SpawnTorch(World, FVector(-1950.0f, -1300.0f, 220.0f));
    SpawnTorch(World, FVector(1950.0f, -1300.0f, 220.0f));
    SpawnTorch(World, FVector(-1950.0f, 1300.0f, 220.0f));
    SpawnTorch(World, FVector(1950.0f, 1300.0f, 220.0f));
    SpawnTorch(World, FVector(1750.0f, -1080.0f, 310.0f));
    SpawnTorch(World, FVector(1750.0f, 1080.0f, 310.0f));
    SpawnTorch(World, FVector(2280.0f, -820.0f, 320.0f));
    SpawnTorch(World, FVector(2280.0f, 820.0f, 320.0f));

    APointLight* CathedralGlow = World->SpawnActor<APointLight>(
        APointLight::StaticClass(), FVector(2050.0f, 0.0f, 980.0f), FRotator::ZeroRotator);
    if (CathedralGlow)
    {
        UPointLightComponent* Glow = CathedralGlow->GetLightComponent();
        Glow->SetMobility(EComponentMobility::Movable);
        Glow->SetLightColor(FLinearColor(0.82f, 0.025f, 0.045f));
        Glow->SetIntensity(5200.0f);
        Glow->SetAttenuationRadius(2100.0f);
        Glow->SetCastShadows(false);
        Glow->SetVolumetricScatteringIntensity(2.2f);
    }

    APointLight* MoonFill = World->SpawnActor<APointLight>(
        APointLight::StaticClass(), FVector(0.0f, 0.0f, 1850.0f), FRotator::ZeroRotator);
    if (MoonFill)
    {
        UPointLightComponent* Fill = MoonFill->GetLightComponent();
        Fill->SetMobility(EComponentMobility::Movable);
        Fill->SetLightColor(FLinearColor(0.17f, 0.25f, 0.48f));
        Fill->SetIntensity(3200.0f);
        Fill->SetAttenuationRadius(4200.0f);
        Fill->SetCastShadows(false);
        Fill->SetVolumetricScatteringIntensity(0.8f);
    }

    World->SpawnActor<AVDWEnemyCharacter>(AVDWEnemyCharacter::StaticClass(),
        FVector(-850.0f, -520.0f, 100.0f), FRotator::ZeroRotator);
    World->SpawnActor<AVDWEnemyCharacter>(AVDWEnemyCharacter::StaticClass(),
        FVector(1120.0f, 0.0f, 100.0f), FRotator(0.0f, 180.0f, 0.0f));
    World->SpawnActor<AVDWEnemyCharacter>(AVDWEnemyCharacter::StaticClass(),
        FVector(850.0f, -520.0f, 100.0f), FRotator::ZeroRotator);
    World->SpawnActor<AVDWEnemyCharacter>(AVDWEnemyCharacter::StaticClass(),
        FVector(-850.0f, 520.0f, 100.0f), FRotator::ZeroRotator);
    World->SpawnActor<AVDWEnemyCharacter>(AVDWEnemyCharacter::StaticClass(),
        FVector(850.0f, 520.0f, 100.0f), FRotator::ZeroRotator);

    AVDWWorldPickup* HealthPickup = World->SpawnActor<AVDWWorldPickup>(
        AVDWWorldPickup::StaticClass(), FVector(-240.0f, -160.0f, 80.0f), FRotator::ZeroRotator);
    if (HealthPickup)
    {
        HealthPickup->PickupType = EVDWPickupType::HealthPotion;
    }

    AVDWWorldPickup* ResourcePickup = World->SpawnActor<AVDWWorldPickup>(
        AVDWWorldPickup::StaticClass(), FVector(240.0f, -160.0f, 80.0f), FRotator::ZeroRotator);
    if (ResourcePickup)
    {
        ResourcePickup->PickupType = EVDWPickupType::ResourcePotion;
    }
}

void AVDWGameMode::SpawnDynamicHDRSky()
{
    UWorld* World = GetWorld();
    if (!World)
    {
        return;
    }

    if (!UGameplayStatics::GetActorOfClass(World, ASkyAtmosphere::StaticClass()))
    {
        World->SpawnActor<ASkyAtmosphere>(ASkyAtmosphere::StaticClass(),
            FVector::ZeroVector, FRotator::ZeroRotator);
    }

    ADirectionalLight* Sun = Cast<ADirectionalLight>(
        UGameplayStatics::GetActorOfClass(World, ADirectionalLight::StaticClass()));
    if (!Sun)
    {
        Sun = World->SpawnActor<ADirectionalLight>(ADirectionalLight::StaticClass(),
            FVector::ZeroVector, FRotator(-8.0f, -35.0f, 0.0f));
    }

    if (Sun)
    {
        UDirectionalLightComponent* Component = Sun->GetLightComponent();
        Component->SetMobility(EComponentMobility::Movable);
        Component->bAtmosphereSunLight = true;
        Component->AtmosphereSunLightIndex = 0;
        Component->SetIntensity(18000.0f);
        Component->SetUseTemperature(true);
        Component->SetTemperature(3900.0f);
    }

    ASkyLight* Sky = Cast<ASkyLight>(
        UGameplayStatics::GetActorOfClass(World, ASkyLight::StaticClass()));
    if (!Sky)
    {
        Sky = World->SpawnActor<ASkyLight>(ASkyLight::StaticClass(),
            FVector::ZeroVector, FRotator::ZeroRotator);
    }

    if (Sky)
    {
        USkyLightComponent* Component = Sky->GetLightComponent();
        Component->SetMobility(EComponentMobility::Movable);
        Component->SourceType = ESkyLightSourceType::SLS_CapturedScene;
        Component->bRealTimeCapture = true;
        Component->SetIntensity(0.8f);
        Component->RecaptureSky();
    }

    if (!UGameplayStatics::GetActorOfClass(World, AExponentialHeightFog::StaticClass()))
    {
        AExponentialHeightFog* Fog = World->SpawnActor<AExponentialHeightFog>(
            AExponentialHeightFog::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator);
        if (Fog)
        {
            Fog->GetComponent()->SetFogDensity(0.012f);
            Fog->GetComponent()->SetFogInscatteringColor(FLinearColor(0.16f, 0.12f, 0.18f));
            Fog->GetComponent()->SetVolumetricFog(true);
        }
    }
}
