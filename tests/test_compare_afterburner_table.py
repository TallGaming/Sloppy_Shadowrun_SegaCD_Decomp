import hashlib
import unittest
from unittest.mock import patch
from tools import compare_afterburner_table as compare


class SourceComparisonTests(unittest.TestCase):
    def page(self):
        psg = b''.join(x.to_bytes(2, 'big') for x in range(73))
        fm = b''.join((x + 100).to_bytes(2, 'big') for x in range(73))
        def numbers(data):
            return ' '.join('$%04X' % int.from_bytes(data[i:i+2], 'big') for i in range(0, len(data), 2))
        text = ('<a name="53759"></a><td class="postbody">After Burner 0x70b42 '
                'Data seems to start ' + numbers(psg) + ' After that is another table ' + numbers(fm)
                + ' They are presumably</td>')
        return text.encode(), psg, fm

    def test_post_extraction_uses_bound_numeric_content(self):
        page, psg, fm = self.page()
        with patch.object(compare, 'PSG_HASH', hashlib.sha256(psg).hexdigest()), patch.object(compare, 'FM_HASH', hashlib.sha256(fm).hexdigest()):
            self.assertEqual((psg, fm), compare.parse_post(page))
            with self.assertRaisesRegex(ValueError, 'transcription changed'):
                compare.parse_post(page.replace(b'$0001', b'$FFFF', 1))

    def test_all_occurrences_include_odd_and_even_offsets(self):
        self.assertEqual([1, 6], compare.all_offsets(b'xABCDxABCD', b'ABCD'))

    def test_reversed_word_order_requires_explicit_conversion(self):
        z80 = bytes.fromhex('ff03c7039003')
        m68k = bytes.fromhex('03ff03c70390')
        self.assertEqual([], compare.all_offsets(m68k, z80))
        normalized = b''.join(z80[i:i+2][::-1] for i in range(0, len(z80), 2))
        self.assertEqual([0], compare.all_offsets(m68k, normalized))


if __name__ == '__main__':
    unittest.main()
