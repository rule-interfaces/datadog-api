public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationForwardDestinationElasticsearch: Hashable, Sendable, JSON.Coded {
        public var auth: Datadog.CustomDestinationElasticsearchDestinationAuth
        public var endpoint: String
        public var indexName: String
        public let type: Datadog.CustomDestinationForwardDestinationElasticsearch.TypeValue
        public var indexRotation: String?

        public init(auth: Datadog.CustomDestinationElasticsearchDestinationAuth, endpoint: String, indexName: String, indexRotation: String? = nil) {
            self.auth = auth
            self.endpoint = endpoint
            self.indexName = indexName
            self.indexRotation = indexRotation
            self.type = .elasticsearch
        }

        private init(
            auth: Datadog.CustomDestinationElasticsearchDestinationAuth,
            endpoint: String,
            indexName: String,
            type: Datadog.CustomDestinationForwardDestinationElasticsearch.TypeValue,
            indexRotation: String?
        ) {
            self.auth = auth
            self.endpoint = endpoint
            self.indexName = indexName
            self.type = type
            self.indexRotation = indexRotation
        }
    }
}

extension Datadog.CustomDestinationForwardDestinationElasticsearch.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationForwardDestinationElasticsearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elasticsearch
    }
}
