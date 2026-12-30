public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_21
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlags {
    public struct History: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public var history: Datadog.Path.V2.FeatureFlags.History { .init(contract: contract) }
}

extension Datadog.Path.V2.FeatureFlags.History {
    public func list(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        teams: [String]? = nil,
        tags: [String]? = nil,
        featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        includeSuggestionEvents: Bool? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListFeatureFlagHistoryResponse {
        try await self.contract.v2.featureFlags.history.list(
            DatadogContracts9.V2.FeatureFlags.History.Request.ListQuery(
                startDate: startDate,
                endDate: endDate,
                teams: teams,
                tags: tags,
                featureFlagId: featureFlagId,
                environmentId: environmentId,
                includeSuggestionEvents: includeSuggestionEvents,
                pageLimit: pageLimit,
                pageOffset: pageOffset
            )
        )
    }
}
