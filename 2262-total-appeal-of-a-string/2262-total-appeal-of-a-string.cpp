#include <bits/stdc++.h>
using namespace std;
#define ll long long
#define vi vector<int>

class Solution {
public:
    ll appealSum(string s) {
        ll n = s.size(), total = 0;
        vi last(26, -1);                           
        for (int i = 0; i < n; i++) {
            int c = s[i] - 'a';
            total += (ll)(i - last[c]) * (n - i);
            last[c] = i;
        }
        return total;
    }
};