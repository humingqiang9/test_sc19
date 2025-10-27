// PlayerInputHandler.h
#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "PlayerInputHandler.generated.h"

// Declare delegates for input events
DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FOnMoveForwardSignature, float, Value);
DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FOnMoveRightSignature, float, Value);
DECLARE_DYNAMIC_MULTICAST_DELEGATE(FOnJumpPressedSignature);
DECLARE_DYNAMIC_MULTICAST_DELEGATE(FOnJumpReleasedSignature);
DECLARE_DYNAMIC_MULTICAST_DELEGATE(FOnFirePressedSignature);

UCLASS(ClassGroup = (Custom), meta = (BlueprintSpawnableComponent))
class UNREALGAME_API UPlayerInputHandler : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UPlayerInputHandler();

	// Delegate events for input
	UPROPERTY(BlueprintAssignable)
	FOnMoveForwardSignature OnMoveForwardDelegate;

	UPROPERTY(BlueprintAssignable)
	FOnMoveRightSignature OnMoveRightDelegate;

	UPROPERTY(BlueprintAssignable)
	FOnJumpPressedSignature OnJumpPressedDelegate;

	UPROPERTY(BlueprintAssignable)
	FOnJumpReleasedSignature OnJumpReleasedDelegate;

	UPROPERTY(BlueprintAssignable)
	FOnFirePressedSignature OnFirePressedDelegate;

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Input handling functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void JumpPressed();
	void JumpReleased();
	void FirePressed();

private:
	// Setup input bindings
	void SetupInputBindings(class APlayerController* PlayerController);
};