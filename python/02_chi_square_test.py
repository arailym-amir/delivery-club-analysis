from scipy.stats import chi2_contingency

# 1. Our table: rows = mailers, columns = [signed up, did not sign up]
observed = [[123, 252],   # Mailer 1
            [127, 209]]   # Mailer 2

# 2. Decide the rule BEFORE looking at the result
acceptance_level = 0.05

# 3. Run the test
chi2_stat, p_value, dof, expected = chi2_contingency(observed, correction=False)

print("Chi-square statistic:", round(chi2_stat, 3))
print("p-value:", round(p_value, 3))
print("Expected counts if both mailers were equal:")
print(expected.round(1))

# 4. The decision
if p_value <= acceptance_level:
    print("Real difference: Mailer 2 is better (not luck).")
else:
    print("No proof of a real difference: the gap could be luck.")