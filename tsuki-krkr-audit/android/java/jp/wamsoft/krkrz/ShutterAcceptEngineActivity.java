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

    /**
     * A startup failure returns SDL's native main and destroys this Activity
     * without running the fixture's System.exit(). The process would then stay
     * cached, and the launcher's acceptEngineRunning() gate (process presence)
     * would wait until the 90 s phase timeout instead of chaining
     * correctness -> fixed-trajectory A/B. This process hosts only this one
     * one-shot Activity, so terminate it after teardown. The launcher and the
     * normal KrkrzActivity run in the main process and are not touched.
     */
    @Override
    protected void onDestroy() {
        super.onDestroy();
        android.os.Process.killProcess(android.os.Process.myPid());
    }
}