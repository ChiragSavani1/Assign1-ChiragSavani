<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Registration Form</title>

<style>
  body { font-family: Arial, sans-serif; }
  .error { color: red; font-size: 12px; margin-left: 10px; }
  .field { margin: 10px 0; }
  label { display: inline-block; width: 90px; }
</style>

<script>
function clearErrors() {
  document.getElementById("uidErr").innerHTML = "";
  document.getElementById("passErr").innerHTML = "";
  document.getElementById("nameErr").innerHTML = "";
  document.getElementById("countryErr").innerHTML = "";
  document.getElementById("zipErr").innerHTML = "";
  document.getElementById("emailErr").innerHTML = "";
  document.getElementById("sexErr").innerHTML = "";
  document.getElementById("langErr").innerHTML = "";
}

function validateForm() {
  clearErrors();
  let valid = true;

  // 1) User ID: required, length 5 to 12
  const uid = document.regForm.userid.value.trim();
  if (uid.length < 5 || uid.length > 12) {
    document.getElementById("uidErr").innerHTML = "Required and must be of length 5 to 12.";
    valid = false;
  }

  // 2) Password: required, length 7 to 12
  const pass = document.regForm.password.value;
  if (pass.length < 7 || pass.length > 12) {
    document.getElementById("passErr").innerHTML = "Required and must be of length 7 to 12.";
    valid = false;
  }

  // 3) Name: required, alphabets only
  const name = document.regForm.name.value.trim();
  const nameRegex = /^[A-Za-z\s]+$/; // allow spaces too
  if (name.length === 0 || !nameRegex.test(name)) {
    document.getElementById("nameErr").innerHTML = "Required and alphabets only.";
    valid = false;
  }

  // 4) Country: must select (not empty)
  const country = document.regForm.country.value;
  if (country === "") {
    document.getElementById("countryErr").innerHTML = "Required. Must select a country.";
    valid = false;
  }

  // 5) ZIP: required, numeric only
  const zip = document.regForm.zip.value.trim();
  const zipRegex = /^[0-9]+$/;
  if (zip.length === 0 || !zipRegex.test(zip)) {
    document.getElementById("zipErr").innerHTML = "Required. Must be numeric only.";
    valid = false;
  }

  // 6) Email: required, valid format
  const email = document.regForm.email.value.trim();
  const emailRegex = /^\S+@\S+\.\S+$/;
  if (email.length === 0 || !emailRegex.test(email)) {
    document.getElementById("emailErr").innerHTML = "Required. Must be a valid email.";
    valid = false;
  }

  // 7) Sex: required (radio)
  const sexSelected = document.querySelector('input[name="sex"]:checked');
  if (!sexSelected) {
    document.getElementById("sexErr").innerHTML = "Required.";
    valid = false;
  }

  // 8) Language: required (at least one checkbox)
  const langSelected = document.querySelectorAll('input[name="language"]:checked');
  if (langSelected.length === 0) {
    document.getElementById("langErr").innerHTML = "Required.";
    valid = false;
  }

  return valid; // if false, form will NOT submit
}
</script>
</head>

<body>
<h2>Registration Form</h2>

<form name="regForm" action="register" method="post" onsubmit="return validateForm();">

  <div class="field">
    <label>User ID:</label>
    <input type="text" name="userid">
    <span class="error" id="uidErr"></span>
  </div>

  <div class="field">
    <label>Password:</label>
    <input type="password" name="password">
    <span class="error" id="passErr"></span>
  </div>

  <div class="field">
    <label>Name:</label>
    <input type="text" name="name">
    <span class="error" id="nameErr"></span>
  </div>

  <div class="field">
    <label>Address:</label>
    <input type="text" name="address">
    <!-- Optional -->
  </div>

  <div class="field">
    <label>Country:</label>
    <select name="country">
      <option value="">Please select a country</option>
      <option value="Canada">Canada</option>
      <option value="USA">USA</option>
      <option value="India">India</option>
    </select>
    <span class="error" id="countryErr"></span>
  </div>

  <div class="field">
    <label>ZIP Code:</label>
    <input type="text" name="zip">
    <span class="error" id="zipErr"></span>
  </div>

  <div class="field">
    <label>Email:</label>
    <input type="text" name="email">
    <span class="error" id="emailErr"></span>
  </div>

  <div class="field">
    <label>Sex:</label>
    <input type="radio" name="sex" value="Male">Male
    <input type="radio" name="sex" value="Female">Female
    <span class="error" id="sexErr"></span>
  </div>

  <div class="field">
    <label>Language:</label>
    <input type="checkbox" name="language" value="English">English
    <input type="checkbox" name="language" value="Non-English">Non-English
    <span class="error" id="langErr"></span>
  </div>

  <div class="field">
    <label>About:</label>
    <textarea name="about" rows="5" cols="35"></textarea>
    <!-- Optional -->
  </div>

  <div class="field">
    <label></label>
    <input type="submit" value="Submit">
  </div>

</form>
</body>
</html>
