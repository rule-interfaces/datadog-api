public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterInput: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var keyPath: [String]?

        public init(address: String, keyPath: [String]? = nil) {
            self.address = address
            self.keyPath = keyPath
        }
    }
}
