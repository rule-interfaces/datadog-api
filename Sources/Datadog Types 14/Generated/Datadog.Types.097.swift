public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STIXIngestResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.STIXIngestResponseAttributes
        public var id: String
        public let type: Datadog.STIXIngestResponseData.TypeValue

        public init(attributes: Datadog.STIXIngestResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .threatIntelStixIngest
        }

        private init(attributes: Datadog.STIXIngestResponseAttributes, id: String, type: Datadog.STIXIngestResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.STIXIngestResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.STIXIngestResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threatIntelStixIngest = "threat-intel-stix-ingest"
    }
}
