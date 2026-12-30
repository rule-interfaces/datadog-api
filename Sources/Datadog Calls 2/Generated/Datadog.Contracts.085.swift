public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2 {
    public struct Hamr: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var hamr: Datadog.Path.V2.Hamr { .init(contract: contract) }
}

extension Datadog.Path.V2.Hamr {
    public func get() async throws(Datadog.Failure) -> Datadog.HamrOrgConnectionResponse { try await self.contract.v2.hamr.get() }

    public func create(data: Datadog.HamrOrgConnectionDataRequest) async throws(Datadog.Failure) -> Datadog.HamrOrgConnectionResponse {
        try await self.contract.v2.hamr.create(DatadogContracts10.V2.Hamr.Request.Create(data: data))
    }
}
