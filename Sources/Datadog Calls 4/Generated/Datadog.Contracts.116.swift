public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct ServicenowTickets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var servicenowTickets: Datadog.Path.V2.Security.Findings.ServicenowTickets { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.ServicenowTickets {
    public func create(data: [Datadog.CreateServiceNowTicketRequestData]) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray {
        try await self.contract.v2.security.findings.servicenowTickets.create(DatadogContracts1.V2.Security.Findings.ServicenowTickets.Request.Create(data: data))
    }

    public func update(data: Datadog.AttachServiceNowTicketRequestData) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse {
        try await self.contract.v2.security.findings.servicenowTickets.update(DatadogContracts1.V2.Security.Findings.ServicenowTickets.Request.Update(data: data))
    }
}
