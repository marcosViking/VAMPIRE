#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "VDWCharacter.generated.h"

class UCameraComponent;
class USpringArmComponent;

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

/**
 * One authoritative player character with two presentation cameras.
 * Camera changes never create a second pawn or duplicate gameplay state.
 */
UCLASS(Blueprintable)
class VAMPIREDARKWORLD_API AVDWCharacter : public ACharacter
{
    GENERATED_BODY()

public:
    AVDWCharacter();

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Camera")
    void SetCameraMode(EVDWCameraMode NewMode);

    UFUNCTION(BlueprintCallable, Category = "VAMPIRE|Character")
    void SetCharacterClass(EVDWCharacterClass NewClass);

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Camera")
    EVDWCameraMode GetCameraMode() const { return CameraMode; }

    UFUNCTION(BlueprintPure, Category = "VAMPIRE|Character")
    EVDWCharacterClass GetCharacterClass() const { return CharacterClass; }

protected:
    virtual void BeginPlay() override;
    virtual void SetupPlayerInputComponent(UInputComponent* PlayerInputComponent) override;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<USpringArmComponent> IsometricBoom;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UCameraComponent> IsometricCamera;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera", meta = (AllowPrivateAccess = "true"))
    TObjectPtr<UCameraComponent> FirstPersonCamera;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Camera")
    EVDWCameraMode CameraMode = EVDWCameraMode::Isometric;

    UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "VAMPIRE|Character")
    EVDWCharacterClass CharacterClass = EVDWCharacterClass::Human;

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Character")
    void BP_OnCharacterClassChanged(EVDWCharacterClass NewClass);

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Combat")
    void BP_OnBasicAttackRequested();

    UFUNCTION(BlueprintImplementableEvent, Category = "VAMPIRE|Combat")
    void BP_OnClassAbilityRequested();

private:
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
};
