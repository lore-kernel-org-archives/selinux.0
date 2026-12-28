Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492032;
	b=IjyCiilVgtTB239BN1v6HkZpwBBOnn9Siow+h23N3RaRHFfcpHCoO1guY6bpRFDqUNk3
	 fwSJZAvqqjNpoFM62UAlQUhNCXy+Cod53qqn3LanMqah6FiJHV7t8sXeW3j799ayTWtpD
	 1a+QIrYtwV39UARSp7ZlqxRSEykHeyXRWwYl0ysOphe8bwWKPQErfgwEP3iQNbCD4lQdV
	 JdcxSf5iB3bDZTDXrhWRTECFGqQftSCzpe49oTGp9h75SjYU+F2aton719dZCx5gkKkPe
	 sUdPn0H0POe033VIbaL6n2IzE17rLF3/stO/AjWkbAErCxhs4TglJJwm9Vc0DxOKr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WgkWeDWvcD8YdxqrMLuf6Otce49mRNVIHNmou7zU2gs=;
	b=aRfeMboP+VBgQlGPCJnXcYkHHKAQYZ0FM2gwQbnykpOihWlB/jDYzzPTgOizMKveACJh
	 T75k5CbRe/DDaUt10iHwF5Da8bKdolO22eETsFYupferTWylP3bRrZDj033qTumk01c7Y
	 kY5Kpa2Qh4L0zb3mpkjViSV9/DoOKzC8uH6o0AEbMhYe6yNN4/SsTz84mGzhI8X24i+fs
	 KF0W8gLL7t4qoszrhnhw8YP/ILzsNxKwshvxwdZ6X/0/fDwW7xpRVMfv4WYb2pbriDJMh
	 xTsHq0DEqp3OEFkR/aYHO1Vk3zCd7PgYcKpd2cXwAW/3qDah0Yy4E/tnr4TIhruYOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkfD+c9u;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA95606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkfD+c9u
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c3441515fso736576185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492031; x=1799096831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgkWeDWvcD8YdxqrMLuf6Otce49mRNVIHNmou7zU2gs=;
        b=fkfD+c9uUPWjGzyFdjBRRSfun0LtSsYFzANa+mNU24oKA/njokrK0l3gvA8cxI/YSN
         NaVLH8Ekfimi2G8CHwTTtBOgntb2WD7Vc7tB5/WzrRtvlRvEjdrvjs59yUtMpwCDXr0b
         Z9d/YPTVj50dwWKihzynDEcKan4mqYMTZEmZacDgCCJA0C6yHgoZR0/781RkceTxjS3y
         5V/a6G204V4q1ffTmgZnrhAbI2zA+BukwxqYPTcX/Vs4Ynd7aI3HWWpO7tm6AkWdalmh
         Xud71xjk8o7e4G5IabEYC5GhtjjUMbjInXi27EIdmn3QROOu3Dg8aL+/A63IQtHfnGBb
         rpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492031; x=1799096831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgkWeDWvcD8YdxqrMLuf6Otce49mRNVIHNmou7zU2gs=;
        b=u9pJOQ9Z4l6siudMMcPVdj6sSrloZKMl+MnXpVfBZNXylwI6/yqheyKNuHHcCokt/U
         J7vYzEx13b907EgdhmsX4ijz/StsxsIyfO8z9vx8fUgByu3CFSTL6rl2mKRnWbcC5YxC
         sI1+oVhYOd9GaGf+i7OqMIkjtdrgDiU8e2fNVHNXktV6mGnDCAhzyKAWmGhG6TDfenpS
         hMmjc3/v2/a1gTUQS+g4ySUSzSFYOTA/9mW6bjipdRIZ4XVrfpzA9f4uLmAjBJhl1uqH
         gnVfu0CGZ0jApBZbv6RxCZRz/uS5MeyCIMMhukN97G97XKEhHdaV1b2XHbAYr8OVd+Tz
         KSBQ==
X-Gm-Message-State: AB4q+uFBKzXWjKA4S4m9eT5tr2qJ250tciuyU4S9Pzd1vHK9dtvADM5X
	VM2VKgpZrouyLd9QeuI8MZuLMIohjLzPKq04NFhYCVJ4MmUI1C6N6KRy2PAXN8lA
X-Gm-Gg: AZFdTZda1h1lzdB6bF5Y5qCOJREvFaNqT+Ata3daLmIsZ0e9YA6lKw6O1XatRMY+o7f
	Ni+CySrWSal+VREenPvJZpJ8LeUrc3bpixlOIJEjgj8tlA9hJBpGBT1tnXO7CTPwMxOKlDii2oj
	xakXJYHFrdllf48Fxw+DBI6wzHZCXF7tJtClG6rtDxawkLAEhxRKDQ94ScUpPaU+bDhjVqqpkNn
	QrtH4O4qhB8n56Z8tkV7slm75XZyRFdXNkZOfxBD5Z0L5Vqi2aAL0eZTGWUElzbBqJRpaZ7b0Gi
	dA/mo1yVHBnHrr/l5CBAri8+18vSKWa0q+0e1c8VkB0i/CfP5wmaFFYZrc/BxOEkF0uEU2DaS4P
	hVPLfihgcvtRYunuUffMgX8Hmeb5Izmr5W2kOIEjqitC73rBrJbdtIwnju8AxRsIU37enKnokO3
	zzK7TWWoF3a4kUz83maNteoP+MhKNJS3q0Rsk4T5E8Y5PM7VBtU2LmAQ7G5PuiePAnRTZbDw1o5
	JT/iQIw/06DdS8jltmCZYxPtCo2V65w+a1VsCDymbzFi4ONx+RXdM5v7epCZNRX9oJVOH2UygLk
	3sPqy2nYD9mW2QTHt/nSWKYvx2bDY7+rDZp5BH70nK6aeyyYGM3lLOHLBdyPKWo69+NTzg42EwB
	pwQrVvwtq4rvkbYoens758HAOreskUaHDY476c3A+Z0Ziaywt8Pc7jYwyKppKvvs9AF9HNJQiLS
	CUPKb8ErqrzLlIML+t0Ae9INdwWw+oNOwQtyB+y+eiTlnzw1afOQ9gsQ6qza0TwHhhYnBU
X-Received: by 2002:a05:620a:4013:b0:953:d442:5ef9 with SMTP id af79cd13be357-9562bf0814amr3377817685a.24.1798492030320;
        Mon, 28 Dec 2026 13:07:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:09 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 001/423] python: do not run the refpolicy makefile in the current directory
Date: Mon, 28 Dec 2026 15:59:12 -0500
Message-ID: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

audit2allow -R -M NAME and sepolicy interface -c build a module with
the reference policy development makefile, and both ran it in the
current directory.  That makefile treats every .te file there and in
the subdirectories as a module: it expands their interface files with
m4, puts their names into shell commands, and keeps its intermediate
files in ./tmp.  audit2allow passed no target either, so it built all
of these modules as well.

When the current directory is one where other users can create files,
such as /tmp, a file left there by one of them runs commands as the
caller through m4's syscmd(), or through a file name with shell
metacharacters.  The caller is usually root, and never names that file.

Run the makefile in a new temporary directory that holds nothing but
the module to build, and ask for that package only.  audit2allow passes
the text it generated on to the build, so that NAME.te is not read back
from the current directory, and copies NAME.pp there afterwards.

NAME.te and NAME.pp still go to the current directory, where another
user may have put a file or a symbolic link of that name: audit2allow
wrote NAME.te, and the build copied NAME.pp, to whatever was there.
Write each of them to a new file in that directory, which is created
under a random name by a descriptor of the directory, and rename that
file to the name.  An existing NAME.te or NAME.pp is thus replaced by a
new file instead of being rewritten, and audit2allow fails where the
caller may not replace it, as with the file of another user in /tmp.
Rewriting a file kept its permissions.  A new file gets those that the
umask and the directory give it.  One that replaces a file of the caller
is created for its owner alone, with no more than the owner had, so that
a file that was made private is private from the moment it exists.  It
then gets the permissions that the old file had for its group and for
others, but only where these let in the same users as before: where both
files have the same group, and neither has an access control list.  The
same mode bits can let in others elsewhere.  A new file takes the
default list of its directory, for one, and the bits of the group decide
how far the entries of that list apply.  The file stays with its owner
alone then, and also where Python has no os.listxattr to look for a list
with: the tests expect the wider permissions only where it has one.

Without -R, checkmodule and semodule_package wrote NAME.mod and NAME.pp
in the current directory in the same way, through a symbolic link that
was there, and read NAME.te back from it.  Have them work in a temporary
directory as well, on the text that audit2allow generated, and copy the
package to NAME.pp as for -R.  NAME.mod was removed after the build and
is no longer written at all.

The mode of a temporary directory keeps other users out of it, but not
from renaming it, and putting another one in its place, where they can
write to the directory that it is in.  Create it only where they cannot:
in the directory for temporary files, or else /tmp or /var/tmp, if that
directory and each one above it belongs to root or to the caller and
can either be written to by nobody else or has the sticky bit.  The
name that TMPDIR gives may itself be a link that others can change, so
the check yields the canonical name: open that directory once, and
create the build directory in it, open it and remove it in the end by
that descriptor, not by a name.  Use the build directory by a descriptor
of its own as well, as the working directory of the commands and to
read what they have built.  The caller need not be able to list the
directory that it is created in, or the one that the files are written
to, and the former may have the set-group-ID bit, which the build
directory then has as well.

The commands were run through a shell, checkmodule and semodule_package
with their arguments unquoted.  Run them, and make, from a list of
arguments without a shell, so that it does not matter what is in the
name of a directory.

NAME.if, NAME.fc and tmp/ are no longer created in the current
directory.  A NAME.if or NAME.fc that is already there is no longer part
of the package, nor are the interfaces of other modules in the directory
available to it; run make by hand, as audit2allow(1) shows, to build
such a module.  sepolicy interface -c used the interface files of the
modules in the current directory in the same way, but the definitions
of the installed interfaces took precedence over them.

Reference: ANT-2026-9EP0F03U
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/audit2allow/audit2allow         |  15 +-
 python/audit2allow/audit2allow.1       |   6 +-
 python/sepolgen/src/sepolgen/module.py | 366 +++++++++++++++--
 python/sepolgen/tests/test_module.py   | 546 +++++++++++++++++++++++++
 python/sepolicy/sepolicy/interface.py  |  27 +-
 5 files changed, 910 insertions(+), 50 deletions(-)

diff --git a/python/audit2allow/audit2allow b/python/audit2allow/audit2allow
index f5bb6189ed6a..f4cafbcdd1f4 100644
--- a/python/audit2allow/audit2allow
+++ b/python/audit2allow/audit2allow
@@ -19,6 +19,7 @@
 # Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA
 #
 
+import io
 import sys
 import os
 
@@ -222,19 +223,21 @@ class AuditToPolicy:
         filename = self.__options.module_package + ".te"
         packagename = self.__options.module_package + ".pp"
 
+        source = io.StringIO()
+        writer.write(generator.get_module(), source)
+
+        # Do not write to a file or through a symbolic link that somebody
+        # else has put there under this name.
         try:
-            fd = open(filename, "w")
-        except IOError as e:
+            module.replace_file(filename, source.getvalue())
+        except OSError as e:
             sys.stderr.write("could not write output file: %s\n" % str(e))
             sys.exit(1)
 
-        writer.write(generator.get_module(), fd)
-        fd.close()
-
         mc = module.ModuleCompiler()
 
         try:
-            mc.create_module_package(filename, self.__options.refpolicy)
+            mc.create_module_package(filename, self.__options.refpolicy, source.getvalue())
         except RuntimeError as e:
             print(e)
             sys.exit(1)
diff --git a/python/audit2allow/audit2allow.1 b/python/audit2allow/audit2allow.1
index 2834234dd511..8cd937001d83 100644
--- a/python/audit2allow/audit2allow.1
+++ b/python/audit2allow/audit2allow.1
@@ -72,7 +72,11 @@ Read input only after last policy reload
 Generate module/require output <modulename>
 .TP
 .B "\-M <modulename>" 
-Generate loadable module package, conflicts with \-o
+Generate loadable module package, conflicts with \-o.
+The files <modulename>.te and <modulename>.pp are written to the current directory.
+With \-R the package is built with the reference policy makefile in a
+temporary directory, from the generated <modulename>.te alone: no other
+file of the current directory is used.
 .TP
 .B "\-C"
 Generate CIL output, conflicts with \-M
diff --git a/python/sepolgen/src/sepolgen/module.py b/python/sepolgen/src/sepolgen/module.py
index b7d64627c211..3d85dedacf9e 100644
--- a/python/sepolgen/src/sepolgen/module.py
+++ b/python/sepolgen/src/sepolgen/module.py
@@ -22,15 +22,16 @@ Utilities for dealing with the compilation of modules and creation
 of module tress.
 """
 
+import contextlib
+import errno
 import re
+import secrets
+import shlex
+import stat
+import subprocess
 import tempfile
-try:
-    from subprocess import getstatusoutput
-except ImportError:
-    from commands import getstatusoutput
 import os
 import os.path
-import shutil
 
 import selinux
 
@@ -85,6 +86,253 @@ class ModuleTree:
         open(self.fc_name(), "w").close()
         open(self.if_name(), "w").close()
 
+# PyPy has no os.O_PATH.
+_O_PATH = getattr(os, "O_PATH", None)
+if _O_PATH is None:
+    _O_PATH = selinux._O_PATH
+
+def _has_acl(name):
+    """Return whether the file name, or the file of the descriptor
+    name, has an access control list, or may have one."""
+    try:
+        names = os.listxattr(name)
+    except OSError as e:
+        # No extended attributes, so no list either
+        return e.errno != errno.ENOTSUP
+    except AttributeError:
+        return True
+    # system.posix_acl_access, and what NFS and others have instead
+    return any(attr.startswith("system.") and "acl" in attr for attr in names)
+
+def _restore_access(fd, oldfd, old):
+    """Give the new file of the descriptor fd the permissions that
+    old, the file of the O_PATH descriptor oldfd, has for its group
+    and for others, if they let in the same users as there. Leave the
+    new file as it is otherwise."""
+    try:
+        if os.fstat(fd).st_gid != old.st_gid:
+            return
+        # A new file has the list of its directory, whose entries apply
+        # as far as the mode bits of the group allow them to.
+        if _has_acl(fd) or _has_acl("/proc/self/fd/%d" % oldfd):
+            return
+        os.fchmod(fd, stat.S_IMODE(old.st_mode) & 0o666)
+    except OSError:
+        pass
+
+def replace_file(filename, data):
+    """Write data, text or bytes, to filename by way of a new file.
+
+    The data is written to a new file in the directory of filename,
+    and that file is then renamed to filename. A file or a symbolic
+    link that already has that name is replaced and never written to:
+    where others can write to the directory, one of them may have
+    chosen what it is. The directory is opened once, and the new file
+    is created and renamed in it by that descriptor, so that it does
+    not matter either what its name leads to later on. The directory
+    need not be readable.
+
+    A new file gets the permissions that the umask and the directory
+    give it. If the name is that of a file of the caller, the file
+    that replaces it is created for its owner alone, with no more
+    than the owner had, so that what the caller has made private is
+    so at any time. It gets the permissions that the old file has for
+    its group and for others only where these let in the same users
+    as before: where it has the same group, and neither file has an
+    access control list. Elsewhere the same mode bits can let in
+    others, such as those named in a list that the new file has from
+    its directory, and the file stays with its owner.
+    """
+    dirname, basename = os.path.split(filename)
+    dirfd = os.open(dirname or ".", _O_PATH | os.O_DIRECTORY)
+    oldfd = None
+    try:
+        mode = 0o666
+        try:
+            # The file itself, also where it is a link, and without reading it
+            oldfd = os.open(basename, _O_PATH | os.O_NOFOLLOW, dir_fd=dirfd)
+        except FileNotFoundError:
+            pass
+        else:
+            old = os.fstat(oldfd)
+            if stat.S_ISREG(old.st_mode) and old.st_uid == os.geteuid():
+                mode = stat.S_IMODE(old.st_mode) & 0o600
+            else:
+                os.close(oldfd)
+                oldfd = None
+
+        flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW
+        while True:
+            tmpname = ".%s.%s" % (basename, secrets.token_hex(8))
+            try:
+                fd = os.open(tmpname, flags, mode, dir_fd=dirfd)
+                break
+            except FileExistsError:
+                pass
+        try:
+            with os.fdopen(fd, "wb" if isinstance(data, bytes) else "w") as new:
+                if oldfd is not None and old.st_mode & 0o066:
+                    _restore_access(fd, oldfd, old)
+                new.write(data)
+            os.replace(tmpname, basename, src_dir_fd=dirfd, dst_dir_fd=dirfd)
+        except BaseException:
+            try:
+                os.unlink(tmpname, dir_fd=dirfd)
+            except OSError:
+                pass
+            raise
+    finally:
+        if oldfd is not None:
+            os.close(oldfd)
+        os.close(dirfd)
+
+def _trusted_stat(st):
+    """Return whether st is that of a directory in which only root and
+    the caller can rename or replace what the caller creates."""
+    if not stat.S_ISDIR(st.st_mode) or st.st_uid not in (0, os.geteuid()):
+        return False
+    return not st.st_mode & (stat.S_IWGRP | stat.S_IWOTH) or bool(st.st_mode & stat.S_ISVTX)
+
+def trusted_directory(path):
+    """Return the canonical name of the directory path if only root and
+    the caller can rename or replace what the caller creates in it, and
+    the directories that lead to it. Return None otherwise.
+
+    That takes a directory, and each directory above it, that root or
+    the caller owns and that either nobody else can write to or that
+    has the sticky bit, like /tmp.
+
+    The canonical name has no symbolic link in it, and no other user
+    can change where it leads. That is not so for path itself: use the
+    name that is returned from then on.
+    """
+    canonical = path = os.path.realpath(path)
+    while True:
+        try:
+            # no link, also if one has been put there meanwhile
+            st = os.lstat(path)
+        except OSError:
+            return None
+        if not _trusted_stat(st):
+            return None
+        parent = os.path.dirname(path)
+        if parent == path:
+            return canonical
+        path = parent
+
+def is_trusted_directory(path):
+    """Return whether path leads to a directory in which only root and
+    the caller can rename or replace what the caller creates, see
+    trusted_directory()."""
+    return trusted_directory(path) is not None
+
+def _remove_tree(name, dirfd):
+    """Remove the directory name in the directory of the descriptor
+    dirfd with all that is in it, as far as that can be done. No
+    symbolic link is followed, and no pathname is used."""
+    try:
+        fd = os.open(name, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW, dir_fd=dirfd)
+    except OSError:
+        return
+    try:
+        with os.scandir(fd) as entries:
+            entries = list(entries)
+        for entry in entries:
+            try:
+                if entry.is_dir(follow_symlinks=False):
+                    _remove_tree(entry.name, fd)
+                else:
+                    os.unlink(entry.name, dir_fd=fd)
+            except OSError:
+                pass
+    except OSError:
+        pass
+    finally:
+        os.close(fd)
+    try:
+        os.rmdir(name, dir_fd=dirfd)
+    except OSError:
+        pass
+
+class BuildDirectory:
+    """A private directory to build in, see build_directory().
+
+     .fd           Descriptor of the directory.
+     .cwd          Name of the directory by that descriptor, to run a
+                   command in it or to name it to a command.
+    """
+    def __init__(self, fd):
+        self.fd = fd
+        self.cwd = "/proc/self/fd/%d" % fd
+
+    def write(self, name, data):
+        """Create the file name in the directory with data, text or bytes."""
+        flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW
+        fd = os.open(name, flags, 0o600, dir_fd=self.fd)
+        with os.fdopen(fd, "wb" if isinstance(data, bytes) else "w") as new:
+            new.write(data)
+
+    def read(self, name):
+        """Return the content of the file name in the directory, as bytes."""
+        fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW, dir_fd=self.fd)
+        with os.fdopen(fd, "rb") as built:
+            return built.read()
+
+@contextlib.contextmanager
+def build_directory():
+    """Create a private directory to build in, for a with statement,
+    which gets a BuildDirectory and removes the directory in the end.
+
+    The directory is created where other users can neither rename nor
+    replace it, see trusted_directory(): the mode of a directory
+    protects what is in it, but not its own name in a directory that
+    others can write to, such as the current directory may be.
+
+    The directory for temporary files may be given by a name that
+    others can have lead elsewhere, although it leads to such a place
+    now. So that place is opened once by its canonical name, and the
+    build directory is created in it, opened and removed again by that
+    descriptor. The build directory is used by its own descriptor, not
+    by a name.
+
+    Raises OSError if there is no such place.
+    """
+    for parent in (tempfile.gettempdir(), "/tmp", "/var/tmp"):
+        parent = trusted_directory(parent)
+        if parent is not None:
+            break
+    else:
+        raise OSError(errno.EACCES, "no directory for temporary files that other users cannot change")
+
+    dirflags = os.O_DIRECTORY | os.O_NOFOLLOW
+    # The caller may be able to create a directory there, but not to list it.
+    parentfd = os.open(parent, dirflags | _O_PATH)
+    try:
+        if not _trusted_stat(os.fstat(parentfd)):
+            raise OSError(errno.EACCES, "not the directory that was checked", parent)
+        while True:
+            name = "sepolgen-" + secrets.token_hex(8)
+            try:
+                os.mkdir(name, 0o700, dir_fd=parentfd)
+                break
+            except FileExistsError:
+                pass
+        try:
+            fd = os.open(name, dirflags | os.O_RDONLY, dir_fd=parentfd)
+            try:
+                st = os.fstat(fd)
+                # It has S_ISGID if the parent has, which lets nobody in.
+                if st.st_uid != os.geteuid() or stat.S_IMODE(st.st_mode) & ~stat.S_ISGID != 0o700:
+                    raise OSError(errno.EACCES, "not the directory that was created",
+                                  os.path.join(parent, name))
+                yield BuildDirectory(fd)
+            finally:
+                os.close(fd)
+        finally:
+            _remove_tree(name, parentfd)
+    finally:
+        os.close(parentfd)
+
 def modname_from_sourcename(sourcename):
     return os.path.splitext(os.path.split(sourcename)[1])[0]
 
@@ -131,11 +379,25 @@ class ModuleCompiler:
             self.output.write(str + "\n")
         self.last_output = str
 
-    def run(self, command):
-        self.o(command)
-        rc, output = getstatusoutput(command)
+    def run(self, command, cwd=None):
+        """Run a command, given as the list of its arguments, in the
+        directory cwd if that is given. No shell is involved: the name
+        of a directory or a file is an argument whatever is in it.
+
+        Returns the exit status, or 127 if the command cannot be run;
+        its output is in .last_output.
+        """
+        self.o(" ".join(shlex.quote(arg) for arg in command))
+        try:
+            proc = subprocess.run(command, cwd=cwd, stdout=subprocess.PIPE,
+                                  stderr=subprocess.STDOUT, universal_newlines=True)
+            rc, output = proc.returncode, proc.stdout
+        except OSError as e:
+            rc, output = 127, str(e)
+        if output.endswith("\n"):
+            output = output[:-1]
         self.o(output)
-        
+
         return rc
     
     def gen_filenames(self, sourcename):
@@ -155,7 +417,7 @@ class ModuleCompiler:
         
         return (modname, packagename)
 
-    def create_module_package(self, sourcename, refpolicy=True):
+    def create_module_package(self, sourcename, refpolicy=True, source=None):
         """Create a module package saved in a packagename from a
         sourcename.
 
@@ -168,27 +430,75 @@ class ModuleCompiler:
         Only file names are accepted, not open file objects or
         descriptors because the command line SELinux tools are used.
 
+        A refpolicy build runs in a temporary directory and uses
+        nothing but the source file from the directory of sourcename.
+        If source is given, it is the text of the source file, and the
+        build uses it instead of reading the file again. The package
+        replaces a file or a symbolic link that has its name, see
+        replace_file(). Without refpolicy, the module compiler and the
+        packager write into a temporary directory as well, and no .mod
+        file is written next to the source file.
+
         On error a RuntimeError will be raised with a descriptive
         error message.
         """
         if refpolicy:
-            self.refpol_build(sourcename)
+            self.refpol_build(sourcename, source)
         else:
             modname, packagename = self.gen_filenames(sourcename)
-            self.compile(sourcename, modname)
-            self.package(modname, packagename)
-            os.unlink(modname)
-            
-    def refpol_build(self, sourcename):
-        # Compile
-        command = self.make + " -f " + self.refpol_makefile
-        rc = self.run(command)
-
-        # Raise an error if the process failed
-        if rc != 0:
-            raise RuntimeError("compilation failed:\n%s" % self.last_output)
-        
-    def compile(self, sourcename, modname):
+            self.build(sourcename, modname, packagename, source)
+
+    def build(self, sourcename, modname, packagename, source=None):
+        # checkmodule and semodule_package write to the file that has the
+        # name they are given, also through a symbolic link. Have them
+        # write to new files in a directory of their own, where no other
+        # user can put anything in their way, see build_directory(), and
+        # replace the package by what they have written there.
+        try:
+            with build_directory() as builddir:
+                if source is None:
+                    te_name = os.path.abspath(sourcename)
+                else:
+                    te_name = "./" + os.path.basename(sourcename)
+                    builddir.write(te_name, source)
+                # checkmodule wants the name of the module in these
+                mod_name = "./" + os.path.basename(modname)
+                pp_name = "./" + os.path.basename(packagename)
+                self.compile(te_name, mod_name, builddir.cwd)
+                self.package(mod_name, pp_name, builddir.cwd)
+                package = builddir.read(pp_name)
+            replace_file(packagename, package)
+        except OSError as e:
+            raise RuntimeError("could not build %s: %s" % (packagename, e))
+
+    def refpol_build(self, sourcename, source=None):
+        # The reference policy makefile expands the interface file of
+        # every module in the directory it runs in with m4, which can run
+        # commands, and puts the names of the files there into shell
+        # commands. Build this module alone, in a directory of its own.
+        modname = modname_from_sourcename(sourcename)
+        packagename = modname + ".pp"
+        try:
+            if source is None:
+                with open(sourcename) as fd:
+                    source = fd.read()
+            with build_directory() as builddir:
+                builddir.write(modname + ".te", source)
+
+                # Compile
+                rc = self.run([self.make, "-f", self.refpol_makefile, packagename],
+                              builddir.cwd)
+
+                # Raise an error if the process failed
+                if rc != 0:
+                    raise RuntimeError("compilation failed:\n%s" % self.last_output)
+
+                package = builddir.read(packagename)
+            replace_file(os.path.join(os.path.dirname(sourcename), packagename), package)
+        except OSError as e:
+            raise RuntimeError("could not build %s: %s" % (packagename, e))
+
+    def compile(self, sourcename, modname, cwd=None):
         s = [self.checkmodule]
         if self.mls:
             s.append("-M")
@@ -198,18 +508,18 @@ class ModuleCompiler:
         s.append(modname)
         s.append(sourcename)
 
-        rc = self.run(" ".join(s))
+        rc = self.run(s, cwd)
         if rc != 0:
             raise RuntimeError("compilation failed:\n%s" % self.last_output)
 
-    def package(self, modname, packagename):
+    def package(self, modname, packagename, cwd=None):
         s = [self.semodule_package]
         s.append("-o")
         s.append(packagename)
         s.append("-m")
         s.append(modname)
         
-        rc = self.run(" ".join(s))
+        rc = self.run(s, cwd)
         if rc != 0:
             raise RuntimeError("packaging failed [%s]" % self.last_output)
         
diff --git a/python/sepolgen/tests/test_module.py b/python/sepolgen/tests/test_module.py
index 94fb4287ae65..ddd1863aea6b 100644
--- a/python/sepolgen/tests/test_module.py
+++ b/python/sepolgen/tests/test_module.py
@@ -20,6 +20,37 @@
 import unittest
 import sepolgen.module as module
 import os
+import shutil
+import stat
+import struct
+import tempfile
+
+def set_acl(name, attr, entries):
+    """Set the access control list attr, "access" or "default", of the
+    file name to entries, each a tuple of tag, permissions and id.
+    Return whether the file system has such lists."""
+    value = struct.pack("<I", 2)
+    for entry in entries:
+        value += struct.pack("<HHI", *entry)
+    try:
+        os.setxattr(name, "system.posix_acl_" + attr, value)
+    except (AttributeError, OSError):
+        return False
+    return True
+
+def restored(mode):
+    """Return the mode that replace_file() gives the file which
+    replaces a file of the caller with this mode. The group and others
+    get their access back only where it can tell that no access control
+    list is in the way. That takes os.listxattr: where Python has none,
+    the new file is left to its owner."""
+    if hasattr(os, "listxattr"):
+        return mode
+    return mode & 0o600
+
+# Tags of the entries of an access control list
+ACL_USER_OBJ, ACL_USER, ACL_GROUP_OBJ, ACL_MASK, ACL_OTHER = 0x01, 0x02, 0x04, 0x10, 0x20
+ACL_NO_ID = 0xffffffff
 
 class TestModuleCompiler(unittest.TestCase):
     def test(self):
@@ -33,3 +64,518 @@ class TestModuleCompiler(unittest.TestCase):
         mc.create_module_package("module_compile_test.te", refpolicy=False)
         os.stat(package)
         os.unlink(package)
+
+    def test_refpol_build_dir(self):
+        "Verify that a refpolicy build uses no other file of the directory"
+        source = os.path.abspath("module_compile_test.te")
+        cwd = os.getcwd()
+        with tempfile.TemporaryDirectory() as tmpdir:
+            os.chdir(tmpdir)
+            try:
+                shutil.copyfile(source, "module_compile_test.te")
+                # The makefile would build this module and expand its
+                # interface file with m4.
+                with open("other.te", "w") as fd:
+                    fd.write("policy_module(other, 1.0)\n")
+                with open("other.if", "w") as fd:
+                    fd.write("syscmd(`touch %s/ran')\n" % tmpdir)
+
+                mc = module.ModuleCompiler()
+                mc.create_module_package("module_compile_test.te", refpolicy=True)
+                self.assertEqual(sorted(os.listdir(".")),
+                                 ["module_compile_test.pp", "module_compile_test.te",
+                                  "other.if", "other.te"])
+                os.unlink("module_compile_test.pp")
+
+                # The package replaces what has its name.
+                with open("kept", "w") as fd:
+                    fd.write("kept\n")
+                os.symlink("kept", "module_compile_test.pp")
+
+                # The text passed in is built, not what the file has now.
+                with open(source) as fd:
+                    text = fd.read()
+                with open("module_compile_test.te", "w") as fd:
+                    fd.write("syscmd(`touch %s/ran')\n" % tmpdir)
+                mc.create_module_package("module_compile_test.te", refpolicy=True, source=text)
+                self.assertEqual(sorted(os.listdir(".")),
+                                 ["kept", "module_compile_test.pp", "module_compile_test.te",
+                                  "other.if", "other.te"])
+                self.assertFalse(os.path.islink("module_compile_test.pp"))
+                with open("kept") as fd:
+                    self.assertEqual(fd.read(), "kept\n")
+            finally:
+                os.chdir(cwd)
+
+    def test_build_outputs(self):
+        "Verify that a build without refpolicy writes to no file that was there"
+        source = os.path.abspath("module_compile_test.te")
+        with open(source) as fd:
+            text = fd.read()
+        cwd = os.getcwd()
+        with tempfile.TemporaryDirectory() as tmpdir:
+            os.chdir(tmpdir)
+            try:
+                shutil.copyfile(source, "module_compile_test.te")
+                for name in ("mod", "pp"):
+                    with open("kept." + name, "w") as fd:
+                        fd.write("kept\n")
+                    os.symlink("kept." + name, "module_compile_test." + name)
+
+                mc = module.ModuleCompiler()
+                mc.create_module_package("module_compile_test.te", refpolicy=False)
+                self.assertFalse(os.path.islink("module_compile_test.pp"))
+                self.assertGreater(os.stat("module_compile_test.pp").st_size, 0)
+                os.unlink("module_compile_test.pp")
+                os.symlink("kept.pp", "module_compile_test.pp")
+
+                # The text passed in is built, not what the file has now.
+                with open("module_compile_test.te", "w") as fd:
+                    fd.write("not a module\n")
+                mc.create_module_package("module_compile_test.te", refpolicy=False, source=text)
+                self.assertFalse(os.path.islink("module_compile_test.pp"))
+                self.assertGreater(os.stat("module_compile_test.pp").st_size, 0)
+
+                # Nothing is left behind after a failure either.
+                os.unlink("module_compile_test.pp")
+                with self.assertRaises(RuntimeError):
+                    mc.create_module_package("module_compile_test.te", refpolicy=False)
+                self.assertEqual(sorted(os.listdir(".")),
+                                 ["kept.mod", "kept.pp", "module_compile_test.mod",
+                                  "module_compile_test.te"])
+                self.assertTrue(os.path.islink("module_compile_test.mod"))
+                for name in ("mod", "pp"):
+                    with open("kept." + name) as fd:
+                        self.assertEqual(fd.read(), "kept\n")
+            finally:
+                os.chdir(cwd)
+
+    def test_replace_file(self):
+        "Verify that a file is replaced, and that what was there is not written to"
+        def content(name):
+            with open(name, "rb") as fd:
+                return fd.read()
+
+        with tempfile.TemporaryDirectory() as tmpdir:
+            kept = os.path.join(tmpdir, "kept")
+            with open(kept, "w") as fd:
+                fd.write("kept\n")
+            os.chmod(kept, 0o644)
+            names = [os.path.join(tmpdir, name) for name in ("new", "link", "hardlink", "dangling")]
+            os.symlink("kept", names[1])
+            os.link(kept, names[2])
+            os.symlink("created", names[3])
+
+            old_umask = os.umask(0o027)
+            try:
+                for name in names:
+                    module.replace_file(name, "text\n")
+                    self.assertFalse(os.path.islink(name))
+                    self.assertEqual(content(name), b"text\n")
+                    # The file of the caller that had the name keeps its mode.
+                    self.assertEqual(os.stat(name).st_mode & 0o7777,
+                                     restored(0o644) if name == names[2] else 0o640)
+                module.replace_file(names[0], b"\x8f\xff")
+                self.assertEqual(content(names[0]), b"\x8f\xff")
+            finally:
+                os.umask(old_umask)
+            self.assertEqual(content(kept), b"kept\n")
+            self.assertEqual(os.stat(kept).st_nlink, 1)
+
+            # Nothing is left behind, also if the name cannot be replaced.
+            os.mkdir(os.path.join(tmpdir, "dir"))
+            with self.assertRaises(OSError):
+                module.replace_file(os.path.join(tmpdir, "dir"), "text\n")
+            self.assertEqual(sorted(os.listdir(tmpdir)),
+                             ["dangling", "dir", "hardlink", "kept", "link", "new"])
+
+    def test_replace_file_mode(self):
+        "Verify that replacing a file of the caller does not widen access to it"
+        self.check_replace_file_mode()
+
+    def test_replace_file_mode_owner_only(self):
+        "Verify that the new file is left to its owner if access control lists cannot be looked up"
+        def mode(name):
+            return stat.S_IMODE(os.lstat(name).st_mode)
+
+        # As where Python has no such function
+        listxattr = getattr(os, "listxattr", None)
+        if listxattr:
+            del os.listxattr
+        try:
+            with tempfile.TemporaryDirectory() as tmpdir:
+                name = os.path.join(tmpdir, "output")
+                old_umask = os.umask(0o022)
+                try:
+                    # A new name is not a file to replace.
+                    module.replace_file(name, "text\n")
+                    self.assertEqual(mode(name), 0o644)
+                    self.assertTrue(module._has_acl(name))
+                    for old_mode, new_mode in ((0o644, 0o600), (0o666, 0o600), (0o640, 0o600),
+                                               (0o4755, 0o600), (0o400, 0o400), (0o066, 0)):
+                        os.chmod(name, old_mode)
+                        module.replace_file(name, "more text\n")
+                        self.assertEqual(mode(name), new_mode)
+                        self.assertEqual(restored(old_mode & 0o666), new_mode)
+                finally:
+                    os.umask(old_umask)
+            # The other checks hold with these modes.
+            self.check_replace_file_mode()
+        finally:
+            if listxattr:
+                os.listxattr = listxattr
+
+    def check_replace_file_mode(self):
+        def mode(name):
+            return stat.S_IMODE(os.lstat(name).st_mode)
+
+        with tempfile.TemporaryDirectory() as tmpdir:
+            name = os.path.join(tmpdir, "output")
+            private = os.path.join(tmpdir, "private")
+            old_umask = os.umask(0o022)
+            try:
+                module.replace_file(name, "text\n")
+                self.assertEqual(mode(name), 0o644)
+
+                # What the caller has made private stays private,
+                os.chmod(name, 0o600)
+                module.replace_file(name, "more text\n")
+                self.assertEqual(mode(name), 0o600)
+                os.chmod(name, 0o640)
+                module.replace_file(name, b"bytes")
+                self.assertEqual(mode(name), restored(0o640))
+
+                # and what was not stays as it was, as if written to,
+                # where access control lists can be looked up.
+                os.chmod(name, 0o666)
+                module.replace_file(name, "text\n")
+                self.assertEqual(mode(name), restored(0o666))
+                os.umask(0o077)
+                module.replace_file(name, "text\n")
+                self.assertEqual(mode(name), restored(0o666))
+                os.chmod(name, 0o4755)
+                module.replace_file(name, "text\n")
+                self.assertEqual(mode(name), restored(0o644))
+                os.unlink(name)
+                module.replace_file(name, "text\n")
+                self.assertEqual(mode(name), 0o600)
+
+                # The file that a link leads to is not what is replaced.
+                os.umask(0o022)
+                with open(private, "w") as fd:
+                    fd.write("kept\n")
+                os.chmod(private, 0o600)
+                os.unlink(name)
+                os.symlink("private", name)
+                module.replace_file(name, "text\n")
+                self.assertEqual(mode(name), 0o644)
+                self.assertEqual(mode(private), 0o600)
+            finally:
+                os.umask(old_umask)
+            self.assertEqual(sorted(os.listdir(tmpdir)), ["output", "private"])
+
+    def test_replace_file_created_mode(self):
+        "Verify that the file which replaces one of the caller is private from the start"
+        created = []
+        real_open = os.open
+
+        def recording_open(path, flags, mode=0o777, *, dir_fd=None):
+            fd = real_open(path, flags, mode, dir_fd=dir_fd)
+            if flags & os.O_CREAT:
+                # What others could open before anything else is done
+                created.append(stat.S_IMODE(os.fstat(fd).st_mode))
+            return fd
+
+        with tempfile.TemporaryDirectory() as tmpdir:
+            name = os.path.join(tmpdir, "output")
+            old_umask = os.umask(0o022)
+            os.open = recording_open
+            try:
+                # Whatever the old file allows its group and others, what
+                # is in the directory then may make more of the same bits.
+                for old_mode, created_mode, new_mode in (
+                        (None, 0o644, 0o644), (0o600, 0o600, 0o600), (0o640, 0o600, 0o640),
+                        (0o400, 0o400, 0o400), (0o666, 0o600, 0o666), (0o4755, 0o600, 0o644),
+                        (0o066, 0, 0o066), (0, 0, 0)):
+                    del created[:]
+                    if old_mode is not None:
+                        os.chmod(name, old_mode)
+                    module.replace_file(name, "text\n")
+                    self.assertEqual(created, [created_mode])
+                    if old_mode is not None:
+                        new_mode = restored(new_mode)
+                    self.assertEqual(stat.S_IMODE(os.lstat(name).st_mode), new_mode)
+            finally:
+                os.open = real_open
+                os.umask(old_umask)
+
+    def test_replace_file_acl(self):
+        "Verify that an access control list does not make more of the mode of the old file"
+        def mode(name):
+            return stat.S_IMODE(os.lstat(name).st_mode)
+
+        # Some other user
+        reader = os.geteuid() + 1
+        with tempfile.TemporaryDirectory() as tmpdir:
+            name = os.path.join(tmpdir, "output")
+            listed = os.path.join(tmpdir, "listed")
+            for old in (name, listed):
+                with open(old, "w") as fd:
+                    fd.write("old\n")
+                os.chmod(old, 0o640)
+
+            # The old file has a list, which names the reader. The new
+            # one would have none, and its group could read it.
+            if not set_acl(listed, "access", ((ACL_USER_OBJ, 6, ACL_NO_ID), (ACL_USER, 4, reader),
+                                             (ACL_GROUP_OBJ, 0, ACL_NO_ID), (ACL_MASK, 4, ACL_NO_ID),
+                                             (ACL_OTHER, 0, ACL_NO_ID))):
+                self.skipTest("no access control lists in the directory for temporary files")
+            self.assertEqual(mode(listed), 0o640)
+            module.replace_file(listed, "text\n")
+            self.assertEqual(mode(listed), 0o600)
+            if hasattr(os, "listxattr"):
+                self.assertEqual(os.listxattr(listed), os.listxattr(tmpdir))
+
+            # The old file has none, so the reader may not read it. The
+            # new one has that of the directory, which names the reader,
+            # as far as the mode bits of the group allow.
+            self.assertTrue(set_acl(tmpdir, "default",
+                                    ((ACL_USER_OBJ, 7, ACL_NO_ID), (ACL_USER, 5, reader),
+                                     (ACL_GROUP_OBJ, 0, ACL_NO_ID), (ACL_MASK, 5, ACL_NO_ID),
+                                     (ACL_OTHER, 0, ACL_NO_ID))))
+            module.replace_file(name, "text\n")
+            self.assertEqual(mode(name), 0o600)
+            if hasattr(os, "listxattr"):
+                self.assertIn("system.posix_acl_access", os.listxattr(name))
+            # Now the old file has one as well.
+            os.chmod(name, 0o640)
+            module.replace_file(name, "text\n")
+            self.assertEqual(mode(name), 0o600)
+            self.assertEqual(sorted(os.listdir(tmpdir)), ["listed", "output"])
+
+    def test_replace_file_group(self):
+        "Verify that the mode of the old file is not kept for another group"
+        if os.geteuid() == 0:
+            groups = [os.getegid() + 1]
+        else:
+            groups = [gid for gid in os.getgroups() if gid != os.getegid()]
+        if not groups:
+            self.skipTest("the caller has no other group")
+        with tempfile.TemporaryDirectory() as tmpdir:
+            name = os.path.join(tmpdir, "output")
+            with open(name, "w") as fd:
+                fd.write("old\n")
+            if os.stat(name).st_gid == groups[0]:
+                self.skipTest("the directory for temporary files gives its group to a file")
+            os.chown(name, -1, groups[0])
+            os.chmod(name, 0o604)
+            module.replace_file(name, "text\n")
+            self.assertNotEqual(os.stat(name).st_gid, groups[0])
+            self.assertEqual(stat.S_IMODE(os.stat(name).st_mode), 0o600)
+            # In its own group it is.
+            os.chmod(name, 0o604)
+            module.replace_file(name, "text\n")
+            self.assertEqual(stat.S_IMODE(os.stat(name).st_mode), restored(0o604))
+
+    def test_replace_file_unreadable_directory(self):
+        "Verify that a file is replaced in a directory that the caller cannot list"
+        with tempfile.TemporaryDirectory() as tmpdir:
+            name = os.path.join(tmpdir, "output")
+            os.chmod(tmpdir, 0o300)
+            try:
+                module.replace_file(name, "text\n")
+                os.chmod(name, 0o640)
+                module.replace_file(name, "more text\n")
+                with open(name) as fd:
+                    self.assertEqual(fd.read(), "more text\n")
+                self.assertEqual(stat.S_IMODE(os.stat(name).st_mode), restored(0o640))
+            finally:
+                os.chmod(tmpdir, 0o700)
+            self.assertEqual(os.listdir(tmpdir), ["output"])
+
+    def test_replace_file_directory(self):
+        "Verify that the file is created in the directory that was there at first"
+        with tempfile.TemporaryDirectory() as tmpdir:
+            target = os.path.join(tmpdir, "target")
+            other = os.path.join(tmpdir, "other")
+            os.mkdir(target)
+            os.mkdir(other)
+            real_open = os.open
+
+            def swap_then_open(path, flags, mode=0o777, *, dir_fd=None):
+                # Somebody renames the directory once it has been opened.
+                if dir_fd is not None and os.path.isdir(target) and not os.path.islink(target):
+                    os.rename(target, os.path.join(tmpdir, "moved"))
+                    os.symlink("other", target)
+                return real_open(path, flags, mode, dir_fd=dir_fd)
+
+            os.open = swap_then_open
+            try:
+                module.replace_file(os.path.join(target, "output"), "text\n")
+            finally:
+                os.open = real_open
+            self.assertEqual(os.listdir(other), [])
+            self.assertEqual(os.listdir(os.path.join(tmpdir, "moved")), ["output"])
+
+    def test_trusted_directory(self):
+        "Verify which directories count as safe from other users"
+        with tempfile.TemporaryDirectory() as tmpdir:
+            tmpdir = os.path.realpath(tmpdir)
+            if not module.is_trusted_directory(os.path.dirname(tmpdir)):
+                self.skipTest("the directory for temporary files is not trusted itself")
+            inner = os.path.join(tmpdir, "inner")
+            os.mkdir(inner, 0o700)
+            os.symlink("inner", os.path.join(tmpdir, "link"))
+            with open(os.path.join(tmpdir, "file"), "w"):
+                pass
+            self.assertTrue(module.is_trusted_directory(tmpdir))
+            self.assertTrue(module.is_trusted_directory(inner))
+            self.assertTrue(module.is_trusted_directory(os.path.join(tmpdir, "link")))
+            # The name to use is the one without the link.
+            self.assertEqual(module.trusted_directory(os.path.join(tmpdir, "link", ".")), inner)
+            self.assertIsNone(module.trusted_directory(os.path.join(tmpdir, "file")))
+            self.assertFalse(module.is_trusted_directory(os.path.join(tmpdir, "file")))
+            self.assertFalse(module.is_trusted_directory(os.path.join(tmpdir, "missing")))
+            try:
+                # Others could rename what is in it,
+                for mode in (0o777, 0o770, 0o702):
+                    os.chmod(inner, mode)
+                    self.assertFalse(module.is_trusted_directory(inner))
+                # unless it has the sticky bit, like /tmp,
+                os.chmod(inner, 0o1777)
+                self.assertTrue(module.is_trusted_directory(inner))
+                # and they could rename a directory in such a directory.
+                os.chmod(inner, 0o700)
+                os.chmod(tmpdir, 0o777)
+                self.assertFalse(module.is_trusted_directory(inner))
+                os.chmod(tmpdir, 0o1777)
+                self.assertTrue(module.is_trusted_directory(inner))
+            finally:
+                os.chmod(tmpdir, 0o700)
+                os.chmod(inner, 0o700)
+
+    def test_build_directory_alias(self):
+        "Verify that a build directory is created, used and removed where the check was made"
+        old_tempdir = tempfile.tempdir
+        with tempfile.TemporaryDirectory() as tmpdir:
+            tmpdir = os.path.realpath(tmpdir)
+            if not module.is_trusted_directory(tmpdir):
+                self.skipTest("the directory for temporary files is not trusted itself")
+            real = os.path.join(tmpdir, "real")
+            other = os.path.join(tmpdir, "other")
+            shared = os.path.join(tmpdir, "shared")
+            alias = os.path.join(shared, "alias")
+            for name in (real, other, shared):
+                os.mkdir(name, 0o700)
+            # The directory for temporary files is named by a link that
+            # others can replace, and leads to a directory that is safe.
+            os.chmod(shared, 0o777)
+            os.symlink("../real", alias)
+            self.assertTrue(module.is_trusted_directory(alias))
+            tempfile.tempdir = alias
+            try:
+                with module.build_directory() as builddir:
+                    names = os.listdir(real)
+                    self.assertEqual(len(names), 1)
+                    builddir.write("file", "text\n")
+                    os.mkdir(os.path.join(real, names[0], "subdir"))
+                    os.symlink(other, os.path.join(real, names[0], "subdir", "link"))
+                    # Now the link leads to a directory of the same name.
+                    os.mkdir(os.path.join(other, names[0]))
+                    with open(os.path.join(other, names[0], "kept"), "w"):
+                        pass
+                    os.unlink(alias)
+                    os.symlink("../other", alias)
+                    self.assertEqual(builddir.read("file"), b"text\n")
+            finally:
+                tempfile.tempdir = old_tempdir
+            self.assertEqual(os.listdir(real), [])
+            self.assertEqual(os.listdir(os.path.join(other, names[0])), ["kept"])
+
+            # A link that is put in place of the directory later on
+            os.rmdir(real)
+            os.symlink("other", real)
+            self.assertTrue(module.is_trusted_directory(real))
+            self.assertEqual(module.trusted_directory(real), other)
+
+    def test_build_directory_parent(self):
+        "Verify that a build directory only needs what it takes to create a directory"
+        old_tempdir = tempfile.tempdir
+        with tempfile.TemporaryDirectory() as tmpdir:
+            tmpdir = os.path.realpath(tmpdir)
+            if not module.is_trusted_directory(tmpdir):
+                self.skipTest("the directory for temporary files is not trusted itself")
+            tempfile.tempdir = tmpdir
+            try:
+                # The caller may not list the directory; a directory
+                # created in it has S_ISGID as well.
+                for mode in (0o300, 0o2700, 0o2300):
+                    os.chmod(tmpdir, mode)
+                    with module.build_directory() as builddir:
+                        builddir.write("file", "text\n")
+                        self.assertEqual(builddir.read("file"), b"text\n")
+                        st = os.fstat(builddir.fd)
+                        self.assertEqual(stat.S_IMODE(st.st_mode) & ~stat.S_ISGID, 0o700)
+                    os.chmod(tmpdir, 0o700)
+                    self.assertEqual(os.listdir(tmpdir), [])
+            finally:
+                tempfile.tempdir = old_tempdir
+                os.chmod(tmpdir, 0o700)
+
+    def test_build_directory(self):
+        "Verify that a build neither uses a shell nor creates anything else where its output goes"
+        source = os.path.abspath("module_compile_test.te")
+        with open(source) as fd:
+            text = fd.read()
+        cwd = os.getcwd()
+        old_tempdir = tempfile.tempdir
+        with tempfile.TemporaryDirectory() as tmpdir:
+            # A shell would take this name apart, and run a command.
+            workdir = os.path.join(tmpdir, "a b $(touch ran) `touch ran` ; touch ran")
+            os.mkdir(workdir, 0o777)
+            os.chmod(workdir, 0o777)
+            record = os.path.join(tmpdir, "record")
+            checkmodule = os.path.join(tmpdir, "checkmodule")
+            with open(checkmodule, "w") as fd:
+                # What is there while the module compiler runs, and where;
+                # then the compiler that a build uses otherwise
+                fd.write("#!/bin/sh\npwd -P >> '%s'\nls -A '%s' >> '%s'\nexec '%s' \"$@\"\n"
+                         % (record, workdir, record, module.ModuleCompiler().checkmodule))
+            os.chmod(checkmodule, 0o755)
+            os.chdir(workdir)
+            try:
+                # Others can write to the current directory, and it is
+                # where temporary files are to go as well.
+                tempfile.tempdir = workdir
+                shutil.copyfile(source, "module_compile_test.te")
+                expected = ["module_compile_test.pp", "module_compile_test.te"]
+
+                mc = module.ModuleCompiler()
+                mc.checkmodule = checkmodule
+                mc.create_module_package("module_compile_test.te", refpolicy=False)
+                self.assertEqual(sorted(os.listdir(".")), expected)
+                os.unlink("module_compile_test.pp")
+                mc.create_module_package("module_compile_test.te", refpolicy=False, source=text)
+                self.assertEqual(sorted(os.listdir(".")), expected)
+                self.assertGreater(os.stat("module_compile_test.pp").st_size, 0)
+                os.unlink("module_compile_test.pp")
+                mc.create_module_package("module_compile_test.te", refpolicy=True)
+                self.assertEqual(sorted(os.listdir(".")), expected)
+                self.assertGreater(os.stat("module_compile_test.pp").st_size, 0)
+            finally:
+                tempfile.tempdir = old_tempdir
+                os.chdir(cwd)
+
+            self.assertEqual(sorted(os.listdir(tmpdir)),
+                             sorted(["checkmodule", "record", os.path.basename(workdir)]))
+            with open(record) as fd:
+                lines = fd.read().splitlines()
+            # Two builds, each in a directory of its own that is not in
+            # the current directory, with nothing new there meanwhile
+            self.assertEqual(len(lines), 4)
+            self.assertEqual(lines[1::2], ["module_compile_test.te"] * 2)
+            self.assertNotEqual(lines[0], lines[2])
+            for builddir in lines[0::2]:
+                self.assertFalse(os.path.exists(builddir))
+                self.assertNotEqual(os.path.dirname(builddir), os.path.realpath(workdir))
+                self.assertTrue(module.is_trusted_directory(os.path.dirname(builddir)))
diff --git a/python/sepolicy/sepolicy/interface.py b/python/sepolicy/sepolicy/interface.py
index 43f86443f2c8..9553876ac1a1 100644
--- a/python/sepolicy/sepolicy/interface.py
+++ b/python/sepolicy/sepolicy/interface.py
@@ -210,30 +210,27 @@ def interface_compile_test(interface, path="/usr/share/selinux/devel/policy.xml"
     exclude_interfaces = ["userdom", "kernel", "corenet", "files", "dev"]
     exclude_interface_type = ["template"]
 
-    try:
-        from commands import getstatusoutput
-    except ImportError:
-        from subprocess import getstatusoutput
-    import os
-    policy_files = {'pp': "compiletest.pp", 'te': "compiletest.te", 'fc': "compiletest.fc", 'if': "compiletest.if"}
+    import subprocess
+    from sepolgen import module
     idict = get_interface_dict(path)
 
     if not (interface.split("_")[0] in exclude_interfaces or idict[interface][2] in exclude_interface_type):
         print(_("Compiling %s interface") % interface)
         try:
-            fd = open(policy_files['te'], "w")
-            fd.write(generate_compile_te(interface, idict))
-            fd.close()
-            rc, output = getstatusoutput("make -f /usr/share/selinux/devel/Makefile %s" % policy_files['pp'])
-            if rc != 0:
-                sys.stderr.write(output)
+            # The makefile expands the interface file of every module in
+            # the directory it runs in with m4, which can run commands, so
+            # do not run it in the current directory.
+            with module.build_directory() as builddir:
+                builddir.write("compiletest.te", generate_compile_te(interface, idict))
+                proc = subprocess.run(["make", "-f", "/usr/share/selinux/devel/Makefile", "compiletest.pp"],
+                                      cwd=builddir.cwd, stdout=subprocess.PIPE,
+                                      stderr=subprocess.STDOUT, universal_newlines=True)
+            if proc.returncode != 0:
+                sys.stderr.write(proc.stdout)
                 sys.stderr.write(_("\nCompile test for %s failed.\n") % interface)
 
         except EnvironmentError as e:
             sys.stderr.write(_("\nCompile test for %s has not run. %s\n") % (interface, e))
-        for v in policy_files.values():
-            if os.path.exists(v):
-                os.remove(v)
 
     else:
         sys.stderr.write(_("\nCompiling of %s interface is not supported.") % interface)
-- 
2.56.1

