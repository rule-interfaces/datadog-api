public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_11

extension Datadog.Path.V2.Governance.Detections {
    public struct Mitigate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance.Detections {
    public var mitigate: Datadog.Path.V2.Governance.Detections.Mitigate { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.Detections.Mitigate {
    public func callAsFunction(data: Datadog.GovernanceMitigationRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.governance.detections.mitigate(DatadogContracts9.V2.Governance.Detections.Mitigate.RequestValues.CallAsFunction(data: data))
    }
}
