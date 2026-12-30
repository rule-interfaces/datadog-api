public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPutAppsDatastoreItemsRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BulkPutAppsDatastoreItemsRequestData.TypeValue
        public var attributes: Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes?

        public init(attributes: Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .items
        }

        private init(type: Datadog.BulkPutAppsDatastoreItemsRequestData.TypeValue, attributes: Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.BulkPutAppsDatastoreItemsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BulkPutAppsDatastoreItemsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
