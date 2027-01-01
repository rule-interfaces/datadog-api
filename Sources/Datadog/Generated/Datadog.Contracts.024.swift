public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct AppKey: Sendable {
        package let contract: DatadogContracts.API
        package let appKeyId: String
    }
}

extension Datadog.Path.V2 {
    public func appKey(_ appKeyId: String) -> Datadog.Path.V2.AppKey { .init(contract: contract, appKeyId: appKeyId) }
}

extension Datadog.Path.V2.AppKey {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse {
        try await self.contract.v2.applicationKeys.get(appKeyId: self.appKeyId, DatadogContracts1.V2.ApplicationKeys.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.ApplicationKeyUpdateData) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse {
        try await self.contract.v2.applicationKeys.update(appKeyId: self.appKeyId, DatadogContracts1.V2.ApplicationKeys.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.applicationKeys.delete(appKeyId: self.appKeyId) }
}
