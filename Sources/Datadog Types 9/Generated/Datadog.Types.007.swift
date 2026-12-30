public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsOnDemandCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AwsOnDemandCreateAttributes
        public let type: Datadog.AwsOnDemandCreateData.TypeValue

        public init(attributes: Datadog.AwsOnDemandCreateAttributes) {
            self.attributes = attributes
            self.type = .awsResource
        }

        private init(attributes: Datadog.AwsOnDemandCreateAttributes, type: Datadog.AwsOnDemandCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AwsOnDemandCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsOnDemandCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsResource = "aws_resource"
    }
}
