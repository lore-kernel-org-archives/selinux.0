Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492038;
	b=knlDbXlOWiopfrZUy68qtMOxutqKTjc2aVTHTIQHLQwB44VyefhbFNuZt/mA71j2XvOl
	 QC1bh9LnsiaDmbzYpyZqwuWXpJZlRCBe1DcHk3OaEo7/bDkVg2pYkdcNOvVjr5ptuDxNr
	 953EmfIo1ej6L+rf42k5XXm/LhCvvIGNmfL7tCTWpgaUt0lVAd1UqA33JuT3wrIQxvxn1
	 Yp33+6nP1/rnt44uCLRp2jv/te4b5uWI/ru0kH+DKAvGyKrQ8rOP3/D6PrgTBWAmK7Tye
	 b4JDWStAPGZRSeu+SMQs/wh+J5A+6YN34s2PilxUl3KaSobo80xUQ7CJ/z2rC1r7yPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/MwhvHDkpaDD/v6yvBPtXllq+Hnt+AimEavR56r5Vro=;
	b=NrJ7kN8mPtmZR90aGOQaHebKiCw/Ber81FxoFIv1qE3cUVmSevkiXaJFiKa3JxazZvFx
	 93M9Hn77dW3guLwrw4rK3sq3RHWNbqBsJFlUJm3jMkSNCGw4wq8ICZPF++EOABw+MM18W
	 A8RCusSrz3vhwYC2OgojkvbYbFexSqyvDPQsc7ccFgIEbKXye5sR1mlWcS+uRjgDif33O
	 PfVHtRkQ363ddH/2u0ATuuzgz/VwkmHtOBgu2iQnsKuCzU1JrFFWcxobdVsxO7D//G4QP
	 N5mL46A59UtaIaYrceAGQHof/VrWsnaKjNK22DMdK7z7QIHIbDTm4QyNgoZtWtu6/jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scOGx323;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4DC606A687
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4DC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scOGx323
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952968a0784so614888385a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492037; x=1799096837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MwhvHDkpaDD/v6yvBPtXllq+Hnt+AimEavR56r5Vro=;
        b=scOGx323IO9JRs0X+mYrQlZPMUDvGUEIPPhdAyI1Hao0s6cMwTYdLZFP4ZTy+P2QmN
         0k+TltWQXxtjBTRyKIFmMDpFhKGg6ziMOCi7SQASr6PW45Zk9S1gZZx/8ld+yA8R17ck
         LpMNMElsYJxvBP1SPNaj2ygvZ5pfgQze0z2CAxcxC282vVlnIWP1vvKjVRNQKdwng3Mm
         1Gx6lmExdCiq54x8AacQCS4Hekf/1oL2CTt0h9d288xCpV0IlQ1GRavylp3xPF+N/Z5G
         J842zgzEGIBl9vsS83Di7VKkENF7GsIopJY9SoI4jac32UPhkCLkJ6VXqWxNCPqMmeJa
         hNnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492037; x=1799096837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/MwhvHDkpaDD/v6yvBPtXllq+Hnt+AimEavR56r5Vro=;
        b=y5Ng0LTbwwKAke6FFPbchdQdAZmyO9SQVVU7LcU/5M9dD8Kjx49ZfshUuMD75fVZQj
         z+YX9kH/kBRbzL5K7RweXdLu9LdrVvrOhW7pSIZ5ejBCtQsolRj7KBf1+AWHiSF5c+ff
         DCfaxwME12MYG6s6AVBhM/lc+U4hYN87eR3HZZpatwrBf4NSUnGvBb92ZRFHTko/qqWb
         RdTn00K28zO6AvPv0zYEGMfzKRP7LUnxT1lELtXNJolAHj2B62zOhwNsF6cMi6hytKyy
         dM5OMN5s71txej2TZnux3UpnIDjEwCs0sEuHy1WfXScQcKwZKz43VGI8KRJlJOwL5ipt
         JJQQ==
X-Gm-Message-State: AB4q+uFtojSpubQVMqG7H47XAvoL6RqU/Yr+qr9yNVGcJ5Y7qj2X+pxW
	OL/N14zDHGVFgyJMZXcJELWNeVoChmEl6yGBQHGcVrWEGRBxN5theYnJvWnVWEej
X-Gm-Gg: AZFdTZdem3PbwltHmow6E2IOVrS1EOF8bQbNBFQbQrNAqb/0aegF3vTJfWAvpWp9fpr
	vSG/717EdgUaCH/qC+O49uCevIbZY1jdUN/Om5cQVSMAR7eRydOsLZbBzLubLEq7pXU2zi8lqNq
	PJ8Gul1/cm+3mf9YYmO9eCh+8JarYBP75XelaBm0HFHB7l9uFyiVksK9VoFnb1gomm65Bdpwj3v
	Qbwik1FaYBFgTeFGs7/u5uMzu30+foQLrsPSuWse4MZrKsutUdVruo/x7MbVYQf5oz3t7kwGOtQ
	5uqNVSu/RA9Yw2PG9oFZPIlR7r93G8oBzVEg20hAe6T4C4VEOVJJWjwXUmXgm4OgKPkilCVRwy9
	wc+GZnlXCB4heSV5XXVO/Uh4jgLnJREK0H7FmIZlxhG706iAkQDgoz5qxXriI5Uf9sT6Y6YRoXo
	B85TqnTqpcm4xF9yec2XdQSjn5sPjMOxhuCt8ydc+aThFymRnZNejpSXRWwtqqas9AMyvTELdcw
	/0QvZLOUV95r3MPdjiUWbaQd6XxFh8iX/en4/hNNvYk9mmZQCS1pFAlolBIyJjSMxXyPJ2pKd9Z
	KsynpjpixnC59Fn2/H8CIaUJyL+Imo56quOGSL8lrUAvqq89YgfMkqvjX9g7OKBbuS/AuTcDvKq
	kMeFTutSBzimsWXrhMg22PwQ+m1HUmUocdrdpTPlZHOt2uCPIm42ipZqQ1iBzwiJuN+JBTAxQig
	pZKAz40vAp2nLyqmAZ1p7ZfXhNYBcjch+Y1fKgdatkE+LURTiirsrmrzIcENsi1+TGzRcI
X-Received: by 2002:a05:620a:44c8:b0:949:6e15:e1d7 with SMTP id af79cd13be357-9562c2e8c39mr3848726085a.25.1798492037031;
        Mon, 28 Dec 2026 13:07:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 012/423] sandbox: direct the clients of -X to the sandbox X server in a Wayland session
Date: Mon, 28 Dec 2026 15:59:23 -0500
Message-ID: <20261228210648.3758819-12-stephen.smalley.work@gmail.com>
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

In a Wayland session the X server of sandbox -X is Xwayland, a client of
the user's compositor.  seunshare therefore mounts the socket of the
compositor in the sandbox and sets WAYLAND_DISPLAY, and sandboxX.sh
passed that environment on to the sandboxed program.  A toolkit that
prefers Wayland then connected to the compositor of the user and never
used the sandbox X server, although sandbox.8 says that without -Y the
applications get the sandbox X server.  Its windows were outside the
sandbox window.

Set XDG_SESSION_TYPE to x11 for the clients of the sandbox X server and
make WAYLAND_DISPLAY name a socket that does not exist.  Unsetting the
variable is not enough: Wayland libraries then look for wayland-0 in
XDG_RUNTIME_DIR, which is the usual name of the socket.

Start Xwayland with -shm: its clients now use it, and it exits when one
of them, such as firefox, sets up DRI3 in the sandbox.

This only directs well-behaved programs to the sandbox X server.  It
does not keep a hostile program from the compositor: the socket stays in
the sandbox for Xwayland, which shares the mount namespace with its
clients, and the Fedora policy lets the sandbox domains connect to a
socket of the user's domain, as -Y requires.  A program that looks for
the socket itself still becomes a Wayland client of the compositor.  Say
in sandbox.8 what -X does and does not do here.

The socket is not kept out of the sandbox here, because the plain way to
do that does not work with the policy as it is shipped (checked with
selinux-policy 45.24 of Fedora), so that -X would fail in every Wayland
session until the policy is changed as well.  Without the socket,
Xwayland has to be given a connection that is already made:
- A connection made by sandbox or seunshare is a socket of the user's
  domain or of the domain of seunshare.  The sandbox domains,
  sandbox_x_t and the others in which sandboxX.sh runs, may connect to
  a socket of the user's domain, but may not read or write a socket of
  either, so the kernel replaces the descriptor with the null device
  when sandboxX.sh is executed.
- A connection made by sandboxX.sh is a socket of the sandbox domain,
  which sandbox_xserver_t, the domain of Xwayland, may not read or
  write.

A later change could keep the socket out without a new permission.  It
has not been tried.  seunshare would mount the socket in a directory of
the sandbox that is not visible inside it, e.g. one next to its home and
tmp directories, which the mount on /tmp hides, and leave sandboxX.sh a
descriptor of that directory.  Xwayland, started with WAYLAND_DISPLAY set
to /proc/self/fd/N/NAME (libwayland 1.26 connects through such a name),
would connect by itself, as it does now, and sandboxX.sh would close the
descriptor before it starts the clients.  Both domains may read a
directory of sandbox_file_t.  No shell of sandboxX.sh may keep the
descriptor meanwhile: the clients may read /proc/PID/fd of other
processes of their domain, though not of Xwayland.  Even then nothing
but the missing name would keep a client from the compositor, as the
policy still allows the connection, and seunshare does not unshare the
network namespace, so that abstract sockets of the user's domain remain
within reach.

Fixes: 157c7647e785 ("sandbox: drop wayland app test")
Reference: ANT-2026-ENUFBIJZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile         |  1 +
 sandbox/sandbox.8        |  7 ++--
 sandbox/sandboxX.sh      | 14 +++++++-
 sandbox/test_sandboxX.py | 73 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 92 insertions(+), 3 deletions(-)
 create mode 100644 sandbox/test_sandboxX.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 0b3b4f585c0b..ccf83eb08a5e 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -46,6 +46,7 @@ install: all
 test:
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
+	@$(PYTHON) test_sandboxX.py -v
 	@$(PYTHON) tests/test_save_prompt.py -v
 
 clean:
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index 97e798e0abb5..5760acc242d1 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -99,8 +99,11 @@ $HOME and /tmp, secondary Xserver, defaults to sandbox_x_t
 \fB\-Y\fR
 Run a native Wayland application within the sandbox.  Together with
 \-X, the application is given the Wayland session instead of the
-sandbox X Server.  Without \-Y, applications under \-X get the
-sandbox X Server even if they link against a Wayland library.
+sandbox X Server.  Without \-Y, applications under \-X are directed to
+the sandbox X Server even if they link against a Wayland library.
+In a Wayland session the sandbox X Server is itself a client of the
+compositor, whose socket therefore stays in the sandbox: \-X does not
+prevent a program from connecting to the compositor as a Wayland client.
 .TP
 \fB\-d\fR \fB\-\-dpi\fR
 Set the DPI value for the sandbox X Server. Defaults to the current X Sever DPI.
diff --git a/sandbox/sandboxX.sh b/sandbox/sandboxX.sh
index adc3179fa33e..a82d10380952 100644
--- a/sandbox/sandboxX.sh
+++ b/sandbox/sandboxX.sh
@@ -29,13 +29,25 @@ if [ "$WAYLAND_NATIVE" == "no" ]; then
     if [ -z "$WAYLAND_DISPLAY" ]; then
         DISPLAY_COMMAND='/usr/bin/Xephyr -resizeable -title "$TITLE" -terminate -screen $SCREENSIZE -dpi $DPI -nolisten tcp -auth "$XAUTH" -displayfd 5 5>&1 2>/dev/null'
     else
-        DISPLAY_COMMAND='/usr/bin/Xwayland -terminate -dpi $DPI -retro -geometry $SCREENSIZE -decorate -auth "$XAUTH" -displayfd 5 5>&1 2>/dev/null'
+        # -shm: do not use the GPU. The policy keeps it from the clients, and
+        # without -shm Xwayland exits when one of them sets up DRI3.
+        DISPLAY_COMMAND='/usr/bin/Xwayland -shm -terminate -dpi $DPI -retro -geometry $SCREENSIZE -decorate -auth "$XAUTH" -displayfd 5 5>&1 2>/dev/null'
     fi
     eval $DISPLAY_COMMAND | while read D; do
         export DISPLAY=:$D
         # Only for the clients of the new server: the server is itself a
         # client of the user's display and must not present this cookie there.
         export XAUTHORITY=$XAUTH
+        # The clients are to use the new server, not the Wayland compositor
+        # of the user. The socket of the compositor is still in
+        # XDG_RUNTIME_DIR, since Xwayland needs it, and Wayland libraries
+        # look for wayland-0 there when WAYLAND_DISPLAY is not set, so name
+        # a socket that does not exist. A program can still look for the
+        # socket itself: this guides the clients, it does not confine them.
+        if [ -n "$WAYLAND_DISPLAY" ]; then
+            export WAYLAND_DISPLAY=sandbox-x11-only
+            export XDG_SESSION_TYPE=x11
+        fi
         cat > ~/seremote << __EOF
 #!/bin/bash -x
 export DISPLAY=$DISPLAY
diff --git a/sandbox/test_sandboxX.py b/sandbox/test_sandboxX.py
new file mode 100644
index 000000000000..14d6af6e7457
--- /dev/null
+++ b/sandbox/test_sandboxX.py
@@ -0,0 +1,73 @@
+import os
+import shutil
+import subprocess
+import unittest
+from tempfile import mkdtemp
+
+SANDBOXSH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sandboxX.sh")
+
+
+class SandboxXWaylandTests(unittest.TestCase):
+    """Check which display sandboxX.sh gives the program in a Wayland session"""
+
+    def setUp(self):
+        self.dir = mkdtemp(prefix="sandboxX_test")
+        self.home = os.path.join(self.dir, "home")
+        os.mkdir(self.home)
+        with open(os.path.join(self.home, ".sandboxrc"), "w") as f:
+            f.write("#! /bin/sh\n#TITLE: test\n")
+
+        # Run a copy of the script that starts stand-ins for the X server,
+        # which only reports its display number, and for the start helper.
+        stubs = {"/usr/bin/Xwayland": 'echo "$WAYLAND_DISPLAY" "$@" > ~/xwayland; echo 1 >&5',
+                 "/usr/share/sandbox/start": 'printf "%s\\n" "$DISPLAY" "$WAYLAND_DISPLAY" "$XDG_SESSION_TYPE" > ~/client'}
+        with open(SANDBOXSH) as f:
+            script = f.read()
+        for path, body in stubs.items():
+            stub = os.path.join(self.dir, os.path.basename(path))
+            with open(stub, "w") as f:
+                f.write("#!/bin/sh\n%s\n" % body)
+            os.chmod(stub, 0o755)
+            self.assertIn(path, script)
+            script = script.replace(path, stub)
+        self.script = os.path.join(self.dir, "sandboxX.sh")
+        with open(self.script, "w") as f:
+            f.write(script)
+
+    def tearDown(self):
+        shutil.rmtree(self.dir)
+
+    def run_sandboxX(self, wayland_native):
+        env = dict(os.environ, HOME=self.home, WAYLAND_DISPLAY="wayland-0",
+                   XDG_SESSION_TYPE="wayland")
+        # The script ends with "kill -TERM 0": give it a process group of its own.
+        p = subprocess.Popen(["/bin/bash", self.script, wayland_native], env=env,
+                             stdout=subprocess.PIPE, stderr=subprocess.PIPE,
+                             start_new_session=True)
+        out, err = p.communicate()
+        self.assertEqual(p.returncode, 0, err)
+
+    def client_display(self):
+        "Return DISPLAY, WAYLAND_DISPLAY and XDG_SESSION_TYPE of the client"
+        with open(os.path.join(self.home, "client")) as f:
+            return f.read().splitlines()
+
+    def test_wayland_session(self):
+        "Verify that in a Wayland session the clients are sent to Xwayland"
+        self.run_sandboxX("no")
+        with open(os.path.join(self.home, "xwayland")) as f:
+            display, *args = f.read().split()
+        self.assertEqual(display, "wayland-0")
+        # Xwayland exits when a client sets up DRI3 without access to the GPU
+        self.assertIn("-shm", args)
+        self.assertEqual(self.client_display(), [":1", "sandbox-x11-only", "x11"])
+
+    def test_wayland_native(self):
+        "Verify that with -Y the client gets the compositor and no X server"
+        self.run_sandboxX("yes")
+        self.assertFalse(os.path.exists(os.path.join(self.home, "xwayland")))
+        self.assertEqual(self.client_display()[1:], ["wayland-0", "wayland"])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

