// < ---------------------  AUTHENTICATION APIS --------------------- >
const userRegisterApi = "auth/user/register";
const userLoginApi = "auth/user/login";
const changePassword = "auth/user/change-password";
const userLogoutApi = "auth/user/logout";

// < ---------------------  Forgot-Password APIS--------------------- >

const userForgotPass = "auth/user/forgot-password";
const userUpdatePass = "auth/user/change-password";
const userResetPass = "auth/user/reset-password";

// < ---------------------  OTP APIS--------------------- >

const verifyOtp = "auth/user/verify-otp";
const resendUserOtp = "auth/user/resend-otp";
const userSignUpResendOTP = "auth/user/resend-email-verification";
const userEmailVerifyOtp = "auth/user/verify-email";


// < ---------------------  PROFILE APIS --------------------- >
const fetchProfile = "auth/user/profile";
const userCreateProfile = "auth/user/create-profile";
const updateProfile = "auth/user/update-profile";

// < ---------------------  CHAT APIS --------------------- >
const newChat = "chat/new-chat";
const fetchAllChatHistory = "chat/allChats";
const fetchChatMessages = "chat/id";
const personalizedChat = "chat/personalized-response";


// < ---------------------  HEALTH METRICES APIS --------------------- >
const addDailyInputByDate = "daily-metrics/add";
const getDailyInputByDate = "daily-metrics/daily";
const addSleepInputByDate = "water-sleep/sleep/add";
const addWaterInputByDate = "water-sleep/water/add";



// < ---------------------  WORKOUT APIS --------------------- >
const addWorkoutInputByDate = "workouts/add";