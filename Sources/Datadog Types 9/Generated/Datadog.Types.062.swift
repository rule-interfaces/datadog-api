import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsOnDemandData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.AwsOnDemandData.TypeValue.awsResource)
        public let type: Datadog.AwsOnDemandData.TypeValue
        public var attributes: Datadog.AwsOnDemandAttributes?
        public var id: String?

        public init(attributes: Datadog.AwsOnDemandAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .awsResource
        }

        private init(type: Datadog.AwsOnDemandData.TypeValue, attributes: Datadog.AwsOnDemandAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AwsOnDemandData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsOnDemandData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsResource = "aws_resource"
    }
}
