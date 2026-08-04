class Admin::SearchKeywordsController < AdminController
  def index
    @searchkeywords = Searchkeyword.all
  end
end
