import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.IncidentSearchResponseData.TypeValue.incidentsSearchResults)
        public let type: Datadog.IncidentSearchResponseData.TypeValue
        public var attributes: Datadog.IncidentSearchResponseAttributes?

        public init(attributes: Datadog.IncidentSearchResponseAttributes? = nil) {
            self.attributes = attributes
            self.type = .incidentsSearchResults
        }

        private init(type: Datadog.IncidentSearchResponseData.TypeValue, attributes: Datadog.IncidentSearchResponseAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentSearchResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentSearchResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsSearchResults = "incidents_search_results"
    }
}
