public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterScope: Hashable, Sendable, JSON.Coded {
        public var env: String?
        public var service: String?

        public init(env: String? = nil, service: String? = nil) {
            self.env = env
            self.service = service
        }
    }
}
