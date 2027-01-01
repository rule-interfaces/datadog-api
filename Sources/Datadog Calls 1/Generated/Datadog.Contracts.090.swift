import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Cases {
    public struct Link: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var link: Datadog.Path.V2.Cases.Link { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Link {
    public func list(entityType: String, entityId: String, relationship: String? = nil) async throws(Datadog.Failure) -> Datadog.CaseLinksResponse {
        try await self.contract.v2.casesValue.link.list(DatadogContracts1.V2.CasesValue.Link.Request.ListQuery(entityType: entityType, entityId: entityId, relationship: relationship))
    }

    public func create(data: Datadog.CaseLinkCreate) async throws(Datadog.Failure) -> Datadog.CaseLinkResponse {
        try await self.contract.v2.casesValue.link.create(DatadogContracts1.V2.CasesValue.Link.Request.Create(data: data))
    }
}
