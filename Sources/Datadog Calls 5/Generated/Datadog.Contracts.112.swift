public import Datadog_Calls_1
public import Datadog_Contracts_20
public import Datadog_Types_23

extension Datadog.Path.V2.Synthetics.Test {
    public struct Results: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test {
    public var results: Datadog.Path.V2.Synthetics.Test.Results { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.Results {
    public func list(
        fromTs: Int64? = nil,
        toTs: Int64? = nil,
        status: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.Status? = nil,
        runType: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.RunType? = nil,
        probeDc: [String]? = nil,
        deviceId: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsTestLatestResultsResponse {
        try await self.contract.v2.synthetics.tests.results.list(
            publicId: self.publicId,
            DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery(fromTs: fromTs, toTs: toTs, status: status, runType: runType, probeDc: probeDc, deviceId: deviceId)
        )
    }
}
