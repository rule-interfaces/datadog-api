public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyPathTarget: Hashable, Sendable, JSON.Coded {
        public var end: String
        public var start: String
        public let type: Datadog.ProductAnalyticsJourneyPathTarget.TypeValue

        public init(end: String, start: String) {
            self.end = end
            self.start = start
            self.type = .path
        }

        private init(end: String, start: String, type: Datadog.ProductAnalyticsJourneyPathTarget.TypeValue) {
            self.end = end
            self.start = start
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsJourneyPathTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyPathTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
