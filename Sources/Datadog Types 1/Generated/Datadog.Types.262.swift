public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetRisks: Hashable, Sendable, JSON.Coded {
        public var inProduction: Bool
        public var hasAccessToSensitiveData: Bool?
        public var hasPrivilegedAccess: Bool?
        public var isPubliclyAccessible: Bool?
        public var underAttack: Bool?

        public init(inProduction: Bool, hasAccessToSensitiveData: Bool? = nil, hasPrivilegedAccess: Bool? = nil, isPubliclyAccessible: Bool? = nil, underAttack: Bool? = nil) {
            self.inProduction = inProduction
            self.hasAccessToSensitiveData = hasAccessToSensitiveData
            self.hasPrivilegedAccess = hasPrivilegedAccess
            self.isPubliclyAccessible = isPubliclyAccessible
            self.underAttack = underAttack
        }
    }
}
