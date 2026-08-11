import PageBackground from "./components/PageBackground";
import Header from "./components/Header";
import Hero from "./components/Hero";
import ValueStrip from "./components/ValueStrip";
import Showcase from "./components/Showcase";
import Marquee from "./components/Marquee";
import Pipeline from "./components/Pipeline";
import Genres from "./components/Genres";
import Bento from "./components/Bento";
import Examples from "./components/Examples";
import ContextControl from "./components/ContextControl";
import FAQ from "./components/FAQ";
import Pricing from "./components/Pricing";
import Install from "./components/Install";
import FinalCTA from "./components/FinalCTA";
import Footer from "./components/Footer";
import MobileStickyCTA from "./components/MobileStickyCTA";

export default function App() {
  return (
    <>
      <PageBackground />
      <div className="relative min-h-screen text-ink antialiased">
        <Header />
        <main className="pb-[calc(4.25rem+env(safe-area-inset-bottom,0px))] md:pb-0">
          <Hero />
          <ValueStrip />
          <Showcase />
          <Marquee />
          <Pipeline />
          <Genres />
          <Bento />
          <Examples />
          <ContextControl />
          <FAQ />
          <Pricing />
          <Install />
          <FinalCTA />
        </main>
        <Footer />
        <MobileStickyCTA />
      </div>
    </>
  );
}
