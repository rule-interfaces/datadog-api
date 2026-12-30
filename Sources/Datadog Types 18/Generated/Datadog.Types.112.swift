public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabRunAttributes
        public var id: String
        public let type: Datadog.ModelLabRunData.TypeValue

        public init(attributes: Datadog.ModelLabRunAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .runs
        }

        private init(attributes: Datadog.ModelLabRunAttributes, id: String, type: Datadog.ModelLabRunData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabRunData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabRunData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case runs
    }
}
