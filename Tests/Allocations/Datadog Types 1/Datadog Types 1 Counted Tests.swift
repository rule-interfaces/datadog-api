#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Datadog_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Parse of alternatives`() {
            let alternatives = Datadog.Alternatives<Int>(read: { _ in 0 }, write: { _ in JSON.null })
            let bytes = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Datadog.Alternatives.parse(_:)", expected: 0) {
                var input = JSON.Span.Stream(bytes.span)
                do throws(JSON.Error) { Benchmark.consume(try alternatives.parse(&input)) } catch {}
            }
        }
    }
#endif
