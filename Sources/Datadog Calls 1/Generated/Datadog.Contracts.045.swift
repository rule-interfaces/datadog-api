import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_24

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
        try await self.contract.v2.aiGuard.evaluate(DatadogContracts3.V2.AiGuard.Evaluate.RequestValues.CallAsFunction(data: data))
    }
}
