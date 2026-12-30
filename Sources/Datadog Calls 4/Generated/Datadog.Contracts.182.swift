public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.EntityContext {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.EntityContext {
    public func callAsFunction(_ id: String) -> Datadog.Path.V2.SecurityMonitoring.EntityContext.Item { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.SecurityMonitoring.EntityContext.Item {
    public func get(from: String? = nil, to: String? = nil, asOf: String? = nil) async throws(Datadog.Failure) -> Datadog.SingleEntityContextResponse {
        try await self.contract.v2.securityMonitoring.entityContext.get(id: self.id, DatadogContracts2.V2.SecurityMonitoring.EntityContext.Request.GetQuery(from: from, to: to, asOf: asOf))
    }
}
