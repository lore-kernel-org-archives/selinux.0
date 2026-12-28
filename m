Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492184;
	b=yZh2ZtgSt5+vLGS2IQ0A8gOa/Os5O6X63jknPcHV9Dsv2V+pGGGQ+fsZbRGGWw0xRJoe
	 /kUsueJVcxHoiFoJVWCy3/IQks7meKQpZ69uNpDXv3gNs715UBe6fcwodhcrCi/Cqgcm6
	 GWbSoxm1jsDiNpzAVUeC0PbnJB/aCX4T9L4SFn/QgBTbILgGpir52eTr0v7NN1z6e6hsD
	 J0q8KwqmD0X/fPL2KDgtgE29pdQhm8W028YpMvrnztdsw5toV8FH4GRO64AEMYtaoeQBr
	 Ia59BNXbo/UqhN4NP/mI+N93GFYLL66X1gBWBMajTNkugPqWjEAqvnguF5uXSBeqG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1jiNlzeeJveTPRaNr6vsPpXJ4qNmy2xluNOs179zEw=;
	b=bKaG1hKjXEej+qjBwZqFRpE5x+jIXI3PDPhN04S5/digM8P3vx73nFG/D5O+/FGcjoKB
	 j1/BirbanJwWS9VyNkx2w57HTs+F1vm9P+drlDBCWSKKpXa8eoSVRAYbrcywMcHCwtGty
	 NkJQk3eQkvoSYR26dGSF2avyNJbToBjKr5pDHZD/atShIgsEJZ56U9cvZ9xSjGqRGp+rd
	 SNHCMdpwimk0LHRyOmtDW+yCnJQ2kKfz7UG/3fg1ROVBIHV0FFU28wDHLAvH988SApbxi
	 xtI3+L5dGslLRhqMyflpnYNE8/apZtfWfH9RrDuGVnr/p84IdduGU1qR1JEXZLjqxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tleDDPI+;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E12606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E12606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tleDDPI+
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953d77ea9dcso658919585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492183; x=1799096983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1jiNlzeeJveTPRaNr6vsPpXJ4qNmy2xluNOs179zEw=;
        b=tleDDPI+5zexxyaL4GnORf4BGW+5I+jh30g1ZKcs1ZW2z02WuXwGCe3o6FEqHwqysX
         9BOrcomklLQ8sVkQKwXNw8TBFIMbAylwRqSbdFCS5fAfsjg/PQWcPpFROV27JxJ6q8zW
         pOIPQXTKRcD8jfGumqLMyyrenWX4YhLtWgcOvHlkHSf3EyLzleUlD3ANz5AeNxTX0uPP
         6sY6XxflkBVfQe5fPldk2Zw+HYt2QekdxhT5QY0ftxHOYQXcD3RycljFuc410Xcndh7b
         pe1qM/0yQdnMXKfYRSMMpnR4lLEJLqqLn3aj6ibeGxBbXMCNAE9NLuFK7TgoGakX67Dh
         iMZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492183; x=1799096983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1jiNlzeeJveTPRaNr6vsPpXJ4qNmy2xluNOs179zEw=;
        b=nNMDxFbClFO0xUBqC4wI+Zdab39SCLnxiywWImOF+X3yyJoAmc6rEsf5B/iKLr1irS
         o5jqJxDiLKJnoFlgb/c6jLk7leCaSKPBEWCjLHDbOaaH629eCqTmJuK910+bcNPoZHGu
         +zv3S0Q3A0OHw92tbw64bfwiUQoecc2PPnKp+3wX7rBivy2rOsNNi8OvfheOplF2ck5v
         LC7mEetBtY2Rb9uKr2QXVFT3hCPxDI6adpIRyJMshZnID09LV14CShwMHTMsyynkl0QF
         GRuUURO+A3s+f2DsQDbyCMMLZVVCH7DG5+v8r0FEplma8oqRgglp7qFgJdSWtqzhovco
         GNFw==
X-Gm-Message-State: AB4q+uGVETG5KaHpBrdGCU2FdLpV1cZiGqd1DXV/wp4Pom5M29HA0LGh
	UNffgt27tGCFUUO61poMrWHEnHzWyuUAD7BmuKW8HyYvg+OWSF5iQV2QpmQq7j9v
X-Gm-Gg: AZFdTZdGZan9KPhCAItgFEJnVq6uogj7XiGnf3XiAUKEegZ0/tXAxEhb/L4lEpvY6Jf
	tBxUOCjP9Q3XtI+2q3tcIVdy88gNjYcAZ2tBXkNj0mFD5AB3sK+mHkm9/xOCx4ENmdsgcVt08mn
	P+zbOWQjfLlWNPDHb+wywsUftPol3/Z3ZKAIrNwpZyVhS9eTnk63PHXnVTF8ls9zvCvzAjHWmP9
	DV9zN7xO0iP7zquZ950R519NfpEeHYIL8j/7q04NwsUNVXrB25K2OO33giYhdMqSf+x+DOsrtAx
	eS3X712ErnW8jvhhc93WkVQ8uZBxQN7//9kGgb3oaU8jdSoXc5ZJUekDaZ1YSFuSWP9EOvYSfRw
	SuImr31oJtmuFp27PrLOXPZ46nIs6NWNq7dcoh1NQNJiWdGvbBbLZ4Q16aJ66iupWkrp78tRcTX
	cRoz9KVlTp6QnzyOXMhLvcSCIXX6YrjFPiKB+OrihocfpdX7TA7dTuz5mALfji4D/DOXXsdIhT6
	AlUfGqWsZ9U0OAoJrhSQ95JlXaAouo0nNaqsIwVc8Zwtqroho9fhdW2jUwpc6oB/8keH1+nh8/2
	13UhbZMt45a/gyYjfdzYH0sDQVtZNX4Z6F/wqxnBo1rr0zrxEVpiAEukpqakTfIHAzZ6vllP5FP
	4g8oFa9GjQROg0Hm36NQUFMT+ibAgukJ9FAh4oFwtoMEuHI+K3J7gn01FuiqMpZNarFnKsq+RYK
	mT8uFBRVU76wx1u/jrR1tMTfTnw7n4IRRtWH2WLL7nrW/wtFx6mkm8F8GB/FUR+EtgMIjb
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr3690755885a.15.1798492182894;
        Mon, 28 Dec 2026 13:09:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 259/423] dbus: do not take . or .. for the name of a policy
Date: Mon, 28 Dec 2026 16:03:30 -0500
Message-ID: <20261228210648.3758819-259-stephen.smalley.work@gmail.com>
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

change_default_policy() of the org.selinux service accepts the names
"." and "..": both are made of characters that a policy name may have,
and both are directories in /etc/selinux.  SELINUXTYPE=.. is then
written to /etc/selinux/config, and the policy and its file contexts
are looked for in /etc/selinux/.., where there are none.

sepolicy gui only offers the policies that are installed; this is for
a caller of the method that is authorized and passes such a name.

Refuse a name that starts with a dot.

Reference: ANT-2026-3OOLFLYD
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 dbus/selinux_server.py                   |  3 ++-
 dbus/tests/test_change_default_policy.py | 11 +++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/dbus/selinux_server.py b/dbus/selinux_server.py
index f61feb2c1ea4..b58f7a6efa23 100644
--- a/dbus/selinux_server.py
+++ b/dbus/selinux_server.py
@@ -163,7 +163,8 @@ class selinux_server(dbus.service.Object):
     def change_default_policy(self, value, sender):
         if not self.is_authorized(sender, "org.selinux.change_default_policy"):
             raise dbus.exceptions.DBusException("Not authorized")
-        if not re.fullmatch(r'[A-Za-z0-9_.-]+', str(value)):
+        # No dot at the start: "." and ".." are directories, but not policies
+        if not re.fullmatch(r'[A-Za-z0-9_-][A-Za-z0-9_.-]*', str(value)):
             raise ValueError("Invalid policy name: %s" % value)
         path = selinux.selinux_path() + value
         if any(os.path.isdir(confdir + value) for confdir in SELINUX_CONFDIRS):
diff --git a/dbus/tests/test_change_default_policy.py b/dbus/tests/test_change_default_policy.py
index df4f81c3b4be..bca089b2d442 100644
--- a/dbus/tests/test_change_default_policy.py
+++ b/dbus/tests/test_change_default_policy.py
@@ -59,6 +59,17 @@ class ChangeDefaultPolicyTests(unittest.TestCase):
             self.change("refpolicy-arch")
         self.assertEqual(self.config.read_text(), CONFIG % "targeted")
 
+    def test_name_with_a_dot_first(self):
+        "Verify that a directory is not taken for a policy by its name alone"
+        os.mkdir(self.root + ".hidden")
+        os.mkdir(self.root + "...")
+        for name in [".", "..", "...", ".hidden"]:
+            with self.subTest(name=name):
+                self.assertTrue(os.path.isdir(self.root + name))
+                with self.assertRaisesRegex(ValueError, "Invalid policy name"):
+                    self.change(name)
+                self.assertEqual(self.config.read_text(), CONFIG % "targeted")
+
     def test_invalid_name(self):
         for name in ["", "a/b", "a\n", "a\nSELINUX=disabled", "a b", "a;b",
                      "$(a)"]:
-- 
2.56.1

