public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultHandshake: Hashable, Sendable, JSON.Coded {
        public var request: Datadog.SyntheticsTestResultRequestInfo?
        public var response: Datadog.SyntheticsTestResultResponseInfo?

        public init(request: Datadog.SyntheticsTestResultRequestInfo? = nil, response: Datadog.SyntheticsTestResultResponseInfo? = nil) {
            self.request = request
            self.response = response
        }
    }
}
