public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultCdnCacheStatus: Hashable, Sendable, JSON.Coded {
        public var cached: Bool?
        public var status: String?

        public init(cached: Bool? = nil, status: String? = nil) {
            self.cached = cached
            self.status = status
        }
    }
}
