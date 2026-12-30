public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableGeoIp: Hashable, Sendable, JSON.Coded {
        public var keyField: String
        public var locale: String
        public var path: String

        public init(keyField: String, locale: String, path: String) {
            self.keyField = keyField
            self.locale = locale
            self.path = path
        }
    }
}
