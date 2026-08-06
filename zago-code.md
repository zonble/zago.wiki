# Editor LOGO

## Hello World

```logo
TO HELLO :name
    (word "Hello, " :name "!")
END

HELLO "zonble
```
## Leap Yeat

```logo
TO LEAP :year
  ifelse
    :year % 4 == 0 AND 
    NOT (:year % 100 == 0 AND :year % 400 != 0) 
    [ "true ]
    [ "false ]
END

LEAP 2028
```

```logo
```
