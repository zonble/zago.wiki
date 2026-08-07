# Editor LOGO

## Hello World

```logo
TO HELLO :name
    (word "Hello, " :name "!")
END

HELLO "zago
```

## Leap Year

```logo
TO LEAP :year
  ifelse
    :year % 4 == 0 AND 
    NOT (:year % 100 == 0 AND :year % 400 != 0) 
    [ "is a leap year" ]
    [ "is not a leap year" ]
END

LEAP 2028
```

```logo
```
