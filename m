Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492059;
	b=OkHavC1kGKeL1b0mfvgBC2iYNW+yGq9bb/7P3yo7O6GayAxZcaWPxIPOZL5YZ3gvqV0u
	 eYO27kowRzyE8BMa4HhH5klG6HtGoS/HMst8HjlxG2MfbnkH/b+ddqh0Ezd1TNkh5a2yf
	 Vvzx7H1IMMCzgV5Ree3CVJbZ01sd7WitH1/Ko9F6h+B6JNEkOOnQ0svmhulPBnns5dgmT
	 jQXWeFOfVA9PwRKYh+PyAapqvLSM7WbSsY+7uo7mnlqWX2DB7JVqu/xnBKGoTracIoZuP
	 FuTR7+uKURF68KiL36gthrhLIWwXTWFoIpugiJ3tZe7cx/05bYCa6589BgmSaw2JqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tpLQo/hTaKEVqmRwpowiqRZUExhO5sRCe9RpXUiU5L4=;
	b=sHCzYzW1PHuBkoHbfY50Mj7NmDNx1rhL9dDMUuJcvBgdhyafnCtoEgyZ6q3Jos6Qls3R
	 uZ0Pogi23JhjPTtk2vwL9qHx8RTD7BguWBWq53QyqQ3MR6rVoFIkzS6BAp1K4xjrm6iIJ
	 ioltWV+dDeRZW10LZsVqeuXSV6kiWeoLUkEnVs8AgEqwtfBb2ulBQi74k1a7Xk5ZOReCx
	 07H0ILR6NbIZ/Fz+DKXd4hghPZUXOvIE/NOOrfTZmUda2JDwScPwi9vab0a4uW4T2AQzf
	 7vx4YD6pxsItaBZEVmUS4K2Rr1YqZNEle3dlo5/6/YPgmhk8IO9i51TKISvheSqBuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0ZN/oH5z";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE805606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE805606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZN/oH5z
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95302c86c24so715199485a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492058; x=1799096858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpLQo/hTaKEVqmRwpowiqRZUExhO5sRCe9RpXUiU5L4=;
        b=0ZN/oH5zu9SPxyAqVL//gjMhZ4DAGIUetzDnH/Tmd7hJq1PAmmeMS489O15zA/3ss9
         L91eD5hERZVuucrUXiNGz6w4Q1F+CM5/kqlvKnZ6cMwirzMS7faA40y0QLkKHGo0t5ZA
         tnAjqEfkWadEvZPIHhVzGyurr/tyIX5tTk63S65boB9EY3cZCHCkQ3WXM4SmdkglK2D/
         gMMEMvQzMcN3VjcMvbtcbA7u8Ez2TfSsKhPThQgY4NPKkAkAqCSjayOiF9RibfUq1H5U
         XIqzcklnya7HeihPzRLzG8YZefE8ZLCtlD9Q07hPgntySFA9QGzIhtVKxGvE4w3WUSJh
         OpoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492058; x=1799096858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpLQo/hTaKEVqmRwpowiqRZUExhO5sRCe9RpXUiU5L4=;
        b=tGbpTxvuOJF4JrHoTkM2NHvKpPVc5qyq12dk86ofJU4VorJwsMOU3LyLFmjiXW+gAN
         2qU493EdIB1bswhrOPPvLNLgVHKWW9l6ngRGh4KNdcauyyGi+aAwJm/Vwls/V+v7ULLF
         gR1LXhoYQl2Yck7wzfSsCnniLqngtyIwEF21TrYCjdd6970BN+zx66/bQSnsesILNIPr
         Vl/uLKjSOJP134C27766iAXEA3SfV3OhNd9Qd3TnSEqrzIwYkM0hnQPIIUUW/vfZRQq0
         QENU+gKkM5gt+nNrDK7COzmEzLddEGKzlzXhvF2RQfZsLJdRtD+6NEXUv/uptpCHM8Tm
         1S6A==
X-Gm-Message-State: AB4q+uEkdnyek1cBd7UsXZtYWlMwOgn81mYuV1w8OFzzG7INoDq77dG5
	ec5eUkxSSjwHIgq/I73X/WuurPIddNu06jn6fDVQJ8xx2CY3uJpXljSCryA+bYnt
X-Gm-Gg: AZFdTZdrMoPwew4VFrbudwNLH0zKVW06ioCefDDbwn4gEFpRSXBFyK21PqxVZyfxqhG
	8abW4IX+XvmvQyuT0oaD5nTT7c+owxd3y/mnC9p5E8Hfkt0L7cmjMMhe91x2ZU7tRDO3nMORx1i
	wgYGOuExQfODBJ5yedd/Zd7dJb6eK1mRf8SwBp6sEm1D0nb5jPzAjUFdeREHHSbJz38XElbzR36
	mfnnuR/lCTkvYDcaLjYlUZd+Lx0YSbdWrskktUKqOw4WIBoSaHg/5wsEiWKQmn+jTSd9lZ9bmNV
	4whJhMUORkWbTVmvslCSaWe3OFjbahPDcHRbADH+OxhUBeb6C8yPSj8Ii4nu6GiNVBjJabIMZE3
	D1mk77fpHh7YnvHU2YiSpz1xsL7viagqu3hRJlfw6rzdVd4RL+/H7k3mNgNiZRAPD3OGLXIqirU
	XLt1/7UqbesCF1DhkAVCHTYVjFtdBHVknHfXv0Q4TGU/Bbdv6i82kNsdLvelRbLbCHY1kmUbPFE
	nkc9x2K05TjrZ6d51QeI6de79xeI/ayrBfDNmglSswM/hXBbIb0jQ1WxWIU/hwaJYvU3bNffSkR
	5+7fXQ6S/CAmKCD5CviTgICV7FCRDrsa1nQ8eoCQL7VzvcioGhxV5TdjZ32Wvi/xsfWXft38j8t
	JTffa2Wqy+7Nhsfnol/ZBXs+1KBke0ilxZc720p6WlgzOzOkIo6J4RC9ck/vdKD5ptAkir0d6wG
	bDxQwHgMEnl/H1lge2swVN1YwMmFlghq6Rrna2C5sKvWHq4qY01Ykad2veq9eSa2ighdGy
X-Received: by 2002:a05:620a:1a1c:b0:94c:94f1:8425 with SMTP id af79cd13be357-9562c9bdbb7mr4016169785a.55.1798492058025;
        Mon, 28 Dec 2026 13:07:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 048/423] sandbox: do not return from a finally block
Date: Mon, 28 Dec 2026 15:59:59 -0500
Message-ID: <20261228210648.3758819-48-stephen.smalley.work@gmail.com>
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

Python 3.14 and later warn about a return statement in a finally block
(PEP 765).  sandbox is a script that is compiled on every run, so each
run prints

    sandbox:656: SyntaxWarning: 'return' in a 'finally' block

Sandbox.__execute() has such a return since commit 12812c90c069
("sandbox: retain the edited copy when saving fails"), to exit with
status 1 when the directories of the sandbox are kept because a changed
file could not be saved.

A return there also drops an exception that is on its way, which is
what the warning is about.  Keep what sandbox does, but spell it out:
put the command and the cleanup into two functions, run the cleanup
after the command has returned or has raised an exception, and return
its status in place of the result or of the exception if the
directories are kept.

Add a test that compiles sandbox with warnings as errors.

Fixes: 12812c90c069 ("sandbox: retain the edited copy when saving fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox         | 19 +++++++++++++++++--
 sandbox/test_sandbox.py |  9 +++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 7ba25a0d3a2a..5c256b2d234b 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -856,7 +856,9 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
         settings = None
         ended = False
         running = False
-        try:
+
+        def run():
+            nonlocal settings, ended, running
             cmds = [SEUNSHARE, "-Z", self.__execcon]
             if self.__options.usecaps:
                 cmds.append('-C')
@@ -923,7 +925,9 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
             rc = os.waitpid(pid, 0)
             return os.WEXITSTATUS(rc[1])
 
-        finally:
+        def finish():
+            """Save the files that the command has changed and remove the
+            directories of the sandbox. Returns 1 if they are kept."""
             if running:
                 # Its program may still use the files and the terminal.
                 sys.stderr.write(_("The sandbox may still be running: its directories are kept\n"))
@@ -969,6 +973,17 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     self.shred(self.__topdir)
                 shutil.rmtree(self.__topdir)
 
+        # The directories are also dealt with when the command was interrupted
+        # or could not be run. If they are kept, sandbox exits with the status
+        # for that, whatever else has happened.
+        try:
+            rc = run()
+        except BaseException:
+            if finish():
+                return 1
+            raise
+        return finish() or rc
+
     def shred(self, path):
         for root, dirs, files, dirfd in os.fwalk(path, follow_symlinks=False):
             for f in files:
diff --git a/sandbox/test_sandbox.py b/sandbox/test_sandbox.py
index 5a3d892b3bf8..f8f0014189b5 100644
--- a/sandbox/test_sandbox.py
+++ b/sandbox/test_sandbox.py
@@ -8,6 +8,7 @@ import shutil
 import sys
 import time
 import types
+import warnings
 from tempfile import mkdtemp
 from subprocess import Popen, PIPE
 
@@ -30,6 +31,14 @@ class SandboxTests(unittest.TestCase):
         self.assertTrue(status == 0,
                         '"Sandbox should have succeeded for this test %r' % err)
 
+    def test_no_warnings(self):
+        "Verify that Python compiles sandbox without a warning"
+        with open('sandbox') as fd:
+            source = fd.read()
+        with warnings.catch_warnings():
+            warnings.simplefilter("error")
+            compile(source, 'sandbox', 'exec')
+
     def test_simple_success(self):
         "Verify that we can read file descriptors handed to sandbox"
         p1 = Popen(['cat', '/etc/passwd'], stdout=PIPE)
-- 
2.56.1

