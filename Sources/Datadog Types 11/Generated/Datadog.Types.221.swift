public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct GovernanceControlParameterDefinition: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var displayName: String
        public var name: String
        public var required: Bool
        public var type: String
        public var defaultValue: JSON?
        public var supportedValues: [Datadog.GovernanceControlSupportedValue]?

        public init(
            description: String,
            displayName: String,
            name: String,
            required: Bool,
            type: String,
            defaultValue: JSON? = nil,
            supportedValues: [Datadog.GovernanceControlSupportedValue]? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.name = name
            self.required = required
            self.type = type
            self.defaultValue = defaultValue
            self.supportedValues = supportedValues
        }
    }
}
