const functions = require("firebase-functions");
const nodemailer = require("nodemailer");

const gmailEmail = functions.config().gmail.email;
const gmailPassword = functions.config().gmail.password;

const transporter = nodemailer.createTransport({
  service: "gmail",
  auth: {
    user: gmailEmail,
    pass: gmailPassword,
  },
});

exports.sendOtp = functions.https.onCall(async (data, context) => {
  const email = data.email;
  const otp = data.otp;

  const mailOptions = {
    from: `App OTP Service <${gmailEmail}>`,
    to: email,
    subject: "Your OTP Code",
    html: `
      <div style="font-family: Arial; padding: 20px;">
        <h2>Your OTP Code</h2>
        <p>Your verification code is:</p>
        <h1 style="color: #2e7d32;">${otp}</h1>
      </div>
    `,
  };

  try {
    await transporter.sendMail(mailOptions);
    return { success: true, message: "OTP sent successfully" };
  } catch (error) {
    console.error("Email Error:", error);
    return { success: false, error: error.toString() };
  }
});
