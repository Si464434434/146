#include <bits/stdc++.h>
using namespace std;

class SegmentTree {
    int n;
    vector<long long> tree;

    long long lcm(long long a, long long b) {
        if (a == 0 || b == 0) return max(a, b);
        return (a / gcd(a, b)) * b;
    }

public:
    SegmentTree(vector<int>& arr) {
        n = arr.size();
        tree.resize(4 * n);
        build(arr, 0, n - 1, 1);
    }

    void build(vector<int>& arr, int l, int r, int idx) {
        if (l == r) {
            tree[idx] = arr[l];
            return;
        }
        int mid = (l + r) / 2;
        build(arr, l, mid, 2 * idx);
        build(arr, mid + 1, r, 2 * idx + 1);
        tree[idx] = lcm(tree[2 * idx], tree[2 * idx + 1]);
    }

    void update(int pos, int val, int l, int r, int idx) {
        if (l == r) {
            tree[idx] = val;
            return;
        }
        int mid = (l + r) / 2;
        if (pos <= mid) update(pos, val, l, mid, 2 * idx);
        else update(pos, val, mid + 1, r, 2 * idx + 1);
        tree[idx] = lcm(tree[2 * idx], tree[2 * idx + 1]);
    }

    long long query(int ql, int qr, int l, int r, int idx) {
        if (qr < l || ql > r) return 1; // neutral for LCM
        if (ql <= l && r <= qr) return tree[idx];
        int mid = (l + r) / 2;
        long long left = query(ql, qr, l, mid, 2 * idx);
        long long right = query(ql, qr, mid + 1, r, 2 * idx + 1);
        return lcm(left, right);
    }

    void update(int pos, int val) {
        update(pos, val, 0, n - 1, 1);
    }

    long long query(int l, int r) {
        return query(l, r, 0, n - 1, 1);
    }
};

class Solution {
public:
    vector<long long> RangeLCMQuery(vector<int>& arr, vector<vector<int>>& queries) {
        SegmentTree st(arr);
        vector<long long> ans;
        for (auto &q : queries) {
            if (q[0] == 1) {
                st.update(q[1], q[2]);
            } else {
                ans.push_back(st.query(q[1], q[2]));
            }
        }
        return ans;
    }
};
