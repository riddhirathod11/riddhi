3.<p>Ask the free version of ChatGPT to write a regular expression for a 10-digit Indian mobile number starting with 6, 7, 8 or 9. Use it in a `RegExp` inside the 
Phone validator, which returns 'Enter a valid 10-digit mobile number' when `hasMatch` is false. Test with made-up numbers: one starting with 9, one with 5, one with
9 digits and one with 11 digits. Hint: Write the pattern as a raw string `r'^...$'`. Constraint: Never type a real person's number.</p>



// Phone Field with Indian Mobile Number Validator
TextFormField(
  keyboardType: TextInputType.phone,
  decoration: const InputDecoration(
    labelText: 'Phone',
    prefixIcon: Icon(Icons.phone),
    border: OutlineInputBorder(),
  ),
  validator: (value) {
    final phone = (value ?? '').trim();

    final RegExp phoneRegex = RegExp(r'^[6-9][0-9]{9}$');

    if (!phoneRegex.hasMatch(phone)) {
      return 'Enter a valid 10-digit mobile number';
    }

    return null;
  },
  onSaved: (value) {
    _phone = value?.trim() ?? '';
  },
),

