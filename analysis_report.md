### INNER JOIN

## List every enrollment showing student's full name, course title, and completion percentage
| student_name    | course_title           | completion_percentage |
| --------------- | ---------------------- | --------------------- |
| Emily Watson    | Advanced Python        | 40                    |
| Emily Watson    | Intro to Python        | 85                    |
| Emily Watson    | Web Design Basics      | 60                    |
| Klaus Weber     | Data Analysis with SQL | 78                    |
| Klaus Weber     | Intro to Python        | 92                    |
| Lucia Fernandes | Advanced Python        | 0                     |
| Lucia Fernandes | Digital Marketing 101  | 3                     |
| Lucia Fernandes | Web Design Basics      | 5                     |
| Marco Rossi     | Advanced Python        | 95                    |
| Marco Rossi     | Intro to Python        | 88                    |
| Pierre Dubois   | Data Analysis with SQL | 20                    |
| Pierre Dubois   | UI/UX Fundamentals     | 0                     |
| Priya Sharma    | Digital Marketing 101  | 70                    |
| Priya Sharma    | Intro to Python        | 55                    |
| Yuki Nakamura   | Data Analysis with SQL | 45                    |
| Yuki Nakamura   | UI/UX Fundamentals     | 0                     |

## Show the name and email of students who have passed at least one course, along with course title they passed
| student_name    | email                                | course_passed          |
| --------------- | ------------------------------------ | ---------------------- |
| Emily Watson    | emily.watson@student.edutrack.com    | Advanced Python        |
| Emily Watson    | emily.watson@student.edutrack.com    | Intro to Python        |
| Emily Watson    | emily.watson@student.edutrack.com    | Web Design Basics      |
| Klaus Weber     | klaus.weber@student.edutrack.com     | Data Analysis with SQL |
| Klaus Weber     | klaus.weber@student.edutrack.com     | Intro to Python        |
| Lucia Fernandes | lucia.fernandes@student.edutrack.com | Advanced Python        |
| Lucia Fernandes | lucia.fernandes@student.edutrack.com | Digital Marketing 101  |
| Lucia Fernandes | lucia.fernandes@student.edutrack.com | Web Design Basics      |
| Marco Rossi     | marco.rossi@student.edutrack.com     | Advanced Python        |
| Marco Rossi     | marco.rossi@student.edutrack.com     | Intro to Python        |
| Pierre Dubois   | pierre.dubois@student.edutrack.com   | Data Analysis with SQL |
| Pierre Dubois   | pierre.dubois@student.edutrack.com   | UI/UX Fundamentals     |
| Priya Sharma    | priya.sharma@student.edutrack.com    | Digital Marketing 101  |
| Priya Sharma    | priya.sharma@student.edutrack.com    | Intro to Python        |
| Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | Data Analysis with SQL |
| Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | UI/UX Fundamentals     |

## Calculate the average completion percentage per instructor, ordered from highest to lowest
| instructor_name    | avg_completion_percentage |
| ------------------ | ------------------------- |
| Marta López        | 66.14                     |
| Carlos Vega        | 40.00                     |
| Lucia Prades       | 36.50                     |
| Pending assignment | 0.00                      |


### LEFT JOIN

## Find all students who have no enrollments
| id | name          | email                              | signup_date |
| -- | ------------- | ---------------------------------- | ----------- |
| 8  | Giulia Romano | giulia.romano@student.edutrack.com | 2024-05-07  |

## Find all courses that have no enrollments
| id | title           | category  | instructor_name | monthly_fee |
| -- | --------------- | --------- | --------------- | ----------- |
| 7  | Email Campaigns | Marketing | Lucia Prades    | 19.99       |

## Count how many courses each student is enrolled in, show only students enrolled in more than one course
| id | name            | course_count |
| -- | --------------- | ------------ |
| 3  | Lucia Fernandes | 3            |
| 5  | Yuki Nakamura   | 2            |
| 4  | Marco Rossi     | 2            |
| 6  | Pierre Dubois   | 2            |
| 2  | Klaus Weber     | 2            |
| 7  | Priya Sharma    | 2            |
| 1  | Emily Watson    | 3            |

## Calculate total revenue per category using the course price from the courses table (monthly_fee), not the historical payment in enrollments
| category    | total_revenue |
| ----------- | ------------- |
| Programming | 409.93        |
| Data        | 179.97        |
| Design      | 169.96        |
| Marketing   | 59.98         |

## Show each instructor alongside the number of students currently enrollment in their courses
| instructor_name    | student_count |
| ------------------ | ------------- |
| Marta López        | 6             |
| Carlos Vega        | 3             |
| Lucia Prades       | 2             |
| Pending assignment | 2             |

### Data integrity

## Check for enrollments where the student_id does not match any existing student (orphaned records)
Success. No rows returned

## Check for enrollments where the course_id does not match any existing course (orphaned records)
Success. No rows returned