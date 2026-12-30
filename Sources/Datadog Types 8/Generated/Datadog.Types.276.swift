public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultWebSocketClose: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        public var statusCode: Int64?

        public init(reason: String? = nil, statusCode: Int64? = nil) {
            self.reason = reason
            self.statusCode = statusCode
        }
    }
}
