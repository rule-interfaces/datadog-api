public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_19

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Uptimes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var uptimes: Datadog.Path.V1.Synthetics.Tests.Uptimes { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Uptimes {
    public func create(fromTs: Int64, publicIds: [String], toTs: Int64) async throws(Datadog.Failure) -> [Datadog.SyntheticsTestUptime] {
        try await self.contract.v1.synthetics.tests.uptimes.create(DatadogContracts23.V1.Synthetics.Tests.Uptimes.Request.Create(fromTs: fromTs, publicIds: publicIds, toTs: toTs))
    }
}
