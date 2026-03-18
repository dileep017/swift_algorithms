//Question:
//Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target.
//
//You may assume that each input would have exactly one solution, and you may not use the same element twice.
//
//You can return the answer in any order.
//
// 
//
//Example 1:
//
//Input: nums = [2,7,11,15], target = 9
//Output: [0,1]
//Explanation: Because nums[0] + nums[1] == 9, we return [0, 1].
//Example 2:
//
//Input: nums = [3,2,4], target = 6
//Output: [1,2]
//Example 3:
//
//Input: nums = [3,3], target = 6
//Output: [0,1]
// 
//
//Constraints:
//
//2 <= nums.length <= 104
//-109 <= nums[i] <= 109
//-109 <= target <= 109
//Only one valid answer exists.

import UIKit

// Implementation using brute force

func twoSumBruteForce(_ nums: [Int], _ target: Int) -> [Int] {
    // Outer loop: Pick first number
    for i in 0..<nums.count {
        
        // Inner loop: Pick second number (starting after i)
        for j in (i + 1)..<nums.count {
            
            // Check if they sum to target
            if nums[i] + nums[j] == target {
                return [i, j]  // Found it!
            }
        }
    }
    
    return []  // No solution found
}

print("Two Sum solution using BruteForce is: \(twoSumBruteForce([2,7,11,15], 9))")
// Time complexity is O(n2) => Array of n elements: Check n(n-1)/2 pairs → O(n²)
// Space Complexity is O(1)


// Implementation using Hash map/dictionary

func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    // Dictionary to store: [number : its index]
    var numToIndex = [Int: Int]()
    
    // Go through each number once
    for (index, num) in nums.enumerated() {
        
        // What number would complete the sum?
        let complement = target - num
        
        // Have we seen that number before?
        if let complementIndex = numToIndex[complement] {
            // Yes! Return the stored index and current index
            return [complementIndex, index]
        }
        
        // No? Store this number for future reference
        numToIndex[num] = index
    }
    
    return []  // No solution (shouldn't happen per problem constraints)
}

print("Two Sum solution using Hashmap is: \(twoSum([2,7,11,15], 9))")
// Time complexity is O(n) => Hash map lookup is O(1) on average n elements × O(1) lookup = O(n)
// Space Complexity is O(n)
// We traded space for speed!
