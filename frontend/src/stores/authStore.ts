import { create } from "zustand";

type UserRole = "EMPLOYEE" | "MANAGER" | "ADMIN";

type AuthState = {
  token: string | null;
  role: UserRole | null;
  name: string | null;
  setSession: (token: string, role: UserRole, name: string) => void;
  clearSession: () => void;
};

export const useAuthStore = create<AuthState>((set) => ({
  token: null,
  role: null,
  name: null,
  setSession: (token, role, name) => set({ token, role, name }),
  clearSession: () => set({ token: null, role: null, name: null })
}));
