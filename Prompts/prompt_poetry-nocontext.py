#!/usr/bin/env python
# coding: utf-8

# In[1]:

# Install the Hugging Face and model runtime packages.
import sys
import subprocess
subprocess.check_call([
    sys.executable,
    "-m",
    "pip",
    "install",
    "-U",
    "transformers",
    "torch",
    "accelerate",
    "pillow",
    "torchvision",
])
# In[2]:


import os
os.environ['KMP_DUPLICATE_LIB_OK']='True'
import torch




# In[3]:


from transformers import AutoProcessor, AutoModelForCausalLM


# In[4]:


MODEL_ID = "google/gemma-4-E2B-it"

# Load model
processor = AutoProcessor.from_pretrained(MODEL_ID)
model = AutoModelForCausalLM.from_pretrained(
    MODEL_ID,
    dtype=torch.bfloat16,
    device_map="auto"
)
print(model.device)


# In[5]:


# test model

response = [{"role": "user",
             "content": "explain how AI works in  a few simple words"}]

# process input

text = processor.apply_chat_template(
    response,
    tokenize=False,
    add_generation_prompt=True,
    enable_thinking=False
)
inputs = processor(text=text, return_tensors="pt").to(model.device)
input_len = inputs["input_ids"].shape[-1]

# Generate output
outputs = model.generate(**inputs, max_new_tokens=1024)
response = processor.decode(outputs[0][input_len:], skip_special_tokens=False)

# Parse thinking
processor.parse_response(response, prefix=text)


print(response)


# Note- turning thinking on gives you a detailed breakdown of model's thought process



# In[6]:


# set home directory

import os

os.chdir("C:\\Users\\normanr4\\OneDrive - University of Toronto\\poetry project")

#%%
# load poetry data
import pandas as pd

df = pd.read_csv('poetry_stimuli_in_isolation.csv') 


# In[7]:


# Create new columns to store the ratings

df['model_rating'] = None

# Loop over each row
for idx, row in df.iterrows():
    target = row['rating_target']
    condition = row['condition']
    print(f"Processing row {idx}, condition: {condition}")       

        # Build prompt for THIS variation (familiarity)
    prompt = [{
        "role": "user",
        "content": f"""
            INSTRUCTIONS
            Your task is to analyze English expressions. You will read and judge a series of English expressions.
            Your task is to rate how FAMILIAR each expression is on a scale from 1 (completely UNfamiliar)
            to 7 (completely familiar).
            Ask yourself this: 'How often have you heard or read this expression before in spoken or written language?'
            Your ONLY task is to rate how FAMILIAR each expression is. 
            Your task is NOT to rate whether the expression makes sense, how much you like it etc.
            You will now see three examples. Do not rate these expressions.
            For example, you might see the following expression:
            "my heart is racing"
            How FAMILIAR is this expression?
            Ask yourself this: How often have you heard or read this expression before in spoken or written language?
            Then choose the appropriate rating on the scale from 1 (completely UNfamiliar) to 7 (completely familiar).
            Explanation:
            The expression 'My heart is racing' should be very familiar to you. You have probably heard or read it many times before.
            So you could give it a rating of 7 (completely familiar).
            Now consider the expression:
            "the have persuade train"
            How FAMILIAR is this expression?
            Choose the appropriate rating on the scale from 1 (completely UNfamiliar) to 7 (completely familiar)
            Explanation:
            It is is very unlikely that you have previously heard or read the expression 'the have persuade train' anywhere. 
            So you could give it a rating of 1 (completely unfamiliar)
            Finally, consider this expression:
            "Peace rang between sips of coffee"
            How FAMILIAR is this expression?
            Choose the appropriate rating on the scale from 1 (completely UNfamiliar) to 7 (completely familiar)
            Explanation:
            The expression 'Peace rang between sips of coffee' is unusual, but it is possible that you have encountered it before.
            If you have never heard or read the expression before, you should give it a rating of 1.
            If you have heard or read it rarely, you could give it a 2 or a 3. If you have encountered it more
            frequently, you could give it a higher rating.
            You might understand what 'Peace rang between sips of coffee' means. But your task is ONLY to rate how familiar the expression is, NOT whether it makes sense.
            You have completed the examples, now you will begin the rating task.
            Please keep in mind the following:
            Your ONLY task is to rate how FAMILIAR the expression is, that is, how often you have heard or read it before. Your task is NOT to rate
            whether the expression makes sense, how much you like it etc.
            Pay attention to the exact wording of the expression, for example it makes a difference whether the expression is 'I love apples' or
            'I loves apples'. The former should be familiar to you, the latter not. Consider how (un)familiar each expression is relative to the other 
            expressions you are rating. Use the whole scale (from 1 to 7) over the course of the task.
            START TASK:
How FAMILIAR is the expression '{target}'? 
Given the above instructions, rate this on a scale from 1 (completely UNfamiliar) to 7 (completely familiar). 
Output only the numeric rating, no other words, punctuation, or explanation.
"""
        }]

        # Process the prompt
    text = processor.apply_chat_template(
        prompt,
        tokenize=False,
        add_generation_prompt=True,
        enable_thinking=False
        )
    inputs = processor(text=text, return_tensors="pt").to(model.device)
    input_len = inputs["input_ids"].shape[-1]

        # Generate output (limit to few tokens)
    outputs = model.generate(**inputs, max_new_tokens=10)
    response = processor.decode(outputs[0][input_len:], skip_special_tokens=False)

        # Parse thinking (if your processor has this method)
    processor.parse_response(response, prefix=text)

        # Extract rating (assuming response contains a digit)
    import re
    match = re.search(r'[1-7]', response)
    rating = int(match.group()) if match else None

    # Store rating in the single column
    df.at[idx, 'model_rating'] = rating

    print(f"  Rating: {rating}")

#%%
# Display results
print("\nUpdated DataFrame:")
print(df[['condition', 'rating_target', 'model_rating']].head(n = 5))

        # currently not retaining memory/history. can test- tell it to retain prompt between trials
        # can look at giving code to retain information within a session. Check: does it have memory? if not, just get ratings.
        # does this correlate with humans?
        # look at rationale for ratings and synthesise
        # collect responses and ask AI to summarise thinking


# In[8]:


output_filename = 'poetry_ratings_output_familiarity_isolation.csv'
df.to_csv(output_filename, index=False)


# In[9]:


# read in df again

df = pd.read_csv("poetry_stimuli_in_isolation.csv") 
# Create new columns to store the ratings

df['model_rating'] = None

# Loop over each row
for idx, row in df.iterrows():
    target = row['rating_target']
    condition = row['condition']
    print(f"Processing row {idx}, condition: {condition}")     

    # Build prompt for THIS variation
    prompt = [{
            "role": "user",
            "content": f"""
            INSTRUCTIONS
            Your task is to analyze English expressions. You will read and judge a series of English expressions.
            Your task is to rate how MEANINGFUL the expression is on a scale from 1 (completely meaningless)
            to 7 (completely meaningful).
            Ask yourself this: 'How confident are you that you understand the meaning of the expression? Could you explain its meaning in this context to someone else?'
            Your ONLY task is to rate how MEANINGFUL each expression is. 
            Your task is NOT to rate how familiar you are with the expression, how much you like it etc.
            You will now see three examples. Do not rate these expressions.
            For example, you might see the following expression:
            "my heart is racing"
            How MEANINGFUL is this expression?
            Ask yourself this: How confident are you that you understand the meaning of the expression? Could you explain its meaning in this context to someone else?
            And then choose the appropriate rating on the scale from 1 (completely meaningless) to 7 (completely meaningful).
            Explanation:
            You are probably very confident that you understand the meaning of the expression 'My heart is racing'.
            You should find it easy to explain its meaning to someone else.
            So you could give it a rating of 7 (completely meaningful).
            Now consider this expression:
            "the have persuade train"
            How MEANINGFUL is this expression?
            Choose the appropriate rating on the scale from 1 (completely meaningless) to 7 (completely meaningful)
            Explanation:
            You probably find it very difficult to understand the meaning of the expression 'the have persuade train'.
            You might not be able to explain its meaning to someone else.
            So, you could give it a rating of 1 (completely meaningless)
            Finally, consider this expression:
            "Peace rang between sips of coffee"
            How MEANINGFUL is this expression?
            Choose the appropriate rating on the scale from 1 (completely meaningless) to 7 (completely meaningful)
            Explanation:
            The expression 'Peace rang between sips of coffee' is unusual, but you can probably derive some meaning for it.
            If you can somewhat understand the meaning of the expression, but you are not confident, you could give it an intermediate rating (e.g., 4)
            If you are confident that you understand its meaning and can explain it to someone else, you could give it a high rating (e.g., 6, or 7)
            Note: You may never have heard the expression 'Peace rang between sips of coffee' before. But your task is ONLY to rate how MEANINGFUL the expression is, NOT whether you are already familiar with it.
            Please keep in mind the following:
            Your ONLY task is to rate how MEANINGFUL each expression is, that is, how confident you are that you understand its meaning and can explain it to someone else. 
            Your task is NOT to rate how familiar you are with the expression, how much you like it, etc.
            Pay attention to the exact wording of the expression, for example it makes a difference whether the expression is 'I love apples' or
            'I loves apples'. The former is meaningful, the latter (probably) not. Consider how meaningful each expression is relative to the other 
            expressions you are rating. Use the whole scale (from 1 to 7) over the course of the task.
            START TASK:
How MEANINGFUL is the expression '{target}'?  
Given the above instructions, rate this on a scale from 1 (completely meaningless) to 7 (completely meaningful). 
Output only the numeric rating, no other words, punctuation, or explanation
"""
        }]

        # Process the prompt
    text = processor.apply_chat_template(
        prompt,
        tokenize=False,
        add_generation_prompt=True,
        enable_thinking=False
        )
    inputs = processor(text=text, return_tensors="pt").to(model.device)
    input_len = inputs["input_ids"].shape[-1]

        # Generate output (limit to few tokens)
    outputs = model.generate(**inputs, max_new_tokens=10)
    response = processor.decode(outputs[0][input_len:], skip_special_tokens=False)

        # Parse thinking (if your processor has this method)
    processor.parse_response(response, prefix=text)
# Extract rating (assuming response contains a digit)
    import re
    match = re.search(r'[1-7]', response)
    rating = int(match.group()) if match else None

    # Store rating in the single column
    df.at[idx, 'model_rating'] = rating

    print(f"  Rating: {rating}")

#%%
# Display results
print("\nUpdated DataFrame:")
print(df[['condition', 'rating_target', 'model_rating']].head())



# In[10]:


output_filename = 'poetry_ratings_output_meaningfulness_isolation.csv'
df.to_csv(output_filename, index=False)


# In[11]:


df = pd.read_csv('poetry_stimuli_in_isolation.csv') 
# Create new columns to store the ratings

df['model_rating'] = None

# Loop over each row
for idx, row in df.iterrows():
    target = row['rating_target']
    condition = row['condition']
    print(f"Processing row {idx}, condition: {condition}")     

        # Build prompt for THIS variation (aesthetic pleasure)
    prompt = [{
            "role": "user",
            "content": f"""
            INSTRUCTIONS
            Your task is to analyze English expressions. You will read and judge a series of English expressions.
            Your task is to rate how much you LIKE or APPRECIATE THE WAY in which the content is expressed 
            using a scale from 1 (appreciate very LITTLE) to 7 (appreciate A LOT).
            Ask yourself this 'How satisfying, powerful, or effective is the way in which the expression is phrased? Would you enjoy reading such an expression in a book or poem?'
            Your ONLY task is to rate how much you like or appreciate THE WAY in which the message is expressed.
            Your task is NOT to rate how much you like the content of the expression.
            For example, you might not like the negative content of an expression, but you might still find the way in which it is phrased satisfying, powerful, or effective.
            You will now see three examples. Do not rate these expressions.
            For example, you might see the following expression:
            "The sky was a marriage of sun and clouds"
            How much do you LIKE or APPRECIATE this expression?
            Ask yourself this: How satisfying, powerful, or effective is the way in which the expression is phrased? Would you enjoy reading such an expression in a book or poem?
            And then choose the appropriate rating on the scale from 1 (appreciate very LITTLE) to 7 (appreciate a LOT).
            Explanation:
            The way in which the expression 'The sky was a marriage of sun and clouds' is phrased might strike you as quite powerful, satisfying, or effective.
            You might really enjoy reading this expression in a book or poem.
            If you agree, you could give it a rating of (close to) 7 (appreciate a LOT).
            Now consider this expression:
            "you am sad"
            How much do you LIKE or APPRECIATE this expression?
            choose the appropriate rating on the scale from 1 (appreciate very LITTLE) to 7 (appreciate a LOT).
            Explanation:
            The way in which the expression 'you am sad' is phrased will probably not strike you as powerful, satisfying, or effective.
            First, 'sad' is a generic way of describing an emotion. There are many other words (e.g., miserable, sorrowful) that could convey the same content in a more satisfying way.
            Second, the use of 'am' in this example is unusual. Sometimes, unusual expressions are powerful and effective, but this does not seem to be the case here.
            As a result, you might NOT enjoy reading this expression in a book or poem.
            If you agree, you could give the expression a rating of 1 (appreciate very LITTLE)
            Finally, consider this expression:
            "Disaster arrived between sips of coffee"
            How much do you LIKE or APPRECIATE this expression?
            Choose the appropriate rating on the scale from 1 (appreciate very LITTLE) to 7 (appreciate a LOT).
            Explanation:
            The expression 'Disaster arrived between sips of coffee' is unusual, but it could have a potential meaning (e.g., that something bad happened while the speaker was enjoying a hot drink).
            If you find the way in which the content is expressed powerful, satisfying, or effective, and if you would enjoy reading the expression in a book or poem, you should give it a HIGH rating.
            If you do NOT like or appreciate the way in which the content is expressed, and if you would NOT enjoy reading the expression in a book or poem, you should give it a LOW rating.
            You might not like that the expression 'Disaster arrived between sips' alludes to something negative. But your task is ONLY to rate how much you like or appreciate
            THE WAY in which the content is expressed, NOT how much you like the content itself.
            Please keep in mind the following:
            Your ONLY task is to rate how much you like or appreciate THE WAY in which the content is expressed, that is,
            how satisfying, powerful, or effective you find the way in which the expression is phrased. 
            Your task is NOT to rate how much you like the content of the expression.
            Pay attention to the exact wording of the expression, for example it makes a difference whether the expression is 'My love is an ocean' or
            'My live is an ocean'. You will probably find the former more powerful and effective than the latter.
            Consider how much you like or appreciate each expression relative to the other expressions you are rating. 
            We expect you to use the whole scale (from 1 to 7) over the course of the experiment.
            START TASK:
How much do you LIKE or APPRECIATE the expression '{target}'? 
Given the above instructions, rate this on a scale from 1 (appreciate very LITTLE) to 7 (appreciate A LOT). 
Output only the numeric rating, no other words, punctuation, or explanation
"""
        }]

        # Process the prompt
    text = processor.apply_chat_template(
        prompt,
        tokenize=False,
        add_generation_prompt=True,
        enable_thinking=False
        )
    inputs = processor(text=text, return_tensors="pt").to(model.device)
    input_len = inputs["input_ids"].shape[-1]

        # Generate output (limit to few tokens)
    outputs = model.generate(**inputs, max_new_tokens=10)
    response = processor.decode(outputs[0][input_len:], skip_special_tokens=False)

        # Parse thinking (if your processor has this method)
    processor.parse_response(response, prefix=text)
# Extract rating (assuming response contains a digit)
    import re
    match = re.search(r'[1-7]', response)
    rating = int(match.group()) if match else None

    # Store rating in the single column
    df.at[idx, 'model_rating'] = rating

    print(f"  Rating: {rating}")

#%%
# Display results
print("\nUpdated DataFrame:")
print(df[['condition', 'rating_target', 'model_rating']].head())




# In[12]:


output_filename = 'poetry_ratings_output_pleasure_isolation.csv'
df.to_csv(output_filename, index=False)

