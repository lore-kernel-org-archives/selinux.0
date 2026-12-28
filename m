Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492188;
	b=BnXhRI4SS7u5YbgRITIqus7LY8LYlSMrzR/mVk/XTcIxI5tcuOGEZfcPeIC9goeZE3h2
	 IQghmxGCecRIzlgKLxjy4DWIkTHYbfJ1fLoT3qgV+YUdB8FecJOYe/tMt1aSJ+5iFSC4e
	 y+Zh1tNrUOThSB8nzCVJAoQKU+OEq8x73mWlc62O4YDa9z0qM3DAipHzmQKWMEvL3F9+N
	 7kW783eTGIhv4EZOfN7R43ZmTZD5+2PYhsUR62HcW/SUcR3u2iOBs4GkdCaZ/qYfx/MSI
	 2XVXFh2laqEMyy/PJBJq7DPoVX7gKEsxwbLYiG73Ek/r5kyJgFqZGSqsmpy8YeITt4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XRmFkO20/DUSX2J+NINfoeZG4TwzdxmwUJgqo+M05LU=;
	b=1GtLsM0KX07mu60foDTQwWEjfno1rklCUoQp6f2hTnC1lGbb+yk5q+eNC/rne5sqXMmp
	 qJI8d8ghSn3ieJNx5AxHE/BGd8mG5avJtwhrb2xAlGwa7R/TI1vt6xfYf9l6LeT48tIi1
	 ijdmWMYW64e36Y6TZ8dtx2zeVO+NIYoqG3hDSr5WoYd7Q9loNjCMclNqy3U4pxy3xBFOB
	 UX8BfSv4Pr0xZC16IY060ye6Z78MmhtxOVNMq0bSTfEqPlH9TUNzF9dYUBfG1jZuDZ90K
	 /zzW3p6LHCTyoCujTaE6wwpRjX3QAN7t3t4b6dP6rsFd4dG2QikgsYijbTb6ojS1tJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dV7r0hzt;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33FD606A6A2
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33FD606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dV7r0hzt
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95302c86c24so715327585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492187; x=1799096987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRmFkO20/DUSX2J+NINfoeZG4TwzdxmwUJgqo+M05LU=;
        b=dV7r0hztKHyJqBCpHWlegmOa2BG7rCYZiFcx6NOWtnhizUCCVwypwJGpU6I+s7rIpX
         hZxaFrly5E2Gp1ArwoWOuhVae0nfRIhbyjvjYmov7p7TJQnXkHOt1UlY0MExtrhZuT5n
         F8JatNfwGliW9kiDzhaJ4k6tSELZI7oihf41rni5KidXvJIZUDrAthJrAkbyEP+jhhtk
         K3S8iUG4R2tvQUSzCsvMNz9zHDf8Q1XRpg1GRYV+zGZsoG/O12f9EkDZUc9wMAD6DiXY
         wAGCa8oSTxAUFUnCpKY3ncZAnVeawc9ubf7VAAoTjtu8MmmhqfRujuCS80n8uRoOl6wK
         QNIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492187; x=1799096987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XRmFkO20/DUSX2J+NINfoeZG4TwzdxmwUJgqo+M05LU=;
        b=mW3AdP7xmmj39Mh6IlttMtLOCX0q4a6eQHKzby+jK6KOnmLnSlxdjTBhWprOHELm4c
         5Dl6V3VEg6Jkgpw43CCu6s/i3RCndpQZAToQBMNH+yruPZFXDTWix6Cfd1eSPLMQ4Jk7
         ssLsLBPpSD1frwaKcw1M6stU9Pi7eX4BazcZ3t+gagNsJu91zogDoYld+87K3fVSyq50
         5UyHSq7qIduTldyXiC/s2GstVgCeAxVEQ9Q591FNDXA9CVsCDrQPEhCgW26Ct/JKoBQS
         h9eAKF6ACtKsKLIfCk2btLjXbdVo412J5bJelv3z/JTdDHq2Gzle40PVNSpU1DaK0WJt
         jgUQ==
X-Gm-Message-State: AB4q+uHJfUAbBdPs+lPydIKLgYNpO40dYB0csa7nMNHljfrQIsclvAzc
	x2599Yyt/hu4Bg0PoBfZvddzl9+SZnWAQ3rBzwI1wMWo2HhuchS5lUjyeYG6/ivn
X-Gm-Gg: AZFdTZdL5dOr8aZrmMcMG/IA3ov7MZhZm0198S4cd7y9a0MRrFondIsi9KMEZltr4Vu
	RvFSpa8S+qcAOPV4OkU/mTWy8kxleS/xUx/f+n8GJAUWdYTcrPntuaNO6qHIqd4kxrvR6dgSf+1
	4oJkmZ04UApv9q6DlnTGqC7rZmaZoUHRmo2SZ51pep4JAFckWFk60v/cPXhav2iSffEVcPTK5YR
	IVzTqdNR4IcGt5s/aGXcWa1kmyYLFys/7wakC0g866QpzzuLAEYntTgb9GFl3u15K5R56t/W8Tq
	UtXvzmOTF3vort+cR1ybQos54/o0XByoqteFdd4nnlALMcdqfmoi7RnVXfRiD1b4cVyW0tAQFdM
	ZIuxiLvly3EPddRNHqRhjRaSLof0/qBsGKkFbKDOQEfIRIinvizQxS2iIzvAcJdFa0AYlbLZVOl
	KO772/a075YTsSHsOLBvdhsgn7sbwrNcjykMSyx2Ftx3iqgXXcfo4hndC6x/ceJi8g8vXRu5cNX
	y0gTM67+MzOgJ1Z0lvqR8RQIkReKyXx30fbp1/DKK1qi8M97t9fyJCPilbmYWBTz1gwnCy/cCCW
	f89Wp/tCwW+lRI0Hei6zcfZnwD48RuY/SZY18boSfQUjxnxWwKkyAjr08RgVefqn8lHLs7up5vx
	fiTeqcNNmcRzxyrRuN1s3OZhDgfCw7wGKF1GM0HKd91hzQaj79tx4oJoaUsupOQFJW6EWa/r6BB
	PB5nIA2PWLqH+lATxLB4LRVJ5g2bmuiI2EVofjOrcbxGC2UwOj4vY+/sV4MRT9WsKb3LM2
X-Received: by 2002:a05:620a:a016:b0:955:5da4:5ece with SMTP id af79cd13be357-9562c002b2emr2948205885a.27.1798492186877;
        Mon, 28 Dec 2026 13:09:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 266/423] sepolicy: gui: show a file context rule that is to be added for review
Date: Mon, 28 Dec 2026 16:03:37 -0500
Message-ID: <20261228210648.3758819-266-stephen.smalley.work@gmail.com>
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

The window that lists the pending changes looks up the name of the file
class of each queued file context rule by the letter of the class.  A
deletion is queued with the letter, but a rule that is added is queued
with the name, as the class is chosen in the dialog, so that the window
fails with

    KeyError: 'directory'

when a new rule is among the changes.

Show a class that is not a letter as it is.

Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/gui.py          |  4 +++-
 python/sepolicy/tests/test_gui_review.py | 15 +++++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index f8915368348d..03951885ecfd 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2228,7 +2228,9 @@ class SELinuxGui():
             self.update_treestore.set_value(niter, 1, (_("File path: %s")) % path)
             niter = self.update_treestore.append(iter)
             self.update_treestore.set_value(niter, 3, False)
-            self.update_treestore.set_value(niter, 1, (_("File class: %s")) % sepolicy.file_type_str[tclass])
+            # A deletion is queued with the letter of the file class, an
+            # addition with its name
+            self.update_treestore.set_value(niter, 1, (_("File class: %s")) % sepolicy.file_type_str.get(tclass, tclass))
             niter = self.update_treestore.append(iter)
             self.update_treestore.set_value(niter, 3, False)
             self.update_treestore.set_value(niter, 1, (_("SELinux file type: %s")) % setype)
diff --git a/python/sepolicy/tests/test_gui_review.py b/python/sepolicy/tests/test_gui_review.py
index 07a17f49e3cc..eda7eddb549a 100644
--- a/python/sepolicy/tests/test_gui_review.py
+++ b/python/sepolicy/tests/test_gui_review.py
@@ -115,6 +115,21 @@ class ReviewWindowTests(unittest.TestCase):
     def expected(self, *dropped):
         return sorted((change for change in CHANGES if change not in dropped), key=repr)
 
+    def test_file_class_of_addition(self):
+        """update_to_files() queues a rule with the name of the file class,
+        on_save_delete_clicked() with its letter: both are shown by name"""
+        window = gui.SELinuxGui.__new__(gui.SELinuxGui)
+        window.application = "httpd_t"
+        window.update_window = mock.Mock()
+        window.update_treestore = TreeStore()
+        window.init_cur()
+        directory = gui.sepolicy.file_type_str["d"]
+        window.cur_dict["fcontext"][("/srv/app(/.*)?", directory)] = {"action": "-a", "type": "httpd_sys_content_t"}
+        window.cur_dict["fcontext"][("/srv/old(/.*)?", "d")] = {"action": "-d", "type": "httpd_sys_content_t"}
+        window.update_gui()
+        shown = sorted(row.children[1][1] for row in window.update_treestore)
+        self.assertEqual(shown, ["File class: %s" % directory] * 2)
+
     def test_one_row_per_change(self):
         window = self.review()
         self.assertEqual(len(window.update_treestore), len(PENDING))
-- 
2.56.1

