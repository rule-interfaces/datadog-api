public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneralInvestigationTrigger: Hashable, Sendable, JSON.Coded {
        public var generalInvestigation: Datadog.GeneralInvestigationAttributes
        public let type: Datadog.GeneralInvestigationTrigger.TypeValue

        public init(generalInvestigation: Datadog.GeneralInvestigationAttributes) {
            self.generalInvestigation = generalInvestigation
            self.type = .generalInvestigation
        }

        private init(generalInvestigation: Datadog.GeneralInvestigationAttributes, type: Datadog.GeneralInvestigationTrigger.TypeValue) {
            self.generalInvestigation = generalInvestigation
            self.type = type
        }
    }
}

extension Datadog.GeneralInvestigationTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeneralInvestigationTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generalInvestigation = "general_investigation"
    }
}
