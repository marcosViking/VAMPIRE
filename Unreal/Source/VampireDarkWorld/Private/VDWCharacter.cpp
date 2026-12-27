#include "VDWCharacter.h"

#include "Camera/CameraComponent.h"
#include "Components/CapsuleComponent.h"
#include "Components/InputComponent.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "GameFramework/Controller.h"
#include "GameFramework/DamageType.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/SpringArmComponent.h"
#include "InputCoreTypes.h"
#include "Kismet/GameplayStatics.h"
#include "Math/RotationMatrix.h"
#include "Components/SceneComponent.h"
#include "Components/StaticMeshComponent.h"
#include "Components/PointLightComponent.h"
#include "Engine/Scene.h"
#include "Materials/MaterialInstanceDynamic.h"
#include "Materials/MaterialInterface.h"
#include "UObject/ConstructorHelpers.h"
#include "CollisionQueryParams.h"
#include "CollisionShape.h"
#include "Engine/OverlapResult.h"
#include "Engine/World.h"
#include "VDWEnemyCharacter.h"
#include "VDWCharacterSaveGame.h"

AVDWCharacter::AVDWCharacter()
{
    PrimaryActorTick.bCanEverTick = true;

    static ConstructorHelpers::FObjectFinder<UStaticMesh> BodyMeshAsset(TEXT("/Engine/BasicShapes/Cylinder.Cylinder"));
    static ConstructorHelpers::FObjectFinder<UStaticMesh> HeadMeshAsset(TEXT("/Engine/BasicShapes/Sphere.Sphere"));
    static ConstructorHelpers::FObjectFinder<UStaticMesh> CloakMeshAsset(TEXT("/Engine/BasicShapes/Cube.Cube"));
    static ConstructorHelpers::FObjectFinder<UMaterialInterface> ShapeMaterial(TEXT("/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial"));

    BodyVisual = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("PlayerBodyVisual"));
    BodyVisual->SetupAttachment(GetRootComponent());
    BodyVisual->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    BodyVisual->SetCanEverAffectNavigation(false);
    if (BodyMeshAsset.Succeeded())
    {
        BodyVisual->SetStaticMesh(BodyMeshAsset.Object);
        BodyVisual->SetRelativeLocation(FVector(0.0f, 0.0f, -14.0f));
        BodyVisual->SetRelativeScale3D(FVector(0.58f, 0.58f, 0.90f));
    }

    HeadVisual = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("PlayerHeadVisual"));
    HeadVisual->SetupAttachment(GetRootComponent());
    HeadVisual->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    HeadVisual->SetCanEverAffectNavigation(false);
    if (HeadMeshAsset.Succeeded())
    {
        HeadVisual->SetStaticMesh(HeadMeshAsset.Object);
        HeadVisual->SetRelativeLocation(FVector(0.0f, 0.0f, 62.0f));
        HeadVisual->SetRelativeScale3D(FVector(0.36f, 0.36f, 0.44f));
    }

    CloakVisual = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("PlayerCloakVisual"));
    CloakVisual->SetupAttachment(GetRootComponent());
    CloakVisual->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    CloakVisual->SetCanEverAffectNavigation(false);
    if (CloakMeshAsset.Succeeded())
    {
        CloakVisual->SetStaticMesh(CloakMeshAsset.Object);
        CloakVisual->SetRelativeLocation(FVector(-18.0f, 0.0f, -20.0f));
        CloakVisual->SetRelativeScale3D(FVector(0.28f, 0.72f, 0.82f));
    }

    if (ShapeMaterial.Succeeded())
    {
        BodyVisual->SetMaterial(0, ShapeMaterial.Object);
        HeadVisual->SetMaterial(0, ShapeMaterial.Object);
        CloakVisual->SetMaterial(0, ShapeMaterial.Object);
    }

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
    IsometricBoom->SetWorldRotation(FRotator(-52.0f, 0.0f, 0.0f));
    IsometricBoom->bDoCollisionTest = true;
    IsometricBoom->bEnableCameraLag = true;
    IsometricBoom->CameraLagSpeed = 8.0f;

    IsometricCamera = CreateDefaultSubobject<UCameraComponent>(TEXT("IsometricCamera"));
    IsometricCamera->SetupAttachment(IsometricBoom, USpringArmComponent::SocketName);
    IsometricCamera->ProjectionMode = ECameraProjectionMode::Orthographic;
    IsometricCamera->OrthoWidth = 2200.0f;
    IsometricCamera->bAutoActivate = true;

    FirstPersonPivot = CreateDefaultSubobject<USceneComponent>(TEXT("FirstPersonPivot"));
    FirstPersonPivot->SetupAttachment(GetRootComponent());
    FirstPersonPivot->SetRelativeLocation(FVector(0.0f, 0.0f, 66.0f));

    FirstPersonCamera = CreateDefaultSubobject<UCameraComponent>(TEXT("FirstPersonCamera"));
    FirstPersonCamera->SetupAttachment(FirstPersonPivot);
    FirstPersonCamera->SetRelativeLocation(FVector::ZeroVector);
    FirstPersonCamera->SetRelativeRotation(FRotator::ZeroRotator);
    FirstPersonCamera->FieldOfView = 88.0f;
    FirstPersonCamera->bAutoActivate = false;
    FirstPersonCamera->PostProcessBlendWeight = 1.0f;
    FirstPersonCamera->PostProcessSettings.bOverride_BloomIntensity = true;
    FirstPersonCamera->PostProcessSettings.BloomIntensity = 1.15f;
    FirstPersonCamera->PostProcessSettings.bOverride_VignetteIntensity = true;
    FirstPersonCamera->PostProcessSettings.VignetteIntensity = 0.34f;

    // First-person view model: primitive placeholders arranged as gloved arms,
    // a gothic blade and a blood-magic focus. Replace with rigged meshes/animations.
    FirstPersonLeftArm = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonLeftArm"));
    FirstPersonLeftArm->SetupAttachment(FirstPersonCamera);
    FirstPersonLeftArm->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonLeftArm->SetCanEverAffectNavigation(false);
    FirstPersonLeftArm->SetStaticMesh(BodyMeshAsset.Object);
    FirstPersonLeftArm->SetRelativeLocation(FVector(48.0f, -58.0f, -58.0f));
    FirstPersonLeftArm->SetRelativeRotation(FRotator(0.0f, 0.0f, -24.0f));
    FirstPersonLeftArm->SetRelativeScale3D(FVector(0.17f, 0.17f, 0.48f));

    FirstPersonLeftHand = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonLeftHand"));
    FirstPersonLeftHand->SetupAttachment(FirstPersonCamera);
    FirstPersonLeftHand->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonLeftHand->SetCanEverAffectNavigation(false);
    FirstPersonLeftHand->SetStaticMesh(HeadMeshAsset.Object);
    FirstPersonLeftHand->SetRelativeLocation(FVector(78.0f, -55.0f, -32.0f));
    FirstPersonLeftHand->SetRelativeScale3D(FVector(0.18f, 0.16f, 0.13f));

    FirstPersonMagicOrb = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonMagicOrb"));
    FirstPersonMagicOrb->SetupAttachment(FirstPersonCamera);
    FirstPersonMagicOrb->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonMagicOrb->SetCanEverAffectNavigation(false);
    FirstPersonMagicOrb->SetStaticMesh(HeadMeshAsset.Object);
    FirstPersonMagicOrb->SetRelativeLocation(FVector(82.0f, -50.0f, -18.0f));
    FirstPersonMagicOrb->SetRelativeScale3D(FVector(0.105f, 0.105f, 0.105f));

    FirstPersonMagicLight = CreateDefaultSubobject<UPointLightComponent>(TEXT("FirstPersonMagicLight"));
    FirstPersonMagicLight->SetupAttachment(FirstPersonCamera);
    FirstPersonMagicLight->SetRelativeLocation(FVector(82.0f, -50.0f, -18.0f));
    FirstPersonMagicLight->SetMobility(EComponentMobility::Movable);
    FirstPersonMagicLight->SetIntensity(900.0f);
    FirstPersonMagicLight->SetAttenuationRadius(520.0f);
    FirstPersonMagicLight->SetCastShadows(false);

    FirstPersonRightArm = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonRightArm"));
    FirstPersonRightArm->SetupAttachment(FirstPersonCamera);
    FirstPersonRightArm->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonRightArm->SetCanEverAffectNavigation(false);
    FirstPersonRightArm->SetStaticMesh(BodyMeshAsset.Object);
    FirstPersonRightArm->SetRelativeLocation(FVector(52.0f, 58.0f, -62.0f));
    FirstPersonRightArm->SetRelativeRotation(FRotator(0.0f, 0.0f, 22.0f));
    FirstPersonRightArm->SetRelativeScale3D(FVector(0.18f, 0.18f, 0.48f));

    FirstPersonRightHand = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonRightHand"));
    FirstPersonRightHand->SetupAttachment(FirstPersonCamera);
    FirstPersonRightHand->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonRightHand->SetCanEverAffectNavigation(false);
    FirstPersonRightHand->SetStaticMesh(HeadMeshAsset.Object);
    FirstPersonRightHand->SetRelativeLocation(FVector(91.0f, 52.0f, -32.0f));
    FirstPersonRightHand->SetRelativeScale3D(FVector(0.19f, 0.16f, 0.13f));

    FirstPersonSwordBlade = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonSwordBlade"));
    FirstPersonSwordBlade->SetupAttachment(FirstPersonCamera);
    FirstPersonSwordBlade->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonSwordBlade->SetCanEverAffectNavigation(false);
    FirstPersonSwordBlade->SetStaticMesh(CloakMeshAsset.Object);
    FirstPersonSwordBlade->SetRelativeLocation(FVector(135.0f, 53.0f, 37.0f));
    FirstPersonSwordBlade->SetRelativeRotation(FRotator(0.0f, 0.0f, 9.0f));
    FirstPersonSwordBlade->SetRelativeScale3D(FVector(0.045f, 0.075f, 0.60f));

    FirstPersonSwordGuard = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonSwordGuard"));
    FirstPersonSwordGuard->SetupAttachment(FirstPersonCamera);
    FirstPersonSwordGuard->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonSwordGuard->SetCanEverAffectNavigation(false);
    FirstPersonSwordGuard->SetStaticMesh(CloakMeshAsset.Object);
    FirstPersonSwordGuard->SetRelativeLocation(FVector(96.0f, 53.0f, -4.0f));
    FirstPersonSwordGuard->SetRelativeScale3D(FVector(0.055f, 0.27f, 0.045f));

    FirstPersonSwordGrip = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("FirstPersonSwordGrip"));
    FirstPersonSwordGrip->SetupAttachment(FirstPersonCamera);
    FirstPersonSwordGrip->SetCollisionEnabled(ECollisionEnabled::NoCollision);
    FirstPersonSwordGrip->SetCanEverAffectNavigation(false);
    FirstPersonSwordGrip->SetStaticMesh(BodyMeshAsset.Object);
    FirstPersonSwordGrip->SetRelativeLocation(FVector(72.0f, 53.0f, -26.0f));
    FirstPersonSwordGrip->SetRelativeScale3D(FVector(0.055f, 0.055f, 0.22f));

    FirstPersonWeaponLight = CreateDefaultSubobject<UPointLightComponent>(TEXT("FirstPersonWeaponLight"));
    FirstPersonWeaponLight->SetupAttachment(FirstPersonCamera);
    FirstPersonWeaponLight->SetRelativeLocation(FVector(125.0f, 56.0f, 10.0f));
    FirstPersonWeaponLight->SetMobility(EComponentMobility::Movable);
    FirstPersonWeaponLight->SetIntensity(180.0f);
    FirstPersonWeaponLight->SetAttenuationRadius(250.0f);
    FirstPersonWeaponLight->SetCastShadows(false);

    for (UStaticMeshComponent* ViewModelPart : {
        FirstPersonLeftArm.Get(), FirstPersonLeftHand.Get(), FirstPersonMagicOrb.Get(),
        FirstPersonRightArm.Get(), FirstPersonRightHand.Get(), FirstPersonSwordBlade.Get(),
        FirstPersonSwordGuard.Get(), FirstPersonSwordGrip.Get()
    })
    {
        if (ViewModelPart)
        {
            ViewModelPart->SetVisibility(false, true);
            ViewModelPart->SetCastShadow(false);
            if (ShapeMaterial.Succeeded())
            {
                ViewModelPart->SetMaterial(0, ShapeMaterial.Object);
            }
        }
    }
    FirstPersonMagicLight->SetVisibility(false);
    FirstPersonWeaponLight->SetVisibility(false);

}

void AVDWCharacter::PossessedBy(AController* NewController)
{
    Super::PossessedBy(NewController);
    SetCameraMode(CameraMode);
}

void AVDWCharacter::BeginPlay()
{
    Super::BeginPlay();
    ApplyClassProfile(true, false);
    SetCameraMode(CameraMode);
    BP_OnCharacterClassChanged(CharacterClass);
    UpdateClassVisuals();
}

void AVDWCharacter::Tick(float DeltaSeconds)
{
    Super::Tick(DeltaSeconds);

    AttackCooldownRemaining = FMath::Max(0.0f, AttackCooldownRemaining - DeltaSeconds);
    AbilityCooldownRemaining = FMath::Max(0.0f, AbilityCooldownRemaining - DeltaSeconds);

    if (!bIsAlive)
    {
        return;
    }

    UpdateFirstPersonPresentation(DeltaSeconds);

    if (CameraMode == EVDWCameraMode::Isometric)
    {
        if (AVDWEnemyCharacter* Target = CommandTarget.Get())
        {
            if (Target->IsDead())
            {
                CommandTarget.Reset();
            }
            else
            {
                FVector ToTarget = Target->GetActorLocation() - GetActorLocation();
                ToTarget.Z = 0.0f;
                const float Distance = ToTarget.Size();
                const FVector Direction = ToTarget.GetSafeNormal();
                if (Distance <= ActiveProfile.MeleeRange + 55.0f)
                {
                    if (!Direction.IsNearlyZero())
                    {
                        SetActorRotation(FMath::RInterpTo(GetActorRotation(), Direction.Rotation(), DeltaSeconds, 14.0f));
                    }
                    if (AttackCooldownRemaining <= 0.0f &&
                        FVector::DotProduct(GetActorForwardVector(), Direction) >= 0.65f)
                    {
                        ApplyDamageToEnemy(Target, GetCurrentMeleeDamage());
                        AttackCooldownRemaining = ActiveProfile.MeleeCooldown;
                        BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "CommandAttack", "Ataque no alvo selecionado."));
                    }
                }
                else if (!Direction.IsNearlyZero())
                {
                    AddMovementInput(Direction, 1.0f);
                }
            }
        }
        else if (bHasMoveDestination)
        {
            FVector ToDestination = MoveDestination - GetActorLocation();
            ToDestination.Z = 0.0f;
            if (ToDestination.SizeSquared() <= FMath::Square(95.0f))
            {
                bHasMoveDestination = false;
            }
            else
            {
                AddMovementInput(ToDestination.GetSafeNormal(), 1.0f);
            }
        }
    }

    if (bIsFeralForm)
    {
        FeralTimeRemaining = FMath::Max(0.0f, FeralTimeRemaining - DeltaSeconds);
        if (FeralTimeRemaining <= 0.0f)
        {
            bIsFeralForm = false;
            GetCharacterMovement()->MaxWalkSpeed = 420.0f;
            BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "FeralEnded", "A forma feral terminou."));
        }
    }
    else
    {
        Resource = FMath::Min(MaxResource, Resource + ActiveProfile.ResourceRegen * DeltaSeconds);
        BP_OnResourceChanged(Resource, MaxResource, ResourceName);
    }
}

void AVDWCharacter::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);
    check(PlayerInputComponent);

    PlayerInputComponent->BindAxis(TEXT("MoveForward"), this, &AVDWCharacter::MoveForward);
    PlayerInputComponent->BindAxis(TEXT("MoveRight"), this, &AVDWCharacter::MoveRight);
    PlayerInputComponent->BindAxis(TEXT("Turn"), this, &AVDWCharacter::Turn);
    PlayerInputComponent->BindAxis(TEXT("LookUp"), this, &AVDWCharacter::LookUp);
    PlayerInputComponent->BindAxis(TEXT("CameraZoom"), this, &AVDWCharacter::ZoomCamera);

    PlayerInputComponent->BindAction(TEXT("Jump"), IE_Pressed, this, &AVDWCharacter::HandleJumpPressed);
    PlayerInputComponent->BindAction(TEXT("CommandClick"), IE_Pressed, this, &AVDWCharacter::IssueCommandAtCursor);
    PlayerInputComponent->BindAction(TEXT("ClassAbilityAlt"), IE_Pressed, this, &AVDWCharacter::RequestClassAbility);
    PlayerInputComponent->BindAction(TEXT("UseHealthPotion"), IE_Pressed, this, &AVDWCharacter::RequestUseHealthPotion);
    PlayerInputComponent->BindAction(TEXT("UseResourcePotion"), IE_Pressed, this, &AVDWCharacter::RequestUseResourcePotion);
    PlayerInputComponent->BindAction(TEXT("SaveGame"), IE_Pressed, this, &AVDWCharacter::RequestSaveGame);
    PlayerInputComponent->BindAction(TEXT("LoadGame"), IE_Pressed, this, &AVDWCharacter::RequestLoadGame);
    PlayerInputComponent->BindAction(TEXT("ToggleCamera"), IE_Pressed, this, &AVDWCharacter::ToggleCamera);
    PlayerInputComponent->BindAction(TEXT("SelectHuman"), IE_Pressed, this, &AVDWCharacter::SelectHuman);
    PlayerInputComponent->BindAction(TEXT("SelectVampire"), IE_Pressed, this, &AVDWCharacter::SelectVampire);
    PlayerInputComponent->BindAction(TEXT("SelectWerewolf"), IE_Pressed, this, &AVDWCharacter::SelectWerewolf);
    PlayerInputComponent->BindAction(TEXT("BasicAttack"), IE_Pressed, this, &AVDWCharacter::RequestBasicAttack);
    PlayerInputComponent->BindAction(TEXT("ClassAbility"), IE_Pressed, this, &AVDWCharacter::RequestClassAbility);
}

void AVDWCharacter::SetCameraMode(EVDWCameraMode NewMode)
{
    if (static_cast<uint8>(NewMode) > static_cast<uint8>(EVDWCameraMode::FirstPerson))
    {
        NewMode = EVDWCameraMode::Isometric;
    }

    CameraMode = NewMode;
    const bool bUseFirstPerson = CameraMode == EVDWCameraMode::FirstPerson;

    IsometricCamera->SetActive(!bUseFirstPerson);
    FirstPersonCamera->SetActive(bUseFirstPerson);
    if (GetMesh())
    {
        GetMesh()->SetOwnerNoSee(bUseFirstPerson);
    }
    BodyVisual->SetOwnerNoSee(bUseFirstPerson);
    HeadVisual->SetOwnerNoSee(bUseFirstPerson);
    CloakVisual->SetOwnerNoSee(bUseFirstPerson);

    for (UStaticMeshComponent* ViewModelPart : {
        FirstPersonLeftArm.Get(), FirstPersonLeftHand.Get(), FirstPersonMagicOrb.Get(),
        FirstPersonRightArm.Get(), FirstPersonRightHand.Get(), FirstPersonSwordBlade.Get(),
        FirstPersonSwordGuard.Get(), FirstPersonSwordGrip.Get()
    })
    {
        if (ViewModelPart)
        {
            ViewModelPart->SetVisibility(bUseFirstPerson, true);
        }
    }
    FirstPersonMagicLight->SetVisibility(bUseFirstPerson);
    FirstPersonWeaponLight->SetVisibility(bUseFirstPerson);

    bUseControllerRotationPitch = false;
    bUseControllerRotationYaw = bUseFirstPerson;
    GetCharacterMovement()->bOrientRotationToMovement = !bUseFirstPerson;

    if (APlayerController* PlayerController = Cast<APlayerController>(GetController()))
    {
        PlayerController->SetShowMouseCursor(!bUseFirstPerson);
        if (bUseFirstPerson)
        {
            // Isometric movement rotates the actor independently of controller yaw.
            // Synchronize before enabling controller-driven yaw to avoid a camera snap.
            PlayerController->SetControlRotation(FRotator(LookPitch, GetActorRotation().Yaw, 0.0f));
            PlayerController->SetInputMode(FInputModeGameOnly());
        }
        else
        {
            FInputModeGameAndUI InputMode;
            InputMode.SetHideCursorDuringCapture(false);
            InputMode.SetLockMouseToViewportBehavior(EMouseLockMode::DoNotLock);
            PlayerController->SetInputMode(InputMode);
        }
    }
}

AVDWCharacter::FClassProfile AVDWCharacter::BuildProfile(EVDWCharacterClass ForClass) const
{
    FClassProfile Profile;

    switch (ForClass)
    {
    case EVDWCharacterClass::Human:
        Profile.MaxHealth = 115.0f;
        Profile.MaxResource = 80.0f;
        Profile.ResourceRegen = 1.5f;
        Profile.MeleeDamage = 16.0f;
        Profile.MeleeRange = 210.0f;
        Profile.MeleeCooldown = 0.55f;
        Profile.AbilityCost = 25.0f;
        Profile.AbilityDamage = 38.0f;
        Profile.AbilityRange = 1800.0f;
        Profile.AbilityCooldown = 3.0f;
        Profile.ResourceLabel = NSLOCTEXT("VAMPIRE", "Focus", "Foco");
        Profile.AbilityLabel = NSLOCTEXT("VAMPIRE", "TacticalShot", "Disparo Tático");
        Profile.Strength = 8;
        Profile.Agility = 7;
        Profile.Endurance = 8;
        Profile.Intelligence = 6;
        break;

    case EVDWCharacterClass::Vampire:
        Profile.MaxHealth = 100.0f;
        Profile.MaxResource = 100.0f;
        Profile.ResourceRegen = 0.8f;
        Profile.MeleeDamage = 18.0f;
        Profile.MeleeRange = 225.0f;
        Profile.MeleeCooldown = 0.50f;
        Profile.AbilityCost = 25.0f;
        Profile.AbilityDamage = 30.0f;
        Profile.AbilityRange = 550.0f;
        Profile.AbilityCooldown = 4.0f;
        Profile.AbilityHealing = 24.0f;
        Profile.ResourceLabel = NSLOCTEXT("VAMPIRE", "Blood", "Sangue");
        Profile.AbilityLabel = NSLOCTEXT("VAMPIRE", "PredatoryTouch", "Toque Predatório");
        Profile.Strength = 7;
        Profile.Agility = 9;
        Profile.Endurance = 6;
        Profile.Intelligence = 9;
        break;

    case EVDWCharacterClass::Werewolf:
        Profile.MaxHealth = 145.0f;
        Profile.MaxResource = 100.0f;
        Profile.ResourceRegen = 2.0f;
        Profile.MeleeDamage = 22.0f;
        Profile.MeleeRange = 245.0f;
        Profile.MeleeCooldown = 0.65f;
        Profile.AbilityCost = 35.0f;
        Profile.AbilityDamage = 34.0f;
        Profile.AbilityRange = 475.0f;
        Profile.AbilityCooldown = 7.0f;
        Profile.FeralDuration = 8.0f;
        Profile.FeralDamageMultiplier = 1.6f;
        Profile.ResourceLabel = NSLOCTEXT("VAMPIRE", "Fury", "Fúria");
        Profile.AbilityLabel = NSLOCTEXT("VAMPIRE", "FeralRupture", "Ruptura Feral");
        Profile.Strength = 10;
        Profile.Agility = 6;
        Profile.Endurance = 10;
        Profile.Intelligence = 4;
        break;

    default:
        break;
    }

    const int32 LevelBonus = FMath::Max(0, Level - 1);
    Profile.MaxHealth += LevelBonus * 10.0f;
    Profile.MaxResource += LevelBonus * 8.0f;
    Profile.Strength += LevelBonus;
    Profile.Agility += LevelBonus;
    Profile.Endurance += LevelBonus;
    Profile.Intelligence += LevelBonus;
    return Profile;
}

void AVDWCharacter::ApplyClassProfile(bool bRefillVitals, bool bPreserveRatios)
{
    const float OldHealthRatio = MaxHealth > 0.0f ? FMath::Clamp(Health / MaxHealth, 0.0f, 1.0f) : 1.0f;
    const float OldResourceRatio = MaxResource > 0.0f ? FMath::Clamp(Resource / MaxResource, 0.0f, 1.0f) : 1.0f;

    ActiveProfile = BuildProfile(CharacterClass);
    MaxHealth = ActiveProfile.MaxHealth;
    MaxResource = ActiveProfile.MaxResource;
    ResourceName = ActiveProfile.ResourceLabel;
    AbilityName = ActiveProfile.AbilityLabel;
    Strength = ActiveProfile.Strength;
    Agility = ActiveProfile.Agility;
    Endurance = ActiveProfile.Endurance;
    Intelligence = ActiveProfile.Intelligence;

    if (bRefillVitals)
    {
        Health = MaxHealth;
        Resource = MaxResource;
    }
    else if (bPreserveRatios)
    {
        Health = MaxHealth * OldHealthRatio;
        Resource = MaxResource * OldResourceRatio;
    }
    else
    {
        Health = FMath::Clamp(Health, 0.0f, MaxHealth);
        Resource = FMath::Clamp(Resource, 0.0f, MaxResource);
    }

    BP_OnHealthChanged(Health, MaxHealth);
    BP_OnResourceChanged(Resource, MaxResource, ResourceName);
    BP_OnExperienceChanged(Experience, Level);
}

void AVDWCharacter::SetCharacterClass(EVDWCharacterClass NewClass)
{
    if (CharacterClass == NewClass)
    {
        return;
    }

    if (static_cast<uint8>(NewClass) > static_cast<uint8>(EVDWCharacterClass::Werewolf))
    {
        return;
    }

    CharacterClass = NewClass;
    ApplyClassProfile(false, true);
    UpdateClassVisuals();
    bIsFeralForm = false;
    FeralTimeRemaining = 0.0f;
    GetCharacterMovement()->MaxWalkSpeed = 420.0f;
    BP_OnCharacterClassChanged(CharacterClass);

    const FText ClassLabel = NewClass == EVDWCharacterClass::Human
        ? NSLOCTEXT("VAMPIRE", "HumanName", "Humano")
        : (NewClass == EVDWCharacterClass::Vampire
            ? NSLOCTEXT("VAMPIRE", "VampireName", "Vampiro")
            : NSLOCTEXT("VAMPIRE", "WerewolfName", "Lobisomem"));
    BP_OnCombatMessage(FText::Format(NSLOCTEXT("VAMPIRE", "ClassChanged", "Classe alterada: {0}."), ClassLabel));
}

AVDWEnemyCharacter* AVDWCharacter::FindNearestEnemy(float MaxDistance, bool bRequireForward) const
{
    if (!GetWorld())
    {
        return nullptr;
    }

    TArray<FOverlapResult> Overlaps;
    FCollisionQueryParams QueryParams(SCENE_QUERY_STAT(VdwFindEnemy), false, this);
    const FVector SearchOrigin = GetActorLocation() + FVector(0.0f, 0.0f, 70.0f);
    GetWorld()->OverlapMultiByChannel(
        Overlaps,
        SearchOrigin,
        FQuat::Identity,
        ECC_Pawn,
        FCollisionShape::MakeSphere(MaxDistance),
        QueryParams);

    AVDWEnemyCharacter* Nearest = nullptr;
    float BestDistanceSquared = FMath::Square(MaxDistance);
    const FVector Forward = GetActorForwardVector();

    for (const FOverlapResult& Overlap : Overlaps)
    {
        AVDWEnemyCharacter* Candidate = Cast<AVDWEnemyCharacter>(Overlap.GetActor());
        if (!IsValid(Candidate) || Candidate->IsDead())
        {
            continue;
        }

        const FVector Offset = Candidate->GetActorLocation() - GetActorLocation();
        const FVector PlanarOffset(Offset.X, Offset.Y, 0.0f);
        const float DistanceSquared = PlanarOffset.SizeSquared();
        if (DistanceSquared > BestDistanceSquared)
        {
            continue;
        }

        if (bRequireForward && DistanceSquared > 1.0f &&
            FVector::DotProduct(Forward, PlanarOffset.GetSafeNormal()) < 0.0f)
        {
            continue;
        }

        BestDistanceSquared = DistanceSquared;
        Nearest = Candidate;
    }

    return Nearest;
}

AVDWEnemyCharacter* AVDWCharacter::FindEnemyInView(float MaxDistance)
{
    if (!GetWorld() || !FirstPersonCamera)
    {
        return nullptr;
    }

    const FVector Start = FirstPersonCamera->GetComponentLocation();
    const FVector End = Start + FirstPersonCamera->GetForwardVector() * MaxDistance;
    FHitResult Hit;
    FCollisionQueryParams Params(SCENE_QUERY_STAT(VdwFirstPersonAim), true, this);
    Params.AddIgnoredActor(this);

    if (GetWorld()->LineTraceSingleByChannel(Hit, Start, End, ECC_Visibility, Params))
    {
        if (AVDWEnemyCharacter* Enemy = Cast<AVDWEnemyCharacter>(Hit.GetActor()))
        {
            if (!Enemy->IsDead())
            {
                CommandTarget = Enemy;
                return Enemy;
            }
        }
    }

    CommandTarget.Reset();
    return nullptr;
}

TArray<AVDWEnemyCharacter*> AVDWCharacter::FindEnemiesInRadius(float Radius) const
{
    TArray<AVDWEnemyCharacter*> Targets;
    if (!GetWorld())
    {
        return Targets;
    }

    TArray<FOverlapResult> Overlaps;
    FCollisionQueryParams QueryParams(SCENE_QUERY_STAT(VdwFeralRupture), false, this);
    const FVector SearchOrigin = GetActorLocation() + FVector(0.0f, 0.0f, 70.0f);
    GetWorld()->OverlapMultiByChannel(
        Overlaps,
        SearchOrigin,
        FQuat::Identity,
        ECC_Pawn,
        FCollisionShape::MakeSphere(Radius),
        QueryParams);

    TSet<AVDWEnemyCharacter*> UniqueTargets;
    for (const FOverlapResult& Overlap : Overlaps)
    {
        AVDWEnemyCharacter* Candidate = Cast<AVDWEnemyCharacter>(Overlap.GetActor());
        if (IsValid(Candidate) && !Candidate->IsDead())
        {
            UniqueTargets.Add(Candidate);
        }
    }

    Targets.Reserve(UniqueTargets.Num());
    for (AVDWEnemyCharacter* Target : UniqueTargets)
    {
        Targets.Add(Target);
    }
    return Targets;
}

float AVDWCharacter::GetCurrentMeleeDamage() const
{
    const float LevelScaledDamage = ActiveProfile.MeleeDamage + FMath::Max(0, Level - 1) * 2.0f;
    return bIsFeralForm ? LevelScaledDamage * ActiveProfile.FeralDamageMultiplier : LevelScaledDamage;
}

void AVDWCharacter::ApplyDamageToEnemy(AVDWEnemyCharacter* Target, float Damage)
{
    if (IsValid(Target) && Damage > 0.0f)
    {
        UGameplayStatics::ApplyDamage(Target, Damage, GetController(), this, UDamageType::StaticClass());
    }
}

bool AVDWCharacter::PerformBasicAttack()
{
    if (!bIsAlive || AttackCooldownRemaining > 0.0f)
    {
        return false;
    }

    const bool bFirstPersonAttack = CameraMode == EVDWCameraMode::FirstPerson;
    if (bFirstPersonAttack)
    {
        // Play the first-person swing even when the player misses the target.
        FirstPersonAttackPulseRemaining = 0.20f;
        AttackCooldownRemaining = ActiveProfile.MeleeCooldown;
    }

    AVDWEnemyCharacter* Target = bFirstPersonAttack
        ? FindEnemyInView(ActiveProfile.MeleeRange + 140.0f)
        : FindNearestEnemy(ActiveProfile.MeleeRange, true);
    if (!IsValid(Target))
    {
        return false;
    }

    CommandTarget = Target;
    ApplyDamageToEnemy(Target, GetCurrentMeleeDamage());
    AttackCooldownRemaining = ActiveProfile.MeleeCooldown;
    BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "BasicAttackHit", "Ataque acertou."));
    return true;
}

bool AVDWCharacter::ActivateClassAbility()
{
    if (!bIsAlive || AbilityCooldownRemaining > 0.0f)
    {
        return false;
    }

    if (Resource < ActiveProfile.AbilityCost)
    {
        BP_OnCombatMessage(FText::Format(
            NSLOCTEXT("VAMPIRE", "ResourceInsufficient", "{0} insuficiente."), ResourceName));
        return false;
    }

    switch (CharacterClass)
    {
    case EVDWCharacterClass::Human:
    {
        AVDWEnemyCharacter* Target = CameraMode == EVDWCameraMode::FirstPerson
            ? FindEnemyInView(ActiveProfile.AbilityRange)
            : FindNearestEnemy(ActiveProfile.AbilityRange, false);
        if (!IsValid(Target))
        {
            BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "NoTacticalShotTarget", "Nenhum alvo no alcance do Disparo Tático."));
            return false;
        }

        Resource -= ActiveProfile.AbilityCost;
        ApplyDamageToEnemy(Target, ActiveProfile.AbilityDamage);
        AbilityCooldownRemaining = ActiveProfile.AbilityCooldown;
        BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "TacticalShotHit", "Disparo Tático: alvo atingido."));
        break;
    }

    case EVDWCharacterClass::Vampire:
    {
        AVDWEnemyCharacter* Target = CameraMode == EVDWCameraMode::FirstPerson
            ? FindEnemyInView(ActiveProfile.AbilityRange)
            : FindNearestEnemy(ActiveProfile.AbilityRange, false);
        if (!IsValid(Target))
        {
            BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "NoPredatoryTouchTarget", "Nenhum alvo ao alcance do Toque Predatório."));
            return false;
        }

        Resource -= ActiveProfile.AbilityCost;
        ApplyDamageToEnemy(Target, ActiveProfile.AbilityDamage);
        Health = FMath::Min(MaxHealth, Health + ActiveProfile.AbilityHealing);
        BP_OnHealthChanged(Health, MaxHealth);
        AbilityCooldownRemaining = ActiveProfile.AbilityCooldown;
        BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "PredatoryTouchHit", "Toque Predatório: sangue recuperado."));
        break;
    }

    case EVDWCharacterClass::Werewolf:
    {
        const TArray<AVDWEnemyCharacter*> Targets = FindEnemiesInRadius(ActiveProfile.AbilityRange);
        if (Targets.IsEmpty())
        {
            BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "NoFeralTargets", "Nenhum inimigo ao alcance da Ruptura Feral."));
            return false;
        }

        Resource -= ActiveProfile.AbilityCost;
        for (AVDWEnemyCharacter* Target : Targets)
        {
            ApplyDamageToEnemy(Target, ActiveProfile.AbilityDamage);
        }

        bIsFeralForm = true;
        FeralTimeRemaining = ActiveProfile.FeralDuration;
        GetCharacterMovement()->MaxWalkSpeed = 504.0f;
        AbilityCooldownRemaining = ActiveProfile.AbilityCooldown;
        BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "FeralRuptureActivated", "Ruptura Feral: forma feral ativada."));
        break;
    }

    default:
        return false;
    }

    BP_OnResourceChanged(Resource, MaxResource, ResourceName);
    if (CameraMode == EVDWCameraMode::FirstPerson)
    {
        FirstPersonAbilityPulseRemaining = 0.55f;
    }
    return true;
}

float AVDWCharacter::TakeDamage(float DamageAmount, const FDamageEvent& DamageEvent,
    AController* EventInstigator, AActor* DamageCauser)
{
    if (!bIsAlive || !FMath::IsFinite(DamageAmount) || DamageAmount <= 0.0f)
    {
        return 0.0f;
    }

    const float AppliedDamage = FMath::Min(Health, DamageAmount);
    Health = FMath::Max(0.0f, Health - AppliedDamage);
    BP_OnHealthChanged(Health, MaxHealth);

    if (Health <= 0.0f)
    {
        bIsAlive = false;
        bIsFeralForm = false;
        FeralTimeRemaining = 0.0f;
        GetCharacterMovement()->DisableMovement();
        SetActorEnableCollision(false);
        BP_OnCharacterDied();
        BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "PlayerDefeated", "Você foi derrotado. Carregue um save ou reinicie a missão."));
    }

    return AppliedDamage;
}

void AVDWCharacter::GainExperience(int32 Amount)
{
    if (!bIsAlive || Amount <= 0 || Level >= 99)
    {
        return;
    }

    Experience += Amount;
    bool bLeveledUp = false;
    while (Experience >= 100 && Level < 99)
    {
        Experience -= 100;
        ++Level;
        bLeveledUp = true;
    }

    if (Level >= 99)
    {
        Experience = FMath::Min(Experience, 99);
    }

    if (bLeveledUp)
    {
        ApplyClassProfile(false, false);
        Health = FMath::Min(MaxHealth, Health + 10.0f);
        Resource = FMath::Min(MaxResource, Resource + 8.0f);
        BP_OnCombatMessage(FText::Format(
            NSLOCTEXT("VAMPIRE", "LevelUp", "Nível {0} alcançado! Atributos aprimorados."),
            FText::AsNumber(Level)));
        BP_OnHealthChanged(Health, MaxHealth);
        BP_OnResourceChanged(Resource, MaxResource, ResourceName);
    }

    BP_OnExperienceChanged(Experience, Level);
}

bool AVDWCharacter::SaveCharacter(const FString& SlotName, int32 UserIndex)
{
    const FVector CharacterLocation = GetActorLocation();
    if (SlotName.IsEmpty() || SlotName.Len() > 32 || SlotName != SlotName.TrimStartAndEnd() ||
        SlotName.Contains(TEXT("/")) || SlotName.Contains(TEXT("\\")) || SlotName.Contains(TEXT("..")) ||
        UserIndex < 0 || CharacterName.Len() < 2 || CharacterName.Len() > 24 ||
        CharacterName != CharacterName.TrimStartAndEnd() ||
        CharacterName.Contains(TEXT("\\n")) || CharacterName.Contains(TEXT("\\r")) ||
        static_cast<uint8>(CharacterClass) > static_cast<uint8>(EVDWCharacterClass::Werewolf) ||
        !FMath::IsFinite(Health) || !FMath::IsFinite(MaxHealth) ||
        !FMath::IsFinite(Resource) || !FMath::IsFinite(MaxResource) ||
        !FMath::IsFinite(CharacterLocation.X) || !FMath::IsFinite(CharacterLocation.Y) ||
        !FMath::IsFinite(CharacterLocation.Z) || MaxHealth <= 0.0f || MaxResource <= 0.0f ||
        Health < 0.0f || Health > MaxHealth || Resource < 0.0f || Resource > MaxResource ||
        HealthPotions < 0 || HealthPotions > 20 || ResourcePotions < 0 || ResourcePotions > 20 ||
        Level < 1 || Level > 99 || Experience < 0 || Experience > 99 || !bIsAlive)
    {
        return false;
    }

    UVDWCharacterSaveGame* SaveData = Cast<UVDWCharacterSaveGame>(
        UGameplayStatics::CreateSaveGameObject(UVDWCharacterSaveGame::StaticClass()));
    if (!IsValid(SaveData))
    {
        return false;
    }

    SaveData->CharacterClassId = static_cast<uint8>(CharacterClass);
    SaveData->CharacterName = CharacterName;
    SaveData->Level = Level;
    SaveData->Experience = Experience;
    SaveData->Health = Health;
    SaveData->Resource = Resource;
    SaveData->HealthPotions = HealthPotions;
    SaveData->ResourcePotions = ResourcePotions;
    SaveData->CharacterLocation = CharacterLocation;

    return UGameplayStatics::SaveGameToSlot(SaveData, SlotName, UserIndex);
}

bool AVDWCharacter::LoadCharacter(const FString& SlotName, int32 UserIndex)
{
    if (SlotName.IsEmpty() || SlotName.Len() > 32 || SlotName != SlotName.TrimStartAndEnd() ||
        SlotName.Contains(TEXT("/")) || SlotName.Contains(TEXT("\\")) || SlotName.Contains(TEXT("..")) ||
        UserIndex < 0 || !UGameplayStatics::DoesSaveGameExist(SlotName, UserIndex))
    {
        return false;
    }

    const UVDWCharacterSaveGame* SaveData = Cast<UVDWCharacterSaveGame>(
        UGameplayStatics::LoadGameFromSlot(SlotName, UserIndex));
    if (!IsValid(SaveData) ||
        SaveData->SchemaVersion < 1 || SaveData->SchemaVersion > UVDWCharacterSaveGame::CurrentSchemaVersion ||
        SaveData->CharacterClassId > static_cast<uint8>(EVDWCharacterClass::Werewolf) ||
        SaveData->CharacterName.Len() < 2 || SaveData->CharacterName.Len() > 24 ||
        SaveData->CharacterName != SaveData->CharacterName.TrimStartAndEnd() ||
        SaveData->Level < 1 || SaveData->Level > 99 ||
        SaveData->Experience < 0 || SaveData->Experience > 99 ||
        (SaveData->SchemaVersion >= 2 && (SaveData->HealthPotions < 0 || SaveData->HealthPotions > 20 ||
            SaveData->ResourcePotions < 0 || SaveData->ResourcePotions > 20)) ||
        !FMath::IsFinite(SaveData->Health) || !FMath::IsFinite(SaveData->Resource) ||
        SaveData->Health < 0.0f || SaveData->Resource < 0.0f ||
        !FMath::IsFinite(SaveData->CharacterLocation.X) ||
        !FMath::IsFinite(SaveData->CharacterLocation.Y) ||
        !FMath::IsFinite(SaveData->CharacterLocation.Z))
    {
        return false;
    }

    for (const TCHAR Character : SaveData->CharacterName)
    {
        if (Character < 32 || (Character >= 127 && Character <= 159))
        {
            return false;
        }
    }

    CharacterClass = static_cast<EVDWCharacterClass>(SaveData->CharacterClassId);
    CharacterName = SaveData->CharacterName;
    Level = SaveData->Level;
    Experience = SaveData->Experience;
    ApplyClassProfile(false, false);

    Health = FMath::Clamp(SaveData->Health, 0.0f, MaxHealth);
    Resource = FMath::Clamp(SaveData->Resource, 0.0f, MaxResource);
    HealthPotions = SaveData->SchemaVersion >= 2 ? SaveData->HealthPotions : 3;
    ResourcePotions = SaveData->SchemaVersion >= 2 ? SaveData->ResourcePotions : 2;
    bIsAlive = Health > 0.0f;
    CommandTarget.Reset();
    MoveDestination = FVector::ZeroVector;
    bHasMoveDestination = false;
    bIsFeralForm = false;
    FeralTimeRemaining = 0.0f;
    AttackCooldownRemaining = 0.0f;
    AbilityCooldownRemaining = 0.0f;
    GetCharacterMovement()->MaxWalkSpeed = 420.0f;
    SetActorLocation(SaveData->CharacterLocation, false, nullptr, ETeleportType::TeleportPhysics);

    if (bIsAlive)
    {
        SetActorEnableCollision(true);
        GetCharacterMovement()->SetMovementMode(MOVE_Walking);
    }
    else
    {
        SetActorEnableCollision(false);
        GetCharacterMovement()->DisableMovement();
    }

    BP_OnCharacterClassChanged(CharacterClass);
    UpdateClassVisuals();
    BP_OnHealthChanged(Health, MaxHealth);
    BP_OnResourceChanged(Resource, MaxResource, ResourceName);
    BP_OnExperienceChanged(Experience, Level);
    return true;
}

bool AVDWCharacter::SetCharacterName(const FString& NewName)
{
    const FString Trimmed = NewName.TrimStartAndEnd();
    if (Trimmed.Len() < 2 || Trimmed.Len() > 24)
    {
        return false;
    }

    for (const TCHAR Character : Trimmed)
    {
        if (Character < 32 || (Character >= 127 && Character <= 159))
        {
            return false;
        }
    }

    CharacterName = Trimmed;
    return true;
}

void AVDWCharacter::MoveForward(float Value)
{
    if (!bIsAlive || FMath::IsNearlyZero(Value))
    {
        return;
    }

    CommandTarget.Reset();
    bHasMoveDestination = false;
    const float ControlYaw = CameraMode == EVDWCameraMode::Isometric
        ? IsometricBoom->GetComponentRotation().Yaw
        : (Controller ? Controller->GetControlRotation().Yaw : GetActorRotation().Yaw);
    AddMovementInput(FRotationMatrix(FRotator(0.0f, ControlYaw, 0.0f)).GetUnitAxis(EAxis::X), Value);
}

void AVDWCharacter::MoveRight(float Value)
{
    if (!bIsAlive || FMath::IsNearlyZero(Value))
    {
        return;
    }

    CommandTarget.Reset();
    bHasMoveDestination = false;
    const float ControlYaw = CameraMode == EVDWCameraMode::Isometric
        ? IsometricBoom->GetComponentRotation().Yaw
        : (Controller ? Controller->GetControlRotation().Yaw : GetActorRotation().Yaw);
    AddMovementInput(FRotationMatrix(FRotator(0.0f, ControlYaw, 0.0f)).GetUnitAxis(EAxis::Y), Value);
}

void AVDWCharacter::Turn(float Value)
{
    if (bIsAlive && CameraMode == EVDWCameraMode::FirstPerson && !FMath::IsNearlyZero(Value))
    {
        AddControllerYawInput(Value * MouseSensitivity);
    }
}

void AVDWCharacter::LookUp(float Value)
{
    if (bIsAlive && CameraMode == EVDWCameraMode::FirstPerson && !FMath::IsNearlyZero(Value))
    {
        LookPitch = FMath::Clamp(LookPitch + Value * MouseSensitivity, -85.0f, 85.0f);
        FirstPersonPivot->SetRelativeRotation(FRotator(LookPitch, 0.0f, 0.0f));
    }
}

void AVDWCharacter::HandleJumpPressed()
{
    if (bIsAlive)
    {
        Jump();
    }
}

void AVDWCharacter::ToggleCamera()
{
    SetCameraMode(CameraMode == EVDWCameraMode::Isometric
        ? EVDWCameraMode::FirstPerson
        : EVDWCameraMode::Isometric);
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
    PerformBasicAttack();
}

void AVDWCharacter::RequestClassAbility()
{
    ActivateClassAbility();
}

void AVDWCharacter::IssueCommandAtCursor()
{
    if (!bIsAlive)
    {
        return;
    }
    if (CameraMode == EVDWCameraMode::FirstPerson)
    {
        PerformBasicAttack();
        return;
    }

    APlayerController* PlayerController = Cast<APlayerController>(GetController());
    if (!PlayerController)
    {
        return;
    }

    FHitResult Hit;
    if (!PlayerController->GetHitResultUnderCursor(ECC_Visibility, false, Hit) || !Hit.bBlockingHit)
    {
        return;
    }

    if (AVDWEnemyCharacter* Enemy = Cast<AVDWEnemyCharacter>(Hit.GetActor()))
    {
        if (!Enemy->IsDead())
        {
            CommandTarget = Enemy;
            bHasMoveDestination = false;
            return;
        }
    }

    CommandTarget.Reset();
    MoveDestination = Hit.ImpactPoint;
    MoveDestination.Z = GetActorLocation().Z;
    bHasMoveDestination = true;
}

void AVDWCharacter::UseHealthPotion()
{
    if (!bIsAlive || HealthPotions <= 0 || Health >= MaxHealth)
    {
        return;
    }

    --HealthPotions;
    Health = FMath::Min(MaxHealth, Health + 45.0f);
    BP_OnHealthChanged(Health, MaxHealth);
    BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "HealthPotionUsed", "Poção de vida consumida."));
}

void AVDWCharacter::UseResourcePotion()
{
    if (!bIsAlive || ResourcePotions <= 0 || Resource >= MaxResource)
    {
        return;
    }

    --ResourcePotions;
    Resource = FMath::Min(MaxResource, Resource + 40.0f);
    BP_OnResourceChanged(Resource, MaxResource, ResourceName);
    BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "ResourcePotionUsed", "Poção de recurso consumida."));
}

void AVDWCharacter::AddHealthPotion(int32 Quantity)
{
    if (Quantity <= 0)
    {
        return;
    }
    HealthPotions = FMath::Min(20, HealthPotions + FMath::Clamp(Quantity, 0, 20));
    BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "HealthPotionPicked", "Poção de vida recolhida."));
}

void AVDWCharacter::AddResourcePotion(int32 Quantity)
{
    if (Quantity <= 0)
    {
        return;
    }
    ResourcePotions = FMath::Min(20, ResourcePotions + FMath::Clamp(Quantity, 0, 20));
    BP_OnCombatMessage(NSLOCTEXT("VAMPIRE", "ResourcePotionPicked", "Poção de recurso recolhida."));
}

void AVDWCharacter::RequestUseHealthPotion()
{
    UseHealthPotion();
}

void AVDWCharacter::RequestUseResourcePotion()
{
    UseResourcePotion();
}

void AVDWCharacter::RequestSaveGame()
{
    const bool bSaved = SaveCharacter();
    BP_OnCombatMessage(bSaved
        ? NSLOCTEXT("VAMPIRE", "GameSaved", "Personagem salvo.")
        : NSLOCTEXT("VAMPIRE", "GameSaveFailed", "Não foi possível salvar o personagem."));
}

void AVDWCharacter::RequestLoadGame()
{
    const bool bLoaded = LoadCharacter();
    BP_OnCombatMessage(bLoaded
        ? NSLOCTEXT("VAMPIRE", "GameLoaded", "Personagem carregado.")
        : NSLOCTEXT("VAMPIRE", "GameLoadFailed", "Nenhum salvamento válido foi encontrado."));
}

void AVDWCharacter::ZoomCamera(float Value)
{
    if (CameraMode != EVDWCameraMode::Isometric || FMath::IsNearlyZero(Value))
    {
        return;
    }

    IsometricCamera->OrthoWidth = FMath::Clamp(
        IsometricCamera->OrthoWidth - Value * 140.0f, 1450.0f, 3300.0f);
}

void AVDWCharacter::UpdateClassVisuals()
{
    FLinearColor BodyColor(0.11f, 0.045f, 0.04f, 1.0f);
    FLinearColor HeadColor(0.62f, 0.50f, 0.42f, 1.0f);
    FLinearColor CloakColor(0.055f, 0.018f, 0.025f, 1.0f);

    if (CharacterClass == EVDWCharacterClass::Vampire)
    {
        BodyColor = FLinearColor(0.22f, 0.025f, 0.055f, 1.0f);
        HeadColor = FLinearColor(0.72f, 0.68f, 0.64f, 1.0f);
        CloakColor = FLinearColor(0.08f, 0.012f, 0.025f, 1.0f);
    }
    else if (CharacterClass == EVDWCharacterClass::Werewolf)
    {
        BodyColor = FLinearColor(0.30f, 0.20f, 0.10f, 1.0f);
        HeadColor = FLinearColor(0.40f, 0.34f, 0.26f, 1.0f);
        CloakColor = FLinearColor(0.12f, 0.07f, 0.035f, 1.0f);
    }

    if (UMaterialInstanceDynamic* Material = BodyVisual->CreateAndSetMaterialInstanceDynamic(0))
    {
        Material->SetVectorParameterValue(TEXT("Color"), BodyColor);
    }
    if (UMaterialInstanceDynamic* Material = HeadVisual->CreateAndSetMaterialInstanceDynamic(0))
    {
        Material->SetVectorParameterValue(TEXT("Color"), HeadColor);
    }
    if (UMaterialInstanceDynamic* Material = CloakVisual->CreateAndSetMaterialInstanceDynamic(0))
    {
        Material->SetVectorParameterValue(TEXT("Color"), CloakColor);
    }

    FLinearColor LeatherColor(0.10f, 0.055f, 0.04f, 1.0f);
    FLinearColor MetalColor(0.22f, 0.20f, 0.19f, 1.0f);
    FLinearColor MagicColor(0.95f, 0.025f, 0.045f, 1.0f);
    if (CharacterClass == EVDWCharacterClass::Human)
    {
        LeatherColor = FLinearColor(0.13f, 0.15f, 0.18f, 1.0f);
        MetalColor = FLinearColor(0.45f, 0.52f, 0.62f, 1.0f);
        MagicColor = FLinearColor(0.10f, 0.42f, 1.0f, 1.0f);
    }
    else if (CharacterClass == EVDWCharacterClass::Werewolf)
    {
        LeatherColor = FLinearColor(0.20f, 0.13f, 0.075f, 1.0f);
        MetalColor = FLinearColor(0.34f, 0.24f, 0.13f, 1.0f);
        MagicColor = FLinearColor(1.0f, 0.30f, 0.045f, 1.0f);
    }

    const auto ApplyTint = [](UStaticMeshComponent* Component, const FLinearColor& Color)
    {
        if (Component)
        {
            if (UMaterialInstanceDynamic* Material = Component->CreateAndSetMaterialInstanceDynamic(0))
            {
                Material->SetVectorParameterValue(TEXT("Color"), Color);
            }
        }
    };
    ApplyTint(FirstPersonLeftArm, LeatherColor);
    ApplyTint(FirstPersonRightArm, LeatherColor);
    ApplyTint(FirstPersonLeftHand, HeadColor);
    ApplyTint(FirstPersonRightHand, LeatherColor);
    ApplyTint(FirstPersonMagicOrb, MagicColor);
    ApplyTint(FirstPersonSwordBlade, MetalColor);
    ApplyTint(FirstPersonSwordGuard, FLinearColor(0.18f, 0.13f, 0.10f, 1.0f));
    ApplyTint(FirstPersonSwordGrip, LeatherColor);

    FirstPersonMagicLight->SetLightColor(MagicColor);
    FirstPersonWeaponLight->SetLightColor(FLinearColor(0.85f, 0.08f, 0.035f));
}

void AVDWCharacter::UpdateFirstPersonPresentation(float DeltaSeconds)
{
    const float SpeedAlpha = FMath::Clamp(GetVelocity().Size2D() / 420.0f, 0.0f, 1.0f);
    FirstPersonSwayTime += DeltaSeconds * (2.5f + SpeedAlpha * 7.0f);
    FirstPersonAttackPulseRemaining = FMath::Max(0.0f, FirstPersonAttackPulseRemaining - DeltaSeconds);
    FirstPersonAbilityPulseRemaining = FMath::Max(0.0f, FirstPersonAbilityPulseRemaining - DeltaSeconds);

    const float Bob = FMath::Sin(FirstPersonSwayTime) * SpeedAlpha * 2.2f;
    const float SideSway = FMath::Cos(FirstPersonSwayTime * 0.5f) * SpeedAlpha * 1.8f;
    const float AttackAlpha = FirstPersonAttackPulseRemaining / 0.20f;
    const float AbilityAlpha = FirstPersonAbilityPulseRemaining / 0.55f;

    FirstPersonLeftArm->SetRelativeLocation(FVector(48.0f, -58.0f + SideSway, -58.0f + Bob));
    FirstPersonLeftHand->SetRelativeLocation(FVector(78.0f, -55.0f + SideSway, -32.0f + Bob));
    FirstPersonMagicOrb->SetRelativeLocation(FVector(82.0f, -50.0f + SideSway, -18.0f + Bob + AbilityAlpha * 7.0f));
    FirstPersonMagicLight->SetIntensity(900.0f + AbilityAlpha * 6200.0f);
    FirstPersonMagicOrb->SetRelativeScale3D(FVector(0.105f + AbilityAlpha * 0.035f));

    const FVector WeaponSwingOffset(-AttackAlpha * 22.0f, 0.0f, -AttackAlpha * 10.0f);
    FirstPersonRightArm->SetRelativeLocation(FVector(52.0f, 58.0f + SideSway, -62.0f + Bob) + WeaponSwingOffset * 0.20f);
    FirstPersonRightArm->SetRelativeRotation(FRotator(0.0f, 0.0f, 22.0f + AttackAlpha * 7.0f));
    FirstPersonRightHand->SetRelativeLocation(FVector(91.0f, 52.0f + SideSway, -32.0f + Bob) + WeaponSwingOffset * 0.45f);
    FirstPersonSwordBlade->SetRelativeLocation(FVector(135.0f, 53.0f + SideSway, 37.0f + Bob) + WeaponSwingOffset);
    FirstPersonSwordBlade->SetRelativeRotation(FRotator(0.0f, 0.0f, 9.0f + AttackAlpha * 16.0f));
    FirstPersonSwordGuard->SetRelativeLocation(FVector(96.0f, 53.0f + SideSway, -4.0f + Bob) + WeaponSwingOffset * 0.82f);
    FirstPersonSwordGuard->SetRelativeRotation(FRotator(0.0f, 0.0f, AttackAlpha * 5.0f));
    FirstPersonSwordGrip->SetRelativeLocation(FVector(72.0f, 53.0f + SideSway, -26.0f + Bob) + WeaponSwingOffset * 0.68f);
    FirstPersonWeaponLight->SetIntensity(180.0f + AttackAlpha * 900.0f);
}
