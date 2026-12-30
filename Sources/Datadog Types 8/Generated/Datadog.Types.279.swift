public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultRedirect: Hashable, Sendable, JSON.Coded {
        public var location: String?
        public var statusCode: Int64?

        public init(location: String? = nil, statusCode: Int64? = nil) {
            self.location = location
            self.statusCode = statusCode
        }
    }
}
