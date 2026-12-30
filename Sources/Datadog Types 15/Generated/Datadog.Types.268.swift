public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultCdnProviderInfo: Hashable, Sendable, JSON.Coded {
        public var cache: Datadog.SyntheticsTestResultCdnCacheStatus?
        public var provider: String?

        public init(cache: Datadog.SyntheticsTestResultCdnCacheStatus? = nil, provider: String? = nil) {
            self.cache = cache
            self.provider = provider
        }
    }
}
