public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlags.History {
    public struct Export: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.FeatureFlags.History {
    public var export: Datadog.Path.V2.FeatureFlags.History.Export { .init(contract: contract) }
}

extension Datadog.Path.V2.FeatureFlags.History.Export {
    public func callAsFunction(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        teams: [String]? = nil,
        tags: [String]? = nil,
        featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        includeSuggestionEvents: Bool? = nil
    ) async throws(Datadog.Failure) -> String {
        try await self.contract.v2.featureFlags.history.export(
            DatadogContracts9.V2.FeatureFlags.History.Export.RequestValues.CallAsFunctionQuery(
                startDate: startDate,
                endDate: endDate,
                teams: teams,
                tags: tags,
                featureFlagId: featureFlagId,
                environmentId: environmentId,
                includeSuggestionEvents: includeSuggestionEvents
            )
        )
    }
}
