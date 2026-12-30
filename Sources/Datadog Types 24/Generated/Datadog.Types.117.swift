public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.PatchTableRequestData.TypeValue
        public var attributes: Datadog.PatchTableRequestDataAttributes?

        public init(attributes: Datadog.PatchTableRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .referenceTable
        }

        private init(type: Datadog.PatchTableRequestData.TypeValue, attributes: Datadog.PatchTableRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.PatchTableRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchTableRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceTable = "reference_table"
    }
}
