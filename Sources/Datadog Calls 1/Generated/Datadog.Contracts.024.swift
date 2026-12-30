import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_13

extension Datadog.Path.V2.Actions {
    public struct AppKey: Sendable {
        package let contract: DatadogContracts.API
        package let appKeyId: String
    }
}

extension Datadog.Path.V2.Actions {
    public func appKey(_ appKeyId: String) -> Datadog.Path.V2.Actions.AppKey { .init(contract: contract, appKeyId: appKeyId) }
}

extension Datadog.Path.V2.Actions.AppKey {
    public func get() async throws(Datadog.Failure) -> Datadog.GetAppKeyRegistrationResponse { try await self.contract.v2.actions.appKeyRegistrations.get(appKeyId: self.appKeyId) }

    public func replace() async throws(Datadog.Failure) -> Datadog.RegisterAppKeyResponse { try await self.contract.v2.actions.appKeyRegistrations.replace(appKeyId: self.appKeyId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.actions.appKeyRegistrations.delete(appKeyId: self.appKeyId) }
}
