#pragma once

#include "CoreMinimal.h"
#include "GameFramework/SaveGame.h"
#include "VDWCharacterSaveGame.generated.h"

UCLASS()
class VAMPIREDARKWORLD_API UVDWCharacterSaveGame : public USaveGame
{
    GENERATED_BODY()

public:
    static constexpr int32 CurrentSchemaVersion = 2;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    int32 SchemaVersion = CurrentSchemaVersion;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    uint8 CharacterClassId = 0;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    FString CharacterName = TEXT("Sobrevivente");

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    int32 Level = 1;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    int32 Experience = 0;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    float Health = 100.0f;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    float Resource = 80.0f;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    int32 HealthPotions = 3;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    int32 ResourcePotions = 2;

    UPROPERTY(VisibleAnywhere, Category = "VAMPIRE|Save")
    FVector CharacterLocation = FVector::ZeroVector;
};
