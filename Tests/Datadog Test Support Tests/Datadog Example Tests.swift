import Byte
import Datadog
import HTTP
import HTTP_Router
import JSON
import Testing

@Suite struct `Datadog Example Tests` {}

extension `Datadog Example Tests` {
    static func answering(_ body: String) -> Datadog.Path {
        Datadog.Path(
            Datadog.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static func written(_ value: some JSON.Coded) throws -> String {
        var bytes: [UInt8] = []
        try type(of: value).coder.serialize(value, into: &bytes)
        return String(decoding: bytes, as: UTF8.self)
    }

    @Test
    func `the example of a trace is read and written, with span numbers above those of a signed integer`() async throws {
        let example =
            #"{"data":{"attributes":{"is_truncated":false,"spans":[{"duration":500000000,"endTime":1716800000500000000,"error":0,"#
            + #""meta":{"env":"production"},"metrics":{},"name":"web.request","parentID":0,"resource":"GET /products","#
            + #""service":"web-store","spanID":9876543210987654321,"startTime":1716800000000000000,"#
            + #""traceID":12376211733897805824,"traceIDFull":"0000000000000000abc1230000000000","type":"web"}]},"#
            + #""id":"12376211733897805824","type":"trace"}}"#

        let reply = try await Self.answering(example).v2.trace("12376211733897805824").get()

        #expect(reply.data.attributes.spans.map(\.spanId) == [9_876_543_210_987_654_321])
        #expect(try Self.written(reply) == example)
    }

    @Test
    func `the example of source maps names each map by its kind`() async throws {
        let example =
            #"{"data":[{"attributes":{"created_at":"2024-01-01T00:00:00Z","mapkind":"js","size":1024},"id":"7","type":"sourcemaps"},"#
            + #"{"attributes":{"created_at":"2024-01-01T00:00:00Z","mapkind":"ios","size":1024},"id":"8","type":"sourcemaps"}]}"#

        let reply = try await Self.answering(example).v2.sourcemaps.list()

        let isExpected =
            switch reply.data.first {
            case .jsSourcemapData(let map)?: map.id == "7"
            default: false
            }
        #expect(isExpected)
        #expect(reply.data.count == 2)
    }

    @Test(arguments: [
        (attributes: #"{"changed_resource":{"name":"flag","type":"feature_flag"}}"#, isChange: true),
        (attributes: #"{"priority":"5","status":"error"}"#, isChange: false),
    ])
    func `a change event and an alert are told apart`(attributes: String, isChange: Bool) async throws {
        let reply = try await Self.answering(#"{"data":{"attributes":{"attributes":\#(attributes)},"id":"7","type":"event"}}"#)
            .v2.event("7").get()

        let held = try #require(reply.data?.attributes?.attributes)
        let isRead =
            switch held {
            case .changeEventAttributes: isChange
            case .alertEventAttributes: !isChange
            case .other: false
            }
        #expect(isRead)
    }
}
