import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV1: Hashable, Sendable, JSON.Coded {
        public var info: Datadog.ServiceDefinitionV1Info
        @Named("schema-version")
        public let schemaVersion: Datadog.ServiceDefinitionV1.SchemaVersion
        public var contact: Datadog.ServiceDefinitionV1Contact?
        public var extensions: JSON?
        @Named("external-resources")
        public var externalResources: [Datadog.ServiceDefinitionV1Resource]?
        public var integrations: Datadog.ServiceDefinitionV1Integrations?
        public var org: Datadog.ServiceDefinitionV1Org?
        public var tags: [String]?

        public init(
            info: Datadog.ServiceDefinitionV1Info,
            contact: Datadog.ServiceDefinitionV1Contact? = nil,
            extensions: JSON? = nil,
            externalResources: [Datadog.ServiceDefinitionV1Resource]? = nil,
            integrations: Datadog.ServiceDefinitionV1Integrations? = nil,
            org: Datadog.ServiceDefinitionV1Org? = nil,
            tags: [String]? = nil
        ) {
            self.info = info
            self.contact = contact
            self.extensions = extensions
            self.externalResources = externalResources
            self.integrations = integrations
            self.org = org
            self.tags = tags
            self.schemaVersion = .v1
        }

        private init(
            info: Datadog.ServiceDefinitionV1Info,
            schemaVersion: Datadog.ServiceDefinitionV1.SchemaVersion,
            contact: Datadog.ServiceDefinitionV1Contact?,
            extensions: JSON?,
            externalResources: [Datadog.ServiceDefinitionV1Resource]?,
            integrations: Datadog.ServiceDefinitionV1Integrations?,
            org: Datadog.ServiceDefinitionV1Org?,
            tags: [String]?
        ) {
            self.info = info
            self.schemaVersion = schemaVersion
            self.contact = contact
            self.extensions = extensions
            self.externalResources = externalResources
            self.integrations = integrations
            self.org = org
            self.tags = tags
        }
    }
}

extension Datadog.ServiceDefinitionV1.SchemaVersion {
    public var description: String { rawValue }
}

extension Datadog.ServiceDefinitionV1 {
    public enum SchemaVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}
