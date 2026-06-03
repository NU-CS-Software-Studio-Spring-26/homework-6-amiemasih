Feature: Filter todos by category
  As a user
  I want to assign a category to each todo and filter my list by category
  So I can focus on related tasks

  Background:
    Given the following todos exist:
      | description       | category |
      | Write report      | work     |
      | Read textbook     | study    |
      | Do the dishes     | home chores |

  Scenario: Filtering todos by an existing category
    When I visit the todos page
    And I filter by the "work" category
    Then I should see "Write report"
    And I should not see "Read textbook"
    And I should not see "Do the dishes"

  Scenario: Filtering by a category with no matching todos
    When I visit the todos page
    And I filter by the "personal" category
    Then I should see "No todos"
    And I should not see "Write report"
    And I should not see "Read textbook"
