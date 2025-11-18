import { ReactNode } from 'react'
import { Navigate } from 'react-router-dom'
import { useAuth } from '../contexts/AuthContext'

interface LeaderRouteProps {
  children: ReactNode
}

const LeaderRoute = ({ children }: LeaderRouteProps) => {
  const { isLeader } = useAuth()

  if (!isLeader) {
    return <Navigate to="/" replace />
  }

  return <>{children}</>
}

export default LeaderRoute

