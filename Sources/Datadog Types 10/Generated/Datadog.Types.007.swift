import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePublishRequestRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CreatePublishRequestRequestData.TypeValue.publishRequest)
        public let type: Datadog.CreatePublishRequestRequestData.TypeValue
        public var attributes: Datadog.CreatePublishRequestRequestDataAttributes?

        public init(attributes: Datadog.CreatePublishRequestRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .publishRequest
        }

        private init(type: Datadog.CreatePublishRequestRequestData.TypeValue, attributes: Datadog.CreatePublishRequestRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreatePublishRequestRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreatePublishRequestRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publishRequest
    }
}
