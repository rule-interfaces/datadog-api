import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot1: Hashable, Sendable, JSON.Coded {
        @Named("dd-service")
        public var ddService: String
        @Named("schema-version")
        public let schemaVersion: Datadog.ServiceDefinitionV2Dot1.SchemaVersion
        public var application: String?
        public var contacts: [Datadog.ServiceDefinitionV2Dot1Contact]?
        public var description: String?
        public var extensions: JSON?
        public var integrations: Datadog.ServiceDefinitionV2Dot1Integrations?
        public var lifecycle: String?
        public var links: [Datadog.ServiceDefinitionV2Dot1Link]?
        public var tags: [String]?
        public var team: String?
        public var tier: String?

        public init(
            ddService: String,
            application: String? = nil,
            contacts: [Datadog.ServiceDefinitionV2Dot1Contact]? = nil,
            description: String? = nil,
            extensions: JSON? = nil,
            integrations: Datadog.ServiceDefinitionV2Dot1Integrations? = nil,
            lifecycle: String? = nil,
            links: [Datadog.ServiceDefinitionV2Dot1Link]? = nil,
            tags: [String]? = nil,
            team: String? = nil,
            tier: String? = nil
        ) {
            self.ddService = ddService
            self.application = application
            self.contacts = contacts
            self.description = description
            self.extensions = extensions
            self.integrations = integrations
            self.lifecycle = lifecycle
            self.links = links
            self.tags = tags
            self.team = team
            self.tier = tier
            self.schemaVersion = .v21
        }

        private init(
            ddService: String,
            schemaVersion: Datadog.ServiceDefinitionV2Dot1.SchemaVersion,
            application: String?,
            contacts: [Datadog.ServiceDefinitionV2Dot1Contact]?,
            description: String?,
            extensions: JSON?,
            integrations: Datadog.ServiceDefinitionV2Dot1Integrations?,
            lifecycle: String?,
            links: [Datadog.ServiceDefinitionV2Dot1Link]?,
            tags: [String]?,
            team: String?,
            tier: String?
        ) {
            self.ddService = ddService
            self.schemaVersion = schemaVersion
            self.application = application
            self.contacts = contacts
            self.description = description
            self.extensions = extensions
            self.integrations = integrations
            self.lifecycle = lifecycle
            self.links = links
            self.tags = tags
            self.team = team
            self.tier = tier
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot1.SchemaVersion {
    public var description: String { rawValue }
}

extension Datadog.ServiceDefinitionV2Dot1 {
    public enum SchemaVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v21 = "v2.1"
    }
}
