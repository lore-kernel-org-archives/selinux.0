Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660244;
	b=nrAAwr3tKP4T5/k+Wbs0yRAwx0t9/6abnSVSHSSqE0Vc3KAR8hnYESY8dg5tRgZBX8D9
	 QCIbiOtyPuPjFInRHUddvKGag7NomgrNi1oDNK05r08YWqdIB6uLRHxhKW2ptQTZwe2TC
	 KWUr5IbX2TJ/lSqcV8oASAr/DW20iAKeX9Q4jCH53V/yFiwUvNHC+/fczbYkCSq4sjA75
	 Jsf/jvTaDaPDmTcAFTOKs2G4n+IlZbkGZIYhogcfb3TEj7kDWD8KTPYKdgK3PqMt+CM5S
	 KDrFBvpck2VRnb7GiFKvhjF+sRoGbmc8FCVUWh7KrpKMLQZSUYPEo7/xun9nw7i2bFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UcF533B8tNxEfqKwWmNVWAMNUAqYE2eIUPR/n4MRlMg=;
	b=ni8seKETKmRrEJyNDglChyTBjylrV5hrUx/9kzOUOPLdPznxYPqxpHlfoFWhXX3Hr2ZN
	 Yp3GWNSE+CEvfeE9+mpJlyZPcl+/VzVegu55guP1SfaD2iZYQbMEWqZ/Nsd8t0/C4IFI6
	 1xIUZt+cmnfBBBSz9s5E1sYKNQmEHmOvDxMRfGnozQwH3H4BwvqT0CzfkmABN3mc5VS5y
	 MWxPCNP3BlLvX4vjQ2v4lNFjmXWvw0TKYVshoFPZdR57kVy/iEID23omkC82ceNM3sPES
	 6CCtKpyn+YsUulhN1mMN5Cs4eTJ4vTPOylqNqwpioMbgLng0ibUWQmUjkdHwgZhaujQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=St4TN653;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A1B606A686
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A1B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=St4TN653
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9265d3719feso60912446d6.3
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660243; x=1799265043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcF533B8tNxEfqKwWmNVWAMNUAqYE2eIUPR/n4MRlMg=;
        b=St4TN653eqMBIaJab/Lwp0cPrU9mdSUtARbrG455o/FPTX4GVZmfi/4FvLh1eYRP0h
         ZXDZALIUf852DeUPEpA6FKQhvJ2ntoJ+7KkgE1R4qFqLTPmZrDaIafRovZHrexknPq0T
         2SAL9RUvd1J3makKDoj8hJr36WNTbFJ+LQJYrDXF79HMXk5AokAky5d2jmR2xgzt/h65
         LZgA1jiFL97+bQ0gLk6iPfpnWMCmKxryrQBWIoRQ+EpjqR9xENSDgo1Q2AjGs8WB6LNk
         vHXA3RNaPK76s98cO3TsQ4lU+HNp1njDysnm1ZZrR/tuBQoQFSUAkyGi2vEdv/4ZiUrl
         /I/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660243; x=1799265043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UcF533B8tNxEfqKwWmNVWAMNUAqYE2eIUPR/n4MRlMg=;
        b=1AeUQZun/YvqtaS7h6PJ/HLFA+w7Z851UDypwbZoKfciM4igBeMJKY0qDM/zqJYQgY
         gCh302+uMH4WoAVtVJWq5GAyzujXU4ihfb31oQAQAUUyALzc5HL51YTZAjLaxQNHuHQX
         dPt7iFR8/o5kgyqM4uUt5W9xZsUYBSZcu3c41g5daqoHNVnVN1b7N+bJR7r2AjVhpaNc
         E1aNyxC6Q1ybRhcQAt+C8GMfHTjn457ZTf/3uIjCvmgbUiGfRAUf4oWNgoGQRgIxMM9R
         69aaYEPAL5kbtNNGh3CSW7Ck/GXiNNaw5IAVPjWb1cWkL8NKhd7ED66vjKESXG089M14
         1plQ==
X-Gm-Message-State: AB4q+uEOrZBxKk7JlJdB3Bh6C/QTcSkENE5y0RUMy+G8uwPS8teiN3Z4
	KgIJ+dr3tahTD3HXJmMlmMOxUkITBN1OzRL0BUpqXriKXnCMD6JGaW1+7cEUBeJH
X-Gm-Gg: AZFdTZf0lsWfPonwAimMS9UC/SwqESAyfgIzUCunOmifkd1dCMYYryXgHT5ZA3xhbAd
	+L5JG6GyIf7VDgNXAMB8aGaWN+Cd2/a+7LVadr4jcJcWqFnyOvS0HTAI5Vq1uXJJEL8O4+Eyup7
	RfneuTWPZDo/o3nq0+U3wV5bqGtI0ylm53JyOS45J9vSQ/WF+5F3Z25SL8xwozAh5+U5+cgjxRE
	CzCvMrqgYttLza78e/S3U/QztPXrqxCuVSEUVcKDbk540X6LVVzlxLci54zz07mExt+x5a2YaqC
	ogiQB126VDEERrphJyCFMLjdv6lBl413nk/6EdKR4p7IhsW4Y3/gmwqzOeonD/+H5qN3ZKez0MH
	ztcNizhpO3WsfH5+7MG8nFeUfLNqFrFErob0smh25QcBkU+IA5m5T49MCEcNFkSQGrNDxXLw9o0
	tyQxaAcwPU2T99bZVMmSYX3vMArVdZjcNKJX0S84XCtZghdM41PaHnix/xMpbzS6t52N8UxzwKv
	HCYEMV1P05gG0Gk5PAKx7mvEFnqqGcI0KQAcAgrDsiCvApDtxR+NC87rh5iWEkdkyyV32gaeXjQ
	Ff/zipkVhnhZjTIwuVMgi9KzOc2DC5PZSrZv8/kJJH7K8JK+VPEDt0MgFaYz+iAkZKf56sZuUnt
	iIXtBK9Llx1C2KhJyaug5D90RTOxLrSBnk2sm/TgmZ9MPoN1ic4Dr8A6eB1Eqy4FPPGBydUGrq/
	0QplAykliIdILuUa+WwtisXTzzvPoKkx+xvisGmCON1PWo9sJeshFu/Vtfm8+bLE0PNTP9
X-Received: by 2002:ad4:5763:0:b0:921:d702:f4cc with SMTP id 6a1803df08f44-9249fd1fefamr476593756d6.42.1798660242924;
        Wed, 30 Dec 2026 11:50:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 36/37] semanage: import: move no file context rule past one that cannot be read
Date: Wed, 30 Dec 2026 14:48:06 -0500
Message-ID: <20261230194807.4107545-37-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

When a failed import puts a deleted file context rule back, the rules
behind its place are removed and added again behind it.  The rules
are told from the lines that semanage export writes for them, and a
line that cannot be taken apart was left out as if it were no rule.
That is so for a rule with a double quote in its expression: the
expression is written in single quotes, and the double quote in it is
taken for the beginning of a quoted argument.  It is also so for an
expression that begins with "-", which is taken for an option.

The rules behind such a rule were then moved, and it was not.  With
the local rules

    /prior          test_t
    /srv/.*         var_t
    /srv/[a"]+      shadow_t

an import that deletes /prior and then fails left

    /srv/[a"]+      shadow_t
    /prior          test_t
    /srv/.*         var_t

and /srv/a, which the import has nothing to do with, was labeled
var_t from then on, with no message.

Keep such a rule among the others with the place that it has.  It
cannot be removed and added again, so if it is behind the place of a
rule to put back, nothing is moved: the deleted rules are added as
the last ones, and the import says that they are not in their places,
as it does when a rule that is there cannot be added again.  If it is
before that place, the rules behind are moved as before.

The lines that are taken apart here are those of the store and not
those of the import, so what the parser writes about one that it
refuses, its usage and "unrecognized arguments", is no longer shown.

Fixes: 2369eca24332 ("semanage: import: put a deleted file context rule back where it was")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 | 21 +++++++++++--
 python/semanage/test-import-deletions.py | 40 ++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 3 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index e6b3f1766595..be95e0585f95 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -995,7 +995,10 @@ def recordKey(parser, line):
     # The record that a line of semanage export sets
     try:
         argv = mkargv(line)
-        cmd = parser.parse_args(argv)
+        # It is a line of the store, not one of the import: what the
+        # parser has to say about it is not for the user.
+        with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
+            cmd = parser.parse_args(argv)
         key = [argv[0]] + [str(getattr(cmd, name)) for name in recordNames[argv[0]]]
     except (SystemExit, ValueError, KeyError, IndexError):
         # not a line to take apart: it is only like itself
@@ -1024,11 +1027,18 @@ def fcontextOrder(parser, before, current, missing):
     # Returns the lines of the rules to remove, the lines to add in their
     # order, and the lines of the rules that have no place.
     #
+    # A rule whose line cannot be taken apart, as one with a double quote
+    # in its expression or with an expression that begins with "-", has
+    # its place like the others, but it cannot be removed and added
+    # again. Nothing is moved past it: None is returned if it is behind
+    # the place of a rule to add.
+    #
     # An import can delete every local rule of a large set, and this is
     # done under the transaction lock: each list is gone through once.
     def rules(lines):
         keys = [(recordKey(parser, l), l) for l in lines]
-        return [(k, l) for k, l in keys if k[0] == "fcontext" and k[-1] is False]
+        return [(k, l) for k, l in keys
+                if (k[0] == "fcontext" and k[-1] is False) or (len(k) == 1 and l.split()[:1] == ["fcontext"])]
 
     have = rules(current)
     old = rules(before)
@@ -1061,6 +1071,8 @@ def fcontextOrder(parser, before, current, missing):
     kept = 0
     while kept < len(have) and not ahead[kept]:
         kept += 1
+    if any(len(k) == 1 for k, l in have[kept:]):
+        return None
     add = []
     for i in range(kept, len(have)):
         add += ahead[i]
@@ -1124,7 +1136,10 @@ def restoreDeleted(trans, args, kinds, before, removed):
             # First the file context rules, with the ones that have to
             # move for them. A rule that is there is not given up for the
             # order: if it cannot be added again, nothing is moved.
-            remove, add, noplace = fcontextOrder(parser, before, current, lines) if ordered else ([], [], [])
+            order = fcontextOrder(parser, before, current, lines) if ordered else ([], [], [])
+            if order is None:
+                lost = True
+            remove, add, noplace = order or ([], [], [])
             try:
                 for l in remove:
                     cmd = parser.parse_args(mkargv(l))
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index c1fdc8a414b3..8acb4e0fb1e9 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -426,6 +426,46 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertIn("'/svc/item.*'", told)
         self.assertNotIn("could not be restored", stderr)
 
+    def test_restoring_moves_nothing_past_a_rule_that_cannot_be_read(self):
+        # The line that semanage export writes for a rule whose expression
+        # begins with "-" cannot be taken apart: the expression is taken
+        # for an option. So the rule cannot be removed and added again.
+        # It is not left out when a deleted rule is put back: the rules
+        # behind it stay behind it, and nothing is said about its line.
+        records = seobject.fcontextRecords()
+        with mock.patch.object(sys, "stdout", io.StringIO()):
+            records.add("/prior", "test_t", "a", "s0", "system_u")
+            records.add("/srv/.*", "test_t", "a", "s0", "system_u")
+            records.add("-?/srv/a+", "test_data_t", "a", "s0", "system_u")
+            records.add("/later", "test_t", "a", "s0", "system_u")
+        specs = ["/prior", "/srv/.*", "-?/srv/a+", "/later"]
+        self.assertEqual(self.specs(), specs)
+        self.assertEqual(self.label("/srv/a"), "test_data_t")
+        line = [l for l in command.customizations(types.SimpleNamespace(noreload=True)) if "-?" in l]
+        self.assertEqual(len(line), 1)
+        self.assertEqual(command.recordKey(command.createCommandParser(importing=True), line[0]), (line[0],))
+
+        # The deleted rule came before it: it is added as the last rule,
+        # and the import says that it is not where it was.
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a /prior\nfcontext -a -t nosuch_t /bad\n")
+        self.assertEqual((commits, code), (2, 1))
+        self.assertIn("cannot be put back in their places", stderr)
+        self.assertNotIn("could not be restored", stderr)
+        self.assertNotIn("unrecognized arguments", stderr)
+        self.assertEqual(self.specs(), specs[1:] + ["/prior"])
+        self.assertEqual(self.label("/srv/a"), "test_data_t")
+        self.assertEqual(self.label("/prior"), "test_t")
+
+        # The deleted rule came behind it: only what is behind that
+        # place is moved, and nothing is said.
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a /later\nfcontext -a -t nosuch_t /bad\n")
+        self.assertEqual((commits, code), (2, 1))
+        self.assertNotIn("cannot be put back", stderr)
+        self.assertEqual(self.specs(), specs[1:] + ["/prior"])
+        self.assertEqual(self.label("/srv/a"), "test_data_t")
+
     def test_order_of_restored_file_contexts(self):
         def rule(path, setype="test_t"):
             return "fcontext -a -f a -t %s -s system_u '%s'" % (setype, path)
-- 
2.56.1

