public import JSON
public import JSON_Macros

extension Datadog.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var status: String?
        public var code: String?
        public var title: String?
        public var detail: String?
        public var source: Source?

        public init(status: String? = nil, code: String? = nil, title: String? = nil, detail: String? = nil, source: Source? = nil) {
            self.status = status
            self.code = code
            self.title = title
            self.detail = detail
            self.source = source
        }
    }
}
