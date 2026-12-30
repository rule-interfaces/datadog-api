public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCURConfigPatchData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AwsCURConfigPatchRequestAttributes
        public let type: Datadog.AwsCURConfigPatchData.TypeValue

        public init(attributes: Datadog.AwsCURConfigPatchRequestAttributes) {
            self.attributes = attributes
            self.type = .awsCurConfigPatchRequest
        }

        private init(attributes: Datadog.AwsCURConfigPatchRequestAttributes, type: Datadog.AwsCURConfigPatchData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AwsCURConfigPatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsCURConfigPatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsCurConfigPatchRequest = "aws_cur_config_patch_request"
    }
}
