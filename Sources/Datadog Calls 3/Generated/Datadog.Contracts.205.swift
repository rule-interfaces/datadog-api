public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct OrgConnections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgConnections: Datadog.Path.V2.OrgConnections { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgConnections {
    public func list(sinkOrgId: String? = nil, sourceOrgId: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Datadog.Failure) -> Datadog.OrgConnectionListResponse {
        try await self.contract.v2.orgConnections.list(DatadogContracts16.V2.OrgConnections.Request.ListQuery(sinkOrgId: sinkOrgId, sourceOrgId: sourceOrgId, limit: limit, offset: offset))
    }

    public func create(data: Datadog.OrgConnectionCreate) async throws(Datadog.Failure) -> Datadog.OrgConnectionResponse {
        try await self.contract.v2.orgConnections.create(DatadogContracts16.V2.OrgConnections.Request.Create(data: data))
    }
}
