import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct AiImpact: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var aiImpact: Datadog.Path.V2.AiImpact { .init(contract: contract) }
}

extension Datadog.Path.V2.AiImpact {
    public struct UserActivity: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AiImpact {
    public var userActivity: Datadog.Path.V2.AiImpact.UserActivity { .init(contract: contract) }
}

extension Datadog.Path.V2.AiImpact.UserActivity {
    public func create(data: [Datadog.AIImpactUserActivityData]) async throws(Datadog.Failure) {
        try await self.contract.v2.aiImpact.userActivity.create(DatadogContracts1.V2.AiImpact.UserActivity.Request.Create(data: data))
    }
}
