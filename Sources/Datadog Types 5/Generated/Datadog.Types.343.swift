public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFieldSecretLookup: Hashable, Sendable, JSON.Coded {
        public var secret: String

        public init(secret: String) {
            self.secret = secret
        }
    }
}
