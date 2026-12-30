public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DatasetAttributesRequest
        public let type: Datadog.DatasetRequest.TypeValue

        public init(attributes: Datadog.DatasetAttributesRequest) {
            self.attributes = attributes
            self.type = .dataset
        }

        private init(attributes: Datadog.DatasetAttributesRequest, type: Datadog.DatasetRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DatasetRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatasetRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}
