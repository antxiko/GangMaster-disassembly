# What was left inside

## The date and time

The first line of the program is a comment:

```
10 '83.10.02/15:15
```

That is **2 October 1983, at 15:15**. Most likely it is when the author saved that version.

## The author

On the title screen, under the copyright, it is signed **S. SHIGEMATSU**.

## A piece of another game

After the program, at `trozo_de_otro_juego`, 0xB340, there are lines from **Golf Game**, another ASCII cartridge of the same year. They are the maps of its holes, in digits. The 26 rows that can be seen whole are in that cartridge, identical.

```
5670 DATA 5,450,228,87,20,167
5680 DATA 3333333333333333333337773050
5690 DATA 3333333333336666333373337000
5700 DATA 3333333333336666637733311114
```

Nothing reads them: they were left in the memory of the computer both were prepared on.

## A letter for a number

In two places the author typed the letter **O** where a **0** was meant (lines 4380 and 7020). To BASIC that is a variable called O. As nothing gives it a value, it is zero, and the game works just the same.
