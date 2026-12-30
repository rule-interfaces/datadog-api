public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFormDataAttributes: Hashable, Sendable, JSON.Coded {
        public var dataDefinition: Datadog.FormDataDefinition
        public var name: String
        public var uiDefinition: Datadog.FormUiDefinition
        public var anonymous: Bool?
        public var description: String?
        public var idpSurvey: Bool?
        public var singleResponse: Bool?

        public init(
            dataDefinition: Datadog.FormDataDefinition,
            name: String,
            uiDefinition: Datadog.FormUiDefinition,
            anonymous: Bool? = nil,
            description: String? = nil,
            idpSurvey: Bool? = nil,
            singleResponse: Bool? = nil
        ) {
            self.dataDefinition = dataDefinition
            self.name = name
            self.uiDefinition = uiDefinition
            self.anonymous = anonymous
            self.description = description
            self.idpSurvey = idpSurvey
            self.singleResponse = singleResponse
        }
    }
}
