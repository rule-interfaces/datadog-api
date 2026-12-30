public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsScalarColumn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.CommitmentsScalarColumn.TypeValue
        public var values: [JSON]
        public var meta: Datadog.CommitmentsScalarColumnMeta?

        public init(name: String, type: Datadog.CommitmentsScalarColumn.TypeValue, values: [JSON], meta: Datadog.CommitmentsScalarColumnMeta? = nil) {
            self.name = name
            self.type = type
            self.values = values
            self.meta = meta
        }
    }
}

extension Datadog.CommitmentsScalarColumn.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsScalarColumn {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case number
        case other(String)
    }
}
