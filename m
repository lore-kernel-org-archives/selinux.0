Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660244;
	b=mMYcER2J3jvxz0lZLEs3oiW2o5E0ehlBKcOzyv5X0D6SRgZsqwC6rOVB3XKX9CXmsbAg
	 QobCMgCtKsOE2j0j2D74sGp9QYpYLL0HkuW3Pdzu5uabr9xsEX77PhBam75ZYCwQIW1YD
	 zM4BAaUfiMKVOMH/Y1AnfC5oF5VfOhyxBoJR1lYRQiZzIJnsZN7mC0JSrBImjvbyHIiwF
	 HyufPmYsaiO0qtdQ/DrwLq9iWK2LzRcMlvaf4dfxYHGWiVarNZq9YDI8Dv2+9OrLRiDlv
	 4WBimFAKzAY11pQvcYW7hZLy6Oz9ydq1vRTXhZY3ySCSioF3KniA13zhedWZGxAKvBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PwktppD8uspY2d8M2OB/Kpcfo1G4H5yD8jZxu8ufaFA=;
	b=hLm9+Ts3+nTN5pWYc5QzEYlK08XUo6Wwwlo6o3YoLXhPEnf1/Wwq/vW1Cf4e49I/muiB
	 HupRRTPXEbsKQSz6lj8VwuTUc0iSeeIuLhJKKJcLHYOfwmkrubC4699e2qkSHkNOSbugu
	 UQvFkFd7BLPPJ344A5101/LYOoHruXQG74XuAomHbBjqfncpD8Zx8jg6XjNCfKMof9bh9
	 6DoIB5GSjq3hnxgxRb5LQVnwkylSQIp7QreLnWCqoZrJGY5Sc3vJtH4cjsP8jciDFmZLE
	 1gIAvObXPf/Pw+oN4hVoqQJ+zrDItrURURS6MxUQJLN/z04xx3NwivbRn24eg8g3e0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLjZl1Hb;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AE9606A68A
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AE9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLjZl1Hb
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-926505c05cbso60948746d6.3
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660243; x=1799265043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwktppD8uspY2d8M2OB/Kpcfo1G4H5yD8jZxu8ufaFA=;
        b=LLjZl1HbHvYIWyQbsX7KyyGx/gYja3v6/8Y+HTIWtomqSdgzo3u4Jblp73sQ2zIbGm
         9fFhk0DsESO30zlZAjWVrehrqvDVDVzJse674yVgvqJb4fMGdji9LJmaucj7CFR5W5x2
         h9W+0qbdneH7G1SyUDFslKJkJ+PL/sk08eiXaoJfhPH7pYFaYywi10GwDTQ5lb7vfwJ4
         auQqCQuwCfS0Ai/2LqSgPPcHO8TwOISKqoGfnrKVfDRvtYUuOXh3pSJY7HWTIiwqOQ2j
         LKVnVcLV6bW2gpTaSWaVUraFTA4XMLISEqCzskDowo63mxXv751Vktqj5gBguG0/FgXn
         tDkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660243; x=1799265043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PwktppD8uspY2d8M2OB/Kpcfo1G4H5yD8jZxu8ufaFA=;
        b=Sp00CcNyblc9rwyBPsYl7+uq8cPi+WRnN1usYB7prQO/HdSQe0c3SH8WspW3Cxc8ht
         zhNdYoKi3n+5H7xc+RYfT0IKl54kKkyeHRNvEzCK/z4iPyLQe6eh+Qfwpwgmf+adQcU6
         Qhv1AdP3OP8DvqkxgNXaUiP89npE1FK9xxraYvkH8EkBRTHBKyukjB1aWMZDcWNWm0R3
         ndAFlknhIHJZGdLdfLnXrov9zAIjZo7LflQ4HMyyAe8/fFeIHROcaZr6KLFw9kH1JCaA
         YD8FLXO65nKwAjKLfW6x8UU4o2sHh1a5PNAvPaAjn38tkCCL3N1CZlfSYw4F3R73EwD+
         fqpg==
X-Gm-Message-State: AB4q+uEas+OsSzSCpzr9cKINAXbCpuIHIp18vygzBSimMvbSpkon7ran
	TqY17Dvefn1Q9G85QtmSSfbZt5sF1ZfRyDd5mj7iRBZR7KDrmIj4zbhLXd8JM6f3
X-Gm-Gg: AZFdTZdXBuRZFO5A6d2ynZvY1VZWHlHSCciOJkBGrCdjJtu+PEvVYYmb1BTJn7ode31
	aqtuLyE5eqN7Fli2EVLh4CPBF+cgWaeAiU9cbm9JkVzPkA/4V52FYYWVVMDmg48qz89wrwr0lU/
	eAOoffkVQbF9CnHn02VR22tQwl6f1MvtBt9q1u9NeMhokpQhbUcxs0Yavapf9kzazP3y5LObfrt
	lyGQnkxnk+kMgL0FmNprYYYRBherHxlXwgTgPaqryq1HFIOcvf2VjnKZ4YuV3CLmm3n228YN2g0
	losZYUeTCYqW4vPWWHtqiAlPeRXasMneGdbThFn9mes77wETyrHW8X4bSGst+H4SoOom6FZaBP6
	Q8vjwLpARck1OpwjNYmme0G3H8MKndDSR6cjK2RBr2I+EQlMY8M4bhiHvLDuAGsb8p4Gaqx8QTm
	b0hqIfaMYtz9SZP2s87PdOubwvyWrrxbhMuH2Q/IC0UzvFYhv/fBb/gGqrKOKLDWHs//9RdcbXK
	MSjPexFCqbVQKXtvqqT/fvQEiwR4l5do3torASsf+EvSIWDvM3xgmi56AY12qbacZIT5MKKGRev
	Bbhp2vaP6wUH8c06gCD3Bkt5UDUm1uC4HjnVtFfTGbt2Sn41rzyuZmMRNV0vU8zLStToZ0w9ylA
	WDbvAQd3rPoqgqZUjahJEDwicUb3H+GPCUuBPMt+xU3ACl4EmO5i9Dja/8PaRj75DBfjkpj+QIC
	dtv5XqUE5UimgtRORkbTGSrs/2VTqSCEVRe6wcw4Ur6Bcem60yOhKS+MnFYChoy6BarYG3
X-Received: by 2002:a05:6214:6307:b0:926:a8ad:e578 with SMTP id 6a1803df08f44-926a8adea19mr5202016d6.41.1798660243449;
        Wed, 30 Dec 2026 11:50:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 37/37] semanage: import: read a word in single quotes as what is between them
Date: Wed, 30 Dec 2026 14:48:07 -0500
Message-ID: <20261230194807.4107545-38-stephen.smalley.work@gmail.com>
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

semanage export writes the expression of a file context rule in single
quotes.  The import splits a line at white space and looks at each
word for double quotes first, so the rule

    fcontext -a -f a -t shadow_t -r 's0' '/srv/[a"]+'

is refused with "Unterminated quote in import data": its one double
quote is taken for the beginning of an argument in double quotes.
With two of them, the single quotes stay in the expression.  And the
quotes are stripped from both ends as often as they are there, so
'/srv/c'' is read as /srv/c, which is another rule.

What semanage export writes can thus not be imported again for such
a rule.  A failed import that has deleted the rule cannot put it back
either and names it as not restored, and when it puts back another
rule that came before it, it cannot move it and adds the other rule
as the last one, see the previous commit.

A word that begins and ends with a single quote is now read as what
is between the two.  Words without quotes, arguments in double
quotes and arguments in single quotes that are more than one word are
read as before.  The only words that are read in another way are
those in single quotes that have a double quote in them, or a single
quote next to the one at either end: they were refused or read as
something else.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 | 17 +++++---
 python/semanage/test-import-deletions.py | 52 ++++++++++++++++++++++++
 2 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index be95e0585f95..0ca5b62e916e 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -817,6 +817,14 @@ def mkargv(line):
     ret = []
     i = 0
     while i < len(l):
+        # A word in single quotes is what is between them, as semanage
+        # export writes a file context expression: a quote in it is one
+        # of its characters, and begins no other argument.
+        if len(l[i]) > 1 and l[i].startswith(squote) and l[i].endswith(squote):
+            ret.append(l[i][1:-1])
+            i = i + 1
+            continue
+
         cnt = len(re.findall(dquote, l[i]))
         if cnt > 1:
             ret.append(l[i].strip(dquote))
@@ -1027,11 +1035,10 @@ def fcontextOrder(parser, before, current, missing):
     # Returns the lines of the rules to remove, the lines to add in their
     # order, and the lines of the rules that have no place.
     #
-    # A rule whose line cannot be taken apart, as one with a double quote
-    # in its expression or with an expression that begins with "-", has
-    # its place like the others, but it cannot be removed and added
-    # again. Nothing is moved past it: None is returned if it is behind
-    # the place of a rule to add.
+    # A rule whose line cannot be taken apart, as one with an expression
+    # that begins with "-", has its place like the others, but it cannot
+    # be removed and added again. Nothing is moved past it: None is
+    # returned if it is behind the place of a rule to add.
     #
     # An import can delete every local rule of a large set, and this is
     # done under the transaction lock: each list is gone through once.
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 8acb4e0fb1e9..4026e3d8cfeb 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -466,6 +466,58 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual(self.specs(), specs[1:] + ["/prior"])
         self.assertEqual(self.label("/srv/a"), "test_data_t")
 
+    def test_quotes_in_an_expression(self):
+        # semanage export writes an expression in single quotes. A quote
+        # in the expression is one of its characters: the line is read as
+        # the rule that it was written for, by an import and when a failed
+        # import puts a deleted rule back before it.
+        args = types.SimpleNamespace(noreload=True)
+        specs = ["/prior", "/srv/.*", '/srv/[a"]+', "/srv/[b']+", "/srv/c'", "'/srv/d", '/srv/"e"']
+        records = seobject.fcontextRecords()
+        with mock.patch.object(sys, "stdout", io.StringIO()):
+            records.add(specs[0], "test_t", "a", "s0", "system_u")
+            records.add(specs[1], "test_t", "a", "s0", "system_u")
+            for spec in specs[2:]:
+                records.add(spec, "test_data_t", "a", "s0", "system_u")
+        self.assertEqual(self.specs(), specs)
+        exported = command.customizations(args)
+        parser = command.createCommandParser(importing=True)
+        self.assertEqual([command.recordKey(parser, l)[1] for l in exported], specs)
+
+        def check():
+            self.assertEqual(self.specs(), specs)
+            self.assertEqual(command.customizations(args), exported)
+            self.assertEqual(self.label("/srv/a"), "test_data_t")
+            self.assertEqual(self.label('/srv/"'), "test_data_t")
+            self.assertEqual(self.label("/srv/b'"), "test_data_t")
+            self.assertEqual(self.label("/srv/x"), "test_t")
+
+        check()
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a /prior\nfcontext -a -t nosuch_t /bad\n")
+        self.assertEqual((commits, code), (2, 1))
+        self.assertNotIn("cannot be put back", stderr)
+        self.assertNotIn("could not be restored", stderr)
+        check()
+
+        # all of them are deleted, and put back
+        commits, code, stderr = self.fail_import("fcontext -D\nfcontext -a -t nosuch_t /bad\n")
+        self.assertEqual((commits, code), (2, 1))
+        self.assertNotIn("could not be restored", stderr)
+        check()
+
+        # what semanage export writes is imported
+        lines = "fcontext -D\n" + "".join(l + "\n" for l in exported)
+        self.assertEqual(self.do_import(lines, self.specs), [[], specs])
+        check()
+
+        # other arguments are read as before
+        self.assertEqual(command.mkargv("login -a -s 'test_u' -r \"s0 - s0\" -R 'a b' x"),
+                         ["login", "-a", "-s", "test_u", "-r", "s0 - s0", "-R", "a b", "x"])
+        self.assertEqual(command.mkargv("user -a -R '' -r 's0'-'s0' ' x '"),
+                         ["user", "-a", "-R", "", "-r", "s0'-'s0", " x "])
+        self.assertRaises(ValueError, command.mkargv, "fcontext -a -t test_t \"/a b")
+
     def test_order_of_restored_file_contexts(self):
         def rule(path, setype="test_t"):
             return "fcontext -a -f a -t %s -s system_u '%s'" % (setype, path)
-- 
2.56.1

