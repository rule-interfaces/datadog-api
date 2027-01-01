public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_16
public import Datadog_Types_22

extension Datadog.Path.V2.Case {
    public struct Insights: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case {
    public var insights: Datadog.Path.V2.Case.Insights { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Insights {
    public func replace(data: Datadog.CaseInsightsData) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.insights.replace(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Insights.Request.Replace(data: data))
    }

    public func delete(data: Datadog.CaseInsightsData) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.insights.delete(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Insights.Request.Delete(data: data))
    }
}
