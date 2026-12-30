public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultHealthCheck: Hashable, Sendable, JSON.Coded {
        public var message: [String: String]?
        public var status: Int64?

        public init(message: [String: String]? = nil, status: Int64? = nil) {
            self.message = message
            self.status = status
        }
    }
}
