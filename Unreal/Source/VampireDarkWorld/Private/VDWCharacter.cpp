#include "VDWCharacter.h"

#include "Camera/CameraComponent.h"
#include "Components/CapsuleComponent.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "GameFramework/Controller.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/SpringArmComponent.h"
#include "InputCoreTypes.h"
#include "Math/RotationMatrix.h"
#include "Components/InputComponent.h"

AVDWCharacter::AVDWCharacter()
{
    PrimaryActorTick.bCanEverTick = false;

    bUseControllerRotationPitch = false;
    bUseControllerRotationYaw = false;
    bUseControllerRotationRoll = false;

    GetCharacterMovement()->bOrientRotationToMovement = true;
    GetCharacterMovement()->RotationRate = FRotator(0.0f, 540.0f, 0.0f);
    GetCharacterMovement()->MaxWalkSpeed = 420.0f;
    GetCharacterMovement()->BrakingDecelerationWalking = 1800.0f;

    IsometricBoom = CreateDefaultSubobject<USpringArmComponent>(TEXT("IsometricBoom"));
    IsometricBoom->SetupAttachment(GetRootComponent());
    IsometricBoom->TargetArmLength = 1450.0f;
    IsometricBoom->SetUsingAbsoluteRotation(true);
    IsometricBoom->SetRelativeRotation(FRotator(-52.0f, 0.0f, 0.0f));
    IsometricBoom->bDoCollisionTest = true;
    IsometricBoom->bEnableCameraLag = true;
    IsometricBoom->CameraLagSpeed = 8.0f;

    IsometricCamera = CreateDefaultSubobject<UCameraComponent>(TEXT("IsometricCamera"));
    IsometricCamera->SetupAttachment(IsometricBoom, USpringArmComponent::SocketName);
    IsometricCamera->ProjectionMode = ECameraProjectionMode::Orthographic;
    IsometricCamera->OrthoWidth = 2200.0f;
    IsometricCamera->bAutoActivate = true;

    FirstPersonCamera = CreateDefaultSubobject<UCameraComponent>(TEXT("FirstPersonCamera"));
    FirstPersonCamera->SetupAttachment(GetRootComponent());
    FirstPersonCamera->SetRelativeLocation(FVector(0.0f, 0.0f, 66.0f));
    FirstPersonCamera->SetRelativeRotation(FRotator::ZeroRotator);
    FirstPersonCamera->FieldOfView = 88.0f;
    FirstPersonCamera->bAutoActivate = false;
}

void AVDWCharacter::BeginPlay()
{
    Super::BeginPlay();
    SetCameraMode(CameraMode);
    BP_OnCharacterClassChanged(CharacterClass);
}

void AVDWCharacter::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);

    check(PlayerInputComponent);

    PlayerInputComponent->BindAxis(TEXT("MoveForward"), this, &AVDWCharacter::MoveForward);
    PlayerInputComponent->BindAxis(TEXT("MoveRight"), this, &AVDWCharacter::MoveRight);
    PlayerInputComponent->BindAxis(TEXT("Turn"), this, &AVDWCharacter::Turn);
    PlayerInputComponent->BindAxis(TEXT("LookUp"), this, &AVDWCharacter::LookUp);

    PlayerInputComponent->BindAction(TEXT("Jump"), IE_Pressed, this, &AVDWCharacter::HandleJumpPressed);
    PlayerInputComponent->BindAction(TEXT("ToggleCamera"), IE_Pressed, this, &AVDWCharacter::ToggleCamera);
    PlayerInputComponent->BindAction(TEXT("SelectHuman"), IE_Pressed, this, &AVDWCharacter::SelectHuman);
    PlayerInputComponent->BindAction(TEXT("SelectVampire"), IE_Pressed, this, &AVDWCharacter::SelectVampire);
    PlayerInputComponent->BindAction(TEXT("SelectWerewolf"), IE_Pressed, this, &AVDWCharacter::SelectWerewolf);
    PlayerInputComponent->BindAction(TEXT("BasicAttack"), IE_Pressed, this, &AVDWCharacter::RequestBasicAttack);
    PlayerInputComponent->BindAction(TEXT("ClassAbility"), IE_Pressed, this, &AVDWCharacter::RequestClassAbility);
}

void AVDWCharacter::SetCameraMode(EVDWCameraMode NewMode)
{
    CameraMode = NewMode;
    const bool bUseFirstPerson = CameraMode == EVDWCameraMode::FirstPerson;

    IsometricCamera->SetActive(!bUseFirstPerson);
    FirstPersonCamera->SetActive(bUseFirstPerson);
    GetMesh()->SetOwnerNoSee(bUseFirstPerson);

    bUseControllerRotationPitch = bUseFirstPerson;
    bUseControllerRotationYaw = bUseFirstPerson;
    GetCharacterMovement()->bOrientRotationToMovement = !bUseFirstPerson;

    if (APlayerController* PlayerController = Cast<APlayerController>(GetController()))
    {
        PlayerController->SetShowMouseCursor(!bUseFirstPerson);
    }
}

void AVDWCharacter::SetCharacterClass(EVDWCharacterClass NewClass)
{
    if (CharacterClass == NewClass)
    {
        return;
    }

    CharacterClass = NewClass;
    BP_OnCharacterClassChanged(CharacterClass);
}

void AVDWCharacter::MoveForward(float Value)
{
    if (FMath::IsNearlyZero(Value))
    {
        return;
    }

    const float ControlYaw = CameraMode == EVDWCameraMode::Isometric
        ? IsometricBoom->GetComponentRotation().Yaw
        : (Controller ? Controller->GetControlRotation().Yaw : GetActorRotation().Yaw);
    const FRotator YawRotation(0.0f, ControlYaw, 0.0f);
    AddMovementInput(FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X), Value);
}

void AVDWCharacter::MoveRight(float Value)
{
    if (FMath::IsNearlyZero(Value))
    {
        return;
    }

    const float ControlYaw = CameraMode == EVDWCameraMode::Isometric
        ? IsometricBoom->GetComponentRotation().Yaw
        : (Controller ? Controller->GetControlRotation().Yaw : GetActorRotation().Yaw);
    const FRotator YawRotation(0.0f, ControlYaw, 0.0f);
    AddMovementInput(FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y), Value);
}

void AVDWCharacter::Turn(float Value)
{
    if (CameraMode == EVDWCameraMode::FirstPerson && !FMath::IsNearlyZero(Value))
    {
        AddControllerYawInput(Value);
    }
}

void AVDWCharacter::LookUp(float Value)
{
    if (CameraMode == EVDWCameraMode::FirstPerson && !FMath::IsNearlyZero(Value))
    {
        AddControllerPitchInput(Value);
    }
}

void AVDWCharacter::HandleJumpPressed()
{
    Jump();
}

void AVDWCharacter::ToggleCamera()
{
    const EVDWCameraMode NewMode =
        CameraMode == EVDWCameraMode::Isometric
            ? EVDWCameraMode::FirstPerson
            : EVDWCameraMode::Isometric;
    SetCameraMode(NewMode);
}

void AVDWCharacter::SelectHuman()
{
    SetCharacterClass(EVDWCharacterClass::Human);
}

void AVDWCharacter::SelectVampire()
{
    SetCharacterClass(EVDWCharacterClass::Vampire);
}

void AVDWCharacter::SelectWerewolf()
{
    SetCharacterClass(EVDWCharacterClass::Werewolf);
}

void AVDWCharacter::RequestBasicAttack()
{
    BP_OnBasicAttackRequested();
}

void AVDWCharacter::RequestClassAbility()
{
    BP_OnClassAbilityRequested();
}
