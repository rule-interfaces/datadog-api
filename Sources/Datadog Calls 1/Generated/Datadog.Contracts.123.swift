import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Ci.TestOptimization.Settings {
    public struct Service: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.TestOptimization.Settings {
    public var service: Datadog.Path.V2.Ci.TestOptimization.Settings.Service { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.TestOptimization.Settings.Service {
    public func create(data: Datadog.TestOptimizationGetServiceSettingsRequestData) async throws(Datadog.Failure) -> Datadog.TestOptimizationServiceSettingsResponse {
        try await self.contract.v2.ci.testOptimization.settings.service.create(DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Create(data: data))
    }

    public func update(data: Datadog.TestOptimizationUpdateServiceSettingsRequestData) async throws(Datadog.Failure) -> Datadog.TestOptimizationServiceSettingsResponse {
        try await self.contract.v2.ci.testOptimization.settings.service.update(DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Update(data: data))
    }

    public func delete(data: Datadog.TestOptimizationDeleteServiceSettingsRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.ci.testOptimization.settings.service.delete(DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Delete(data: data))
    }
}
