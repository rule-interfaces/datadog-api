import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionJSONSchemaTargetTarget: Hashable, Sendable, JSON.Coded {
        @Named("jsonSchema")
        public var jsonSchema: String?
        @Named("metaSchema")
        public var metaSchema: Datadog.SyntheticsAssertionJSONSchemaTargetTarget.MetaSchema?

        public init(jsonSchema: String? = nil, metaSchema: Datadog.SyntheticsAssertionJSONSchemaTargetTarget.MetaSchema? = nil) {
            self.jsonSchema = jsonSchema
            self.metaSchema = metaSchema
        }
    }
}

extension Datadog.SyntheticsAssertionJSONSchemaTargetTarget.MetaSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft-07": .draft07
            case "draft-06": .draft06
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft07: "draft-07"
        case .draft06: "draft-06"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionJSONSchemaTargetTarget {
    public enum MetaSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft07
        case draft06
        case other(String)
    }
}
