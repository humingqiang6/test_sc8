// PlayerInputHandler.cpp
// Unreal Engine C++ class for handling player input
// Generated randomly named file

#include "PlayerInputHandler.h"
#include "InputMappingContext.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "GameFramework/PlayerController.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
	// Set this actor to call Tick() every frame
	PrimaryActorTick.bCanEverTick = false;

	// Create component for input handling
	InputComponent = CreateDefaultSubobject<UInputComponent>(TEXT("InputComponent"));
}

// Begin play - setup input mappings
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the local player controller
	APlayerController* PlayerController = GetWorld()->GetFirstPlayerController();
	if (PlayerController)
	{
		// Get the enhanced input subsystem
		UEnhancedInputLocalPlayerSubsystem* InputSubsystem = PlayerController->GetPlayerSubsystem<UEnhancedInputLocalPlayerSubsystem>();
		if (InputSubsystem)
		{
			// Add the input mapping context
			InputSubsystem->AddMappingContext(InputMappingContext, 0);
		}
	}
}

// Setup input binding
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerInputComponent))
	{
		// Bind movement actions
		EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::OnMove);
		
		// Bind look actions
		EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::OnLook);
		
		// Bind jump action
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::OnJump);
		
		// Bind fire action
		EnhancedInputComponent->BindAction(FireAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::OnFire);
		
		// Bind crouch action
		EnhancedInputComponent->BindAction(CrouchAction, ETriggerEvent::Started, this, &APlayerInputHandler::OnCrouchStarted);
		EnhancedInputComponent->BindAction(CrouchAction, ETriggerEvent::Completed, this, &APlayerInputHandler::OnCrouchEnded);
	}
}

// Input handler functions
void APlayerInputHandler::OnMove(const FInputActionValue& InputActionValue)
{
	const FVector2D MovementValue = InputActionValue.Get<FVector2D>();
	
	if (Controller != nullptr)
	{
		// Get rotation of controller (pitch, yaw, roll)
		const FRotator Rotation = Controller->GetControlRotation();
		const FRotator YawRotation(0, Rotation.Yaw, 0);
		
		// Get forward and right vectors
		const FVector Forward = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
		const FVector Right = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
		
		// Calculate movement vector
		MovementVector = (Forward * MovementValue.Y + Right * MovementValue.X).GetSafeNormal();
	}
}

void APlayerInputHandler::OnLook(const FInputActionValue& InputActionValue)
{
	const FVector2D LookValue = InputActionValue.Get<FVector2D>();
	
	if (Controller != nullptr)
	{
		// Add yaw and pitch input
		AddControllerYawInput(LookValue.X * LookSensitivity);
		AddControllerPitchInput(LookValue.Y * LookSensitivity);
	}
}

void APlayerInputHandler::OnJump(const FInputActionValue& InputActionValue)
{
	// Trigger jump
	if (GetCharacter())
	{
		GetCharacter()->Jump();
	}
}

void APlayerInputHandler::OnFire(const FInputActionValue& InputActionValue)
{
	// Handle fire action
	OnFireEvent();
}

void APlayerInputHandler::OnCrouchStarted(const FInputActionValue& InputActionValue)
{
	// Start crouching
	if (GetCharacter())
	{
		GetCharacter()->StartCrouch();
	}
}

void APlayerInputHandler::OnCrouchEnded(const FInputActionValue& InputActionValue)
{
	// Stop crouching
	if (GetCharacter())
	{
		GetCharacter()->EndCrouch();
	}
}

// Get movement vector
FVector APlayerInputHandler::GetMovementVector() const
{
	return MovementVector;
}

// Set movement vector
void APlayerInputHandler::SetMovementVector(const FVector& NewMovementVector)
{
	MovementVector = NewMovementVector;
}

// Set look sensitivity
void APlayerInputHandler::SetLookSensitivity(float NewSensitivity)
{
	LookSensitivity = FMath::Clamp(NewSensitivity, 0.1f, 10.0f);
}

// Fire event delegate
void APlayerInputHandler::OnFireEvent()
{
	// Implement fire logic here
	// This could spawn projectiles, play effects, etc.
}
