public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.Synthetics.Downtime {
    public struct Test: Sendable {
        package let contract: DatadogContracts.API
        package let downtimeId: String
        package let testId: String
    }
}

extension Datadog.Path.V2.Synthetics.Downtime {
    public func test(_ testId: String) -> Datadog.Path.V2.Synthetics.Downtime.Test { .init(contract: contract, downtimeId: downtimeId, testId: testId) }
}

extension Datadog.Path.V2.Synthetics.Downtime.Test {
    public func replace() async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse {
        try await self.contract.v2.synthetics.downtimes.tests.replace(downtimeId: self.downtimeId, testId: self.testId)
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse {
        try await self.contract.v2.synthetics.downtimes.tests.delete(downtimeId: self.downtimeId, testId: self.testId)
    }
}
