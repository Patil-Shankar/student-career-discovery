import { useLayoutEffect, useRef } from 'react';
import './LandingScreen.css';

const FLY_DURATION_MS = 1400;

const DESKTOP_FLY_PATH =
  'M 58 240 L 176 240 C 254 240, 250 78, 336 78 L 538 78';
const MOBILE_FLY_PATH =
  'M 180 48 L 180 104 C 180 156, 56 154, 56 208 L 56 226';

function buildFlyKeyframes(svg, path, camera, isDesktop) {
  const ctm = svg.getScreenCTM();
  if (!ctm) return null;

  const camRect = camera.getBoundingClientRect();
  const vwCenter = window.innerWidth / 2;
  const vhCenter = window.innerHeight / 2;
  const cx = vwCenter - camRect.left;
  const cy = vhCenter - camRect.top;

  const svgPt = svg.createSVGPoint();
  const toLocal = (x, y) => {
    svgPt.x = x;
    svgPt.y = y;
    const screen = svgPt.matrixTransform(ctm);
    return {
      x: screen.x - camRect.left,
      y: screen.y - camRect.top,
    };
  };

  const totalLen = path.getTotalLength();
  const sampleAt = (u) => {
    const pt = path.getPointAtLength(Math.max(0, Math.min(1, u)) * totalLen);
    return toLocal(pt.x, pt.y);
  };

  const exitTip = path.getPointAtLength(totalLen);
  const exitOvershoot = isDesktop
    ? toLocal(exitTip.x + 18, exitTip.y)
    : toLocal(exitTip.x, exitTip.y + 14);

  const bankSign = isDesktop ? -1 : 1;

  // Monotonically accelerating samples along the actual rendered hero path
  const stops = [
    { offset: 0.0, pt: { x: cx, y: cy }, scale: 1.0, bank: 0.0 },
    { offset: 0.14, pt: sampleAt(0.18), scale: 1.55, bank: 0.0 },
    { offset: 0.28, pt: sampleAt(0.3), scale: 2.35, bank: 1.2 * bankSign },
    { offset: 0.42, pt: sampleAt(0.42), scale: 3.45, bank: 2.3 * bankSign },
    { offset: 0.56, pt: sampleAt(0.54), scale: 5.0, bank: 1.7 * bankSign },
    { offset: 0.68, pt: sampleAt(0.66), scale: 7.4, bank: 0.55 * bankSign },
    { offset: 0.8, pt: sampleAt(0.81), scale: 11.8, bank: 0.0 },
    { offset: 0.91, pt: sampleAt(0.95), scale: 20.5, bank: 0.0 },
    { offset: 1.0, pt: exitOvershoot, scale: 34.0, bank: 0.0 },
  ];

  return stops.map(({ offset, pt, scale, bank }) => ({
    offset,
    transform: `translate(${cx.toFixed(2)}px, ${cy.toFixed(2)}px) rotate(${bank.toFixed(2)}deg) scale(${scale.toFixed(3)}) translate(${(-pt.x).toFixed(2)}px, ${(-pt.y).toFixed(2)}px)`,
  }));
}

function DesktopPathArt({ exiting, svgRef, flyPathRef, blurRef }) {
  return (
    <svg
      ref={svgRef}
      className={`ls-svg ls-svg-desktop ${exiting ? 'is-exiting' : ''}`}
      viewBox="0 0 600 480"
      fill="none"
      role="img"
      aria-label="Illustration of a branching path starting at Class 10"
    >
      <defs>
        <filter
          id="ls-motion-blur-desktop"
          x="-30%"
          y="-30%"
          width="160%"
          height="160%"
        >
          <feGaussianBlur ref={blurRef} in="SourceGraphic" stdDeviation="0 0" />
        </filter>
      </defs>

      <g
        className="ls-art-blur-layer"
        style={exiting ? { filter: 'url(#ls-motion-blur-desktop)' } : undefined}
      >
        {/* Supporting branches (fade out early for depth during flythrough) */}
        <g className="ls-support-group">
          <path
            className="ls-path ls-branch ls-branch-2"
            pathLength="1"
            d="M 176 240 C 266 240, 266 184, 368 184 L 496 184"
            stroke="#1F4172"
          />
          <path
            className="ls-path ls-branch ls-branch-3"
            pathLength="1"
            d="M 176 240 C 266 240, 266 296, 368 296 L 474 296"
            stroke="#B86B0A"
          />
          <path
            className="ls-path ls-branch ls-branch-4"
            pathLength="1"
            d="M 176 240 C 254 240, 254 406, 344 406 L 512 406"
            stroke="#8E2E4E"
          />

          <circle
            className="ls-dot ls-dot-2"
            cx="496"
            cy="184"
            r="9.5"
            fill="#EDF2F9"
            stroke="#1F4172"
            strokeWidth="3"
          />
          <circle
            className="ls-dot ls-dot-3"
            cx="474"
            cy="296"
            r="9.5"
            fill="#FDF5E6"
            stroke="#B86B0A"
            strokeWidth="3"
          />
          <circle
            className="ls-dot ls-dot-4"
            cx="512"
            cy="406"
            r="9.5"
            fill="#FBF0F3"
            stroke="#8E2E4E"
            strokeWidth="3"
          />

          {/* Shared trunk + junction */}
          <path
            className="ls-path ls-trunk"
            pathLength="1"
            d="M 72 240 L 176 240"
            stroke="#18221F"
          />
          <circle className="ls-dot ls-junction" cx="176" cy="240" r="6" fill="#18221F" />

          {/* Class 10 anchor */}
          <g className="ls-anchor">
            <circle cx="58" cy="240" r="15" fill="#18221F" />
            <circle cx="58" cy="240" r="6" fill="#FBF9F5" />
            <text
              x="58"
              y="282"
              textAnchor="middle"
              className="ls-anchor-label"
            >
              Class 10
            </text>
          </g>
        </g>

        {/* Hero Peacock Pine branch — camera rides its exact curve during exit */}
        <g className="ls-hero-branch">
          <path
            className="ls-path ls-branch ls-branch-1"
            pathLength="1"
            d="M 176 240 C 254 240, 250 78, 336 78 L 538 78"
            stroke="#0E4D45"
          />

          {/* Continuous geometry + luminous energy pulse racing ahead of the camera */}
          <path
            ref={flyPathRef}
            className="ls-fly-guide"
            pathLength="1"
            d={DESKTOP_FLY_PATH}
            stroke="#2BA393"
            strokeWidth="6.5"
            strokeLinecap="round"
            fill="none"
          />

          {/* Stage tick markers echoing PathTree */}
          <g className="ls-stage-marks">
            <circle cx="344" cy="78" r="5.5" fill="#FBF9F5" stroke="#0E4D45" strokeWidth="2.4" />
            <text x="344" y="54" textAnchor="middle" className="ls-stage-label">
              Stream
            </text>

            <circle cx="408" cy="78" r="5.5" fill="#FBF9F5" stroke="#0E4D45" strokeWidth="2.4" />
            <text x="408" y="54" textAnchor="middle" className="ls-stage-label">
              Exam
            </text>

            <circle cx="472" cy="78" r="5.5" fill="#FBF9F5" stroke="#0E4D45" strokeWidth="2.4" />
            <text x="472" y="54" textAnchor="middle" className="ls-stage-label">
              Course
            </text>
          </g>

          {/* Endpoint portal ring + gentle pulse */}
          <g className="ls-dot ls-dot-1">
            <circle
              className="ls-pulse-ring"
              cx="538"
              cy="78"
              r="15"
              stroke="#0E4D45"
              strokeWidth="2.2"
            />
            <circle
              className="ls-portal-core"
              cx="538"
              cy="78"
              r="12.5"
              fill="#E8F3F0"
              stroke="#0E4D45"
              strokeWidth="3.2"
            />
            <circle
              className="ls-portal-dot"
              cx="538"
              cy="78"
              r="4.8"
              fill="#0E4D45"
            />
            <text x="538" y="114" textAnchor="middle" className="ls-hero-end-label">
              Next step
            </text>
          </g>
        </g>
      </g>
    </svg>
  );
}

function MobilePathArt({ exiting, svgRef, flyPathRef, blurRef }) {
  return (
    <svg
      ref={svgRef}
      className={`ls-svg ls-svg-mobile ${exiting ? 'is-exiting' : ''}`}
      viewBox="0 0 360 250"
      fill="none"
      role="img"
      aria-label="Illustration of a branching path starting at Class 10"
    >
      <defs>
        <filter
          id="ls-motion-blur-mobile"
          x="-30%"
          y="-30%"
          width="160%"
          height="160%"
        >
          <feGaussianBlur ref={blurRef} in="SourceGraphic" stdDeviation="0 0" />
        </filter>
      </defs>

      <g
        className="ls-art-blur-layer"
        style={exiting ? { filter: 'url(#ls-motion-blur-mobile)' } : undefined}
      >
        <g className="ls-support-group">
          <path
            className="ls-path ls-branch ls-branch-2"
            pathLength="1"
            d="M 180 104 C 180 158, 138 156, 138 206 L 138 220"
            stroke="#1F4172"
          />
          <path
            className="ls-path ls-branch ls-branch-3"
            pathLength="1"
            d="M 180 104 C 180 158, 222 156, 222 206 L 222 220"
            stroke="#B86B0A"
          />
          <path
            className="ls-path ls-branch ls-branch-4"
            pathLength="1"
            d="M 180 104 C 180 156, 304 154, 304 208 L 304 226"
            stroke="#8E2E4E"
          />

          <circle
            className="ls-dot ls-dot-2"
            cx="138"
            cy="220"
            r="8"
            fill="#EDF2F9"
            stroke="#1F4172"
            strokeWidth="2.6"
          />
          <circle
            className="ls-dot ls-dot-3"
            cx="222"
            cy="220"
            r="8"
            fill="#FDF5E6"
            stroke="#B86B0A"
            strokeWidth="2.6"
          />
          <circle
            className="ls-dot ls-dot-4"
            cx="304"
            cy="226"
            r="8"
            fill="#FBF0F3"
            stroke="#8E2E4E"
            strokeWidth="2.6"
          />

          <path
            className="ls-path ls-trunk"
            pathLength="1"
            d="M 180 60 L 180 104"
            stroke="#18221F"
          />
          <circle className="ls-dot ls-junction" cx="180" cy="104" r="5" fill="#18221F" />

          <g className="ls-anchor">
            <text x="180" y="24" textAnchor="middle" className="ls-anchor-label">
              Class 10
            </text>
            <circle cx="180" cy="48" r="12" fill="#18221F" />
            <circle cx="180" cy="48" r="4.8" fill="#FBF9F5" />
          </g>
        </g>

        <g className="ls-hero-branch ls-hero-branch-mobile">
          <path
            className="ls-path ls-branch ls-branch-1"
            pathLength="1"
            d="M 180 104 C 180 156, 56 154, 56 208 L 56 226"
            stroke="#0E4D45"
          />

          <path
            ref={flyPathRef}
            className="ls-fly-guide"
            pathLength="1"
            d={MOBILE_FLY_PATH}
            stroke="#2BA393"
            strokeWidth="5.5"
            strokeLinecap="round"
            fill="none"
          />

          <g className="ls-dot ls-dot-1">
            <circle
              className="ls-pulse-ring"
              cx="56"
              cy="226"
              r="13"
              stroke="#0E4D45"
              strokeWidth="2"
            />
            <circle
              className="ls-portal-core"
              cx="56"
              cy="226"
              r="10.5"
              fill="#E8F3F0"
              stroke="#0E4D45"
              strokeWidth="2.8"
            />
            <circle
              className="ls-portal-dot"
              cx="56"
              cy="226"
              r="4"
              fill="#0E4D45"
            />
          </g>
        </g>
      </g>
    </svg>
  );
}

function SpeedStreaks() {
  return (
    <div className="ls-streaks" aria-hidden="true">
      <span className="ls-streak ls-s1" />
      <span className="ls-streak ls-s2" />
      <span className="ls-streak ls-s3" />
      <span className="ls-streak ls-s4" />
      <span className="ls-streak ls-s5" />
      <span className="ls-streak ls-s6" />
      <span className="ls-streak ls-s7" />
      <span className="ls-streak ls-s8" />
    </div>
  );
}

export default function LandingScreen({
  exiting = false,
  onGetStarted,
  onBrowseAll,
}) {
  const cameraRef = useRef(null);
  const desktopSvgRef = useRef(null);
  const desktopPathRef = useRef(null);
  const desktopBlurRef = useRef(null);
  const mobileSvgRef = useRef(null);
  const mobilePathRef = useRef(null);
  const mobileBlurRef = useRef(null);

  useLayoutEffect(() => {
    if (!exiting) return undefined;

    const prefersReduced =
      typeof window !== 'undefined' &&
      window.matchMedia?.('(prefers-reduced-motion: reduce)').matches;
    if (prefersReduced) return undefined;

    const isDesktop = window.matchMedia('(min-width: 768px)').matches;
    const camera = cameraRef.current;
    const svg = isDesktop ? desktopSvgRef.current : mobileSvgRef.current;
    const path = isDesktop ? desktopPathRef.current : mobilePathRef.current;
    const blur = isDesktop ? desktopBlurRef.current : mobileBlurRef.current;

    if (!camera || !svg || !path) return undefined;

    const keyframes = buildFlyKeyframes(svg, path, camera, isDesktop);
    if (!keyframes) return undefined;

    const animation = camera.animate(keyframes, {
      duration: FLY_DURATION_MS,
      easing: 'linear',
      fill: 'forwards',
    });

    // Subtle scale-aware directional blur aligned strictly to the exit tangent
    let rafId = null;
    const startTime = performance.now();

    const tickBlur = (now) => {
      const p = Math.min(1, (now - startTime) / FLY_DURATION_MS);
      if (blur) {
        let amt = 0;
        if (p > 0.42 && p < 0.94) {
          amt = ((p - 0.42) / 0.52) * 0.58;
        } else if (p >= 0.94) {
          amt = 0.58 * (1 - (p - 0.94) / 0.06);
        }
        const std = isDesktop
          ? `${amt.toFixed(3)} ${(amt * 0.1).toFixed(3)}`
          : `${(amt * 0.1).toFixed(3)} ${amt.toFixed(3)}`;
        blur.setAttribute('stdDeviation', std);
      }
      if (p < 1) {
        rafId = requestAnimationFrame(tickBlur);
      }
    };

    rafId = requestAnimationFrame(tickBlur);

    return () => {
      animation.cancel();
      if (rafId !== null) cancelAnimationFrame(rafId);
      if (blur) blur.setAttribute('stdDeviation', '0 0');
    };
  }, [exiting]);

  return (
    <section
      className={`ls-screen ${exiting ? 'is-exiting' : ''}`}
      aria-label="Welcome to Student Career Discovery"
    >
      <div className="ls-inner">
        <div className="ls-art-col">
          <div className="ls-art-well">
            <div ref={cameraRef} className="ls-camera">
              <DesktopPathArt
                exiting={exiting}
                svgRef={desktopSvgRef}
                flyPathRef={desktopPathRef}
                blurRef={desktopBlurRef}
              />
              <MobilePathArt
                exiting={exiting}
                svgRef={mobileSvgRef}
                flyPathRef={mobilePathRef}
                blurRef={mobileBlurRef}
              />
            </div>
          </div>
        </div>

        <div className="ls-copy-col">
          <h1 className="ls-title ls-reveal ls-r1">
            Student Career Discovery
          </h1>

          <div className="ls-cta-group ls-reveal ls-r2">
            <button
              type="button"
              className="ls-btn-primary"
              onClick={onGetStarted}
              disabled={exiting}
            >
              <span>Get started</span>
              <span className="ls-arrow" aria-hidden="true">→</span>
            </button>

            <button
              type="button"
              className="ls-link-browse"
              onClick={onBrowseAll}
              disabled={exiting}
            >
              Browse all paths
            </button>
          </div>
        </div>
      </div>

      {exiting && <SpeedStreaks />}
    </section>
  );
}
