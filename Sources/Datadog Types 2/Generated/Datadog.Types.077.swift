public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceTemplateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var completedDescription: String?
        public var componentIds: [String]?
        public var inProgressDescription: String?
        public var maintenanceTitle: String?
        public var scheduledDescription: String?

        public init(
            name: String,
            completedDescription: String? = nil,
            componentIds: [String]? = nil,
            inProgressDescription: String? = nil,
            maintenanceTitle: String? = nil,
            scheduledDescription: String? = nil
        ) {
            self.name = name
            self.completedDescription = completedDescription
            self.componentIds = componentIds
            self.inProgressDescription = inProgressDescription
            self.maintenanceTitle = maintenanceTitle
            self.scheduledDescription = scheduledDescription
        }
    }
}
