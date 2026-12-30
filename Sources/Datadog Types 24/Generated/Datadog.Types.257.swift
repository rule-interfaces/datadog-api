public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionGridRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.RetentionQuery
        public let requestType: Datadog.RetentionGridRequest.RequestType

        public init(query: Datadog.RetentionQuery) {
            self.query = query
            self.requestType = .retentionGrid
        }

        private init(query: Datadog.RetentionQuery, requestType: Datadog.RetentionGridRequest.RequestType) {
            self.query = query
            self.requestType = requestType
        }
    }
}

extension Datadog.RetentionGridRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.RetentionGridRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionGrid = "retention_grid"
    }
}
