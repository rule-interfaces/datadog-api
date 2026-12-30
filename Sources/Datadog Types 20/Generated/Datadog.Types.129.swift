public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStatusPageRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateStatusPageRequestDataAttributes
        public let type: Datadog.CreateStatusPageRequestData.TypeValue

        public init(attributes: Datadog.CreateStatusPageRequestDataAttributes) {
            self.attributes = attributes
            self.type = .statusPages
        }

        private init(attributes: Datadog.CreateStatusPageRequestDataAttributes, type: Datadog.CreateStatusPageRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateStatusPageRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateStatusPageRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}
