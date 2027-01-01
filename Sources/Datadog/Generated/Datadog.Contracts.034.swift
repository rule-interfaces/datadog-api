public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_10
public import Datadog_Types_24

extension Datadog.Path.V2.Case {
    public struct Comment: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case {
    public var comment: Datadog.Path.V2.Case.Comment { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Comment {
    public func create(data: Datadog.CaseComment) async throws(Datadog.Failure) -> Datadog.TimelineResponse {
        try await self.contract.v2.casesValue.comment.create(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Comment.Request.Create(data: data))
    }
}
