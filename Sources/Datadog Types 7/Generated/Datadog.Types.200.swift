import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityConfigRisks: Hashable, Sendable, JSON.Coded {
        @Named("hasIdentityRisk")
        public var hasIdentityRisk: Bool
        @Named("hasMisconfiguration")
        public var hasMisconfiguration: Bool
        @Named("hasPrivilegedRole")
        public var hasPrivilegedRole: Bool
        @Named("isPrivileged")
        public var isPrivileged: Bool
        @Named("isProduction")
        public var isProduction: Bool
        @Named("isPubliclyAccessible")
        public var isPubliclyAccessible: Bool

        public init(hasIdentityRisk: Bool, hasMisconfiguration: Bool, hasPrivilegedRole: Bool, isPrivileged: Bool, isProduction: Bool, isPubliclyAccessible: Bool) {
            self.hasIdentityRisk = hasIdentityRisk
            self.hasMisconfiguration = hasMisconfiguration
            self.hasPrivilegedRole = hasPrivilegedRole
            self.isPrivileged = isPrivileged
            self.isProduction = isProduction
            self.isPubliclyAccessible = isPubliclyAccessible
        }
    }
}
