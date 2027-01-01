public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.SyntheticsListGlobalVariablesResponse
            func create(_ request: DatadogContracts14.V1.Synthetics.Variables.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsGlobalVariable
            func get(variableId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsGlobalVariable
            func update(variableId: String, _ request: DatadogContracts14.V1.Synthetics.Variables.Request.Update) async throws(Datadog.Failure) -> Datadog.SyntheticsGlobalVariable
            func delete(variableId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Variables: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Variables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/variables"
    }
}

extension DatadogContracts14.V1.Synthetics.Variables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/variables"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Variables.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Variables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/variables"
        \.variableId
    }
}

extension DatadogContracts14.V1.Synthetics.Variables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/synthetics/variables"
        \.variableId
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Variables.Request.Update.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Variables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/synthetics/variables"
        \.variableId
    }
}

extension DatadogContracts14.V1.Synthetics.Variables {
    public enum Request {}
}

extension DatadogContracts14.V1.Synthetics.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tags: [String]
        public var attributes: Datadog.SyntheticsGlobalVariableAttributes?
        public var id: String?
        public var isFido: Bool?
        public var isTotp: Bool?
        public var parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions?
        public var parseTestPublicId: String?
        public var value: Datadog.SyntheticsGlobalVariableValue?

        public init(
            description: String,
            name: String,
            tags: [String],
            attributes: Datadog.SyntheticsGlobalVariableAttributes? = nil,
            id: String? = nil,
            isFido: Bool? = nil,
            isTotp: Bool? = nil,
            parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions? = nil,
            parseTestPublicId: String? = nil,
            value: Datadog.SyntheticsGlobalVariableValue? = nil
        ) {
            self.description = description
            self.name = name
            self.tags = tags
            self.attributes = attributes
            self.id = id
            self.isFido = isFido
            self.isTotp = isTotp
            self.parseTestOptions = parseTestOptions
            self.parseTestPublicId = parseTestPublicId
            self.value = value
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tags: [String]
        public var attributes: Datadog.SyntheticsGlobalVariableAttributes?
        public var id: String?
        public var isFido: Bool?
        public var isTotp: Bool?
        public var parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions?
        public var parseTestPublicId: String?
        public var value: Datadog.SyntheticsGlobalVariableValue?

        public init(
            description: String,
            name: String,
            tags: [String],
            attributes: Datadog.SyntheticsGlobalVariableAttributes? = nil,
            id: String? = nil,
            isFido: Bool? = nil,
            isTotp: Bool? = nil,
            parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions? = nil,
            parseTestPublicId: String? = nil,
            value: Datadog.SyntheticsGlobalVariableValue? = nil
        ) {
            self.description = description
            self.name = name
            self.tags = tags
            self.attributes = attributes
            self.id = id
            self.isFido = isFido
            self.isTotp = isTotp
            self.parseTestOptions = parseTestOptions
            self.parseTestPublicId = parseTestPublicId
            self.value = value
        }
    }
}
