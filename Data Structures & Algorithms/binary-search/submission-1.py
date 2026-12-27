class Solution:
    def search(self, nums: List[int], target: int) -> int:
        # l=0
        # r=len(nums)-1
        # while l<=r:
        #     mid = (l+r)//2
        #     if nums[mid]==target:
        #         return mid
        #     elif nums[mid]<target:
        #         l = mid + 1
        #     elif nums[mid]>target:
        #         r = mid - 1
        # return -1

        l = 0
        r = len(nums)-1
        while l<=r:
            m = (l+r)//2
            if nums[m]<target:
                l = m+1
            elif nums[m]>target:
                r = m-1
            elif nums[m]==target:
                return m
            
        return -1 