public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2.ServiceAccount {
    public struct AppKey: Sendable {
        package let contract: DatadogContracts.API
        package let serviceAccountId: String
        package let appKeyId: String
    }
}

extension Datadog.Path.V2.ServiceAccount {
    public func appKey(_ appKeyId: String) -> Datadog.Path.V2.ServiceAccount.AppKey { .init(contract: contract, serviceAccountId: serviceAccountId, appKeyId: appKeyId) }
}

extension Datadog.Path.V2.ServiceAccount.AppKey {
    public func get() async throws(Datadog.Failure) -> Datadog.PartialApplicationKeyResponse {
        try await self.contract.v2.serviceAccounts.applicationKeys.get(serviceAccountId: self.serviceAccountId, appKeyId: self.appKeyId)
    }

    public func update(data: Datadog.ApplicationKeyUpdateData) async throws(Datadog.Failure) -> Datadog.PartialApplicationKeyResponse {
        try await self.contract.v2.serviceAccounts.applicationKeys.update(
            serviceAccountId: self.serviceAccountId,
            appKeyId: self.appKeyId,
            DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.serviceAccounts.applicationKeys.delete(serviceAccountId: self.serviceAccountId, appKeyId: self.appKeyId) }
}
