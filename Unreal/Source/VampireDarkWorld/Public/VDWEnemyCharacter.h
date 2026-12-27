#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "VDWEnemyCharacter.generated.h"

class UStaticMeshComponent;

UCLASS(Blueprintable)
class VAMPIREDARKWORLD_API AVDWEnemyCharacter : public ACharacter
{
    GENERATED_BODY()

public:
    AVDWEnemyCharacter();

    virtual void Tick(float DeltaSeconds) override;
    virtual float TakeDamage(float DamageAmount, const FDamageEvent& DamageEvent,
        AController* EventInstigator, AActor* DamageCauser) override;

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Enemy")
    bool IsDead() const { return bIsDead; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Enemy")
    float GetHealth() const { return Health; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Enemy")
    float GetMaxHealth() const { return MaxHealth; }

protected:
    virtual void BeginPlay() override;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (ClampMin = "1.0"))
    float MaxHealth = 90.0f;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (ClampMin = "0.0"))
    float ChaseSpeed = 270.0f;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (ClampMin = "1.0"))
    float AttackRange = 175.0f;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (ClampMin = "0.0"))
    float AttackDamage = 9.0f;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (ClampMin = "0.1"))
    float AttackCooldown = 1.35f;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (ClampMin = "0"))
    int32 ExperienceReward = 25;

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Enemy")
    void BP_OnEnemyHealthChanged(float Current, float Maximum);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Enemy")
    void BP_OnEnemyDied();

private:
    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (AllowPrivateAccess = "true"))
    float Health = 90.0f;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Enemy", meta = (AllowPrivateAccess = "true"))
    bool bIsDead = false;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Enemy")
    TObjectPtr<UStaticMeshComponent> BodyVisual;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Enemy")
    TObjectPtr<UStaticMeshComponent> HeadVisual;

    float AttackCooldownRemaining = 0.0f;
    TWeakObjectPtr<class AVDWCharacter> TargetPlayer;
};
