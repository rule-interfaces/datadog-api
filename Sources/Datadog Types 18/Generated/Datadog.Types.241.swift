public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplunkHecDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineSplunkHecDestination.TypeValue
        public var autoExtractTimestamp: Bool?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var encoding: Datadog.ObservabilityPipelineSplunkHecDestination.Encoding?
        public var endpointTarget: Datadog.ObservabilityPipelineSplunkHecDestination.EndpointTarget?
        public var endpointUrlKey: String?
        public var index: String?
        public var indexedFields: [String]?
        public var sourcetype: String?
        public var tokenKey: String?
        public var tokenStrategy: Datadog.ObservabilityPipelineSplunkHecDestination.TokenStrategy?

        public init(
            id: String,
            inputs: [String],
            autoExtractTimestamp: Bool? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            encoding: Datadog.ObservabilityPipelineSplunkHecDestination.Encoding? = nil,
            endpointTarget: Datadog.ObservabilityPipelineSplunkHecDestination.EndpointTarget? = nil,
            endpointUrlKey: String? = nil,
            index: String? = nil,
            indexedFields: [String]? = nil,
            sourcetype: String? = nil,
            tokenKey: String? = nil,
            tokenStrategy: Datadog.ObservabilityPipelineSplunkHecDestination.TokenStrategy? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.autoExtractTimestamp = autoExtractTimestamp
            self.buffer = buffer
            self.encoding = encoding
            self.endpointTarget = endpointTarget
            self.endpointUrlKey = endpointUrlKey
            self.index = index
            self.indexedFields = indexedFields
            self.sourcetype = sourcetype
            self.tokenKey = tokenKey
            self.tokenStrategy = tokenStrategy
            self.type = .splunkHec
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineSplunkHecDestination.TypeValue,
            autoExtractTimestamp: Bool?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            encoding: Datadog.ObservabilityPipelineSplunkHecDestination.Encoding?,
            endpointTarget: Datadog.ObservabilityPipelineSplunkHecDestination.EndpointTarget?,
            endpointUrlKey: String?,
            index: String?,
            indexedFields: [String]?,
            sourcetype: String?,
            tokenKey: String?,
            tokenStrategy: Datadog.ObservabilityPipelineSplunkHecDestination.TokenStrategy?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.autoExtractTimestamp = autoExtractTimestamp
            self.buffer = buffer
            self.encoding = encoding
            self.endpointTarget = endpointTarget
            self.endpointUrlKey = endpointUrlKey
            self.index = index
            self.indexedFields = indexedFields
            self.sourcetype = sourcetype
            self.tokenKey = tokenKey
            self.tokenStrategy = tokenStrategy
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "raw_message": .rawMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .rawMessage: "raw_message"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination.EndpointTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "raw": .raw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .raw: "raw"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination.TokenStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "from_source": .fromSource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .fromSource: "from_source"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination {
    public enum EndpointTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case raw
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination {
    public enum TokenStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case fromSource
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSplunkHecDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splunkHec = "splunk_hec"
    }
}
