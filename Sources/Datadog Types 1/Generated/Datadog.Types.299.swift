public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelAutomaticPricingMapping: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var revision: String
        public var scope: String
        public var version: Int64

        public init(id: String, revision: String, scope: String, version: Int64) {
            self.id = id
            self.revision = revision
            self.scope = scope
            self.version = version
        }
    }
}
