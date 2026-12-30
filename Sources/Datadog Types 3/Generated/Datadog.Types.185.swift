public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsStructuredMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var fieldKey: String
        public var enumValues: [String]?
        public var fieldDisplayName: String?
        public var fieldType: Datadog.ExperimentsStructuredMetadataResponse.FieldType?
        public var freetextValue: String?

        public init(
            fieldKey: String,
            enumValues: [String]? = nil,
            fieldDisplayName: String? = nil,
            fieldType: Datadog.ExperimentsStructuredMetadataResponse.FieldType? = nil,
            freetextValue: String? = nil
        ) {
            self.fieldKey = fieldKey
            self.enumValues = enumValues
            self.fieldDisplayName = fieldDisplayName
            self.fieldType = fieldType
            self.freetextValue = freetextValue
        }
    }
}

extension Datadog.ExperimentsStructuredMetadataResponse.FieldType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FREETEXT": .freetext
            case "ENUM": .`enum`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freetext: "FREETEXT"
        case .`enum`: "ENUM"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsStructuredMetadataResponse {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freetext
        case `enum`
        case other(String)
    }
}
