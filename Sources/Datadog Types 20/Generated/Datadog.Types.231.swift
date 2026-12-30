import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3API: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: Datadog.EntityV3API.ApiVersion
        public let kind: Datadog.EntityV3API.Kind
        public var metadata: Datadog.EntityV3Metadata
        public var datadog: Datadog.EntityV3APIDatadog?
        public var extensions: JSON?
        public var integrations: Datadog.EntityV3Integrations?
        public var spec: Datadog.EntityV3APISpec?

        public init(
            apiVersion: Datadog.EntityV3API.ApiVersion,
            metadata: Datadog.EntityV3Metadata,
            datadog: Datadog.EntityV3APIDatadog? = nil,
            extensions: JSON? = nil,
            integrations: Datadog.EntityV3Integrations? = nil,
            spec: Datadog.EntityV3APISpec? = nil
        ) {
            self.apiVersion = apiVersion
            self.metadata = metadata
            self.datadog = datadog
            self.extensions = extensions
            self.integrations = integrations
            self.spec = spec
            self.kind = .api
        }

        private init(
            apiVersion: Datadog.EntityV3API.ApiVersion,
            kind: Datadog.EntityV3API.Kind,
            metadata: Datadog.EntityV3Metadata,
            datadog: Datadog.EntityV3APIDatadog?,
            extensions: JSON?,
            integrations: Datadog.EntityV3Integrations?,
            spec: Datadog.EntityV3APISpec?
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

extension Datadog.EntityV3API.ApiVersion {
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

extension Datadog.EntityV3API.Kind {
    public var description: String { rawValue }
}

extension Datadog.EntityV3API {
    public enum ApiVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v3
        case v22
        case v21
        case v2
        case other(String)
    }
}

extension Datadog.EntityV3API {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}
