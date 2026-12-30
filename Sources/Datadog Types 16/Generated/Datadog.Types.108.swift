public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCurConfigResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AwsCurConfigResponseData.TypeValue
        public var attributes: Datadog.AwsCurConfigResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.AwsCurConfigResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .awsCurConfig
        }

        private init(type: Datadog.AwsCurConfigResponseData.TypeValue, attributes: Datadog.AwsCurConfigResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AwsCurConfigResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsCurConfigResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCurConfig = "aws_cur_config"
    }
}
