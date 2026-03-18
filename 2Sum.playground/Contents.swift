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

func twoSumUsingBruteForce (_ nums: [Int], _ target: Int) -> [Int] {
        
        for i in 0..<nums.count {
            for j in i+1..<nums.count {
                if nums[i] + nums[j] == target {
                    return [i, j]
                }
            }
        }
        return []
}

print("Two Sum solution using BruteForce is: \(twoSumUsingBruteForce([2,7,11,15], 9))")
// Time complexity is O(n2)
// Space Complexity is O(1)


// Implementation using Hash map/dictionary

func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    
    // Take a hashmap which stores the number and its index
    var result = [Int: Int]()
    
    for(index, num) in nums.enumerated() {
        let complement = target - num
        if let complementIndex = result[complement] {
            return [complementIndex, index]
        }
        result[num] = index
    }
    return []
}

print("Two Sum solution using Hashmap is: \(twoSum([2,7,11,15], 9))")
// Time complexity is O(n)
// Space Complexity is O(n)
// We traded space for speed!
