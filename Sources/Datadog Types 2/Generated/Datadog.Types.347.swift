public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseForwardDestinationElasticsearch: Hashable, Sendable, JSON.Coded {
        public var auth: [String: JSON]
        public var endpoint: String
        public var indexName: String
        public let type: Datadog.CustomDestinationResponseForwardDestinationElasticsearch.TypeValue
        public var indexRotation: String?

        public init(auth: [String: JSON], endpoint: String, indexName: String, indexRotation: String? = nil) {
            self.auth = auth
            self.endpoint = endpoint
            self.indexName = indexName
            self.indexRotation = indexRotation
            self.type = .elasticsearch
        }

        private init(auth: [String: JSON], endpoint: String, indexName: String, type: Datadog.CustomDestinationResponseForwardDestinationElasticsearch.TypeValue, indexRotation: String?) {
            self.auth = auth
            self.endpoint = endpoint
            self.indexName = indexName
            self.type = type
            self.indexRotation = indexRotation
        }
    }
}

extension Datadog.CustomDestinationResponseForwardDestinationElasticsearch.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseForwardDestinationElasticsearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elasticsearch
    }
}
