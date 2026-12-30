import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.AwsScanOptionsData.TypeValue.awsScanOptions)
        public let type: Datadog.AwsScanOptionsData.TypeValue
        public var attributes: Datadog.AwsScanOptionsAttributes?
        public var id: String?

        public init(attributes: Datadog.AwsScanOptionsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .awsScanOptions
        }

        private init(type: Datadog.AwsScanOptionsData.TypeValue, attributes: Datadog.AwsScanOptionsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AwsScanOptionsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AwsScanOptionsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsScanOptions = "aws_scan_options"
    }
}
