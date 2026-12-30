public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21

extension Datadog.Path.V2.PostureManagement {
    public struct Finding: Sendable {
        package let contract: DatadogContracts.API
        package let findingId: String
    }
}

extension Datadog.Path.V2.PostureManagement {
    public func finding(_ findingId: String) -> Datadog.Path.V2.PostureManagement.Finding { .init(contract: contract, findingId: findingId) }
}

extension Datadog.Path.V2.PostureManagement.Finding {
    public func get(snapshotTimestamp: Int64? = nil) async throws(Datadog.Failure) -> Datadog.GetFindingResponse {
        try await self.contract.v2.postureManagement.findings.get(findingId: self.findingId, DatadogContracts16.V2.PostureManagement.Findings.Request.GetQuery(snapshotTimestamp: snapshotTimestamp))
    }
}
