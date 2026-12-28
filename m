Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492037;
	b=ul1gx2taHMFaES05CsQ9XznW3H5B0zeKpaL/IDbGx5kVxiInviV93ShAsSFAbYnA0CNR
	 8wrqshgVL+wglfjSB8ie55dmmQgQG0PWLbcBwZkZsVZvSqTCOPLe01MRAqX7TtZbiivpU
	 Fje83q1U5fIbHJZLyv7Mhdi+v8DKmcLVHt8roLNV/CAAI3LEyQprYS/dT9kV7HvgRB9wT
	 umuP+UA63RbODfrth6gDQ2tB83HU7F9gOD0IaBpK0B6kwy8OSQTv7ShoAfCuKR23e5kS5
	 a98CIo/OYvjqlmI1qsoPfqLekD1wzdFtcNG+vWixQjycW8PvMC3Y4i5ARElCmS7X5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/zW0UFNLfLADmoJ11mzgpI9b893EHxIe/twuTBm8rWw=;
	b=RscPUDwDkFkKHf3Q1csXfeAn8BpI2h0O+byCCjqG0J7nibTqaN0ULVKHBZe+/6W8eSE7
	 UFPcVS2Z/1Ssb7Xjas26uGjY/OS5EY5NGTz/XgoKDii2VJ+i0zymtNu21j8rLxAJhAXt5
	 e9+JbOBXjUZ9fVtDbUEHyHdyQCJ9HhI07/wzYaHQe3bJj3P5/GmT+nqwQSAftkL9POcGm
	 EMxxR5ey3rRK0IUeBFqnJW2uzjxvepRI1zuUxb8dXUleHKlwM05ve7Z5q2mkxV0odPcVD
	 sN4wOMA52R5lgkQqvR/vpIr0PGqb4KlA8dIijUmLX07RSjF1b/JU88arWLMOhgo2xcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxWTgxao;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B247D606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B247D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxWTgxao
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9524f0aecfdso711557585a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492035; x=1799096835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zW0UFNLfLADmoJ11mzgpI9b893EHxIe/twuTBm8rWw=;
        b=yxWTgxaoZcgXUfsilILYx+UXbSgrkype/H/fQmy3lfRfCBMrAnP2QCMHc0fJeizPrZ
         eiPY6tpfY6gQGl4phCAhJrt370aH578rmjsNlXkNQXOv1af2p9MkmZqUIjNqRqVTAmro
         gZbc8tanVKHgXKgckMO9yNJLyRuNuayfW7UHpVKgdlGcc60/CPFbIG0EpBj6rw+bIsWN
         hNuBQhozlBkd3OVV5zYDXIHl9g2kRvjl3o0/vl8JBDJ5wF4m+XC4ArH+Jht23ZB88qfC
         VK8jmz0oSOss186lWR10RgMvlr3QdFQROHcYxXqvoZLTiYXBnoyuTzopNKFeNwQAWy0P
         fT9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492035; x=1799096835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/zW0UFNLfLADmoJ11mzgpI9b893EHxIe/twuTBm8rWw=;
        b=db07kQyRS9B/xgCX9y572xzILhS+DX6BMns50TM0oKJdS4Hd7FDilCkZwzdM6Cj9gw
         qh0iM/yor0VEkJRkiprchFdct0VIByOzqkjFZze37tKIkzFuVPc0tfBNQUcN/Hdv6DqQ
         Z9hV1wh4wSwlP6LNo23FFzzAywsimjo3DDcMC9JT3c/SfXyzTZQSrczWagHeUMkXT5zb
         eDdFQ0QoxGcuZhXI5F9emvVJiQLL3nTGmOtpNtgp7fW+eK/UGJXQ+xcGnSPt30jwah1a
         DrwoTrQQaKTLaem9Gx2mfyBnO9J3iMyYJApreSiTa2RwHYn1xAmbF2l5kv2uZEAW3rXn
         4aYw==
X-Gm-Message-State: AB4q+uHO2aMbhMTLNR3ndWKgHZTwcrxuVBEzvTo7DXXfmo0+TVrEF/89
	fEAb97tTImYDKDpg0UFJmngmhEbqshES3A/WPcDis39F9VsGqWvDMzz/JbivVisf
X-Gm-Gg: AZFdTZeAA3xpmBqGSbzO5LQuQwf8oFnPSC9snZfqDAxJOvxvah2aS4R7fYlooXwSOTR
	jdB08ufLdXQxf6DaELUDUVMaAmKEBjp/d+1bq7U7+s57KpMAyPIyYPyn3fqD2m1XYfWlf9vTGFp
	MkzjWsRdd1x9yFPKGDN92HbtMcawdUBR+GdWeJin/6YXYB1iWo5BVK9DZ5krih2NMfDGK6QM3gm
	ZNT5EGnflI8ANvGSPiReK277HS8mA1LdqMZsuEUU6ng5NOrIvdt3rtMqA4ji9JYWAgSCknLzhjy
	s3Ti67xBFKbr/LRlDcDH9pG67sQq9Ma2DzCYCPLTeP2YtaQPrHspeioV0LY2sDpShlpk8hHdQSq
	49uW77fJQrezbzxanasBae5fMnMJoTkcJj8j/3PGqnomd86/MDlv2SB/7CCQCKxEU00/bPma/VD
	uyaIBoPSp8nFd92RCiWBVMt74FXQBpfX8gxAzPFowzYSM2HQk8GHpfF8QDLS2neoYc26IfODU5J
	WpUNLKZiwA1Rwe/t8oUxJL5HtS2geRy9KwcXZGeKmOCl6ZffKAzajuNZtTFr9xtvSp/0M1jo+ai
	+WnVNNKDEPNMg3TPR0FDH5sU3b3XUxUBrhPPXd3aQ6iFyQu2FtmERrNmP3Dyg7vVfQBnpRW1zid
	pOHZfbvyejF3/7cI/78zhQLstq/9zaVuGT1dmweWzJ9+pVsP1iji5R3b/x1i0eJYd4hMSJriWo+
	ZqJNbbqdlsGynkE6Yw0254Ib9g7LKVLyCcSgBhm7IaWVCIzndFmtuIUNCFL3SRwru0aKUW
X-Received: by 2002:a05:620a:1a28:b0:949:3ec9:9d6 with SMTP id af79cd13be357-9562c8bc995mr4121380885a.43.1798492035334;
        Mon, 28 Dec 2026 13:07:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 009/423] sandbox: do not follow a link out of a -H, -T or -R directory
Date: Mon, 28 Dec 2026 15:59:20 -0500
Message-ID: <20261228210648.3758819-9-stephen.smalley.work@gmail.com>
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

sandbox resolves each file name it is given, as an argument of the
command or with -i or -I, with realpath() and copies the result into the
sandbox when it is below the home directory, /tmp or /var/tmp.

A directory given with -H, -T or -R is writable for the sandboxed
program, which can leave a symbolic link there to a file outside that it
cannot read, such as a private key in the home directory of the user.
When the user later named that link, or a path through it, to a sandbox
with the same directory, the file was copied into the sandbox and the
program could read it.  The earlier fixes for links, commits 1ecbd7b1e741
("sandbox: do not follow symlinks when copying files into the sandbox")
and ce0255c38845 ("sandbox: copy symbolic links in included directories as
links"), cover the destination of the copy and the links inside an included
directory, not the name that the user gives.

Fail when resolving such a name follows a symbolic link that lies in one
of the -H, -T or -R directories of this run and ends at a file outside
of that directory which would be copied.  A link elsewhere is the
user's own, and a link that stays inside the directory leads to nothing
that the sandbox does not have.

The program of a sandbox that still runs with the same directory runs as
the same user and can replace the link at any time, also between a check
of the name and its use.  A check that looks for the links in a second
walk, after realpath() has resolved the name, is such a race: with an
ordinary file put in place of the link between the two walks, the check
finds no link, and the outside file that realpath() had found is copied.
So resolve each name in one walk, in sandbox itself: open every
component relative to the descriptor of its directory without following
a link, resolve the links by hand, and tell by the descriptors on the
way whether a directory was left.  The walk returns the pathname and a
descriptor of the file, and the file is copied from that descriptor.  No
pathname is resolved a second time to open what a walk has found and
checked.

The names are resolved when the options have been parsed, so that a
name is refused before a level is reserved or a directory created, and
the files are copied later.  Keeping the descriptors in between would
take one for every name, also for a name that is given more than once,
and a list for -I can have more names than a process may have open
files.  So close the descriptor of that first walk at once, note each
file to copy once, and walk each name again when its turn to be copied
has come: that walk checks the name as the first one did, the file is
copied from its descriptor, and the descriptor is closed before the
next name.  It has to end at the pathname that the first walk found,
which is the one that the command is given, or sandbox fails.  The
descriptors are closed as well when a walk or a copy fails.

A name that cannot be resolved for another reason than that it leads
nowhere, such as a lack of descriptors, is reported with that error
instead of as "not found".

Only the directories named in the same run are known to be sandbox
directories.  A link in the directory of another run, named without the
matching -H, -T or -R option, is still followed.

The walk opens every component with O_PATH.  PyPy has no os.O_PATH, so
take the flag from the constant that sandbox has for this, and have
the test of that constant resolve a name as well.

Reference: ANT-2026-S4TR8U38
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox              | 229 +++++++++++++++++++++++++++++++----
 sandbox/sandbox.8            |   5 +
 sandbox/test_sandbox.py      | 193 +++++++++++++++++++++++++++++
 sandbox/tests/test_o_path.py |  23 +++-
 4 files changed, 425 insertions(+), 25 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 2b618a117612..cee353c506df 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -89,10 +89,112 @@ def error_exit(msg):
     sys.exit(1)
 
 
-def copyfile(file, srcdir, dest):
+def below(path, directory):
+    directory = directory.rstrip("/")
+    return path == directory or path.startswith(directory + "/")
+
+
+class LeadsOut(Exception):
+    """Resolving a name left a directory through a symbolic link in it."""
+    def __init__(self, directory, path):
+        Exception.__init__(self)
+        self.directory = directory
+        self.path = path
+
+
+def open_resolved(name, kept):
+    """Resolve name the way realpath() does and return the resulting
+    pathname and an O_PATH descriptor of the file that it names.
+
+    Every component is opened relative to the descriptor of its directory
+    and without following a symbolic link, and the links are resolved
+    here. So the descriptor is the file that this one walk has found and
+    checked, whatever happens to the names afterwards.
+
+    kept maps the (st_dev, st_ino) of the directories to check to their
+    names: once a symbolic link in one of them was followed, the file has
+    to be in that directory, or LeadsOut is raised.
+    """
+    flags = O_PATH | os.O_NOFOLLOW | os.O_CLOEXEC
+    names = []
+    # fds[i] is the directory "/" + "/".join(names[:i])
+    fds = [os.open("/", flags | os.O_DIRECTORY)]
+    ids = [None]
+    required = set()
+    links = 0
+    todo = os.path.join(os.getcwd(), name).split("/")[::-1]
+    try:
+        fd = None
+        while todo:
+            part = todo.pop()
+            if part in ("", os.curdir):
+                continue
+            if part == os.pardir:
+                if names:
+                    names.pop()
+                    ids.pop()
+                    os.close(fds.pop())
+                continue
+
+            fd = os.open(part, flags, dir_fd=fds[-1])
+            st = os.fstat(fd)
+            if stat.S_ISLNK(st.st_mode):
+                target = os.readlink("", dir_fd=fd)
+                os.close(fd)
+                fd = None
+                links += 1
+                if links > 40:
+                    raise OSError(errno.ELOOP, os.strerror(errno.ELOOP), name)
+                if not target:
+                    raise OSError(errno.ENOENT, os.strerror(errno.ENOENT), name)
+                # What the link leads to has to be in the directories to
+                # check that the link is in.
+                required.update(i for i in ids if i in kept)
+                if target.startswith("/"):
+                    while names:
+                        names.pop()
+                        ids.pop()
+                        os.close(fds.pop())
+                todo += target.split("/")[::-1]
+                continue
+
+            names.append(part)
+            if stat.S_ISDIR(st.st_mode):
+                fds.append(fd)
+                ids.append((st.st_dev, st.st_ino))
+                fd = None
+                continue
+            # Only a directory can have names after it.
+            if any(part not in ("", os.curdir) for part in todo):
+                raise OSError(errno.ENOTDIR, os.strerror(errno.ENOTDIR), name)
+            break
+
+        if fd is None:
+            fd = fds.pop()
+        path = "/" + "/".join(names)
+        for i in required:
+            if i not in ids:
+                os.close(fd)
+                fd = None
+                raise LeadsOut(kept[i], path)
+        return path, fd
+    except BaseException:
+        if fd is not None:
+            os.close(fd)
+        raise
+    finally:
+        for dirfd in fds:
+            os.close(dirfd)
+
+
+def copyfile(file, pathfd, srcdir, dest):
     # Only copy what is below srcdir: compare whole path components.
+    # pathfd is the O_PATH descriptor that open_resolved() returned with
+    # file, or None if it found nothing there.
     srcdir = srcdir.rstrip("/")
     if file.startswith(srcdir + "/"):
+        if pathfd is None:
+            raise FileNotFoundError(errno.ENOENT, os.strerror(errno.ENOENT), file)
         # open_nofollow() accepts no symbolic link in the path of the copy
         dest = os.path.realpath(dest)
         dname = os.path.dirname(file)
@@ -110,9 +212,10 @@ def copyfile(file, srcdir, dest):
         # out of it.  Reach the copy through directory file descriptors,
         # never following a symlink below dest, and create it anew rather
         # than write to what already has its name.
-        # Read the source through descriptors as well: acquire the
-        # selected name once, then reach everything below it relative
-        # to that descriptor, never following a symbolic link.
+        # Read the source through descriptors as well: open what
+        # open_resolved() has found and checked, not its name once more,
+        # then reach everything below it relative to that descriptor,
+        # never following a symbolic link.
         def copy(sfd, src, name, dirfd):
             st = os.fstat(sfd)
             if stat.S_ISDIR(st.st_mode):
@@ -176,7 +279,10 @@ def copyfile(file, srcdir, dest):
                 os.close(dirfd)
                 dirfd = fd
             dest = "/".join([dest] + subdirs + [bname])
-            sfd = os.open(file, os.O_RDONLY | os.O_NONBLOCK)
+            try:
+                sfd = os.open("/proc/self/fd/%d" % pathfd, os.O_RDONLY | os.O_NONBLOCK)
+            except OSError as e:
+                raise OSError(e.errno, e.strerror, file)
             try:
                 copy(sfd, file, bname, dirfd)
             finally:
@@ -313,8 +419,10 @@ class Sandbox:
         self.setype = DEFAULT_TYPE
         self.__options = None
         self.__cmds = None
-        self.__init_files = []
+        self.__includes = []
         self.__paths = []
+        self.__copies = []
+        self.__kept = {}
         self.__mount = False
         self.__level = None
         self.__reservation = None
@@ -355,12 +463,12 @@ class Sandbox:
         self.__mount = True
 
     def __include(self, option, opt, value, parser):
-        rp = os.path.realpath(os.path.expanduser(value))
-        if not os.path.exists(rp):
+        name = os.path.expanduser(value)
+        if not os.path.exists(name):
             raise IOError(value + " not found")
 
-        if rp not in self.__init_files:
-            self.__init_files.append(rp)
+        # Resolved by __resolve_names() once all the options are known
+        self.__includes.append(name)
 
     def __includefile(self, option, opt, value, parser):
         fd = open(value, "r")
@@ -373,13 +481,97 @@ class Sandbox:
                 sys.stderr.write(str(e))
         fd.close()
 
+    def __resolve(self, name):
+        """Return the resolved name and the descriptor to copy it from,
+        which is None if the name is no file. The caller closes it."""
+        if not self.__mount:
+            # Nothing is copied.
+            rp = os.path.realpath(name)
+            return (rp if os.path.exists(rp) else None), None
+
+        # A directory given with -H, -T or -R was writable for the programs
+        # of earlier sandboxes, and may be for those of a running one, which
+        # can leave a symbolic link in it to a file outside. Naming that link
+        # must not copy the file into the sandbox. A link elsewhere is the
+        # user's own, and one that stays inside the directory leads to
+        # nothing new.
+        # The link can be replaced at any time, so the file is copied from
+        # the descriptor of the walk that checked this, see __copyfiles().
+        try:
+            return open_resolved(name, self.__kept)
+        except LeadsOut as e:
+            homedir = pwd.getpwuid(os.getuid()).pw_dir
+            if any(below(e.path, d) for d in (homedir, "/tmp", "/var/tmp")):
+                raise ValueError(_("%s leads out of the sandbox directory %s through a symbolic link, to %s") % (name, e.directory, e.path))
+            # Not a file to copy
+            return e.path, None
+        except OSError as e:
+            # Only a name that leads nowhere is one that is not found, not
+            # one that could not be looked at, e.g. for lack of descriptors.
+            if e.errno in (errno.ENOENT, errno.ENOTDIR, errno.ELOOP,
+                           errno.ENAMETOOLONG, errno.EACCES):
+                return None, None
+            raise OSError(e.errno, os.strerror(e.errno), name)
+
+    def __resolve_names(self, cmds):
+        """Resolve the names given with -i and -I and the arguments of the
+        command, and note the files to copy, each of them once.
+
+        This refuses a name before anything is created for the sandbox.
+        No descriptor is kept until the files are copied: there can be more
+        names than descriptors. __copyfiles() resolves each name again."""
+        for d in (self.__options.homedir, self.__options.tmpdir, self.__options.runuserdir):
+            if d:
+                st = os.stat(d)
+                self.__kept[(st.st_dev, st.st_ino)] = d
+
+        seen = set()
+
+        def resolve(name):
+            rp, fd = self.__resolve(name)
+            if fd is not None:
+                os.close(fd)
+                if rp not in seen:
+                    seen.add(rp)
+                    self.__copies.append((name, rp))
+            return rp
+
+        for name in self.__includes:
+            if resolve(name) is None:
+                raise IOError(name + " not found")
+
+        for f in cmds:
+            rp = resolve(f)
+            if rp is None:
+                self.__paths.append(f)
+                # Fails if this is a name of a file to copy.
+                self.__copies.append((f, None))
+            else:
+                self.__paths.append(rp)
+
     def __copyfiles(self):
-        files = self.__init_files + self.__paths
         homedir = pwd.getpwuid(os.getuid()).pw_dir
-        for f in files:
-            copyfile(f, homedir, self.__homedir)
-            copyfile(f, "/tmp", self.__tmpdir)
-            copyfile(f, "/var/tmp", self.__tmpdir)
+        for name, rp in self.__copies:
+            fd = None
+            try:
+                if rp is None:
+                    f = name
+                else:
+                    # One file at a time: resolve the name, copy the file
+                    # from the descriptor of this walk, which has checked
+                    # it, and close the descriptor. The walk has to end
+                    # where the first one did, at the name that the
+                    # command is given.
+                    f, fd = self.__resolve(name)
+                    if f != rp or fd is None:
+                        raise ValueError(_("%s was changed while the sandbox was set up") % name)
+                copyfile(f, fd, homedir, self.__homedir)
+                copyfile(f, fd, "/tmp", self.__tmpdir)
+                copyfile(f, fd, "/var/tmp", self.__tmpdir)
+            finally:
+                if fd is not None:
+                    os.close(fd)
+        self.__copies = []
 
     def __setup_sandboxrc(self, wm="/usr/bin/openbox"):
         execfile = self.__homedir + "/.sandboxrc"
@@ -535,12 +727,7 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
 
             self.__cmds = cmds
 
-        for f in cmds:
-            rp = os.path.realpath(f)
-            if os.path.exists(rp):
-                self.__paths.append(rp)
-            else:
-                self.__paths.append(f)
+        self.__resolve_names(cmds)
 
     def __gen_context(self):
         if self.__options.level:
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index b65efbdca61c..2f4778c6aae0 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -31,6 +31,11 @@ display usage message
 .TP
 \fB\-H\ \fB\-\-homedir\fR
 Use alternate homedir to mount over your home directory.  Defaults to temporary. Requires \-X or \-M.
+The programs of earlier sandboxes could write to a directory given with \-H, \-T or \-R,
+and can have left symbolic links there.
+.B sandbox
+refuses a file name, given as an argument of the command or with \-i or \-I, that leads through
+a symbolic link in such a directory to a file outside of it which would be copied into the sandbox.
 .TP
 \fB\-i\fR \fB\-\-include\fR
 Copy this file into the appropriate temporary sandbox directory. Command can be repeated.
diff --git a/sandbox/test_sandbox.py b/sandbox/test_sandbox.py
index ba849a08141d..fd327b770760 100644
--- a/sandbox/test_sandbox.py
+++ b/sandbox/test_sandbox.py
@@ -1,7 +1,12 @@
 import unittest
+import importlib.machinery
+import importlib.util
 import os
+import resource
 import shutil
 import sys
+import time
+import types
 from tempfile import mkdtemp
 from subprocess import Popen, PIPE
 
@@ -104,6 +109,194 @@ class SandboxTests(unittest.TestCase):
         out, err = p.communicate()
         self.assertSuccess(p.returncode, err)
 
+    def test_link_out_of_homedir(self):
+        "Verify that a link in the homedir to a file outside is not followed"
+        homedir = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        outside = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        try:
+            with open(outside + "/private", "w") as fd:
+                fd.write("private text\n")
+            with open(homedir + "/own", "w") as fd:
+                fd.write("own text\n")
+            os.symlink(outside + "/private", homedir + "/file")
+            os.symlink(outside, homedir + "/dir")
+            os.symlink("own", homedir + "/inside")
+            os.symlink(homedir + "/own", homedir + "/absolute")
+            os.symlink("/bin/cat", homedir + "/cat")
+            for name in ("/file", "/dir/private"):
+                for args in (['/bin/cat'], ['-i', homedir + name, '/bin/true']):
+                    p = Popen([sys.executable, 'sandbox', '-H', homedir, '-M'] + args + [homedir + name],
+                              stdout=PIPE, stderr=PIPE)
+                    out, err = p.communicate()
+                    self.assertFailure(p.returncode)
+                    self.assertTrue(b'leads out of the sandbox directory' in err, err)
+                    self.assertFalse(b'private text' in out)
+            # A link that stays inside, and one to a file that is not copied
+            for cat, name in (("/bin/cat", "/inside"), ("/bin/cat", "/absolute"),
+                              (homedir + "/cat", "/inside")):
+                p = Popen([sys.executable, 'sandbox', '-H', homedir, '-M', cat, homedir + name],
+                          stdout=PIPE, stderr=PIPE)
+                out, err = p.communicate()
+                self.assertSuccess(p.returncode, err)
+                self.assertTrue(b'own text' in out)
+        finally:
+            shutil.rmtree(homedir)
+            shutil.rmtree(outside)
+
+    def test_link_replaced_after_check(self):
+        "Verify that a file is copied from where the check has found it"
+        homedir = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        outside = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        try:
+            with open(outside + "/private", "w") as fd:
+                fd.write("private text\n")
+            os.symlink(outside + "/private", homedir + "/file")
+            os.mkfifo(outside + "/list")
+            # sandbox looks at the options in turn, and waits at -I until
+            # the list is opened for writing. Meanwhile a program with the
+            # same homedir replaces the link by a file of its own. sandbox
+            # then has to take the file, or fail, but not copy what the
+            # link led to: that would be /tmp/.../private in the sandbox.
+            p = Popen([sys.executable, 'sandbox', '-H', homedir, '-M', '-i', homedir + "/file",
+                       '-I', outside + "/list", '/bin/sh', '-c',
+                       'cat %s/file %s/private' % (homedir, outside)],
+                      stdout=PIPE, stderr=PIPE)
+            fd = -1
+            for _ in range(600):
+                try:
+                    fd = os.open(outside + "/list", os.O_WRONLY | os.O_NONBLOCK)
+                    break
+                except OSError:
+                    if p.poll() is not None:
+                        break
+                    time.sleep(0.1)
+            self.assertTrue(fd >= 0, "sandbox did not read the list")
+            os.unlink(homedir + "/file")
+            with open(homedir + "/file", "w") as own:
+                own.write("own text\n")
+            os.close(fd)
+            out, err = p.communicate()
+            self.assertFalse(b'private text' in out, out)
+        finally:
+            shutil.rmtree(homedir)
+            shutil.rmtree(outside)
+
+    def test_link_replaced_before_copy(self):
+        "Verify that a name is checked again by the walk that the file is copied from"
+        loader = importlib.machinery.SourceFileLoader("sandbox_script", "sandbox")
+        script = importlib.util.module_from_spec(importlib.util.spec_from_loader("sandbox_script", loader))
+        loader.exec_module(script)
+
+        def descriptors():
+            return len(os.listdir("/proc/self/fd"))
+
+        homedir = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        outside = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        dest = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        try:
+            for name in (outside + "/private", outside + "/own", homedir + "/own"):
+                with open(name, "w") as fd:
+                    fd.write("%s text\n" % os.path.basename(name))
+            os.mkdir(dest + "/home")
+            os.mkdir(dest + "/tmp")
+
+            def sandbox(names):
+                sb = script.Sandbox()
+                sb._Sandbox__mount = True
+                sb._Sandbox__options = types.SimpleNamespace(homedir=homedir, tmpdir=None, runuserdir=None)
+                sb._Sandbox__includes = names
+                sb._Sandbox__homedir = dest + "/home"
+                sb._Sandbox__tmpdir = dest + "/tmp"
+                return sb
+
+            def copied():
+                return sorted(os.path.join(d, f)[len(dest):] for d, _, files in os.walk(dest) for f in files)
+
+            before = descriptors()
+            # Nothing happens to the names: each file is copied once.
+            sb = sandbox([homedir + "/own", outside + "/own", homedir + "/own"])
+            sb._Sandbox__resolve_names([])
+            self.assertEqual(descriptors(), before)
+            sb._Sandbox__copyfiles()
+            self.assertEqual(copied(), sorted(["/tmp" + homedir[4:] + "/own", "/tmp" + outside[4:] + "/own"]))
+            self.assertEqual(descriptors(), before)
+            shutil.rmtree(dest + "/tmp")
+            os.mkdir(dest + "/tmp")
+
+            # The program of a sandbox with the same homedir puts a link
+            # to a file outside in place of a file after the first walk.
+            sb = sandbox([homedir + "/own"])
+            sb._Sandbox__resolve_names([])
+            os.unlink(homedir + "/own")
+            os.symlink(outside + "/private", homedir + "/own")
+            with self.assertRaises(ValueError) as raised:
+                sb._Sandbox__copyfiles()
+            self.assertIn("leads out of the sandbox directory", raised.exception.args[0])
+            self.assertEqual(copied(), [])
+            self.assertEqual(descriptors(), before)
+
+            # The same with a name of the user's own: the command would
+            # be given a name that the copy is not at.
+            sb = sandbox([outside + "/own"])
+            sb._Sandbox__resolve_names([])
+            os.unlink(outside + "/own")
+            os.symlink("private", outside + "/own")
+            with self.assertRaises(ValueError) as raised:
+                sb._Sandbox__copyfiles()
+            self.assertIn("was changed while the sandbox was set up", raised.exception.args[0])
+            self.assertEqual(copied(), [])
+            self.assertEqual(descriptors(), before)
+        finally:
+            shutil.rmtree(homedir)
+            shutil.rmtree(outside)
+            shutil.rmtree(dest)
+
+    def test_many_names(self):
+        "Verify that there can be more names to copy than descriptors"
+        def limited():
+            resource.setrlimit(resource.RLIMIT_NOFILE,
+                               (64, resource.getrlimit(resource.RLIMIT_NOFILE)[1]))
+
+        workdir = mkdtemp(dir="/tmp", prefix=".sandbox_test")
+        try:
+            names = []
+            for i in range(80):
+                names.append("%s/file%d" % (workdir, i))
+                with open(names[-1], "w") as fd:
+                    fd.write("text %d\n" % i)
+            deep = workdir + "/d" * 70
+            os.makedirs(deep)
+            with open(deep + "/file", "w") as fd:
+                fd.write("deep text\n")
+
+            # the same file many times, and many files
+            for listed in ([names[0]] * 80, names):
+                with open(workdir + "/list", "w") as fd:
+                    fd.write("".join(name + "\n" for name in listed))
+                p = Popen([sys.executable, 'sandbox', '-M', '-I', workdir + "/list",
+                           '/bin/cat', listed[0], listed[-1]],
+                          stdout=PIPE, stderr=PIPE, preexec_fn=limited)
+                out, err = p.communicate()
+                self.assertSuccess(p.returncode, err)
+                self.assertEqual(out, b"text 0\n" + ("text %d\n" % names.index(listed[-1])).encode())
+
+            # A name that takes more descriptors than there are is not
+            # one that does not exist.
+            for args in (['-i', deep + "/file", '/bin/true'], ['/bin/cat', deep + "/file"]):
+                p = Popen([sys.executable, 'sandbox', '-M'] + args,
+                          stdout=PIPE, stderr=PIPE, preexec_fn=limited)
+                out, err = p.communicate()
+                self.assertFailure(p.returncode)
+                self.assertIn(b'Too many open files', err)
+                self.assertNotIn(b'not found', err)
+            p = Popen([sys.executable, 'sandbox', '-M', '/bin/cat', deep + "/file"],
+                      stdout=PIPE, stderr=PIPE)
+            out, err = p.communicate()
+            self.assertSuccess(p.returncode, err)
+            self.assertEqual(out, b"deep text\n")
+        finally:
+            shutil.rmtree(workdir)
+
 
 if __name__ == "__main__":
     import selinux
diff --git a/sandbox/tests/test_o_path.py b/sandbox/tests/test_o_path.py
index 7d251a1ab3f0..e27699255000 100644
--- a/sandbox/tests/test_o_path.py
+++ b/sandbox/tests/test_o_path.py
@@ -1,8 +1,9 @@
 """Check that sandbox works with a Python that has no os.O_PATH.
 
 PyPy has none. sandbox opens the files that it saves through O_PATH
-descriptors of their directories, and takes the value of the flag from the
-selinux module where os does not have it.
+descriptors of their directories, resolves the name of a file that is to be
+copied into the sandbox the same way, and takes the value of the flag from
+the selinux module where os does not have it.
 """
 import importlib.machinery
 import importlib.util
@@ -48,9 +49,20 @@ class OPathTests(unittest.TestCase):
         with open(sandbox.open_nofollow(self.file, os.O_RDONLY)) as f:
             return f.read()
 
+    def resolve(self, sandbox):
+        path, fd = sandbox.open_resolved(self.file, {})
+        try:
+            with open("/proc/self/fd/%d" % fd) as f:
+                return path, f.read()
+        finally:
+            os.close(fd)
+
     def test_with_o_path(self):
         "Verify that a file is opened through its directories"
-        self.assertEqual(self.read(load_sandbox()), "text\n")
+        sandbox = load_sandbox()
+        self.assertEqual(self.read(sandbox), "text\n")
+        self.assertEqual(self.resolve(sandbox),
+                         (os.path.realpath(self.file), "text\n"))
 
     def test_without_o_path(self):
         "Verify that the same works when os has no O_PATH"
@@ -60,7 +72,10 @@ class OPathTests(unittest.TestCase):
             self.assertEqual(selinux._O_PATH, os.O_PATH)
             self.addCleanup(setattr, os, "O_PATH", os.O_PATH)
             del os.O_PATH
-        self.assertEqual(self.read(load_sandbox()), "text\n")
+        sandbox = load_sandbox()
+        self.assertEqual(self.read(sandbox), "text\n")
+        self.assertEqual(self.resolve(sandbox),
+                         (os.path.realpath(self.file), "text\n"))
 
 
 if __name__ == "__main__":
-- 
2.56.1

