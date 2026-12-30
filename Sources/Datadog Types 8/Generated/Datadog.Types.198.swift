public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsCoreWebVitals: Hashable, Sendable, JSON.Coded {
        public var cls: Double?
        public var lcp: Double?
        public var url: String?

        public init(cls: Double? = nil, lcp: Double? = nil, url: String? = nil) {
            self.cls = cls
            self.lcp = lcp
            self.url = url
        }
    }
}
