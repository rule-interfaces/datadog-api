public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAuthConfigRole: Hashable, Sendable, JSON.Coded {
        public var roleName: String
        public var externalId: String?

        public init(roleName: String, externalId: String? = nil) {
            self.roleName = roleName
            self.externalId = externalId
        }
    }
}
