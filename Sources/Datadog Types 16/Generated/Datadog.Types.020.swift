public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCURConfigPostData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AwsCURConfigPostData.TypeValue
        public var attributes: Datadog.AwsCURConfigPostRequestAttributes?

        public init(attributes: Datadog.AwsCURConfigPostRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .awsCurConfigPostRequest
        }

        private init(type: Datadog.AwsCURConfigPostData.TypeValue, attributes: Datadog.AwsCURConfigPostRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AwsCURConfigPostData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsCURConfigPostData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCurConfigPostRequest = "aws_cur_config_post_request"
    }
}
