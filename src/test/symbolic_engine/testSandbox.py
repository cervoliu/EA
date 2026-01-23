"""
Unit tests for the Sandbox module.
"""

import unittest
import os
import sys

# Add project paths
_base_dir = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_base_dir, '..', '..'))

from symbolic_engine import (
    SymbolicEngine, Architecture, SolveMethod,
    Sandbox, ExecutionState, StateDiff, explain_inequivalence
)


class TestSandbox(unittest.TestCase):
    """Tests for the Sandbox class."""
    
    @classmethod
    def setUpClass(cls):
        """Set up test fixtures."""
        cls.data_dir = os.path.join(_base_dir, '..', '..', '..', 'data')
        cls.ineq_dir = os.path.join(cls.data_dir, 'inEqTests')
        cls.eq_dir = os.path.join(cls.data_dir, 'eqTests')
        cls.mem_dir = os.path.join(cls.data_dir, 'memoryTests')
    
    def test_sandbox_creation(self):
        """Test that sandbox can be created."""
        sandbox = Sandbox(arch=Architecture.AARCH64)
        self.assertIsNotNone(sandbox)
        self.assertEqual(sandbox.arch, Architecture.AARCH64)
    
    def test_execute_simple_program(self):
        """Test executing a simple program."""
        sandbox = Sandbox(arch=Architecture.AARCH64)
        
        # Use a simple equivalent test program
        prog_path = os.path.join(self.eq_dir, 'b.s')
        if not os.path.exists(prog_path):
            self.skipTest(f"Test file not found: {prog_path}")
        
        # Simple counterexample - just set x0
        cex = {
            "reg#x0": 0x1234,
        }
        
        state = sandbox.run_with_counterexample(prog_path, cex)
        self.assertIsNotNone(state)
        self.assertIsNone(state.error)
    
    def test_compare_inequivalent_programs(self):
        """Test comparing two inequivalent programs."""
        # First, use the engine to get a real counterexample
        engine = SymbolicEngine(
            arch=Architecture.AARCH64,
            bound=4,
            solveMethod=SolveMethod.MERGE_REG
        )
        
        prog1 = os.path.join(self.ineq_dir, 'p13.s')
        prog2 = os.path.join(self.ineq_dir, 'p13_add1.s')
        
        if not (os.path.exists(prog1) and os.path.exists(prog2)):
            self.skipTest("Test files not found")
        
        result, cex = engine.check2AsmEquivalence(prog1, prog2)
        
        # Should be inequivalent
        self.assertFalse(result)
        self.assertIsNotNone(cex)
        
        # Now use sandbox to explain
        sandbox = Sandbox(arch=Architecture.AARCH64)
        
        state1 = sandbox.run_with_counterexample(prog1, cex)
        state2 = sandbox.run_with_counterexample(prog2, cex)
        
        diff = Sandbox.compare_states(state1, state2)
        
        # Should have differences
        self.assertTrue(diff.has_differences())
    
    def test_explain_inequivalence_text(self):
        """Test the explain_counterexample method with text output."""
        engine = SymbolicEngine(
            arch=Architecture.AARCH64,
            bound=4,
            solveMethod=SolveMethod.MERGE_REG
        )
        
        prog1 = os.path.join(self.ineq_dir, 'p13.s')
        prog2 = os.path.join(self.ineq_dir, 'p13_add1.s')
        
        if not (os.path.exists(prog1) and os.path.exists(prog2)):
            self.skipTest("Test files not found")
        
        result, cex = engine.check2AsmEquivalence(prog1, prog2)
        
        if not result and cex:
            explanation = engine.explainCounterexample(
                prog1, prog2, cex, output_format="text"
            )
            
            self.assertIn("COUNTEREXAMPLE ANALYSIS", explanation)
            self.assertIn("INPUT STATE", explanation)
            self.assertIn("OUTPUT STATE DIFFERENCES", explanation)
    
    def test_explain_inequivalence_json(self):
        """Test the explain_counterexample method with JSON output."""
        engine = SymbolicEngine(
            arch=Architecture.AARCH64,
            bound=4,
            solveMethod=SolveMethod.MERGE_REG
        )
        
        prog1 = os.path.join(self.ineq_dir, 'p13.s')
        prog2 = os.path.join(self.ineq_dir, 'p13_add1.s')
        
        if not (os.path.exists(prog1) and os.path.exists(prog2)):
            self.skipTest("Test files not found")
        
        result, cex = engine.check2AsmEquivalence(prog1, prog2)
        
        if not result and cex:
            import json
            explanation = engine.explainCounterexample(
                prog1, prog2, cex, output_format="json"
            )
            
            # Should be valid JSON
            data = json.loads(explanation)
            self.assertIn("input", data)
            self.assertIn("differences", data)
            self.assertTrue(data["differences"]["has_differences"])
    
    def test_convenience_function(self):
        """Test the explain_inequivalence convenience function."""
        engine = SymbolicEngine(
            arch=Architecture.AARCH64,
            bound=4,
            solveMethod=SolveMethod.MERGE_REG
        )
        
        prog1 = os.path.join(self.ineq_dir, 'p13.s')
        prog2 = os.path.join(self.ineq_dir, 'p13_add1.s')
        
        if not (os.path.exists(prog1) and os.path.exists(prog2)):
            self.skipTest("Test files not found")
        
        result, cex = engine.check2AsmEquivalence(prog1, prog2)
        
        if not result and cex:
            explanation = explain_inequivalence(
                prog1, prog2, cex,
                arch=Architecture.AARCH64,
                output_format="text"
            )
            
            self.assertIn("COUNTEREXAMPLE", explanation)
    
    def test_memory_inequivalence(self):
        """Test explaining memory-related inequivalence."""
        engine = SymbolicEngine(
            arch=Architecture.AARCH64,
            bound=4,
            solveMethod=SolveMethod.MERGE_REG
        )
        
        prog1 = os.path.join(self.mem_dir, 'writeTest.s')
        prog2 = os.path.join(self.mem_dir, 'writeTest2.s')
        
        if not (os.path.exists(prog1) and os.path.exists(prog2)):
            self.skipTest("Test files not found")
        
        result, cex = engine.check2AsmEquivalence(prog1, prog2)
        
        if not result and cex:
            sandbox = Sandbox(arch=Architecture.AARCH64)
            
            state1 = sandbox.run_with_counterexample(prog1, cex)
            state2 = sandbox.run_with_counterexample(prog2, cex)
            
            diff = Sandbox.compare_states(state1, state2)
            
            # Should have memory differences
            self.assertTrue(
                diff.memory_diffs or 
                diff.memory_only_in_1 or 
                diff.memory_only_in_2
            )


class TestExecutionState(unittest.TestCase):
    """Tests for ExecutionState dataclass."""
    
    def test_empty_state(self):
        """Test creating empty execution state."""
        state = ExecutionState()
        self.assertEqual(len(state.registers), 0)
        self.assertEqual(len(state.memory), 0)
        self.assertIsNone(state.error)
    
    def test_state_with_values(self):
        """Test creating state with values."""
        state = ExecutionState(
            registers={"x0": 0x100, "x1": 0x200},
            memory={0x1000: 0x42},
            return_value=0x100
        )
        
        self.assertEqual(state.registers["x0"], 0x100)
        self.assertEqual(state.memory[0x1000], 0x42)
        self.assertEqual(state.return_value, 0x100)


class TestStateDiff(unittest.TestCase):
    """Tests for StateDiff dataclass."""
    
    def test_empty_diff(self):
        """Test that empty diff has no differences."""
        diff = StateDiff()
        self.assertFalse(diff.has_differences())
    
    def test_register_diff(self):
        """Test diff with register differences."""
        diff = StateDiff(
            register_diffs={"x0": (0x100, 0x200)}
        )
        self.assertTrue(diff.has_differences())
    
    def test_memory_diff(self):
        """Test diff with memory differences."""
        diff = StateDiff(
            memory_diffs={0x1000: (0x42, 0x43)}
        )
        self.assertTrue(diff.has_differences())
    
    def test_return_diff(self):
        """Test diff with return value difference."""
        diff = StateDiff(
            return_diff=(0x100, 0x200)
        )
        self.assertTrue(diff.has_differences())


if __name__ == '__main__':
    unittest.main()
