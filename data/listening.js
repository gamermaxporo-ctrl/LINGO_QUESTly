window.LQ_LISTENING = {
  version: "1.5.0",
  title: "Listening",
  description: "تمرین شنیداری زبان انگلیسی",
  categories: [],
  branches: [],

  getAllBranches() {
    return this.branches;
  },

  getBranch(id) {
    return this.branches.find(branch => branch.id === id) || null;
  },

  getCategory(id) {
    return this.categories.find(category => category.id === id) || null;
  },

  validate() {
    return {
      valid: Array.isArray(this.branches) &&
             Array.isArray(this.categories),
      branchCount: this.branches.length,
      categoryCount: this.categories.length
    };
  }
};
