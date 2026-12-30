public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_12
public import Datadog_Types_17

extension Datadog.Path.V2.Security.Siem.IocExplorer {
    public struct Triage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Siem.IocExplorer {
    public var triage: Datadog.Path.V2.Security.Siem.IocExplorer.Triage { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Siem.IocExplorer.Triage {
    public func callAsFunction(data: Datadog.IoCTriageWriteRequestData) async throws(Datadog.Failure) -> Datadog.IoCTriageWriteResponse {
        try await self.contract.v2.security.siem.iocExplorer.triage(DatadogContracts1.V2.Security.Siem.IocExplorer.Triage.RequestValues.CallAsFunction(data: data))
    }
}
