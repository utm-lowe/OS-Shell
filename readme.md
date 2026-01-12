This assignment will make you more familiar with the Unix system call
interface and the shell by implementing several features in a small
shell, which we will refer to as the myshell shell.

Read Chapter 1 of the xv6 book, found on canvas under the course resources
section.

If you are not familiar with what a shell does, have a look at
this <a href="https://www.tutorialspoint.com/unix/index.htm" class="external"
target="_blank" rel="noopener"><span>Unix Tutorial</span><span
class="screenreader-only"> (Links to an external site.)</span></a>.

Open the starter file, `sh.c`, and look it over. 
The myshell shell contains two main parts: parsing shell
commands and implementing them. The parser recognizes only simple shell
commands such as the following:

    ls > y
    cat < y | sort | uniq | wc > y1
    cat y1
    rm y1
    ls |  sort | uniq | wc
    rm y

Cut and paste these commands into a file `t.sh`

To compile `sh.c`, simply use gcc:

    $ gcc sh.c

which produces an `a.out` file, which you can run:

    $ ./a.out < t.sh

This execution will print error messages because you have not
implemented several features. In the rest of this assignment you will
implement those features.

## Executing simple commands

The parser already builds an `execcmd` for you, so the only code you
have to write is for the ' ' case in `runcmd`. You might find it useful
to look at the manual page for exec; type "man 3 exec", and read
about `execvp`. Print an error message when exec fails.

To test your program, compile and run the resulting a.out:

    $ ./a.out

This prints a prompt and waits for input. `sh.c` prints as
prompt `myshell$` so that you don't get confused with your computer's shell.
Now type to your shell:

    myshell$ ls

Your shell may print an error message (unless there is a program
named `ls` in your working directory or you are using a version
of `exec` that searches `PATH`). Now type to your shell:

    myshell$ /bin/ls

This should execute the program `/bin/ls`, which should print out the
file names in your working directory. You can stop the myshell shell by
typing ctrl-d, which should put you back in your computer's shell.

You may want to change the myshell shell to always try `/bin`, if the
program doesn't exist in the current working directory, so that below
you don't have to type "/bin" for each program. If you are ambitious you
can implement support for a `PATH` variable.

## I/O redirection

Implement I/O redirection commands so that you can run:

    echo "myshell is cool" > x.txt
    cat < x.txt

The parser already recognizes "\>" and "\<", and builds a `redircmd` for
you, so your job is just filling out the missing code in `runcmd` for
those symbols. You might find the man pages for open and close useful.

Note that the `mode` field in `redircmd` contains access modes
(e.g., `O_RDONLY`), which you should pass in the `flags` argument
to `open`; see `parseredirs` for the mode values that the shell is using
and the manual page for `open` for the `flags` argument.

Make sure you print an error message if one of the system calls you are
using fails.

Make sure your implementation runs correctly with the above test input.
A common error is to forget to specify the permission with which the
file must be created (i.e., the 3rd argument to open).

## Implement pipes

Implement pipes so that you can run command pipelines such as:

    $ ls | sort | uniq | wc

The parser already recognizes "\|", and builds a `pipecmd` for you, so
the only code you must write is for the '\|' case in `runcmd`. You might
find the man pages for pipe, fork, close, and dup useful.

Test that you can run the above pipeline. The `sort` program may be in
the directory `/usr/bin/` and in that case you can type the absolute
pathname `/usr/bin/sort` to run sort. (In your computer's shell you can
type `which sort` to find out which directory in the shell's search path
has an executable named "sort".)

Now you should be able to run the following command correctly:

    myshell$ a.out < t.sh

Make sure you use the right absolute pathnames for the programs.

## Optional challenge exercises

The following exercises are entirely optional and will earn you some
extra points. 

- (5 points) Implement lists of commands, separated by ";"
- (5 points) Implement sub shells by implementing "(" and ")"
- (10 points) Implement running commands in the background by supporting
  "&" and "wait"

All of these require making changes to the parser and
the `runcmd` function.

 

### Attribution

This assignment is adapted for use in this course from
the <a href="https://pdos.csail.mit.edu/6.828/2018/homework/xv6-shell.html"
class="external" target="_blank" rel="noopener"><span>original
assignment</span><span class="screenreader-only"> (Links to an external
site.)</span></a> from MIT 6.828 course.
