public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Security.Findings {
    public struct Severity: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var severity: Datadog.Path.V2.Security.Findings.Severity { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Severity {
    public func update(data: Datadog.SeverityOverrideRequestData) async throws(Datadog.Failure) -> Datadog.SeverityOverrideResponse {
        try await self.contract.v2.security.findings.severity.update(DatadogContracts1.V2.Security.Findings.Severity.Request.Update(data: data))
    }
}
