public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSResourcesConfig: Hashable, Sendable, JSON.Coded {
        public var cloudSecurityPostureManagementCollection: Bool?
        public var extendedCollection: Bool?

        public init(cloudSecurityPostureManagementCollection: Bool? = nil, extendedCollection: Bool? = nil) {
            self.cloudSecurityPostureManagementCollection = cloudSecurityPostureManagementCollection
            self.extendedCollection = extendedCollection
        }
    }
}
