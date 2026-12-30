public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AwsScanOptionsCreateAttributes
        public var id: String
        public let type: Datadog.AwsScanOptionsCreateData.TypeValue

        public init(attributes: Datadog.AwsScanOptionsCreateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .awsScanOptions
        }

        private init(attributes: Datadog.AwsScanOptionsCreateAttributes, id: String, type: Datadog.AwsScanOptionsCreateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AwsScanOptionsCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsScanOptionsCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsScanOptions = "aws_scan_options"
    }
}
