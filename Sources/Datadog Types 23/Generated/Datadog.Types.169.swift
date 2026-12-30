public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var columnsConfig: Datadog.ProjectColumnsConfig?
        public var defaultWorkTypeId: String?
        public var enabledCustomCaseTypes: [String]?
        public var name: String?
        public var settings: Datadog.ProjectSettings?
        public var teamUuid: String?

        public init(
            columnsConfig: Datadog.ProjectColumnsConfig? = nil,
            defaultWorkTypeId: String? = nil,
            enabledCustomCaseTypes: [String]? = nil,
            name: String? = nil,
            settings: Datadog.ProjectSettings? = nil,
            teamUuid: String? = nil
        ) {
            self.columnsConfig = columnsConfig
            self.defaultWorkTypeId = defaultWorkTypeId
            self.enabledCustomCaseTypes = enabledCustomCaseTypes
            self.name = name
            self.settings = settings
            self.teamUuid = teamUuid
        }
    }
}
