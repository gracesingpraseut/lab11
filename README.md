# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Ange Nduwimana and Grace Singpraseuth

## Summary
In this lab, we learned how to implement a modulo counter and a ripple counter. We used D flip flops for the modulo counter and T flip flops for the ripple counter. We learned how counters can divide clock frequency by counting cycles and toggling outputs. 

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
The modulo counter divides clocks by 2 * count because the output only toggles once every full count cycle. It takes two cycles to complete one full period of the output signal. 

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
The ring counter's output goes to all 1s because all flip flops are initialized at 0. The first clock toggles them to 1. After that the pattern is normal.

### 3 - What width of ring counter would you use to get to an output of ~1KHz?
You would want to choose a width of 17 bits because dividing a 100MHz clock down to ~1KHz requires you to divide by about 100,000, and 2^17 is close to 100,000.
