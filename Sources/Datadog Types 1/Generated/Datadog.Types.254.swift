public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedWaterfallResponseAttributesCriteria: Hashable, Sendable, JSON.Coded {
        public var metric: Datadog.AggregatedWaterfallResponseAttributesCriteria.Metric
        public var max: Double?
        public var min: Double?

        public init(metric: Datadog.AggregatedWaterfallResponseAttributesCriteria.Metric, max: Double? = nil, min: Double? = nil) {
            self.metric = metric
            self.max = max
            self.min = min
        }
    }
}

extension Datadog.AggregatedWaterfallResponseAttributesCriteria.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "loading_time": .loadingTime
            case "largest_contentful_paint": .largestContentfulPaint
            case "first_contentful_paint": .firstContentfulPaint
            case "interaction_to_next_paint": .interactionToNextPaint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .loadingTime: "loading_time"
        case .largestContentfulPaint: "largest_contentful_paint"
        case .firstContentfulPaint: "first_contentful_paint"
        case .interactionToNextPaint: "interaction_to_next_paint"
        case .other(let value): value
        }
    }
}

extension Datadog.AggregatedWaterfallResponseAttributesCriteria {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loadingTime
        case largestContentfulPaint
        case firstContentfulPaint
        case interactionToNextPaint
        case other(String)
    }
}
