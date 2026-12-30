public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectAttributes: Hashable, Sendable, JSON.Coded {
        public var columnsConfig: Datadog.ProjectColumnsConfig?
        public var defaultWorkTypeId: String?
        public var enabledCustomCaseTypes: [String]?
        public var key: String?
        public var name: String?
        public var restricted: Bool?
        public var settings: Datadog.ProjectSettings?

        public init(
            columnsConfig: Datadog.ProjectColumnsConfig? = nil,
            defaultWorkTypeId: String? = nil,
            enabledCustomCaseTypes: [String]? = nil,
            key: String? = nil,
            name: String? = nil,
            restricted: Bool? = nil,
            settings: Datadog.ProjectSettings? = nil
        ) {
            self.columnsConfig = columnsConfig
            self.defaultWorkTypeId = defaultWorkTypeId
            self.enabledCustomCaseTypes = enabledCustomCaseTypes
            self.key = key
            self.name = name
            self.restricted = restricted
            self.settings = settings
        }
    }
}
