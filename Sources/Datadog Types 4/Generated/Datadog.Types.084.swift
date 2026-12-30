public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsExclusionFilter: Hashable, Sendable, JSON.Coded {
        public var sampleRate: Double
        public var query: String?
        public var sampleAttribute: String?

        public init(sampleRate: Double, query: String? = nil, sampleAttribute: String? = nil) {
            self.sampleRate = sampleRate
            self.query = query
            self.sampleAttribute = sampleAttribute
        }
    }
}
