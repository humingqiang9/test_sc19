// PlayerInputHandler.cpp
#include "PlayerInputHandler.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"

// Constructor
UPlayerInputHandler::UPlayerInputHandler()
{
	// Set this component to be initialized when the game starts
	PrimaryComponentTick.bCanEverTick = true;
}

// Called when the game starts
void UPlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Get the player controller
	APlayerController* PlayerController = GetWorld()->GetFirstPlayerController();
	if (PlayerController)
	{
		// Bind input functions
		SetupInputBindings(PlayerController);
	}
}

// Called every frame
void UPlayerInputHandler::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);
}

void UPlayerInputHandler::SetupInputBindings(APlayerController* PlayerController)
{
	if (UInputComponent* InputComponent = PlayerController->InputComponent)
	{
		// Bind movement input
		InputComponent->BindAxis("MoveForward", this, &UPlayerInputHandler::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &UPlayerInputHandler::MoveRight);
		
		// Bind action input
		InputComponent->BindAction("Jump", IE_Pressed, this, &UPlayerInputHandler::JumpPressed);
		InputComponent->BindAction("Jump", IE_Released, this, &UPlayerInputHandler::JumpReleased);
		InputComponent->BindAction("Fire", IE_Pressed, this, &UPlayerInputHandler::FirePressed);
	}
}

void UPlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		OnMoveForwardDelegate.Broadcast(Value);
	}
}

void UPlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		OnMoveRightDelegate.Broadcast(Value);
	}
}

void UPlayerInputHandler::JumpPressed()
{
	// Handle jump pressed
	OnJumpPressedDelegate.Broadcast();
}

void UPlayerInputHandler::JumpReleased()
{
	// Handle jump released
	OnJumpReleasedDelegate.Broadcast();
}

void UPlayerInputHandler::FirePressed()
{
	// Handle fire pressed
	OnFirePressedDelegate.Broadcast();
}