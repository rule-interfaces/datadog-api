public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelinePrometheusRemoteWriteSourceValidToken: Hashable, Sendable, JSON.Coded {
        public var tokenKey: String
        public var enabled: Bool?
        public var pathToToken: Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken?

        public init(tokenKey: String, enabled: Bool? = nil, pathToToken: Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken? = nil) {
            self.tokenKey = tokenKey
            self.enabled = enabled
            self.pathToToken = pathToToken
        }
    }
}
