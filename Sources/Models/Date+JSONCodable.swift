public import NewCodable

#if canImport(FoundationEssentials)
public import FoundationEssentials
#else
public import Foundation
#endif

extension Date: @retroactive JSONEncodable {
    public func encode(to encoder: inout JSONDirectEncoder) throws(CodingError.Encoding) {
        try encoder.encode(self.timeIntervalSinceReferenceDate)
    }
}

extension Date: @retroactive JSONDecodable {
    public static func decode(
        from decoder: inout some JSONDecoderProtocol & ~Escapable
    ) throws(CodingError.Decoding) -> Self {
        try Self(timeIntervalSinceReferenceDate: decoder.decode(TimeInterval.self))
    }
}
