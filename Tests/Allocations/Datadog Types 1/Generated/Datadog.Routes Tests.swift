#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Datadog_Types_1
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Datadog.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Datadog.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Datadog.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Datadog.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Datadog.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Datadog.Indirect.init(_:)", expected: 1) { Benchmark.consume(Datadog.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Datadog.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Datadog.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Datadog.Indirect<Swift.Int64>.coder
                let value = Datadog.Indirect<Swift.Int64>(1)
                var buffer = Datadog.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Datadog.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Datadog.Joined.Fields.shape", expected: 2) { Benchmark.consume(Datadog.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Datadog.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Datadog.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Datadog.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Datadog.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Datadog.Joined<Swift.Int64> = [1, 2]
                Self.record("Datadog.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Datadog.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
