import { BrowserRouter, Route, Routes } from "react-router"
import Navbar from "@/components/layout/Navbar"
import LoginPage from "@/features/auth/LoginPage"
import SignupPage from "@/features/auth/SignupPage"
import ReportingForm from "@/features/reporting/ReportingForm"
import VerifyCheckIn from "@/features/reporting/VerifyCheckIn"
import MenuPage from "@/features/mess/MenuPage"
import NotificationList from "@/features/notifications/NotificationList"
import RoomList from "@/features/rooms/RoomList"
import RoommateQuiz from "@/features/rooms/RoommateQuiz"
import ComplaintList from "@/features/complaints/ComplaintList"
import FeePage from "@/features/payments/FeePage"
import WardenDashboard from "@/features/admin/WardenDashboard"

export default function App() {
  return (
    <BrowserRouter>
      <Navbar />
      <Routes>
        <Route path="/" element={<LoginPage />} />
        <Route path="/signup" element={<SignupPage />} />
        <Route path="/reporting" element={<ReportingForm />} />
        <Route path="/verify" element={<VerifyCheckIn />} />
        <Route path="/mess" element={<MenuPage />} />
        <Route path="/notifications" element={<NotificationList />} />
        <Route path="/rooms" element={<RoomList />} />
        <Route path="/roommate" element={<RoommateQuiz />} />
        <Route path="/complaints" element={<ComplaintList />} />
        <Route path="/fees" element={<FeePage />} />
        <Route path="/warden" element={<WardenDashboard />} />
      </Routes>
    </BrowserRouter>
  )
}
