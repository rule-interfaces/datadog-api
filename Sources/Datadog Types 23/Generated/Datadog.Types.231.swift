public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackAttributes: Hashable, Sendable, JSON.Coded {
        public var groupWidget: Datadog.PowerpackGroupWidget
        public var name: String
        public var description: String?
        public var tags: [String]?
        public var templateVariables: [Datadog.PowerpackTemplateVariable]?

        public init(groupWidget: Datadog.PowerpackGroupWidget, name: String, description: String? = nil, tags: [String]? = nil, templateVariables: [Datadog.PowerpackTemplateVariable]? = nil) {
            self.groupWidget = groupWidget
            self.name = name
            self.description = description
            self.tags = tags
            self.templateVariables = templateVariables
        }
    }
}
