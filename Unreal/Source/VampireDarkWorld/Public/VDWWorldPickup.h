#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "VDWWorldPickup.generated.h"

class USphereComponent;
class UPrimitiveComponent;
class UStaticMeshComponent;

UENUM(BlueprintType)
enum class EVDWPickupType : uint8
{
    HealthPotion UMETA(DisplayName = "Poção de Vida"),
    ResourcePotion UMETA(DisplayName = "Poção de Recurso")
};

UCLASS()
class VAMPIREDARKWORLD_API AVDWWorldPickup : public AActor
{
    GENERATED_BODY()

public:
    AVDWWorldPickup();

    void SetPickupType(EVDWPickupType NewType);

    UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "VAMPIRE|Loot")
    EVDWPickupType PickupType = EVDWPickupType::HealthPotion;

protected:
    virtual void BeginPlay() override;

private:
    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Loot")
    TObjectPtr<USphereComponent> PickupCollision;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Loot")
    TObjectPtr<UStaticMeshComponent> PickupVisual;

    void RefreshPickupVisual();

    UFUNCTION()
    void HandleOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor,
        UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep,
        const FHitResult& SweepResult);
};
