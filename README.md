# Knuth-Morris-Pratt Search

This algorithm was briefly mentioned in one of my classes, and I decided to try to implement it. 
This is the result after reading the top of [this](https://www.geeksforgeeks.org/dsa/kmp-algorithm-for-pattern-searching/) article, 
since we had been talking in terms of Deterministic Finite Automatons (DFAs), not concrete programming approaches 
(I wasn't going to simulate a DFA just to run this algorithm).

This is purely for learning purposes. There are a few limited tests, but I wasn't really trying every edge case.
In a very non-empirical test on [all of Shakespeare's work](https://ocw.mit.edu/ans7870/6/6.006/s08/lecturenotes/files/t8.shakespeare.txt),
my little program was about 4x slower than grep, and 30x slower than ripgrep, but 30% faster than Swift's built-in `String.ranges(of:)` 🤷‍♂️.
I wouldn't recommend relying on this for any of your text searching needs, because I don't plan on making this any faster,
though I might experiment a little if I have some time.

## How it works

There are two steps to this algorithm that make it really fast (it's pretty O(n) where n is the length of the text you're searching).

First, we compile the pattern text we're searching for into a table that tracks the longest prefix to the pattern that is also a suffix at that point in the pattern. 
So in the pattern "abcaacabcab", we get 00011012342. 
For example, at index 8, we have the string "**abc**aaca**abc**", where the length of the prefix that matches the suffix is 3.

We can use this in the second step. We try to keep matching through the prefix with the search text, 
but if we fail to match, we already know the next spot in the prefix to go from. 
Say for example, we had a search text "abcaacaabcaacaabcab".
We would see matches for a while "**abcaacaabca**acaabcab", but when we reach the "a", we wouldn't have a match anymore.
But since our compilation stores 4 at that spot, we know we can instead jump back to the 4th index (index 3 in the array) of the pattern and keep trying, because everything has matched up that point.
So we get "abcaaca**abca**acaabcab" as known matches to keep going, and we match all the way to the end from there.

This approach makes it far more efficient than trying to start looking for the pattern at every character in the search text, which is what the most naïve approach would entail.
This was a fun algorithm to discover.

## Swift-specific implementation notes

I built my algorithm to process `[Unicode.UTF8.CodePoint]`, which is just `[UInt8]`. 
This can be fairly easily converted in and out of a `String`, but keeps accesses faster (I think, I didn't actually empirically test this) 
by avoiding indexing into strings (and the incredibly powerful but headache-inducing hoops you have to jump through to work with string indices).
This works with everything you might expect if you transform in and out like is shown in test cases and the executable. 
Check out the `unicode_go_brr` test case that this handles just fine.
