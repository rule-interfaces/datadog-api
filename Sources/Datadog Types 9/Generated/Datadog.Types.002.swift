public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteAppsDatastoreItemsRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BulkDeleteAppsDatastoreItemsRequestData.TypeValue
        public var attributes: Datadog.BulkDeleteAppsDatastoreItemsRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.BulkDeleteAppsDatastoreItemsRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .items
        }

        private init(type: Datadog.BulkDeleteAppsDatastoreItemsRequestData.TypeValue, attributes: Datadog.BulkDeleteAppsDatastoreItemsRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.BulkDeleteAppsDatastoreItemsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BulkDeleteAppsDatastoreItemsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
