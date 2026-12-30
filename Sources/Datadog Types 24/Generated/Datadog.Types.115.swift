public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateTableRequestData.TypeValue
        public var attributes: Datadog.CreateTableRequestDataAttributes?

        public init(attributes: Datadog.CreateTableRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .referenceTable
        }

        private init(type: Datadog.CreateTableRequestData.TypeValue, attributes: Datadog.CreateTableRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateTableRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateTableRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceTable = "reference_table"
    }
}
