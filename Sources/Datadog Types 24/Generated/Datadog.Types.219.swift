import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsTestVersionData.TypeValue.version)
        public let type: Datadog.SyntheticsTestVersionData.TypeValue
        public var attributes: Datadog.SyntheticsTestVersionAttributes?
        public var id: String?

        public init(attributes: Datadog.SyntheticsTestVersionAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .version
        }

        private init(type: Datadog.SyntheticsTestVersionData.TypeValue, attributes: Datadog.SyntheticsTestVersionAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsTestVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsTestVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case version
    }
}
