import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetResponse: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DatasetResponse.TypeValue.dataset)
        public let type: Datadog.DatasetResponse.TypeValue
        public var attributes: Datadog.DatasetAttributesResponse?
        public var id: String?

        public init(attributes: Datadog.DatasetAttributesResponse? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .dataset
        }

        private init(type: Datadog.DatasetResponse.TypeValue, attributes: Datadog.DatasetAttributesResponse?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DatasetResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatasetResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}
