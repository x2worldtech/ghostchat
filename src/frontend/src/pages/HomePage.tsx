import { useNavigate } from "@tanstack/react-router";
import { motion } from "motion/react";

export default function HomePage() {
  const navigate = useNavigate();

  return (
    <div className="phone-frame grain-overlay">
      <main className="flex flex-col min-h-dvh bg-background">
        {/* Top brand section */}
        <motion.div
          className="flex-1 flex flex-col items-center justify-center px-8"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ duration: 0.6 }}
        >
          {/* Ghost icon */}
          <motion.div
            className="mb-10"
            initial={{ opacity: 0, y: -20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.5, delay: 0.1 }}
          >
            <img
              src="/assets/generated/ghost-icon-transparent.dim_120x120.png"
              alt="GhostChat"
              className="w-16 h-16 opacity-90"
            />
          </motion.div>

          {/* Title */}
          <motion.div
            className="text-center mb-4"
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.5, delay: 0.2 }}
          >
            <h1 className="font-display text-5xl font-semibold tracking-tight text-foreground leading-none">
              Ghost
              <span className="text-muted-foreground">Chat</span>
            </h1>
          </motion.div>

          {/* Tagline */}
          <motion.p
            className="text-sm text-muted-foreground tracking-widest uppercase mb-20 text-center"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.5, delay: 0.35 }}
          >
            Private. Secure. Ephemeral.
          </motion.p>

          {/* Primary CTA */}
          <motion.div
            className="w-full max-w-sm"
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.5, delay: 0.5 }}
          >
            <button
              type="button"
              data-ocid="home.primary_button"
              onClick={() => navigate({ to: "/create" })}
              className="w-full bg-primary text-primary-foreground font-body text-sm font-medium tracking-wide py-4 px-8 transition-all duration-200 hover:bg-primary/90 active:scale-[0.98] uppercase"
            >
              Start New Chat
            </button>
          </motion.div>
        </motion.div>
      </main>
    </div>
  );
}
