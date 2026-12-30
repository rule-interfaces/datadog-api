import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceCreateItem: Hashable, Sendable, JSON.Coded {
        public var input: String
        @Named("inputType")
        public var inputType: Datadog.SecurityMonitoringBatchMigrationResourceCreateItem.InputType
        public var description: String?
        public var name: String?

        public init(input: String, inputType: Datadog.SecurityMonitoringBatchMigrationResourceCreateItem.InputType, description: String? = nil, name: String? = nil) {
            self.input = input
            self.inputType = inputType
            self.description = description
            self.name = name
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceCreateItem.InputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "natural_language": .naturalLanguage
            case "spl": .spl
            case "kql": .kql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .naturalLanguage: "natural_language"
        case .spl: "spl"
        case .kql: "kql"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceCreateItem {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalLanguage
        case spl
        case kql
        case other(String)
    }
}
