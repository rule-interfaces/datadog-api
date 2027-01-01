public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyComputedColumn: Hashable, Sendable, JSON.Coded {
        public let name: Datadog.ProductAnalyticsJourneyComputedColumn.Name

        public init() {
            self.name = .firstConversionTimestamps
        }

        private init(name: Datadog.ProductAnalyticsJourneyComputedColumn.Name) {
            self.name = name
        }
    }
}

extension Datadog.ProductAnalyticsJourneyComputedColumn.Name {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsJourneyComputedColumn {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case firstConversionTimestamps = "first_conversion_timestamps"
    }
}
