#include "VDWEnemyCharacter.h"

#include "VDWCharacter.h"
#include "VDWWorldPickup.h"
#include "Components/StaticMeshComponent.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "GameFramework/DamageType.h"
#include "Kismet/GameplayStatics.h"
#include "Materials/MaterialInstanceDynamic.h"
#include "UObject/ConstructorHelpers.h"

AVDWEnemyCharacter::AVDWEnemyCharacter()
{
    PrimaryActorTick.bCanEverTick = true;
    PrimaryActorTick.TickInterval = 0.1f;

    GetCharacterMovement()->bOrientRotationToMovement = true;
    GetCharacterMovement()->RotationRate = FRotator(0.0f, 420.0f, 0.0f);
    GetCharacterMovement()->MaxWalkSpeed = ChaseSpeed;
    GetCharacterMovement()->BrakingDecelerationWalking = 1200.0f;

    static ConstructorHelpers::FObjectFinder<UStaticMesh> BodyMeshAsset(TEXT("/Engine/BasicShapes/Cylinder.Cylinder"));
    static ConstructorHelpers::FObjectFinder<UStaticMesh> HeadMeshAsset(TEXT("/Engine/BasicShapes/Sphere.Sphere"));
    static ConstructorHelpers::FObjectFinder<UMaterialInterface> ShapeMaterial(TEXT("/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial"));

    BodyVisual = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("EnemyBodyVisual"));
    BodyVisual->SetupAttachment(GetRootComponent());
    BodyVisual->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    BodyVisual->SetCanEverAffectNavigation(false);
    if (BodyMeshAsset.Succeeded())
    {
        BodyVisual->SetStaticMesh(BodyMeshAsset.Object);
        BodyVisual->SetRelativeLocation(FVector(0.0f, 0.0f, -12.0f));
        BodyVisual->SetRelativeScale3D(FVector(0.65f, 0.65f, 0.95f));
    }

    HeadVisual = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("EnemyHeadVisual"));
    HeadVisual->SetupAttachment(GetRootComponent());
    HeadVisual->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    HeadVisual->SetCanEverAffectNavigation(false);
    if (HeadMeshAsset.Succeeded())
    {
        HeadVisual->SetStaticMesh(HeadMeshAsset.Object);
        HeadVisual->SetRelativeLocation(FVector(0.0f, 0.0f, 62.0f));
        HeadVisual->SetRelativeScale3D(FVector(0.48f, 0.48f, 0.48f));
    }

    if (ShapeMaterial.Succeeded())
    {
        BodyVisual->SetMaterial(0, ShapeMaterial.Object);
        HeadVisual->SetMaterial(0, ShapeMaterial.Object);
    }
}

void AVDWEnemyCharacter::BeginPlay()
{
    Super::BeginPlay();
    Health = MaxHealth;
    GetCharacterMovement()->MaxWalkSpeed = ChaseSpeed;

    if (UMaterialInstanceDynamic* Material = BodyVisual->CreateAndSetMaterialInstanceDynamic(0))
    {
        Material->SetVectorParameterValue(TEXT("Color"), FLinearColor(0.26f, 0.035f, 0.045f, 1.0f));
    }
    if (UMaterialInstanceDynamic* Material = HeadVisual->CreateAndSetMaterialInstanceDynamic(0))
    {
        Material->SetVectorParameterValue(TEXT("Color"), FLinearColor(0.12f, 0.075f, 0.065f, 1.0f));
    }

    BP_OnEnemyHealthChanged(Health, MaxHealth);
}

void AVDWEnemyCharacter::Tick(float DeltaSeconds)
{
    Super::Tick(DeltaSeconds);

    if (bIsDead)
    {
        return;
    }

    AttackCooldownRemaining = FMath::Max(0.0f, AttackCooldownRemaining - DeltaSeconds);

    AVDWCharacter* Player = TargetPlayer.Get();
    if (!IsValid(Player) || !Player->IsAlive())
    {
        Player = Cast<AVDWCharacter>(UGameplayStatics::GetPlayerCharacter(this, 0));
        TargetPlayer = Player;
    }

    if (!IsValid(Player) || !Player->IsAlive())
    {
        return;
    }

    const FVector ToPlayer = Player->GetActorLocation() - GetActorLocation();
    const FVector PlanarDirection(ToPlayer.X, ToPlayer.Y, 0.0f);
    const float Distance = PlanarDirection.Size();

    if (Distance <= AttackRange)
    {
        if (AttackCooldownRemaining <= 0.0f)
        {
            UGameplayStatics::ApplyDamage(Player, AttackDamage, GetController(), this, UDamageType::StaticClass());
            AttackCooldownRemaining = AttackCooldown;
        }
        return;
    }

    if (!PlanarDirection.IsNearlyZero())
    {
        AddMovementInput(PlanarDirection.GetSafeNormal(), 1.0f);
    }
}

float AVDWEnemyCharacter::TakeDamage(float DamageAmount, const FDamageEvent& DamageEvent,
    AController* EventInstigator, AActor* DamageCauser)
{
    if (bIsDead || !FMath::IsFinite(DamageAmount) || DamageAmount <= 0.0f)
    {
        return 0.0f;
    }

    const float AppliedDamage = FMath::Min(Health, DamageAmount);
    Health = FMath::Max(0.0f, Health - AppliedDamage);
    BP_OnEnemyHealthChanged(Health, MaxHealth);

    if (Health <= 0.0f)
    {
        bIsDead = true;
        GetCharacterMovement()->DisableMovement();
        SetActorEnableCollision(false);
        BP_OnEnemyDied();

        AVDWCharacter* Killer = Cast<AVDWCharacter>(DamageCauser);
        if (!IsValid(Killer) && IsValid(EventInstigator))
        {
            Killer = Cast<AVDWCharacter>(EventInstigator->GetPawn());
        }

        if (IsValid(Killer))
        {
            Killer->GainExperience(ExperienceReward);
        }

        if (GetWorld() && FMath::FRand() <= 0.65f)
        {
            const EVDWPickupType DropType = FMath::RandBool()
                ? EVDWPickupType::HealthPotion : EVDWPickupType::ResourcePotion;
            AVDWWorldPickup* Pickup = GetWorld()->SpawnActor<AVDWWorldPickup>(
                AVDWWorldPickup::StaticClass(),
                GetActorLocation() + FVector(0.0f, 0.0f, 35.0f),
                FRotator::ZeroRotator);
            if (Pickup)
            {
                Pickup->SetPickupType(DropType);
            }
        }

        SetLifeSpan(2.0f);
    }

    return AppliedDamage;
}
