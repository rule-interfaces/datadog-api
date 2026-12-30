import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionChangeData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsTestVersionChangeData.TypeValue.versionMetadata)
        public let type: Datadog.SyntheticsTestVersionChangeData.TypeValue
        public var attributes: Datadog.SyntheticsTestVersionChangeAttributes?
        public var id: String?

        public init(attributes: Datadog.SyntheticsTestVersionChangeAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .versionMetadata
        }

        private init(type: Datadog.SyntheticsTestVersionChangeData.TypeValue, attributes: Datadog.SyntheticsTestVersionChangeAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsTestVersionChangeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsTestVersionChangeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case versionMetadata = "version_metadata"
    }
}
