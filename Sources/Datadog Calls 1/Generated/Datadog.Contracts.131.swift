import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.Ci.TestOptimization.Settings {
    public struct Policies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.TestOptimization.Settings {
    public var policies: Datadog.Path.V2.Ci.TestOptimization.Settings.Policies { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.TestOptimization.Settings.Policies {
    public func create(data: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData) async throws(Datadog.Failure) -> Datadog.TestOptimizationFlakyTestsManagementPoliciesResponse {
        try await self.contract.v2.ci.testOptimization.settings.policies.create(DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request.Create(data: data))
    }

    public func update(data: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData) async throws(Datadog.Failure) -> Datadog.TestOptimizationFlakyTestsManagementPoliciesResponse {
        try await self.contract.v2.ci.testOptimization.settings.policies.update(DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request.Update(data: data))
    }
}
