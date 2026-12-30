public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDnsRecord: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var values: [String]?

        public init(type: String? = nil, values: [String]? = nil) {
            self.type = type
            self.values = values
        }
    }
}
