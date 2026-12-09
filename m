Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830163;
	b=IqOrYK7YHGBpH7zIME4PeyDNi4j++pOJrJ+zlmNJGxC88xQfzmvxfClmGP5s/DQG+YzG
	 /UizFZxyJeIQS9Tu2w0rQW/IzDrF/j2LaeDBl4D3TSsJWWeicpc3gBEaG8Hij6DrzenaV
	 f4l9pKCY6EZy0Q04XbZdcPw1a5k/SopGAaeo81RGer8Zg3lI3d0Xr5QQTX5lDRdUQhB2J
	 pYzLBdArtrNThpyj3+/TVpW0RPuDkUHUz/2jghK8fyQgFR4MmOkO4MU73Acub2rEbxot6
	 ItMb7P7ryWB870o5TIjapCR5ElG5Jhl4EFIzp5flCO8MihNW5Nu+l8KKJxK2X1t4sAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0KeCWVHfYi0U+xHRtSrbOoFjypOXspYIakz4PnyoGI=;
	b=OT/arktO2yZWWN/+LDYHX4eSqnmH9Nl7fhYwBrTh3QTnqoVjnymqMLB2adtawp/CGl68
	 F2JW1qOP/hlrsnw2kbIaljYxaZt0i5KrfL4UJ9Et/RiWFcg/QBsOp0mDKPDpEWNebHq58
	 YnDtbiDHS2ADEGE5BgzXHg3/9EfGS6h1R8b0+yrj+qH9gLw/fLUiLfFDEkPfl1r7Xhr3C
	 1rHOh0PUZpLJWSCqzh9eQAu87SLd4+t74XUjxI/dWRZ48oy9VtETHoodKR73nwjprM6Sf
	 GFkQP9YYXIRZumqo9qd/UFXuf4MKxmOL+uW3yqYxm9mCYRmpU+ZXPYfhBzasTBTCWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNhAyrzA;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F818606A68F
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F818606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNhAyrzA
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921ddd1c983so11042036d6.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830161; x=1797434961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0KeCWVHfYi0U+xHRtSrbOoFjypOXspYIakz4PnyoGI=;
        b=pNhAyrzAU51aAhuBuUDK897SfKv7o4Ku8cNkb+9DqhupBJrl3MeklEF5ByyvcCUlqn
         dC8LeVQlzYJWRoMnjlEqE+5DaCkQSi47/tIiyWL17jrSOldPkRgd+rU+tzKdKzGPr2ml
         TGVVZBy4tMMUuD1JAZo+F0HEnxjnyK3xvX1bIFU5pqt2yA/QSJaPjsjfDmPkBYchRVLK
         OW/JpOZOpd/7wz+KKtOHj5MoeZQT6fpV6tG9Rqc5yyIyXUpbTsJh0PbToANzLpEI1ToB
         noO6j04xVPLAMyfg3vqc1QES+U5cosDv2j4VPz6Z5WvVSwBNNFAd4AWKL3qqSR/AEGB/
         +qRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830161; x=1797434961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0KeCWVHfYi0U+xHRtSrbOoFjypOXspYIakz4PnyoGI=;
        b=FubQzwiJG8TEalU1mrN22ogoRcf/SmQC2XPyzfluktBTfTefFCEpqemNLyrIHqO8aV
         YHXic4aNZMh4RLFSu1PsWWx9jYKDuGHsGXT9kS5vNsMBhE1kmsvgq9LKhvaB4YWVTWN9
         +eerNT1NIOVoFkGCkBJpzVKsl8tHMJXv6L3Yichw+rMi7AA6DIS1t634t85jDQrsIOyD
         i5yml7doBTvAUHlKpxZnScHs0UL0wdZGfet9pfp2EpJ6/VH8ilfkZUrkyJNzERBppxG6
         mePDYastNmJ3IMAwyyRWL9i8TcvVFSHMlxEeqP/ESG8pKiYsMheQCA1EHPAtTu5HGshB
         Ggwg==
X-Gm-Message-State: APuU4Z9exj1qI1LIwUJqsFNlKcwrn+RDDIk2yys7k8KiNSJ8/WshAnQ0
	PE0+AJE68EhnUSLx7J3lDTqK7BTLqZQz8RT/ryQxcqqGdyCp6ge8uWm03GC9hrXj
X-Gm-Gg: AZFdTZc0ccivBceJBo/1rsHNu01NevqsOu3cwYLip//HO7l7doKHPSiEyXXd9Yc0Zou
	BvpjrKmCVnLk1T4FGyy7f7q0x7em0/I+K5As911BbWedD4QVFr+RvmEZs0Nbi4PO65rkYPFHCqh
	ASMe803+XuovQUiSTXDLDUxKHTMhI+tTMIL7rj0zwA3BtLtuosMW4EzcgsMCDACoTy3Q7flVArN
	k/ulNFsYiWu+HtBqgsjmjYpC/EFHLAhVStvetP6rnTegTFs1N24++/kzcBFGZSmfKOdbsUL9fBx
	8HVIPn0EvarRzhf57mEVFXAWf/IeuPZmaqvGfYxdmQxKzwOR7AD4rBOoCUAj456orhqfsvEPN7u
	DJDmhghgwEYQIDzvgjO2hUEPP3UuEkBYDQFgOqrg2AyZK/L3LO+9PtVZVk9223P23RipTxfzvgQ
	yKBtmwC3VLRJGPEN6Gtj9waWO5BTi5epLybkahDnI04IqbVdtwvVMkjsj6fV7H+65NxG+gbNPrr
	jlOzBX0BjHfEkUeW8VtY83KtbjepE8YN00Cs1JKezTpMjNTq4ZTukk8r8CLdvWi0aZrFU98lgsc
	xF2ZfDi/hLFVHEkpG+DW7HTEKodkWhPtW1qONe3nMYFMyeFtU1XLtn1mngY7tD847vIwT31rg/7
	EAxUy0HCx2yEHqMY6Dumvsg5XhWmdIXaOCObobGYH9z6Z2muJ8jW3EbMJigJgdiMA3Hdb5Y75Ht
	nF5gj7ktV5GvxC6pz79ciLChu3qZZNFofqk85GzEEonCDKAA==
X-Received: by 2002:a05:622a:580f:b0:55e:638f:7627 with SMTP id d75a77b69052e-55e7da8b8ddmr43818531cf.68.1796830160957;
        Wed, 09 Dec 2026 07:29:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 11/11] python/sepolicy: make gui browse_for_files() reset the shared file chooser's Import/Export mode, action and title so Browse never imports or exports
Date: Wed,  9 Dec 2026 10:28:49 -0500
Message-ID: <20261209152850.17653-11-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

