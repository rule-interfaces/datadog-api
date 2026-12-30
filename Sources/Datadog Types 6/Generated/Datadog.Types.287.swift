public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyNodeTarget: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ProductAnalyticsJourneyNodeTarget.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .node
        }

        private init(type: Datadog.ProductAnalyticsJourneyNodeTarget.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.ProductAnalyticsJourneyNodeTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyNodeTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case node
    }
}
