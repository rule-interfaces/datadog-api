public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultVitalsMetrics: Hashable, Sendable, JSON.Coded {
        public var cls: Double?
        public var fcp: Double?
        public var inp: Double?
        public var lcp: Double?
        public var ttfb: Double?
        public var url: String?

        public init(cls: Double? = nil, fcp: Double? = nil, inp: Double? = nil, lcp: Double? = nil, ttfb: Double? = nil, url: String? = nil) {
            self.cls = cls
            self.fcp = fcp
            self.inp = inp
            self.lcp = lcp
            self.ttfb = ttfb
            self.url = url
        }
    }
}
