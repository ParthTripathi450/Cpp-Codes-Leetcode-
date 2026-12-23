class Solution {
public:
    bool isPrefixString(string s, vector<string>& words) {
        int sptr =0, ssize= s.size(), wsize = words.size();

        for (int i = 0; i< wsize; i++) {
            for (char c :words[i]) {
                if (sptr >=ssize || s[sptr]!= c)
                    return false;
                sptr++;
            }
            if (sptr == ssize)
                return true;
        }

        return false;
    }
};