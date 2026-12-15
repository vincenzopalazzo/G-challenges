package kik2021

import (
	"fmt"

	"github.com/vincenzopalazzo/G-challenges/Gkikstart/utils"
)

func SolveLShapedPlots(filePath *string) {
	inputs := readInput(filePath)
	for test := 1; test <= len(inputs); test++ {
		grid := inputs[test]
		items := LShapedPlots(grid)
		printResult(test, items)
	}
}

type Grid struct {
	grid    [][]int64
	rowSize int64
	colSize int64
}

// prefixSums builds 2D prefix sums: ps[r+1][c+1] = sum of grid[0..r][0..c].
// A rectangle query is then O(1) (submatrix-sum queries, issue #8).
func prefixSums(grid *Grid) [][]int64 {
	rows, cols := int(grid.rowSize), int(grid.colSize)
	ps := make([][]int64, rows+1)
	for i := range ps {
		ps[i] = make([]int64, cols+1)
	}
	for r := 0; r < rows; r++ {
		rowSum := int64(0)
		for c := 0; c < cols; c++ {
			rowSum += grid.grid[r][c]
			ps[r+1][c+1] = ps[r][c+1] + rowSum
		}
	}
	return ps
}

// rectSum returns the sum over rows [r1, r2] and cols [c1, c2] inclusive.
func rectSum(ps [][]int64, r1, c1, r2, c2 int) int64 {
	return ps[r2+1][c2+1] - ps[r1][c2+1] - ps[r2+1][c1] + ps[r1][c1]
}

// LShapedPlots counts L-shapes per the Kick Start 2021 Round A statement:
// two perpendicular all-1 segments sharing an endpoint cell, each of length
// at least 2 cells, with the longer exactly twice the shorter.
//
// For each corner cell we try 4 arm orientations (right/left x down/up).
// Consecutive-1 arm runs are measured cell by cell; the 2D prefix sums
// answer "is this full arm all 1s?" in O(1) so we can probe candidate
// lengths directly instead of walking segments.
func LShapedPlots(grid *Grid) int {
	ps := prefixSums(grid)
	rows, cols := int(grid.rowSize), int(grid.colSize)
	counter := 0
	for r := 0; r < rows; r++ {
		for c := 0; c < cols; c++ {
			if grid.grid[r][c] != 1 {
				continue
			}
			// Lengths (in cells, corner included) of the maximal 1-runs
			// in the four directions from this corner.
			right := runLength(ps, r, c, 0, 1, rows, cols)
			left := runLength(ps, r, c, 0, -1, rows, cols)
			down := runLength(ps, r, c, 1, 0, rows, cols)
			up := runLength(ps, r, c, -1, 0, rows, cols)
			horiz := [2]int{left, right}
			vert := [2]int{up, down}
			for _, h := range horiz {
				for _, v := range vert {
					counter += countArmPairs(h, v)
				}
			}
		}
	}
	return counter
}

// countArmPairs counts (segment length pairs) within the available runs
// h (horizontal) and v (vertical) that form an L: lengths >= 2 and the
// longer exactly twice the shorter. Any sub-length of a maximal run is a
// valid segment (sample Case #2 uses non-maximal arms), so pairs are
// (k, 2k) for k >= 2 with 2k <= h, v and (2k, k) with 2k <= v, k <= h.
func countArmPairs(h, v int) int {
	if h < 2 || v < 2 {
		return 0
	}
	count := 0
	for k := 2; 2*k <= h && k <= v; k++ { // horizontal longer
		count++
	}
	for k := 2; k <= h && 2*k <= v; k++ { // vertical longer
		count++
	}
	return count
}

// runLength returns how many consecutive cells, starting at (r, c) and
// stepping (dr, dc), are all 1. Binary search over the prefix sums.
func runLength(ps [][]int64, r, c, dr, dc, rows, cols int) int {
	maxSteps := 0
	if dr > 0 {
		maxSteps = rows - r
	} else if dr < 0 {
		maxSteps = r + 1
	} else if dc > 0 {
		maxSteps = cols - c
	} else {
		maxSteps = c + 1
	}
	lo, hi := 1, maxSteps // lo is feasible; grid[r][c] == 1 by caller check
	for lo < hi {
		mid := (lo + hi + 1) / 2
		if allOnes(ps, r, c, dr, dc, mid) {
			lo = mid
		} else {
			hi = mid - 1
		}
	}
	return lo
}

func allOnes(ps [][]int64, r, c, dr, dc, length int) bool {
	r2, c2 := r+dr*(length-1), c+dc*(length-1)
	r1, c1 := r, c
	if r2 < r1 {
		r1, r2 = r2, r1
	}
	if c2 < c1 {
		c1, c2 = c2, c1
	}
	return rectSum(ps, r1, c1, r2, c2) == int64(length)
}

// Print the result of the problem
func printResult(test int, result int) {
	fmt.Printf("Case #%d: %d\n", test, result)
}

// Read the input and return a tuple of all the test
func readInput(filePath *string) map[int]*Grid {
	reader := utils.NewInputReader(filePath)

	tests := reader.ReadInt64()
	result := make(map[int]*Grid)
	for test := int64(1); test <= tests; test++ {
		dim := reader.ReadConsecutiveInt64(2)
		rowSize := dim[0]
		colSize := dim[1]

		grid := make([][]int64, rowSize)

		for row := int64(0); row < rowSize; row++ {
			colums := reader.ReadConsecutiveInt64(colSize)
			grid[row] = colums
		}

		result[int(test)] = &Grid{
			grid:    grid,
			rowSize: rowSize,
			colSize: colSize,
		}
	}
	return result
}
