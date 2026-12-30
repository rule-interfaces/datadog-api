public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_21
public import Datadog_Types_6

extension Datadog.Path.V1 {
    public struct Org: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var org: Datadog.Path.V1.Org { .init(contract: contract) }
}

extension Datadog.Path.V1.Org {
    public func list() async throws(Datadog.Failure) -> Datadog.OrganizationListResponse { try await self.contract.v1.org.list() }

    public func create(
        name: String,
        billing: Datadog.OrganizationBilling? = nil,
        subscription: Datadog.OrganizationSubscription? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrganizationCreateResponse {
        try await self.contract.v1.org.create(DatadogContracts23.V1.Org.Request.Create(name: name, billing: billing, subscription: subscription))
    }
}
