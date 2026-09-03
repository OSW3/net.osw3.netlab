// WebPack App Config : Main
// ------------------
// 
// 1. SASS Imports
// 2. Stimulus Bootstrap
// 3. DevBrain UI Components
// 
// =============================================================================


// =============================================================================
// 1. SASS Imports
// =============================================================================

import './../sass/main.scss';



// =============================================================================
// 2. Stimulus controllers bootstrap
// =============================================================================

import { startStimulusApp } from '@symfony/stimulus-bridge';

export const app = startStimulusApp(require.context(
    '@symfony/stimulus-bridge/lazy-controller-loader!./../controllers',
    true,
    /\.(j|t)sx?$/
));