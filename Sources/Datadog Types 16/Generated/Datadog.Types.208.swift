import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3Datastore: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: Datadog.EntityV3Datastore.ApiVersion
        public let kind: Datadog.EntityV3Datastore.Kind
        public var metadata: Datadog.EntityV3Metadata
        public var datadog: Datadog.EntityV3DatastoreDatadog?
        public var extensions: JSON?
        public var integrations: Datadog.EntityV3Integrations?
        public var spec: Datadog.EntityV3DatastoreSpec?

        public init(
            apiVersion: Datadog.EntityV3Datastore.ApiVersion,
            metadata: Datadog.EntityV3Metadata,
            datadog: Datadog.EntityV3DatastoreDatadog? = nil,
            extensions: JSON? = nil,
            integrations: Datadog.EntityV3Integrations? = nil,
            spec: Datadog.EntityV3DatastoreSpec? = nil
        ) {
            self.apiVersion = apiVersion
            self.metadata = metadata
            self.datadog = datadog
            self.extensions = extensions
            self.integrations = integrations
            self.spec = spec
            self.kind = .datastore
        }

        private init(
            apiVersion: Datadog.EntityV3Datastore.ApiVersion,
            kind: Datadog.EntityV3Datastore.Kind,
            metadata: Datadog.EntityV3Metadata,
            datadog: Datadog.EntityV3DatastoreDatadog?,
            extensions: JSON?,
            integrations: Datadog.EntityV3Integrations?,
            spec: Datadog.EntityV3DatastoreSpec?
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.datadog = datadog
            self.extensions = extensions
            self.integrations = integrations
            self.spec = spec
        }
    }
}

extension Datadog.EntityV3Datastore.ApiVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v3": .v3
            case "v2.2": .v22
            case "v2.1": .v21
            case "v2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v3: "v3"
        case .v22: "v2.2"
        case .v21: "v2.1"
        case .v2: "v2"
        case .other(let value): value
        }
    }
}

extension Datadog.EntityV3Datastore.Kind {
    public var description: String { rawValue }
}

extension Datadog.EntityV3Datastore {
    public enum ApiVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v3
        case v22
        case v21
        case v2
        case other(String)
    }
}

extension Datadog.EntityV3Datastore {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datastore
    }
}
