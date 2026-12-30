public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1.Experimentation {
    public struct Analytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Experimentation {
    public var analytics: Datadog.Path.V2.LlmObs.V1.Experimentation.Analytics { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Experimentation.Analytics {
    public func create(data: Datadog.LLMObsExperimentationAnalyticsDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentationAnalyticsResponse {
        try await self.contract.v2.llmObs.v1.experimentation.analytics.create(DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Request.Create(data: data))
    }
}
