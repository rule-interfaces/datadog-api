public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSumoLogicDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineSumoLogicDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var encoding: Datadog.ObservabilityPipelineSumoLogicDestination.Encoding?
        public var endpointUrlKey: String?
        public var headerCustomFields: [Datadog.ObservabilityPipelineSumoLogicDestinationHeaderCustomFieldsItem]?
        public var headerHostName: String?
        public var headerSourceCategory: String?
        public var headerSourceName: String?

        public init(
            id: String,
            inputs: [String],
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            encoding: Datadog.ObservabilityPipelineSumoLogicDestination.Encoding? = nil,
            endpointUrlKey: String? = nil,
            headerCustomFields: [Datadog.ObservabilityPipelineSumoLogicDestinationHeaderCustomFieldsItem]? = nil,
            headerHostName: String? = nil,
            headerSourceCategory: String? = nil,
            headerSourceName: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.encoding = encoding
            self.endpointUrlKey = endpointUrlKey
            self.headerCustomFields = headerCustomFields
            self.headerHostName = headerHostName
            self.headerSourceCategory = headerSourceCategory
            self.headerSourceName = headerSourceName
            self.type = .sumoLogic
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineSumoLogicDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            encoding: Datadog.ObservabilityPipelineSumoLogicDestination.Encoding?,
            endpointUrlKey: String?,
            headerCustomFields: [Datadog.ObservabilityPipelineSumoLogicDestinationHeaderCustomFieldsItem]?,
            headerHostName: String?,
            headerSourceCategory: String?,
            headerSourceName: String?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.encoding = encoding
            self.endpointUrlKey = endpointUrlKey
            self.headerCustomFields = headerCustomFields
            self.headerHostName = headerHostName
            self.headerSourceCategory = headerSourceCategory
            self.headerSourceName = headerSourceName
        }
    }
}

extension Datadog.ObservabilityPipelineSumoLogicDestination.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "raw_message": .rawMessage
            case "logfmt": .logfmt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .rawMessage: "raw_message"
        case .logfmt: "logfmt"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSumoLogicDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSumoLogicDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case logfmt
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSumoLogicDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sumoLogic = "sumo_logic"
    }
}
