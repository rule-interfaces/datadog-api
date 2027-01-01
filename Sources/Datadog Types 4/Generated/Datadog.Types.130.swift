public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeConfiguration: Hashable, Sendable, JSON.Coded {
        public var allowIncidentDeletion: Bool?
        public var allowWorkflows: Bool?
        public var createMessage: String?
        public var editableTimestamps: Bool?
        public var privateIncidents: Bool?
        public var privateIncidentsByDefault: Bool?
        public var slugSource: Datadog.IncidentTypeConfiguration.SlugSource?
        public var testIncidents: Bool?

        public init(
            allowIncidentDeletion: Bool? = nil,
            allowWorkflows: Bool? = nil,
            createMessage: String? = nil,
            editableTimestamps: Bool? = nil,
            privateIncidents: Bool? = nil,
            privateIncidentsByDefault: Bool? = nil,
            slugSource: Datadog.IncidentTypeConfiguration.SlugSource? = nil,
            testIncidents: Bool? = nil
        ) {
            self.allowIncidentDeletion = allowIncidentDeletion
            self.allowWorkflows = allowWorkflows
            self.createMessage = createMessage
            self.editableTimestamps = editableTimestamps
            self.privateIncidents = privateIncidents
            self.privateIncidentsByDefault = privateIncidentsByDefault
            self.slugSource = slugSource
            self.testIncidents = testIncidents
        }
    }
}

extension Datadog.IncidentTypeConfiguration.SlugSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "servicenow": .servicenow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .servicenow: "servicenow"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentTypeConfiguration {
    public enum SlugSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case servicenow
        case other(String)
    }
}
