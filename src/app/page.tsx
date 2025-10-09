"use client"
import LookWhatICanDo from "./carrie-home/page"
import LavaZoneCheckerPage from "./lava-zone-checker/page";
import Game from "./react-tictactoe/page"
import "./globals.css";

export default function Home() {
  return (
    <div className="two-col">
      <div className="col col--narrow">
        <LookWhatICanDo />
        <Game />
      </div>
      <div className="col">
        <LavaZoneCheckerPage embedded={true} />
      </div>
    </div>
  );
}
