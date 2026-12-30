public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceTemplateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var completedDescription: String?
        public var componentIds: [String]?
        public var inProgressDescription: String?
        public var maintenanceTitle: String?
        public var name: String?
        public var scheduledDescription: String?

        public init(
            completedDescription: String? = nil,
            componentIds: [String]? = nil,
            inProgressDescription: String? = nil,
            maintenanceTitle: String? = nil,
            name: String? = nil,
            scheduledDescription: String? = nil
        ) {
            self.completedDescription = completedDescription
            self.componentIds = componentIds
            self.inProgressDescription = inProgressDescription
            self.maintenanceTitle = maintenanceTitle
            self.name = name
            self.scheduledDescription = scheduledDescription
        }
    }
}
