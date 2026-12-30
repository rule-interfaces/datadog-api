public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetpathEndpoint: Hashable, Sendable, JSON.Coded {
        public var hostname: String?

        public init(hostname: String? = nil) {
            self.hostname = hostname
        }
    }
}
