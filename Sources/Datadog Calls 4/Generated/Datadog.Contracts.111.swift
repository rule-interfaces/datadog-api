public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct LinearIssues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var linearIssues: Datadog.Path.V2.Security.Findings.LinearIssues { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.LinearIssues {
    public func create(data: [Datadog.CreateLinearIssueRequestData]) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray {
        try await self.contract.v2.security.findings.linearIssues.create(DatadogContracts1.V2.Security.Findings.LinearIssues.Request.Create(data: data))
    }

    public func update(data: Datadog.AttachLinearIssueRequestData) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse {
        try await self.contract.v2.security.findings.linearIssues.update(DatadogContracts1.V2.Security.Findings.LinearIssues.Request.Update(data: data))
    }
}
