import unittest
from tools.map_shared_sound_interface import bsr_word_target, inspect_routine


class SharedSoundInterfaceTests(unittest.TestCase):
    def test_bsr_word_uses_extension_word_pc_and_signed_displacement(self):
        self.assertEqual(0x110, bsr_word_target(bytes.fromhex('6100000e'), 0) + 0x100)
        self.assertEqual(-2, bsr_word_target(bytes.fromhex('6100fffc'), 0))

    def test_incomplete_or_wrong_call_is_rejected(self):
        with self.assertRaisesRegex(ValueError, 'BSR.W'):
            bsr_word_target(bytes.fromhex('6100'), 0)
        with self.assertRaisesRegex(ValueError, 'BSR.W'):
            bsr_word_target(bytes.fromhex('60000000'), 0)

    def test_conditional_graph_reaches_both_returns(self):
        result = inspect_routine(bytes.fromhex('67024e754e75'), 0x100)
        self.assertEqual((3, 3, 1, 2), (result['decoded_instructions'], result['reachable_instructions'], result['conditional_branches'], result['returns']))

    def test_unconditional_branch_is_not_counted_as_conditional(self):
        result = inspect_routine(bytes.fromhex('60fe'), 0x100)
        self.assertEqual(0, result['conditional_branches'])
        self.assertEqual(1, result['unconditional_branches'])

    def test_branch_into_middle_of_instruction_fails(self):
        with self.assertRaisesRegex(ValueError, 'crosses an instruction'):
            inspect_routine(bytes.fromhex('67014e754e75'), 0x100)

    def test_unreachable_decoded_code_fails(self):
        with self.assertRaisesRegex(ValueError, 'not reached'):
            inspect_routine(bytes.fromhex('60024e754e75'), 0x100)


if __name__ == '__main__':
    unittest.main()
