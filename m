Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492039;
	b=0GrZ6fL1TAxHSpUsBxsvp2wDfEW49sZ6wfGvqKu33LfstGMzMNiJJkSEH8ENTbi7iX34
	 UEnQrmlTPo02kFw6ANzjFZ3fFpDlIVE1J94Myc6UCbdZwHJNSb6EwpBNrpX7Qf7bn5wRJ
	 dRZosQJilZbnbdHw2zwZXT5WbedfHrRTsRXDtaXOVYFhUDZmVPrubpqpotYCyMyqSCFSa
	 UGcIrFdBZdJpRi4q7BEr6z/0M4bn0KXWbFf8zpbBdWpVyZ95aKaRCl9kt35ik+V56h0v8
	 qf1hf5zRT6e1TdC4FzQAeEuVUacXCTQJGWCwFRibBnQsxSFkvO9HoWkcAsG4iPh798Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wxabXJ8OebjyyVC2Ay7IHNQg5RNYpdRMugX4ICM6/gA=;
	b=gwHOWheZpu9s61YSDKcDVbvgFqV+3wNYOl2Iwvm3yvbQWWlmwynl2FuFF+V9hfbwQIxs
	 OU91vo2qtfwVaFtx93HD4UyG1AjdeXZKB1sobN2ZWdLPXI29bQT+3K+lFCKgHjqX4FHbu
	 uhD3jYFhs2d3XXuV+lJ7pKLAOjQkfLuZ9NEY8+OQzuIpJPtSJ/dpRt7dvk+VMWUogHlME
	 JMT2jdjXbHPxavOl11AIoP3ALZalHMEoMqTZ4bYqag1dRc4MhkXa1ZuBgmpZ21uPV23n5
	 w+oPO6R1GHxHTwaVOEf6HlKlugf3spFDJ2DcTuMBkZrB2yZNCoxOS/GUiirYBwHsW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvYuomZ;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEC4606A685
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEC4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvYuomZ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94caa6bc4d1so767003985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492038; x=1799096838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxabXJ8OebjyyVC2Ay7IHNQg5RNYpdRMugX4ICM6/gA=;
        b=DIvYuomZq8Opu7L+D2s8XbkyFbIWabM0q4/Wh1hyOGMSk7XDFm7gU1/Hrr4wyCaKBC
         FwI6RfKEXQn3WAaNkoea+uptE2Arx/JJ/PUFiStLyKIARdMuwukJcH2HFwT/L7PJ5Jyw
         cBpoRNvAFJCwsq5NaRd42r96IugVZkz5CzVKa4EdH0+OoZpgo1kJXqA3eKVk4iu3WJIS
         oZd5XoVxPdKIIOFqaPfNZepnRTSFAWZrAim/P/GOeUWJTvFmAnCCQW72r88yRi7/hHx8
         oOFYUMBVywXpJNlJGjrVU+jE9IFYwkIjOTu86gDrN/Dc6ibRYpwYV0V9yP2LLBvd5uuB
         K2lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492038; x=1799096838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wxabXJ8OebjyyVC2Ay7IHNQg5RNYpdRMugX4ICM6/gA=;
        b=O339p7mdjZn7k8RiurmRFaUYLtDm3D3KNb3udlkY6kxisQ6mL6MBHbTaV1HVSMxT+u
         QOhwyMSsdkEEF4H+UClAM6Qu3a34GZEexQ7Qm2iamKqogULQ2ZKi/qHxGrE1nPSINWl0
         qjeAgK/gcks2yG3wUTUW+YoLpsMNxLHjfxfbEfG7QILx7k1Kv3qwzcC/hi5mT8pkTt6r
         tSEWOdG6YS4eNY2/V5aTVHwZRlyWPutdUwkPfdwFbfKVi7Zn5CZ7nHnIbAKNbxCjFXOp
         EI3F6qS44vvMUp3MpkU6SlgVXcgClwURLPA3N7eXcGaPQdSnbvayYl1PqSMMeSiVfhzl
         itwQ==
X-Gm-Message-State: AB4q+uGf7dhfzFhIWIzVDPGjjt9uX2qwpwLuYTT8Ayss0MFjuJQiPqTJ
	XxQxQbHU+CHTKaoXBA5V/1A81qFsGC41sIKLkgUnBrHlIiaE30HMs/SADy5y6NeF
X-Gm-Gg: AZFdTZfdDh/KVI+/QYocXh5fj2x8fLknte9FUukbyBko3JiFf8koqkb/Y8Tij76iw0e
	2G+KTSr8FSrkc2z/CNc/gmfxlTeYGpM8u1ZY3Ej7rGrs70nv7NrT9RH8Cbx74cYg9r2UdCPgQFw
	2ajLaAm2XXX+4kMBqF6+8n3WCHThbDhpUVQ6wj/qP/kfLwr67o7nhkqNrv8x29uQBiu00cjhPWi
	oMGc4EX/gCXYJiEkRK91kB2arr1S0yB3DVxQ7Fg7uD+vo48e6CdkQ2zWiyn7T6QAkNCfrWro79B
	53tvenjF5ZXZCzEbC4Qb1Im1wFNEzRL+gW6M+t4RmsqYg/YdgWXof72gXWdAFDwNn5JVocXgeUT
	QZpXzyacbIHsGko12rB9Y13vLmWCHJmcQ/2O+8C0+7Y/UkZeV/iRAmDpDc9g9OHqHf4tmOikGaz
	Wrr9oxxxHCvygXV0rsufvPTPvIIxvAgE52RP9iJr7ZsLSVZqF3rsFb+v0JdAerLaafs5NbqZ9C+
	3UgIYd0XqwjLBLRu2xJ9X0F7joUGmRJ/8kDQKZ4SxFD017Byo2/qt2SA2KL2wMJQnHGsq3I3T89
	im+yAoQ1D34p5GuTNV5REcPtxRZUqWI9IdDH/Dqc89BmoEsdO8Aakbqyi/qbhV3U3zCtqRGV2mW
	GW8RxtfGAde1aJbHLAgxisNQK8kM+nMnH8DcsBNTnP5fMdFx7EYox6jJqOaGc9/bodTW6cdzdnV
	kN+824pIWlzcdBLJ6LEoHCbzSg77sF3ZdiHCM6SGBviN4vtfz9riBsDd7bD6NsjslKlm6i
X-Received: by 2002:a05:620a:3720:b0:95f:2249:9e7d with SMTP id af79cd13be357-95f22499f12mr1601672585a.24.1798492038111;
        Mon, 28 Dec 2026 13:07:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 014/423] sandbox: do not take an empty name for the current directory
Date: Mon, 28 Dec 2026 15:59:25 -0500
Message-ID: <20261228210648.3758819-14-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With -M, -X or -Y, sandbox copies the files that are named with -i, in
the list given with -I and as arguments of the command into the
sandbox.  It finds them by resolving each name, and an empty name
resolves to the current directory.  So

    $ cd ~/projects/acme
    $ sandbox -M viewer "$file" notes.txt

with $file unset copies all of ~/projects/acme into the home directory
of the sandbox, without a message, and the program there can read files
that the user has not named.  The program is also given the name of the
directory in place of the empty argument.  The directory has to be
below the home directory of the user, /tmp or /var/tmp, and the empty
name has to come from the user: the program in the sandbox cannot cause
this.  With -H the copy stays in that home directory for later
sandboxes.

Two more inputs end the same way:

- __includefile() cut the last character off every line of the list.
  A last line without a newline lost a character of the name: "./f" or
  "~/projects/acme/f" named the directory of the file, which was copied
  with all that it holds, and most other names were reported as not
  found.

- fullpath() finds the first directory of PATH for an empty command,
  with a trailing slash, and a directory passes the check for an
  executable.  With ~/bin first in PATH, sandbox -M "" copied ~/bin.

An empty name names no file.  Let __resolve() say so for every caller:
an empty argument is passed to the command as it is and nothing is
copied for it.  Remove only the newline from a line of the list, and
skip an empty line, which was reported as " not found" before.  Answer
an empty command with "Command required".  A deliberate "." names the
current directory as before.

-i "" is refused already, since the name is checked with
os.path.exists() before it is resolved.

Say in sandbox(8) what the list looks like.

The new test parses the options and copies the files without root and
without SELinux.

Reference: ANT-2026-7F0KNH5J
Fixes: d6848ea77d9e ("Author: Daniel J Walsh Email: dwalsh@redhat.com Subject: Updated sandbox patch. Date: Wed, 19 May 2010 15:59:28 -0400")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                 |   1 +
 sandbox/sandbox                  |  16 +++-
 sandbox/sandbox.8                |   1 +
 sandbox/tests/test_empty_name.py | 153 +++++++++++++++++++++++++++++++
 4 files changed, 169 insertions(+), 2 deletions(-)
 create mode 100644 sandbox/tests/test_empty_name.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index ed5147edb0dd..56515c07fbc3 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -46,6 +46,7 @@ install: all
 test: seunshare
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
+	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	@$(PYTHON) tests/test_save_prompt.py -v
diff --git a/sandbox/sandbox b/sandbox/sandbox
index b5ce5e9ec312..4fe7a0086f0d 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -504,8 +504,14 @@ class Sandbox:
     def __includefile(self, option, opt, value, parser):
         fd = open(value, "r")
         for i in fd.readlines():
+            # Only the newline is not part of the name, and the last line
+            # may lack one. An empty line names no file.
+            if i.endswith("\n"):
+                i = i[:-1]
+            if not i:
+                continue
             try:
-                self.__include(option, opt, i[:-1], parser)
+                self.__include(option, opt, i, parser)
             except IOError as e:
                 sys.stderr.write(str(e))
             except TypeError as e:
@@ -515,6 +521,11 @@ class Sandbox:
     def __resolve(self, name):
         """Return the resolved name and the descriptor to copy it from,
         which is None if the name is no file. The caller closes it."""
+        # Resolving an empty name ends at the current directory, which the
+        # user has not named: "." does that.
+        if not name:
+            return None, None
+
         if not self.__mount:
             # Nothing is copied.
             rp = os.path.realpath(name)
@@ -750,7 +761,8 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                 self.__tmpdir = self.__options.tmpdir
                 self.__runuserdir = self.__options.runuserdir
 
-            if len(cmds) == 0:
+            # fullpath() would find the first directory of PATH for ""
+            if len(cmds) == 0 or not cmds[0]:
                 self.usage(_("Command required"))
             cmds[0] = fullpath(cmds[0])
             if not os.access(cmds[0], os.X_OK):
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index 5760acc242d1..fb1666bdedee 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -46,6 +46,7 @@ Copy this file into the appropriate temporary sandbox directory. Command can be
 \fB\-I\fR \fB\-\-includefile\fR
 Copy all files listed in inputfile into the
 appropriate temporary sandbox directories.
+The list has one file name on each line; empty lines are ignored.
 .TP
 \fB\-l\fR \fB\-\-level\fR
 Specify the MLS/MCS Security Level to run the sandbox with.  Defaults to random.
diff --git a/sandbox/tests/test_empty_name.py b/sandbox/tests/test_empty_name.py
new file mode 100644
index 000000000000..b7c7dd22e324
--- /dev/null
+++ b/sandbox/tests/test_empty_name.py
@@ -0,0 +1,153 @@
+"""Check that an empty name does not select the current directory.
+
+sandbox copies the files that are named with -i, in the list given with -I
+and as arguments of the command into the sandbox. Resolving an empty name
+ends at the current directory, which the user has not named: neither an
+empty line nor a last line without a newline in the list, nor an empty
+argument or an empty command may copy it.
+
+The tests stop after the options are parsed and the names are resolved, or
+copy the files into a directory of their own, so they need neither root nor
+SELinux.
+"""
+import importlib.machinery
+import importlib.util
+import io
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+COMMAND = os.path.realpath(sys.executable)
+
+
+def load_sandbox():
+    try:
+        import sepolicy  # noqa: F401
+    except ImportError:
+        # it needs setools, which may be missing
+        sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+    path = os.path.join(HERE, "..", "sandbox")
+    loader = importlib.machinery.SourceFileLoader("sandbox_script", path)
+    spec = importlib.util.spec_from_loader("sandbox_script", loader)
+    module = importlib.util.module_from_spec(spec)
+    sys.dont_write_bytecode = True
+    loader.exec_module(module)
+    # The options are parsed without a policy: sandbox only asks it for the
+    # sandbox types. -M wants seunshare to be there.
+    module.sepolicy = types.SimpleNamespace(
+        TYPE=None, ATTRIBUTE=None,
+        info=lambda setype, name: iter([{"types": ["sandbox_t"]}]))
+    module.SEUNSHARE = COMMAND
+    return module
+
+
+class EmptyNameTests(unittest.TestCase):
+    def setUp(self):
+        self.sandbox = load_sandbox()
+        # sandbox copies what is below the home directory, /tmp or /var/tmp
+        self.cwd = os.path.realpath(tempfile.mkdtemp(dir="/tmp"))
+        self.addCleanup(shutil.rmtree, self.cwd)
+        self.addCleanup(os.chdir, os.getcwd())
+        os.chdir(self.cwd)
+        self.file = os.path.join(self.cwd, "f")
+        with open(self.file, "w") as f:
+            f.write("text\n")
+        with open(os.path.join(self.cwd, "private"), "w") as f:
+            f.write("private text\n")
+
+    def parse(self, *args, copy=False):
+        """Return the files that sandbox would look at for copying, the
+        command with its arguments, and what was written to stderr. With
+        copy, the first are the names of the files that it has copied."""
+        s = self.sandbox.Sandbox()
+        err = io.StringIO()
+        with mock.patch.object(sys, "argv", ["sandbox"] + list(args)), \
+             mock.patch.object(sys, "stderr", err):
+            s._Sandbox__parse_options()
+        files = [rp for name, rp in s._Sandbox__copies if rp is not None]
+        if copy:
+            dest = tempfile.mkdtemp()
+            self.addCleanup(shutil.rmtree, dest)
+            s._Sandbox__homedir = os.path.join(dest, "home")
+            s._Sandbox__tmpdir = os.path.join(dest, "tmp")
+            os.mkdir(s._Sandbox__homedir)
+            os.mkdir(s._Sandbox__tmpdir)
+            s._Sandbox__copyfiles()
+            files = sorted(name for found in os.walk(dest) for name in found[2])
+        return files, s._Sandbox__paths, err.getvalue()
+
+    def listed(self, content):
+        with open("list", "w", newline="") as f:
+            f.write(content)
+        files, paths, err = self.parse("-M", "-I", "list", COMMAND)
+        self.assertEqual(err, "", repr(content))
+        return files
+
+    def test_list(self):
+        "a list names its files, and . is the current directory"
+        self.assertEqual(self.listed("f\n.\n"),
+                         [self.file, self.cwd, COMMAND])
+
+    def test_list_empty_line(self):
+        "an empty line in a list names nothing"
+        for content in ("f\n\n", "\nf\n", "\n\nf\n\n\n", "f\r\n\r\n", "\n", ""):
+            files = [self.file] if "f" in content else []
+            self.assertEqual(self.listed(content), files + [COMMAND],
+                             repr(content))
+
+    def test_list_unterminated_last_line(self):
+        "a last line without a newline is read whole"
+        for content in ("f", "./f", self.file, "private\nf"):
+            files = self.listed(content)
+            self.assertEqual(files[-2:], [self.file, COMMAND], repr(content))
+            self.assertNotIn(self.cwd, files, repr(content))
+
+    def test_include_empty_name(self):
+        "-i with an empty name is refused"
+        for mount in ([], ["-M"]):
+            self.assertRaises(IOError, self.parse, *(mount + ["-i", "", COMMAND]))
+
+    def test_include_current_directory(self):
+        "-i . still names the current directory"
+        files, paths, err = self.parse("-M", "-i", ".", COMMAND)
+        self.assertEqual(files, [self.cwd, COMMAND])
+
+    def test_empty_argument(self):
+        "an empty argument is passed on and names nothing"
+        for mount in ([], ["-M"]):
+            files, paths, err = self.parse(*(mount + [COMMAND, "", "f"]))
+            self.assertEqual(paths, [COMMAND, "", self.file], mount)
+            self.assertNotIn(self.cwd, files, mount)
+
+    def test_current_directory_argument(self):
+        "the argument . still names the current directory"
+        files, paths, err = self.parse("-M", COMMAND, ".")
+        self.assertEqual(paths, [COMMAND, self.cwd])
+        self.assertEqual(files, [COMMAND, self.cwd])
+
+    def test_copied_files(self):
+        "only the named file is copied, not the others beside it"
+        with open("list", "w") as f:
+            f.write("./f")
+        for args in (["-I", "list", COMMAND], [COMMAND, "", "f"], [COMMAND, "f"]):
+            files, paths, err = self.parse("-M", *args, copy=True)
+            self.assertEqual(files, ["f"], args)
+        files, paths, err = self.parse("-M", COMMAND, ".", copy=True)
+        self.assertEqual(files, ["f", "list", "private"])
+
+    def test_empty_command(self):
+        "an empty command is none, not the first directory of PATH"
+        for mount in ([], ["-M"]):
+            with mock.patch.dict(os.environ, PATH=self.cwd):
+                with self.assertRaises(SystemExit) as e:
+                    self.parse(*(mount + [""]))
+            self.assertNotEqual(e.exception.code, 0, mount)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

