import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2: Hashable, Sendable, JSON.Coded {
        @Named("dd-service")
        public var ddService: String
        @Named("schema-version")
        public let schemaVersion: Datadog.ServiceDefinitionV2.SchemaVersion
        public var contacts: [Datadog.ServiceDefinitionV2Contact]?
        @Named("dd-team")
        public var ddTeam: String?
        public var docs: [Datadog.ServiceDefinitionV2Doc]?
        public var extensions: JSON?
        public var integrations: Datadog.ServiceDefinitionV2Integrations?
        public var links: [Datadog.ServiceDefinitionV2Link]?
        public var repos: [Datadog.ServiceDefinitionV2Repo]?
        public var tags: [String]?
        public var team: String?

        public init(
            ddService: String,
            contacts: [Datadog.ServiceDefinitionV2Contact]? = nil,
            ddTeam: String? = nil,
            docs: [Datadog.ServiceDefinitionV2Doc]? = nil,
            extensions: JSON? = nil,
            integrations: Datadog.ServiceDefinitionV2Integrations? = nil,
            links: [Datadog.ServiceDefinitionV2Link]? = nil,
            repos: [Datadog.ServiceDefinitionV2Repo]? = nil,
            tags: [String]? = nil,
            team: String? = nil
        ) {
            self.ddService = ddService
            self.contacts = contacts
            self.ddTeam = ddTeam
            self.docs = docs
            self.extensions = extensions
            self.integrations = integrations
            self.links = links
            self.repos = repos
            self.tags = tags
            self.team = team
            self.schemaVersion = .v2
        }

        private init(
            ddService: String,
            schemaVersion: Datadog.ServiceDefinitionV2.SchemaVersion,
            contacts: [Datadog.ServiceDefinitionV2Contact]?,
            ddTeam: String?,
            docs: [Datadog.ServiceDefinitionV2Doc]?,
            extensions: JSON?,
            integrations: Datadog.ServiceDefinitionV2Integrations?,
            links: [Datadog.ServiceDefinitionV2Link]?,
            repos: [Datadog.ServiceDefinitionV2Repo]?,
            tags: [String]?,
            team: String?
        ) {
            self.ddService = ddService
            self.schemaVersion = schemaVersion
            self.contacts = contacts
            self.ddTeam = ddTeam
            self.docs = docs
            self.extensions = extensions
            self.integrations = integrations
            self.links = links
            self.repos = repos
            self.tags = tags
            self.team = team
        }
    }
}

extension Datadog.ServiceDefinitionV2.SchemaVersion {
    public var description: String { rawValue }
}

extension Datadog.ServiceDefinitionV2 {
    public enum SchemaVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}
