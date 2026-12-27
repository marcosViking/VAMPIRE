#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "VDWCharacter.generated.h"

class UCameraComponent;
class USpringArmComponent;
class USceneComponent;
class AVDWEnemyCharacter;
class UStaticMeshComponent;
class UPointLightComponent;

UENUM(BlueprintType)
enum class EVDWCameraMode : uint8
{
    Isometric UMETA(DisplayName = "Isometric"),
    FirstPerson UMETA(DisplayName = "First Person")
};

UENUM(BlueprintType)
enum class EVDWCharacterClass : uint8
{
    Human UMETA(DisplayName = "Human"),
    Vampire UMETA(DisplayName = "Vampire"),
    Werewolf UMETA(DisplayName = "Werewolf")
};

/** One authoritative player character with two presentation cameras. */
UCLASS(Blueprintable)
class VAMPIREDARKWORLD_API AVDWCharacter : public ACharacter
{
    GENERATED_BODY()

public:
    AVDWCharacter();

    virtual void Tick(float DeltaSeconds) override;
    virtual float TakeDamage(float DamageAmount, const FDamageEvent& DamageEvent,
        AController* EventInstigator, AActor* DamageCauser) override;

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Camera")
    void SetCameraMode(EVDWCameraMode NewMode);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Character")
    void SetCharacterClass(EVDWCharacterClass NewClass);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Combat")
    bool PerformBasicAttack();

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Combat")
    bool ActivateClassAbility();

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Progression")
    void GainExperience(int32 Amount);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Save")
    bool SaveCharacter(const FString& SlotName = TEXT("VAMPIRECharacter"), int32 UserIndex = 0);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Save")
    bool LoadCharacter(const FString& SlotName = TEXT("VAMPIRECharacter"), int32 UserIndex = 0);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Command")
    void IssueCommandAtCursor();

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Items")
    void UseHealthPotion();

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Items")
    void UseResourcePotion();

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Items")
    void AddHealthPotion(int32 Quantity = 1);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Items")
    void AddResourcePotion(int32 Quantity = 1);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Character")
    bool SetCharacterName(const FString& NewName);

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Camera")
    EVDWCameraMode GetCameraMode() const { return CameraMode; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    EVDWCharacterClass GetCharacterClass() const { return CharacterClass; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    bool IsAlive() const { return bIsAlive; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    bool IsInFeralForm() const { return bIsFeralForm; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    float GetHealth() const { return Health; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    float GetMaxHealth() const { return MaxHealth; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    float GetResource() const { return Resource; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    float GetMaxResource() const { return MaxResource; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    int32 GetLevel() const { return Level; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    int32 GetExperience() const { return Experience; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    FText GetResourceName() const { return ResourceName; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    FText GetAbilityName() const { return AbilityName; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Items")
    int32 GetHealthPotionCount() const { return HealthPotions; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Items")
    int32 GetResourcePotionCount() const { return ResourcePotions; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Command")
    AVDWEnemyCharacter* GetCommandTarget() const { return CommandTarget.Get(); }

protected:
    virtual void PossessedBy(AController* NewController) override;
    virtual void BeginPlay() override;
    virtual void SetupPlayerInputComponent(UInputComponent* PlayerInputComponent) override;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<USpringArmComponent> IsometricBoom;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UCameraComponent> IsometricCamera;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<USceneComponent> FirstPersonPivot;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UCameraComponent> FirstPersonCamera;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonLeftArm;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonLeftHand;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonMagicOrb;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UPointLightComponent> FirstPersonMagicLight;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonRightArm;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonRightHand;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonSwordBlade;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonSwordGuard;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> FirstPersonSwordGrip;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|FirstPerson", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UPointLightComponent> FirstPersonWeaponLight;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Visual", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> BodyVisual;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Visual", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> HeadVisual;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Visual", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UStaticMeshComponent> CloakVisual;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (ClampMin = "0.001", ClampMax = "1.0"))
    float MouseSensitivity = 0.08f;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera")
    EVDWCameraMode CameraMode = EVDWCameraMode::Isometric;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    EVDWCharacterClass CharacterClass = EVDWCharacterClass::Human;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    FString CharacterName = TEXT("Sobrevivente");

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    float Health = 115.0f;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    float MaxHealth = 115.0f;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    float Resource = 80.0f;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    float MaxResource = 80.0f;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    FText ResourceName = NSLOCTEXT("VAMPIRE", "Focus", "Foco");

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    FText AbilityName = NSLOCTEXT("VAMPIRE", "TacticalShot", "Disparo Tático");

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Progression")
    int32 Level = 1;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Progression")
    int32 Experience = 0;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Attributes")
    int32 Strength = 8;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Attributes")
    int32 Agility = 7;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Attributes")
    int32 Endurance = 8;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Attributes")
    int32 Intelligence = 6;

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Character")
    void BP_OnCharacterClassChanged(EVDWCharacterClass NewClass);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Character")
    void BP_OnHealthChanged(float Current, float Maximum);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Character")
    void BP_OnResourceChanged(float Current, float Maximum, FText ResourceLabel);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Progression")
    void BP_OnExperienceChanged(int32 Current, int32 CurrentLevel);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Combat")
    void BP_OnCombatMessage(FText Message);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Character")
    void BP_OnCharacterDied();

private:
    struct FClassProfile
    {
        float MaxHealth = 100.0f;
        float MaxResource = 80.0f;
        float ResourceRegen = 1.0f;
        float MeleeDamage = 16.0f;
        float MeleeRange = 210.0f;
        float MeleeCooldown = 0.55f;
        float AbilityCost = 25.0f;
        float AbilityDamage = 30.0f;
        float AbilityRange = 550.0f;
        float AbilityCooldown = 4.0f;
        float AbilityHealing = 0.0f;
        float FeralDuration = 0.0f;
        float FeralDamageMultiplier = 1.0f;
        FText ResourceLabel;
        FText AbilityLabel;
        int32 Strength = 5;
        int32 Agility = 5;
        int32 Endurance = 5;
        int32 Intelligence = 5;
    };

    FClassProfile ActiveProfile;
    float AttackCooldownRemaining = 0.0f;
    float AbilityCooldownRemaining = 0.0f;
    float FeralTimeRemaining = 0.0f;
    float LookPitch = 0.0f;
    bool bIsAlive = true;
    bool bIsFeralForm = false;
    float FirstPersonSwayTime = 0.0f;
    float FirstPersonAttackPulseRemaining = 0.0f;
    float FirstPersonAbilityPulseRemaining = 0.0f;
    int32 HealthPotions = 3;
    int32 ResourcePotions = 2;
    FVector MoveDestination = FVector::ZeroVector;
    bool bHasMoveDestination = false;
    TWeakObjectPtr<AVDWEnemyCharacter> CommandTarget;

    FClassProfile BuildProfile(EVDWCharacterClass ForClass) const;
    void ApplyClassProfile(bool bRefillVitals, bool bPreserveRatios);
    AVDWEnemyCharacter* FindNearestEnemy(float MaxDistance, bool bRequireForward) const;
    AVDWEnemyCharacter* FindEnemyInView(float MaxDistance) const;
    TArray<AVDWEnemyCharacter*> FindEnemiesInRadius(float Radius) const;
    float GetCurrentMeleeDamage() const;
    void ApplyDamageToEnemy(AVDWEnemyCharacter* Target, float Damage);
    void MoveForward(float Value);
    void MoveRight(float Value);
    void Turn(float Value);
    void LookUp(float Value);
    void HandleJumpPressed();
    void ToggleCamera();
    void SelectHuman();
    void SelectVampire();
    void SelectWerewolf();
    void RequestBasicAttack();
    void RequestClassAbility();
    void RequestUseHealthPotion();
    void RequestUseResourcePotion();
    void RequestSaveGame();
    void RequestLoadGame();
    void ZoomCamera(float Value);
    void UpdateClassVisuals();
    void UpdateFirstPersonPresentation(float DeltaSeconds);
};
