public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPutAppsDatastoreItemsRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var values: [JSON]
        public var conflictMode: Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes.ConflictMode?

        public init(values: [JSON], conflictMode: Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes.ConflictMode? = nil) {
            self.values = values
            self.conflictMode = conflictMode
        }
    }
}

extension Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes.ConflictMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail_on_conflict": .failOnConflict
            case "overwrite_on_conflict": .overwriteOnConflict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failOnConflict: "fail_on_conflict"
        case .overwriteOnConflict: "overwrite_on_conflict"
        case .other(let value): value
        }
    }
}

extension Datadog.BulkPutAppsDatastoreItemsRequestDataAttributes {
    public enum ConflictMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failOnConflict
        case overwriteOnConflict
        case other(String)
    }
}
