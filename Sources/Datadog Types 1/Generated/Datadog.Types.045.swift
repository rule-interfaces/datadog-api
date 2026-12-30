public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateTitleAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String

        public init(title: String) {
            self.title = title
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGroupByHistogram: Hashable, Sendable, JSON.Coded {
        public var interval: Double
        public var max: Double
        public var min: Double

        public init(interval: Double, max: Double, min: Double) {
            self.interval = interval
            self.max = max
            self.min = min
        }
    }
}
