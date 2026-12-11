## Check off Notes and Questions:

Showcased how to run the board. what all switches do and what leds' light up. 

## What we learned:
From this lab we learned how to utilize every part we worked on this semester. We used full adders two's compliment, mux, D flip flops, along with lots of the logic we covered. 
Using all these parts we were able to create a working circuit board for a timer and stopwatch. Some of the lab like the clock divider and seven segment display logic was given. We just had
to write the rest of the logic and create the extra circuits to complete the project and wire them together. One thing I learned was how we were able to solve the problem a few different ways.
Like using a dmux to program one button to reset only one mode on the board or by using logic in the input to make that reset. 



## Questions asked. 

**If we only had one button and only wanted to reset one mode instead of both how would we achieve this?**

The first ideas I had was to write logic for the input values for example rest button & mode or reset button and ~mode. This would allow us to make is so we could reset which ever mode we were
on when we hit C reset button. The other idea we figured out through discussion was using a demux to allow us to have reset button C only work based on which mode was chosen. This would make it
so based on what mode switch we are on it would only rest that mode. This way we were taught would be nicer for implementation due to the fact we could just add more modes to the demux instead
of coding all that new input logic every time.

**Would it be useful to be able to reset only one mode if deisred?**

Yes just for the fact if we wanted to keep data from one and reset the other. 

**Why did you decide to do the universal reset?**

The true answer is it was easiest and what I believed the lab asked for. So I made it a universal reset button. However a better design would of been having a demux reset button. That way
we could choose what we want to reset. 

