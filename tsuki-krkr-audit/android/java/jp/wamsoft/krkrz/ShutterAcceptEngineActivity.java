package jp.wamsoft.krkrz;

/**
 * R013 acceptance engine host.
 *
 * Declared with android:process=":shutteraccept" so the fixture's System.exit()
 * only terminates this dedicated engine process. The launcher (main process)
 * stays alive and chains correctness -> fixed-trajectory A/B -> export screen.
 *
 * The normal game is still started with KrkrzActivity in the main process; this
 * class adds no behavior to that path.
 */
public class ShutterAcceptEngineActivity extends KrkrzActivity {
    @Override
    protected String[] getArguments() {
        return new String[0];
    }
}