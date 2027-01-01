public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAudienceOccurrenceFilter: Hashable, Sendable, JSON.Coded {
        public var `operator`: String?
        public var value: String?

        public init(operator: String? = nil, value: String? = nil) {
            self.`operator` = `operator`
            self.value = value
        }
    }
}
