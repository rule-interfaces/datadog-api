public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Security.Findings {
    public struct Assignee: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var assignee: Datadog.Path.V2.Security.Findings.Assignee { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Assignee {
    public func update(data: Datadog.AssigneeRequestData) async throws(Datadog.Failure) -> Datadog.AssigneeResponse {
        try await self.contract.v2.security.findings.assignee.update(DatadogContracts1.V2.Security.Findings.Assignee.Request.Update(data: data))
    }
}
