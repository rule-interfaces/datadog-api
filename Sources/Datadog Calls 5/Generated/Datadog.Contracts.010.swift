public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_10

extension Datadog.Path.V2.SiemHistoricalDetections.Jobs {
    public struct SignalConvert: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Jobs {
    public var signalConvert: Datadog.Path.V2.SiemHistoricalDetections.Jobs.SignalConvert { .init(contract: contract) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Jobs.SignalConvert {
    public func callAsFunction(data: Datadog.ConvertJobResultsToSignalsData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.siemHistoricalDetections.jobs.signalConvert(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.SignalConvert.RequestValues.CallAsFunction(data: data))
    }
}
