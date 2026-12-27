#include "VDWEnemyCharacter.h"

#include "VDWCharacter.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Kismet/GameplayStatics.h"

AVDWEnemyCharacter::AVDWEnemyCharacter()
{
    PrimaryActorTick.bCanEverTick = true;
    PrimaryActorTick.TickInterval = 0.1f;

    GetCharacterMovement()->bOrientRotationToMovement = true;
    GetCharacterMovement()->RotationRate = FRotator(0.0f, 420.0f, 0.0f);
    GetCharacterMovement()->MaxWalkSpeed = ChaseSpeed;
    GetCharacterMovement()->BrakingDecelerationWalking = 1200.0f;
}

void AVDWEnemyCharacter::BeginPlay()
{
    Super::BeginPlay();
    Health = MaxHealth;
    GetCharacterMovement()->MaxWalkSpeed = ChaseSpeed;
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
    Health = FMath::Max(0.0f, Health - DamageAmount);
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
    }

    return AppliedDamage;
}
