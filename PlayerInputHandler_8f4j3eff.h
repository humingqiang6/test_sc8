// PlayerInputHandler.h
// Unreal Engine C++ class header for handling player input
// Generated randomly named file

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "InputAction.h"
#include "InputMappingContext.h"
#include "PlayerInputHandler.generated.h"

// Forward declarations
class UInputComponent;
class UEnhancedInputLocalPlayerSubsystem;
class ACharacter;

UCLASS()
class GAMEPLAY_API APlayerInputHandler : public AActor
{
	GENERATED_BODY()

public:
	// Constructor
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

	// Setup player input bindings
	virtual void SetupPlayerInputComponent(UInputComponent* PlayerInputComponent) override;

public:
	// Get movement vector
	UFUNCTION(BlueprintCallable, Category = "Input")
	FVector GetMovementVector() const;

	// Set movement vector
	UFUNCTION(BlueprintCallable, Category = "Input")
	void SetMovementVector(const FVector& NewMovementVector);

	// Set look sensitivity
	UFUNCTION(BlueprintCallable, Category = "Input")
	void SetLookSensitivity(float NewSensitivity);

	// Get look sensitivity
	UFUNCTION(BlueprintCallable, Category = "Input")
	float GetLookSensitivity() const { return LookSensitivity; }

	// Fire event delegate
	UFUNCTION(BlueprintImplementableEvent, Category = "Input")
	void OnFireEvent();

private:
	// Input actions
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	UInputAction* MoveAction = nullptr;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	UInputAction* LookAction = nullptr;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	UInputAction* JumpAction = nullptr;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	UInputAction* FireAction = nullptr;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	UInputAction* CrouchAction = nullptr;

	// Input mapping context
	UPROPERTY(EditDefaultsOnly, Category = "Input")
	UInputMappingContext* InputMappingContext = nullptr;

	// Movement vector
	FVector MovementVector = FVector::ZeroVector;

	// Look sensitivity
	float LookSensitivity = 1.0f;

	// Input handler functions
	UFUNCTION()
	void OnMove(const FInputActionValue& InputActionValue);

	UFUNCTION()
	void OnLook(const FInputActionValue& InputActionValue);

	UFUNCTION()
	void OnJump(const FInputActionValue& InputActionValue);

	UFUNCTION()
	void OnFire(const FInputActionValue& InputActionValue);

	UFUNCTION()
	void OnCrouchStarted(const FInputActionValue& InputActionValue);

	UFUNCTION()
	void OnCrouchEnded(const FInputActionValue& InputActionValue);
};
