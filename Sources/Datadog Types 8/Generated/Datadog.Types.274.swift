public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultRouter: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var resolvedHost: String?

        public init(ip: String? = nil, resolvedHost: String? = nil) {
            self.ip = ip
            self.resolvedHost = resolvedHost
        }
    }
}
