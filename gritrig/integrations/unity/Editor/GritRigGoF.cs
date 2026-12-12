// SPDX-License-Identifier: Apache-2.0

using System;
using System.IO;
using UnityEditor;
using UnityEngine;

[InitializeOnLoad]
public static class GritRigGoF
{
    const string FolderKey = "gritrig.gof.folder";
    const string WatchKey = "gritrig.gof.watch";
    const string SentKey = "gritrig.gof.sent.";
    const string WatchMenu = "Tools/GritRig/Watch GoF";

#pragma warning disable 0649
    [Serializable]
    class Entry
    {
        public string file;
        public string format;
        public string target;
        public long sent;
        public bool skin;
        public int joints;
        public string profile;
    }

    [Serializable]
    class Manifest
    {
        public Entry[] objects;
    }
#pragma warning restore 0649

    static double next;
    static DateTime stamp;

    static GritRigGoF()
    {
        EditorApplication.update += Tick;
    }

    public static string Folder
    {
        get
        {
            string set = EditorPrefs.GetString(FolderKey, "");
            if (!string.IsNullOrEmpty(set)) return set;
            string env = Environment.GetEnvironmentVariable("GRITRIG_GOF");
            if (!string.IsNullOrEmpty(env)) return env;
            string home = Environment.GetFolderPath(Environment.SpecialFolder.UserProfile);
            return Path.Combine(home, "GritRig", "GoF");
        }
    }

    static bool Watching => EditorPrefs.GetBool(WatchKey, true);

    [MenuItem("Tools/GritRig/Import from GoF")]
    public static void ImportNow()
    {
        int done = Check();
        Debug.Log(done > 0 ? $"GritRig GoF: imported {done}" : "GritRig GoF: nothing new");
    }

    [MenuItem(WatchMenu)]
    static void ToggleWatch()
    {
        EditorPrefs.SetBool(WatchKey, !Watching);
        Menu.SetChecked(WatchMenu, Watching);
    }

    [MenuItem("Tools/GritRig/Set GoF Folder")]
    static void SetFolder()
    {
        string chosen = EditorUtility.OpenFolderPanel("GritRig GoF folder", Folder, "");
        if (!string.IsNullOrEmpty(chosen)) EditorPrefs.SetString(FolderKey, chosen);
    }

    static void Tick()
    {
        if (EditorApplication.timeSinceStartup < next) return;
        next = EditorApplication.timeSinceStartup + 1.0;
        Menu.SetChecked(WatchMenu, Watching);
        if (!Watching) return;
        string manifest = Path.Combine(Folder, "gof.json");
        if (!File.Exists(manifest)) return;
        DateTime written = File.GetLastWriteTimeUtc(manifest);
        if (written == stamp) return;
        stamp = written;
        Check();
    }

    public static int Check()
    {
        string folder = Folder;
        string manifestPath = Path.Combine(folder, "gof.json");
        if (!File.Exists(manifestPath)) return 0;
        Manifest manifest = JsonUtility.FromJson<Manifest>(File.ReadAllText(manifestPath));
        if (manifest == null || manifest.objects == null) return 0;
        string into = Path.Combine(Application.dataPath, "GoF");
        int done = 0;
        foreach (Entry entry in manifest.objects)
        {
            if (entry.target != "unity" && entry.target != "any") continue;
            if (entry.format != "fbx" && entry.format != "obj") continue;
            string key = SentKey + entry.file;
            if (EditorPrefs.GetString(key, "") == entry.sent.ToString()) continue;
            string source = Path.Combine(folder, entry.file);
            if (!File.Exists(source))
            {
                Debug.LogWarning($"GritRig GoF: {entry.file} is listed but not in {folder}");
                continue;
            }
            Directory.CreateDirectory(into);
            File.Copy(source, Path.Combine(into, entry.file), true);
            AssetDatabase.ImportAsset("Assets/GoF/" + entry.file, ImportAssetOptions.ForceUpdate);
            EditorPrefs.SetString(key, entry.sent.ToString());
            string rig = entry.skin ? $", skinned, {entry.joints} joints" : "";
            Debug.Log($"GritRig GoF: imported {entry.file}{rig}");
            done++;
        }
        return done;
    }
}
