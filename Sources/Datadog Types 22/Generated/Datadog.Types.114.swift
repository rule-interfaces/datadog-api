public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGlobalVariable: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tags: [String]
        public var value: Datadog.SyntheticsGlobalVariableValue
        public var attributes: Datadog.SyntheticsGlobalVariableAttributes?
        public var id: String?
        public var isFido: Bool?
        public var isTotp: Bool?
        public var parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions?
        public var parseTestPublicId: String?

        public init(
            description: String,
            name: String,
            tags: [String],
            value: Datadog.SyntheticsGlobalVariableValue,
            attributes: Datadog.SyntheticsGlobalVariableAttributes? = nil,
            id: String? = nil,
            isFido: Bool? = nil,
            isTotp: Bool? = nil,
            parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions? = nil,
            parseTestPublicId: String? = nil
        ) {
            self.description = description
            self.name = name
            self.tags = tags
            self.value = value
            self.attributes = attributes
            self.id = id
            self.isFido = isFido
            self.isTotp = isTotp
            self.parseTestOptions = parseTestOptions
            self.parseTestPublicId = parseTestPublicId
        }
    }
}
