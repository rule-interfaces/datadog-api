public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AwsScanOptionsUpdateAttributes
        public var id: String
        public let type: Datadog.AwsScanOptionsUpdateData.TypeValue

        public init(attributes: Datadog.AwsScanOptionsUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .awsScanOptions
        }

        private init(attributes: Datadog.AwsScanOptionsUpdateAttributes, id: String, type: Datadog.AwsScanOptionsUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AwsScanOptionsUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsScanOptionsUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsScanOptions = "aws_scan_options"
    }
}
