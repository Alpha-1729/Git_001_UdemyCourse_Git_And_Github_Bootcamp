#!/bin/bash
# Handling Conflicts And Rebasing

:"
>>>> Abort rebasing.
        git rebase --abort
>>>> Conflicts will occur same like merging while rebasing.
>>>> Resolving conflicts while rebasing.
        git rebase master
        If there are conflicts, fix the conflicts -> Then stage those conflict file. But not commit them.
        git rebase --continue
>>>>
"
