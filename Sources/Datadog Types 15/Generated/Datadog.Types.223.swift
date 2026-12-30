public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultExecutionInfo: Hashable, Sendable, JSON.Coded {
        public var duration: Datadog.SyntheticsTestResultDuration?
        public var errorMessage: String?
        public var isFastRetry: Bool?
        public var timings: JSON?
        public var tunnel: Bool?
        public var unhealthy: Bool?

        public init(duration: Datadog.SyntheticsTestResultDuration? = nil, errorMessage: String? = nil, isFastRetry: Bool? = nil, timings: JSON? = nil, tunnel: Bool? = nil, unhealthy: Bool? = nil) {
            self.duration = duration
            self.errorMessage = errorMessage
            self.isFastRetry = isFastRetry
            self.timings = timings
            self.tunnel = tunnel
            self.unhealthy = unhealthy
        }
    }
}
