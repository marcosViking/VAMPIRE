#include "VDWWorldPickup.h"

#include "VDWCharacter.h"
#include "Components/SphereComponent.h"
#include "Components/StaticMeshComponent.h"
#include "Materials/MaterialInstanceDynamic.h"
#include "UObject/ConstructorHelpers.h"

AVDWWorldPickup::AVDWWorldPickup()
{
    PrimaryActorTick.bCanEverTick = false;

    PickupCollision = CreateDefaultSubobject<USphereComponent>(TEXT("PickupCollision"));
    SetRootComponent(PickupCollision);
    PickupCollision->InitSphereRadius(74.0f);
    PickupCollision->SetCollisionEnabled(ECollisionEnabled::QueryOnly);
    PickupCollision->SetCollisionObjectType(ECC_WorldDynamic);
    PickupCollision->SetCollisionResponseToAllChannels(ECR_Ignore);
    PickupCollision->SetCollisionResponseToChannel(ECC_Pawn, ECR_Overlap);
    PickupCollision->SetGenerateOverlapEvents(true);

    PickupVisual = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("PickupVisual"));
    PickupVisual->SetupAttachment(PickupCollision);
    PickupVisual->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    PickupVisual->SetCanEverAffectNavigation(false);

    static ConstructorHelpers::FObjectFinder<UStaticMesh> FlaskMesh(TEXT("/Engine/BasicShapes/Cylinder.Cylinder"));
    static ConstructorHelpers::FObjectFinder<UMaterialInterface> ShapeMaterial(TEXT("/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial"));
    if (FlaskMesh.Succeeded())
    {
        PickupVisual->SetStaticMesh(FlaskMesh.Object);
        PickupVisual->SetRelativeScale3D(FVector(0.30f, 0.30f, 0.55f));
    }
    if (ShapeMaterial.Succeeded())
    {
        PickupVisual->SetMaterial(0, ShapeMaterial.Object);
    }
}

void AVDWWorldPickup::BeginPlay()
{
    Super::BeginPlay();
    PickupCollision->OnComponentBeginOverlap.AddDynamic(this, &AVDWWorldPickup::HandleOverlap);

    RefreshPickupVisual();
    SetLifeSpan(45.0f);
}

void AVDWWorldPickup::SetPickupType(EVDWPickupType NewType)
{
    PickupType = NewType;
    RefreshPickupVisual();
}

void AVDWWorldPickup::RefreshPickupVisual()
{
    const FLinearColor Tint = PickupType == EVDWPickupType::HealthPotion
        ? FLinearColor(0.75f, 0.05f, 0.08f, 1.0f)
        : FLinearColor(0.06f, 0.28f, 0.85f, 1.0f);
    if (UMaterialInstanceDynamic* Material = PickupVisual->CreateAndSetMaterialInstanceDynamic(0))
    {
        Material->SetVectorParameterValue(TEXT("Color"), Tint);
    }
}

void AVDWWorldPickup::HandleOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor,
    UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep,
    const FHitResult& SweepResult)
{
    AVDWCharacter* Player = Cast<AVDWCharacter>(OtherActor);
    if (!IsValid(Player) || !Player->IsAlive())
    {
        return;
    }

    if (PickupType == EVDWPickupType::HealthPotion)
    {
        Player->AddHealthPotion();
    }
    else
    {
        Player->AddResourcePotion();
    }

    Destroy();
}
