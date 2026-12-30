import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot2: Hashable, Sendable, JSON.Coded {
        @Named("dd-service")
        public var ddService: String
        @Named("schema-version")
        public let schemaVersion: Datadog.ServiceDefinitionV2Dot2.SchemaVersion
        public var application: String?
        @Named("ci-pipeline-fingerprints")
        public var ciPipelineFingerprints: [String]?
        public var contacts: [Datadog.ServiceDefinitionV2Dot2Contact]?
        public var description: String?
        public var extensions: JSON?
        public var integrations: Datadog.ServiceDefinitionV2Dot2Integrations?
        public var languages: [String]?
        public var lifecycle: String?
        public var links: [Datadog.ServiceDefinitionV2Dot2Link]?
        public var tags: [String]?
        public var team: String?
        public var tier: String?
        public var type: String?

        public init(
            ddService: String,
            application: String? = nil,
            ciPipelineFingerprints: [String]? = nil,
            contacts: [Datadog.ServiceDefinitionV2Dot2Contact]? = nil,
            description: String? = nil,
            extensions: JSON? = nil,
            integrations: Datadog.ServiceDefinitionV2Dot2Integrations? = nil,
            languages: [String]? = nil,
            lifecycle: String? = nil,
            links: [Datadog.ServiceDefinitionV2Dot2Link]? = nil,
            tags: [String]? = nil,
            team: String? = nil,
            tier: String? = nil,
            type: String? = nil
        ) {
            self.ddService = ddService
            self.application = application
            self.ciPipelineFingerprints = ciPipelineFingerprints
            self.contacts = contacts
            self.description = description
            self.extensions = extensions
            self.integrations = integrations
            self.languages = languages
            self.lifecycle = lifecycle
            self.links = links
            self.tags = tags
            self.team = team
            self.tier = tier
            self.type = type
            self.schemaVersion = .v22
        }

        private init(
            ddService: String,
            schemaVersion: Datadog.ServiceDefinitionV2Dot2.SchemaVersion,
            application: String?,
            ciPipelineFingerprints: [String]?,
            contacts: [Datadog.ServiceDefinitionV2Dot2Contact]?,
            description: String?,
            extensions: JSON?,
            integrations: Datadog.ServiceDefinitionV2Dot2Integrations?,
            languages: [String]?,
            lifecycle: String?,
            links: [Datadog.ServiceDefinitionV2Dot2Link]?,
            tags: [String]?,
            team: String?,
            tier: String?,
            type: String?
        ) {
            self.ddService = ddService
            self.schemaVersion = schemaVersion
            self.application = application
            self.ciPipelineFingerprints = ciPipelineFingerprints
            self.contacts = contacts
            self.description = description
            self.extensions = extensions
            self.integrations = integrations
            self.languages = languages
            self.lifecycle = lifecycle
            self.links = links
            self.tags = tags
            self.team = team
            self.tier = tier
            self.type = type
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot2.SchemaVersion {
    public var description: String { rawValue }
}

extension Datadog.ServiceDefinitionV2Dot2 {
    public enum SchemaVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v22 = "v2.2"
    }
}
