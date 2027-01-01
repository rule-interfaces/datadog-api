import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2.CurrentUser {
    public struct AppKey: Sendable {
        package let contract: DatadogContracts.API
        package let appKeyId: String
    }
}

extension Datadog.Path.V2.CurrentUser {
    public func appKey(_ appKeyId: String) -> Datadog.Path.V2.CurrentUser.AppKey { .init(contract: contract, appKeyId: appKeyId) }
}

extension Datadog.Path.V2.CurrentUser.AppKey {
    public func get() async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse { try await self.contract.v2.currentUser.applicationKeys.get(appKeyId: self.appKeyId) }

    public func update(data: Datadog.ApplicationKeyUpdateData) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse {
        try await self.contract.v2.currentUser.applicationKeys.update(appKeyId: self.appKeyId, DatadogContracts2.V2.CurrentUser.ApplicationKeys.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.currentUser.applicationKeys.delete(appKeyId: self.appKeyId) }
}
