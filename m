Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826395;
	b=RZh1K6w7VxtGY1DusSlMTcA1Ibsrp8IbLWRcS4WAesmeEMHHmkhb16GX3kdhC3I8g0O2
	 pw4Z5gaZ0SUoPYBKvwYVPWNJi0Kxo2oGoFhgNHpqV1wIKrSALvukd/ToM5oU5bpldN/n1
	 vSERH+Vv+UM37/RMaCMBPTfrup/03W1ZyOWH4lRgv4Wm/lPDt5kPWzRtjrpiviurh08HI
	 2lt4GvBCQ8kewo0tUeGwjT0US1a69eTqTWkgE13UppIDvzqeW1CSLsjh/NvAAV9uYcuIB
	 TkMYiotXfIfV8yMt516cpv8xjbL4AHAIo5mVZvxldbXZdPDzptg6oCrAnXuHx1cCL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0KeCWVHfYi0U+xHRtSrbOoFjypOXspYIakz4PnyoGI=;
	b=LccoI0tWsnJDx8arWchr1rvlhJhHS4noe0XrEkKmWgnlUc+JckH9mbf7ebLGoWFpfHYz
	 bpCcO3mCmRKJCnTYs8a6nUkdF2OlLkXTWhH8H8pcTGqOBVxn6OvZrCan8y95VXYT7ABZP
	 NTx4KhbZbvNI3CIKJfNHFG9b7T+HNOmMXCFzfTypq9bOuFVyJVI+f+DNouX24n1VaLh34
	 1v9Zvkg7Ii6Cq41hvrOII5uZOncXW9x1ct3rK4fAK7ZOd6nN0AuncGWXCA1mWZdZV67H+
	 dr0BM9SLJbbaAgzlqpzwfjAfzeUUkMz2rd+jI3NCM5g68uXbn0J8mpgAz+J31ibIAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xn/ixim2";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0392606A335
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0392606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xn/ixim2
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94958650b09so93963485a.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826393; x=1797431193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0KeCWVHfYi0U+xHRtSrbOoFjypOXspYIakz4PnyoGI=;
        b=xn/ixim2In3qWib+OIhSjwJmn5UKn8vbyJPipT7DOnTSlshLxqVqux9cr7AlciBoAh
         uNjqOmVkbPDTOTaNkO56j4+vfiTjBDSsqlaAFK5piqFWhesFNtHYqdt1ARKIk9APLN44
         RnPnc3YTejRX2X38I5qTSTeaMxLSBMA8ol1m9EQgP1SRijsTuHaBbisu3GMYjTf+kVaE
         +EHJ0tHxfakx0WfhsNq0my4b/zId6QSaWbZMECXm8IZY7PgiT1VqpsJ0UkYg37wFV10R
         BIwv9Bpz16LceTwc0tMUrBglWuLxX0G8xchsbMz5BEgF8ZqpaHzWooTjogZApx/O/k0i
         bKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826393; x=1797431193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0KeCWVHfYi0U+xHRtSrbOoFjypOXspYIakz4PnyoGI=;
        b=h2yUxOF0qWJaFD7HE3dxkkCDAKZvdUjMYg4KyxJXXj4hmR5o0YpUc91YHatprrP8ww
         bm+mcEPquBBubXG4zO2UeDwYXNF1f4W+nBGknzrbJmV8JFFTN/dcPTOuaQNrPMnIinNW
         U2927W6ovXhq/Q2J0cidq8UZA6kt0g3z7h7KOSOrYGZ3DuVov82A44Lmqt5IYuHocJZc
         UkEJ9RZ3vjUwGSpK5UsPyNkQpkfYVZTW6zl9fDhQWLJI9T/uFrV5xB+zQEfxfBmYhxmY
         /ej6ji6wGAqjDFf+bylLp2wrFOINP2M5OOUMgCz6eZ/ppF59g4BmaHwkFi+64sjTL+hs
         WrVw==
X-Gm-Message-State: APuU4Z++Ru1ayX4QeIz1vaykpQTZHPRcVWDcDeOjSeb9aLxQS29KC40p
	IQQ5R6OMoOmjUr/NTSSHhcWqGx395xxwn1wRrxasP+chwhw6H3Od8cH6FaF6P+C8
X-Gm-Gg: AZFdTZcXKNGQTeKDzA21pSoonrgaJuL+0X9wp7bE4Luo4Mbhbl4QWJANp/BK4e3USLC
	xzC6i6Zem+UKtevsODPbcCgi8uXJitx28FZRY2hK+w+6aGR0iQ60WAUkLjuz0Tl0zK/wjYRr/XM
	aiJwselYNfs5MZjrxyP/qB31F/Stcd13vJ/73B7dWxhDK8kxhLNfk72jWqv9+H9hcIkLrBPDqPT
	Op7E0OLG8aRb6iaT1PYVSEKpKCwOA7l/S169fHXAIqASVZ8BN3zHAu8Iw2kDkF9dWxEiFOxLbSz
	NOK9Pmxpn3fVqTBfzB3vgMUxMvwrXa/pMJa8JqBlX4rmnKKX+xjQM0jCTpKTIOmZO0gdSfUIlPZ
	rbziXPFptVcd5Ir7z96nAm/abZT9RoRxwvwCyInOoA8prUQUeMnxPzhJMiIyKnxFib/T42GNPxg
	JMZ7rBNTm/fm4RwpL+kwC35lyFZQ0wELh2zjpm9NlZUJ1SvciKsTcY/DRRHl2j17TT+jGRk++Oh
	3vjx6nFkNAcAsCWki4xMXN5nTEBhdNJ2u1axEIA/4oM6vbIKEJJmzra2TgfT33iZ33vIQMHc+J4
	FM3gAta2/3bqa9G5sWVSbdg0iBnVZhdDk1eaiL9ONYUfapYaM0Nhm4yyChDZPut5EocA8R1BBax
	CpjOlhfn7mVRTQj2A3oOE4/X38ne5vx7gO92/Z8id1RBSaYKzHzx+asAVKyF/c4CSoVFmK5t99d
	nvvIztIbgOn6BR99VBWIRLPVzRX6qUTU9lWLoycrhvdjaU2A==
X-Received: by 2002:a05:620a:404b:b0:949:a254:706a with SMTP id af79cd13be357-94ac2f2fc6dmr545311885a.14.1796826393444;
        Wed, 09 Dec 2026 06:26:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 13/13] python/sepolicy: make gui browse_for_files() reset the shared file chooser's Import/Export mode, action and title so Browse never imports or exports
Date: Wed,  9 Dec 2026 09:26:11 -0500
Message-ID: <20261209142611.127630-13-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-KUST8T3G
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/gui.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 04208049..795b1654 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2614,7 +2614,13 @@ class SELinuxGui():
         renderer = self.boolean_column_1.get_cell_renderers()
 
     def browse_for_files(self, *args):
+        # The chooser is shared with import_config_show() and
+        # export_config_show(): undo what they set, or on_browse_select()
+        # would import from or export to the path chosen for labeling.
+        self.file_dialog.set_action(Gtk.FileChooserAction.SAVE)
+        self.file_dialog.set_title("")
         self.file_dialog.show()
+        self.import_export = None
 
     def close_config_window(self, *args):
         self.file_dialog.hide()
-- 
2.56.1

