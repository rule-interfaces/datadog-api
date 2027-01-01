import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct AiGuard: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var aiGuard: Datadog.Path.V2.AiGuard { .init(contract: contract) }
}

extension Datadog.Path.V2.AiGuard {
    public struct Evaluate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AiGuard {
    public var evaluate: Datadog.Path.V2.AiGuard.Evaluate { .init(contract: contract) }
}

extension Datadog.Path.V2.AiGuard.Evaluate {
    public func callAsFunction(data: Datadog.AIGuardEvaluateRequestData) async throws(Datadog.Failure) -> Datadog.AIGuardEvaluateResponse {
        try await self.contract.v2.aiGuard.evaluate(DatadogContracts1.V2.AiGuard.Evaluate.RequestValues.CallAsFunction(data: data))
    }
}
