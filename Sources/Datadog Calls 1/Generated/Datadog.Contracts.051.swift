import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct AnonymizeUsers: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var anonymizeUsers: Datadog.Path.V2.AnonymizeUsers { .init(contract: contract) }
}

extension Datadog.Path.V2.AnonymizeUsers {
    public func replace(data: Datadog.AnonymizeUsersRequestData) async throws(Datadog.Failure) -> Datadog.AnonymizeUsersResponse {
        try await self.contract.v2.anonymizeUsers.replace(DatadogContracts3.V2.AnonymizeUsers.Request.Replace(data: data))
    }
}
