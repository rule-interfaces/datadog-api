public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccount: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String?
        public var accountId: String?
        public var accountSpecificNamespaceRules: [String: Bool]?
        public var cspmResourceCollectionEnabled: Bool?
        public var excludedRegions: [String]?
        public var extendedResourceCollectionEnabled: Bool?
        public var filterTags: [String]?
        public var hostTags: [String]?
        public var metricsCollectionEnabled: Bool?
        public var resourceCollectionEnabled: Bool?
        public var roleName: String?
        public var secretAccessKey: String?

        public init(
            accessKeyId: String? = nil,
            accountId: String? = nil,
            accountSpecificNamespaceRules: [String: Bool]? = nil,
            cspmResourceCollectionEnabled: Bool? = nil,
            excludedRegions: [String]? = nil,
            extendedResourceCollectionEnabled: Bool? = nil,
            filterTags: [String]? = nil,
            hostTags: [String]? = nil,
            metricsCollectionEnabled: Bool? = nil,
            resourceCollectionEnabled: Bool? = nil,
            roleName: String? = nil,
            secretAccessKey: String? = nil
        ) {
            self.accessKeyId = accessKeyId
            self.accountId = accountId
            self.accountSpecificNamespaceRules = accountSpecificNamespaceRules
            self.cspmResourceCollectionEnabled = cspmResourceCollectionEnabled
            self.excludedRegions = excludedRegions
            self.extendedResourceCollectionEnabled = extendedResourceCollectionEnabled
            self.filterTags = filterTags
            self.hostTags = hostTags
            self.metricsCollectionEnabled = metricsCollectionEnabled
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.roleName = roleName
            self.secretAccessKey = secretAccessKey
        }
    }
}
