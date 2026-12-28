Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492195;
	b=ILfD5Fwb56i247tgpRRsCJVGlgrDFRw6opZGradXXAJIq5kut3kowS7+56VicDI69cEB
	 WT8Ikyv61V/emFa573rtVyHM4CQD0zxtg78vfN0FW01+RftJCPhySI8PrrhHXBgm4+nHr
	 fvwpxuo6HFDcKciA+DwZn/hVZFROElMi7p0K19T8FPe6c5tCP0K2MG4rw8lPZmHV+Np2x
	 2AHRcNGx+cQRiBzs3pVERVJ4m6pq0kwOk9RF1U+1e+fpoOaTefMQ1XKyL2aTEOM81IujE
	 6ugbIuxo4CgPPVtWkqS0s8aI/mWy7MxMJJwNnquQdSBMURl0Jxbl3EbGO4tDdqzZgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rLRSgKQfk6A3vZXcRTdkj1Mm7Yh3BDTO6oyiYc/UWxc=;
	b=KLeYMY2hZnAj65T59lmsc70jk6A0S7jsMFaiB33BIVYu4X+h3wm2mug5qTJDr9MFIm65
	 aeDHTMrC9idb8ytzok4XhvJbs0jbxioMzpPnRcvsn0o+qhCwmcNtQcl5AwiJp3PcX9dv0
	 EdaisAaEsToHMJ97YVMQ4L9eQRkqy29zpYZoWqL0+3hb952p9X8ACJ3A/tjJh8X3DOJ1D
	 FDYOzGP3KdjA4C+UTCUP0/eHCuWIByWfJELHma6ya1ZW/R2AbqNNUVyXe6Gwsb8qcqslc
	 sPTo9kDqKAOIr6/OI218/KhUezG8/zcwFtKSaZWi2vYrpJZ4iWpGJRduoyKrglEmC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zs+ieLER;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B60606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B60606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zs+ieLER
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95275a6db79so579547085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492194; x=1799096994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rLRSgKQfk6A3vZXcRTdkj1Mm7Yh3BDTO6oyiYc/UWxc=;
        b=zs+ieLERkSVuFWf9F5uJs3bQC1Vtr345+5MBZ0MUFEVf+gKfDTrzv7rgMvxyCbj+0Y
         FHIEScRdgUHAGcw8YBJ7kf1DqjL3ciyn3q/pXAPm/AswmDvsC40pOph6tNCrpR1Cr2uQ
         /sRicPuHKRjRKBm60HEbInOSfU0CFq9IdKstXJdg7mzqYB1Y/6nN6sxnSy3rW0ZiTVB0
         G5brOCtR/hw+THL4wa2Unjg/sfJDT5Tsdk9pp6vve3Ao0/qj4RzEukFom6nkOeJQX5jd
         OZx3lBq2PG2YD71Zh27TV6SGxdWAxaryvs/qQRIdhhdXaj1aXgKDdwlfqP68cxptcv4A
         bCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492194; x=1799096994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rLRSgKQfk6A3vZXcRTdkj1Mm7Yh3BDTO6oyiYc/UWxc=;
        b=LXUjDrnvD+loC8+CLr3BSHUKMvsSRt/z2znM/azoS4pkwy1g2CfFrcSVTUS5gj7UYv
         j5Zr1gwfNR/xU9J0njCW0+kCw/L2lUJeL92ow0bJ1Kq9Rtmd4ZhiwVofgBFRV54iWOX6
         IufeZAcyzy8KOSzQYuo2WEeix2QIpowsF+Ru507plCN4B804T9/eTuFeywyfa6AkSYv5
         0wPVidv7j6FKq5rPtgFBdUsHCfrVmKL4VlseJHUqW/RzZ4xK+JoS2hZw6ln0IgtOeNtj
         uq6mqyjb4Ut7TCnXRyTzjnGEHX413vn8y+Ix58a9P78YCAI42209RyTlCX4qwMK3hMSp
         qCaw==
X-Gm-Message-State: AB4q+uHpFvvui5HQFClHbT8FHxnV+czceLN7fbABinG6wmITvxRqcK72
	n7kLXW+IkPsHjsrFluVgxLUwaNqG0DhRyIBadHSyqLKBjnPokgHtIO/GEWpILgaf
X-Gm-Gg: AZFdTZddsA4YS7SndEymUhabg+Z/QCl3t6PTXiV2hwu9ByflDSe94Gls1wgM3B5Inbt
	Pmr4pIKwtujt4/eGgLFg5KOsoKu4TCldbfmETcaQPDYHMTbTnfyMmfagac0fDvYYyfRxJDeYL+Y
	ptg/K7E1klem2BcdgczQRO73jzMPUPnFMfIMuYdYI0ja5ZdHSXdpaeqihUAoXskv7NPTRKdzqec
	tjw+yArTpuE5c1YgkA5C96a7gwM2QgzGl+HpGBIXXNdUTFVi6F/wOh+u0zKOLL6ctqAjwFI49lz
	qF7We8Pg+PBxYhwiUpqJN86+01ZZtWsjdtsCW0Q6sjXmTJ8TbblVxDdKwp9dZHNzBOw5JBgc0Rc
	hRk7JtsFi/KJan/M8qcDDAU5cW08w/nnEdG3spAyqEXdwJksB7+Rlv+2ILk99z/fDHK4FsMGhY0
	s/cfNwEJmvHvH3Xr/L8dAcOuEbbR0jUlSrG9SgpkNKxrcc1BIpNlj0IEMw5uXmvOA53UNLrEX5a
	ppIMQICY4V389bn2zmkXf85F7Lq2Xq+Wh4oFxxUa8EsufDzrcEO21HmgOWJVWPLqT7ov6nA9wAd
	VJVa1IA087HiEwUgtcSMSFeeO7AE3KG4OrMToFZU49xnnEAgUBG0avSp0PI+2tblHSPzCZwkmw1
	EZ6D5BtOuW3+bZ69fNk3MDPr2YseP5ivpMRx02zX9x0JwtC6dgqRHHfkHAPSDI8Co4oQlcSzO0x
	K+BxVxfpHen1Jm788pvEKMCyE28jKvH60ugsyuPoXcv5DXfs3a1brd4Gf6GZL/l2GJWebLIzk5V
	4AWzgAcvvCfSo41vg==
X-Received: by 2002:a05:620a:2986:b0:94c:9c7d:6615 with SMTP id af79cd13be357-9562c2ecc5cmr3783453485a.24.1798492193927;
        Mon, 28 Dec 2026 13:09:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 278/423] gui: keep the categories of the level of a file context rule
Date: Mon, 28 Dec 2026 16:03:49 -0500
Message-ID: <20261228210648.3758819-278-stephen.smalley.work@gmail.com>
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

On the File Labeling page of system-config-selinux, Properties and OK
save a rule without the categories of its level, whether anything was
changed in the dialog or not: a rule at s0:c1,c2 is written back at s0,
and one at s0-s15:c0.c1023 at s0-s15.  The dialog shows the short level
in its MLS field.

The page lists a rule as TYPE:LEVEL, and context.__init__() splits that
text at every colon and takes the second part for the level.

Split it at the first colon only.

Reference: ANT-2026-25X1CO9P
Fixes: 514af85b89ff ("policycoreutils: gui: system-config-selinux gui")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/fcontextPage.py             |  4 +++-
 gui/tests/test_fcontext_page.py | 23 +++++++++++++++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/gui/fcontextPage.py b/gui/fcontextPage.py
index 82c621ccd4e1..289848354fe0 100644
--- a/gui/fcontextPage.py
+++ b/gui/fcontextPage.py
@@ -46,7 +46,9 @@ class context:
 
     def __init__(self, scontext):
         self.scontext = scontext
-        con = scontext.split(":")
+        # scontext is "TYPE:LEVEL" and a level with categories contains
+        # colons itself (e.g. s0:c1,c2), so split at the first one only.
+        con = scontext.split(":", 1)
         self.type = con[0]
         if len(con) > 1:
             self.mls = con[1]
diff --git a/gui/tests/test_fcontext_page.py b/gui/tests/test_fcontext_page.py
index 14fc335d0e4c..da1d02c0ba29 100644
--- a/gui/tests/test_fcontext_page.py
+++ b/gui/tests/test_fcontext_page.py
@@ -123,6 +123,29 @@ class FcontextPageTests(unittest.TestCase):
         self.module.fcontextPage.delete(page)
         page.error.assert_called_once_with("ValueError: no such rule")
 
+    def test_level(self):
+        "Verify that the level of a rule is taken whole, with its categories"
+        for level in ("s0", "s0:c1,c2", "s15:c0.c1023", "s0-s15:c0.c1023",
+                      "s0:c1-s15:c0.c1023"):
+            con = self.module.context("etc_t:" + level)
+            self.assertEqual((con.type, con.mls), ("etc_t", level))
+            self.assertEqual(str(con), "etc_t:" + level)
+        con = self.module.context("<<None>>")
+        self.assertEqual((con.type, con.mls), ("<<None>>", "s0"))
+
+    def test_properties_level(self):
+        "Verify that Properties opens with the whole level of the row"
+        page = self.page()
+        store = page.view.get_selection().get_selected.return_value[0]
+        store.get_value.side_effect = lambda it, column: {
+            self.module.SPEC_COL: "/srv/data(/.*)?",
+            self.module.TYPE_COL: "var_t:s0:c1,c2",
+            self.module.FTYPE_COL: "all files"}[column]
+        page.fcontextFileTypeCombo.get_model().get_iter_first.return_value = None
+        self.module.fcontextPage.dialogInit(page)
+        page.fcontextTypeEntry.set_text.assert_called_once_with("var_t")
+        page.fcontextMLSEntry.set_text.assert_called_once_with("s0:c1,c2")
+
 
 if __name__ == "__main__":
     unittest.main()
-- 
2.56.1

