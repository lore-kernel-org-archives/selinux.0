Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217982;
	b=zw89NG+/uQNNCWdnn6bqlHbLGGWYZ394CeWBfEHXOwWsIXMH3PAtG3HMWxGmNUSS1TQW
	 7q3bojYAdWnhMaOX9Z4ag3QYZduXEeZHhUjZ4kGhG3WfKIdGaW6C+EYtHZNjxRHabwedB
	 I2ChA5S4dVoRfU8eFQzwth9vGjz2NZi7Y64a2xKLH8cCEUz4YnFj2aHcoYCBn46vCf34C
	 KfiXrt5utc1CBSW/qrX2C3qQyXRs1G9jUelMJ84WyQMeTM+UlH3quAEQij9439LmGuZ9b
	 fb1ll6QUzbRx9xEtDFvFkicV0N+3UBfoyqK67+I1Sp4edGuJbtWhP0cp+e2vomsZYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zI3CTrfkaW05DKxn4z+UL9sxLXsdJerRdiReavGuj40=;
	b=WAacrvq+dv63ptz9oLIIE8XD5hhzye22q93E3vWI/GWDssgoobIv9+9H3iyQ5s9jJuKy
	 ZtolL5xtcTg1lyWbcJ7p5I9JMJZaHKEqNpbjZbxJnbYVLOmz99dQy6v9X57PYQ4lC21hg
	 W8hlJfE7CW0fd0b1/nx5bU/Gr/ZLVLNOWVGRB5gz2HiqGp5eNCGIuZqIaDfONzdlUJXMI
	 gKYZD+29PCz0IKzvEgwvAp6KoQF36CyDXB7JA89PESwBb5KPOI0iudKeFJDs3iYy4TYtK
	 gNX/fZAK7CbdF0pHrvheDESuIJLVks6jAwUYwxk16fu6vz1w9OXYMcYz7+NAYF1szAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONexBI2d;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC04606A323
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC04606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONexBI2d
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9497a167a6aso1584698985a.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217981; x=1796822781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zI3CTrfkaW05DKxn4z+UL9sxLXsdJerRdiReavGuj40=;
        b=ONexBI2dlDeW+LAmMUoqUDGBFM42Ojtt8ihmuNtYwLzNi42U9po8HqlHtGyd41JQix
         eDKvGUrh3cDsGIrVLoSF+aKuAqSip7pjhRP2lwP8G0PA12yzxhxio9zCJBGhG2cx9aZo
         qwWhItIBYixwmWhN/9iBPFz/6UjvcH59sL3dS/5R5YfSHQxcg6VziUMUah/v/5Fyfl42
         yV3XmOZTp1h+kgAhAE4Culm5P4aSHWd0rVuNPFk9KEBc1JqTpzPOEyH3aZgN/cHjOl10
         OGKLjgbCklNt4iyI/lSEbABgbFT4f0nm+2e3iPXE5XLCRJDBgCBT/HYctsV8zD8z0Dt1
         ub8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217981; x=1796822781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zI3CTrfkaW05DKxn4z+UL9sxLXsdJerRdiReavGuj40=;
        b=blsvUdWxroBpSe9vvw6n14xR/NFBc+9zTeA6NAUU3BJ3CqYElRhvNhcaxMe/c0VSB5
         vl5A6FlrSfk7zMX2cDWYBwsOvQufinsaLXu2VZLXughLjz/tXq2FzCfT9mxbuKjr5A6D
         PkvJ0qrP2akvYqC/V/pAGUJFXExaHSpewtrsfQVAV946WwBR/x1wnC4eglfJc+ekPZQU
         aHY101VbqOSGOF9GMKMt85JnaXqk3mewa3xhGKfRwh4d22Mpo8UdfLcBUnlHfpdL+RCS
         PPWHQYRQNjWHuQQf1GLWXtUHjUYmMuz8jmPUMcHT+ZCyXuE2ISW5Mch1Te0BoUITAzxO
         eheQ==
X-Gm-Message-State: APuU4Z8yzHX3pYxeiD59B4V/9qXgzrk8aZHPtdp7itLmIJkh5PrvTfaR
	WJ7x2L1By1ILmhe3AkumLftnb30owZZbhlwfIaYpRaTCCTAv65G5mjxi1rN02fhj
X-Gm-Gg: AZFdTZeto6zpu+hzRdvZc/Otb7Eb7Iy4YnTkkINQQcLiTdvKK4qtBX2zgMvU1xEALzC
	zR+dtMrTmHnSZ6Gy/uK9tvEKP7lzuU+gpjLy+ZdBnKCP7sjM0yM5PMtQLWKtHkWLjwni/XzNivs
	4fTS+2bGHvQU89flNhsF+wvVc3G+hAKbLe6DlNuGumXz5HsNK/wO6UE/ItxXN/sE682JXtTl8Hm
	Nd8EA8eR7tzRh3KSYI6Blobqy0ZYT214wNS0zBQzW4qN3SLEMpPayMT+73XGvrOvyLGO817vMeH
	rt/8XyUwwEij/YVBpKd/ADDOCPcfd85zBHiA+J3MDXN8HT7TW6McbIylW7aeGkvUrSplEuZrIg2
	IUx/lxkSkjTYlQ5YUrc9Z6kli77SOpUVbD85K5aKuyu1Gb61/SuYKuI4MzinIZtPvK9ib5U2hBd
	/SoaKBazVmLZfCnHt2CdrAnDZE82uZMCnkarlMZoBXI6a7Cg6Zf2nDWqBRYg3UlzZC+Qhllq8aU
	DvcGtWmzIE+Skw5V/W2lyrlrwaMC3OrMoSrGl1fWdSR30HCUjEYcmPuCvr8ZyMuC8x0Cnamh+6c
	Qm45/H59t7xf+D01QhLJPA5g9qajwH8BwDlptF4sHb9YMs6mWKz7V7sdWAY373lIrM5izwqGupY
	3xDib8w+dk+t1ICh283rDd31E/1YiookZwSIr1vyJDKDcJmZV57kvp+yx+8/imHWS72vUbw1Vbl
	haScZKhtA2TNu9k/rg47viYSUG0VXYkawgWo2vDSxIOH0DMg==
X-Received: by 2002:a05:620a:1a20:b0:944:4e6:85d8 with SMTP id af79cd13be357-949b3402288mr7419378385a.5.1796217981165;
        Wed, 02 Dec 2026 05:26:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 14/19] sandbox: retain the edited copy when saving fails
Date: Wed,  2 Dec 2026 08:25:43 -0500
Message-ID: <20261202132549.117317-14-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Retain the edited copy when saving fails.

Reference: ANT-2026-RAW8PF0H
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index cb954d97..d3d45654 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -617,12 +617,17 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
             return os.WEXITSTATUS(rc[1])
 
         finally:
+            save_failed = False
             for i in self.__paths:
                 if i not in SAVE_FILES:
                     continue
                 (dest, mtime) = SAVE_FILES[i]
                 try:
                     fd = open_nofollow(dest, os.O_RDONLY)
+                except OSError as e:
+                    sys.stderr.write(_("Could not save changes to '%s': %s\n") % (i, e))
+                    continue;
+                try:
                     try:
                         st = os.fstat(fd)
                         if stat.S_ISREG(st.st_mode) and st.st_mtime > mtime:
@@ -630,7 +635,12 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     finally:
                         os.close(fd)
                 except OSError as e:
-                    sys.stderr.write(_("Could not save changes to '%s': %s\n") % (i, e))
+                    sys.stderr.write(_("Could not save changes to '%s': %s; the edited copy is kept at '%s'\n") % (i, e, dest))
+                    save_failed = True;
+
+            if save_failed:
+                # Keep the directories: they hold the only edited copy.
+                return 1
 
             if self.__homedir and not self.__options.homedir:
                 if self.__options.shred:
-- 
2.56.1

