Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217983;
	b=31I0wAzGIMrkuxIVU/XwZpxAAbQbC4W6CJ4vkuZNiYzJdB9eKDYzMAhI8VV+w1KVpnnB
	 qh8AVRs3QdqIhJAUDhb7Qba1ELLPpuHt/fymzndrQuDziUPqk256WsNBLrycsGbP5779n
	 JjQjIfwq5YUOhPkKY/lGE1JpC0N9aRC9ONf0yq1k1OGL1hUEhkZYqHgmEbsAXCEKb4B/f
	 gEG5kqnHMuknbKc6wMY+Slu0BZBXI0OvTjkiy4wc+SWH6HZ6ZCOX6BXp9VMM+I7rSKlMc
	 XyUh84YYvjehS4xtwMxSQtMeTsW1Z094BIpzahvY9iqIfj11N1edF20o5fnh9mIEhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FiYidfS7Hed9MxNJDzhkZcBFdU99GGVkFOFMamfhBFA=;
	b=e3b8cJkoFVOeXbisb3fdnH6dpax8PtW4zYN3F0+ekGwiBlc6EGIaVjFM1v+f86L/q+7p
	 SuuupFMxU8UpoYhiMgVcq3CnJ8hGEDlNMLLEmSH3AB35BfApC8tlyZ6xBjkncbikNe555
	 MNjqZiGmnGrBp/y/l84wApkY/A8lzyEeVi7XSRdGz6pM8HCwCvetkuSSMmexf9kx6NKq5
	 r4N8QSD99RD0GCGT4rVGwur+KDBLxZtLy6lgWkT2GhA0hEtwOtEy/mNsvpX2OeQt2jjJ6
	 Je+gFms8ab/BTMyl27EyxG0NFPZ4sUOEEzGu4ofONtKEqAB+7sCmCObShOr7YXngmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8gfIizP;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88FB606A323
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88FB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8gfIizP
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f20b304c0so1166153285a.3
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217982; x=1796822782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FiYidfS7Hed9MxNJDzhkZcBFdU99GGVkFOFMamfhBFA=;
        b=e8gfIizPArnegMWcmjzCbEPjq/bvkm0Q91WU65YuNiabNqRhpn8ZZJA2ejeKIU5NrZ
         dqfKPbO4aP74yQbwdt/xOJFBliBd5lV142XeHRK2jEayzbei9E5KAiuGHCSJY/xIDJv/
         DqWX2v83a6+7YXVQwh31PBDixJZ/JfIWx/Jjqhmtvi0pTswri+MWQtd2mP2Nfkuj85Wo
         rwNciq7jATdXXcVAOY7k3fqDlQ//samR9LUfKjeDjKXhMZPLvie7qEvOS0EXw9xsSicF
         CjbVkz/MfslOmuKbqVcpMcaL+ckYoRkM1kAJNz7AK0UN7xsn2XTRlsQKXwc/aBPYFEF5
         60MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217982; x=1796822782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FiYidfS7Hed9MxNJDzhkZcBFdU99GGVkFOFMamfhBFA=;
        b=msuuRPtmFlILK2ZWTlZs1q8mHQDuLLEHDrZQIaA1JlqIJSlhtboiFpg9Ecr3ae5nTz
         GXnaIQLM3d6AiZIRzZxo2watXSgCS/1+9+CZ3u6EoWrc7Sm4xwh8nNgfQ+90BhPWmzeP
         VwsvFjiHZyoOuB7lnsbgf5NdNbkjHWGvqMH/S58sCgX032iiR0Aj6mYifnRMzzDQoCmH
         iqpeq9GCznS+CRfhNnlT/wl3tpXb5yPvDHjpUMXUkaoaziX3yeAiWoswQZWk6yIZ8svB
         R3IQT7WhYYBmJj5S7bRaqLJYIW2Bh3ksOAjsoqHcLPUUAsn8hcezO9+VqFFZ8pkfO8gO
         cPBA==
X-Gm-Message-State: APuU4Z9iU8q9+cphPsyj8BA2L4G9Pg1PBazak+5kLO4PbZPH+XxthadS
	TyqI01Ca9+a6Zy7r6tueB0H9Sy1zmcaWRWg4LvZVFwseJhpnD52z5l6Mu7xLyAfV
X-Gm-Gg: AZFdTZfxDAnxGMtwXz3FTtl7isff0MMnT1e031KGw5UcEHp0V7RnXddQJX0Finz077T
	eWuJpQh6BAOEYwNcBpYeGgAg0kCPs6Wiw6069asBjn5umOPIEOlxZ+g50FYEEdH0NDLdhD9Oaur
	bxcIhM5wwRGg5roZsAyCsyNKtMPQtAZYY17DyNJ+Svx9CRTpK4nTHyTQ2x3aW9RLu4y9BprpNcn
	h+cB5YbnwgdYZzWr8IZIgU6YafXlS2joae3xUY8SIq/OE/sCpv4HGpJA1+v1z3vjT9Z6ozn8xlt
	DywP4+MFO3K1tuuARpnyPFJJrWZIeYkvu/8iD54/wJbV2BkNPtu8+u8nLsN5BpqBjXOMp4tE16+
	Yzw3bhdClnFMi6shRwtAUaenGKp1XuELXHWQkQofIb8Q5hHdOlGNpZSgZeinXy/Cl5WelJIywTl
	71C2g+sjV+lHQGqGujI2OiNTlubxB2nLurlHEsr4uk4YYKyEUila8vn/VAWMr6afq+vdd+Glpaq
	6KV07t3VTwvGqT0aq40UlGR+AU64Dvdk3ZuiPcW6OKrzReMcT1cbCq4HeN/7CaRkPRQWhgySrfG
	NSA1Ko0klEBCU4F3jJ9BoW+jhrPYCJo7OHibqpNzoAxLqdt7SlSWqkpMt1VSw0kg+BRhC88ZUb/
	kPqKQq7hAZS9FzNhKUEVDT/d18h1/SjMUoQJfiJaThzjqfwfADklHaERUUFGirLsuMvhOhF9Fvf
	P27/KO2GUNuaXLf2JoGGfBrVmVyoUgBhOOrTr6gQXRISUYsI0=
X-Received: by 2002:a05:620a:462a:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-949bab23b5bmr7344466685a.68.1796217981707;
        Wed, 02 Dec 2026 05:26:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:21 -0800 (PST)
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
Subject: [PATCH 15/19] sandbox: check file identity and permissions on save
Date: Wed,  2 Dec 2026 08:25:44 -0500
Message-ID: <20261202132549.117317-15-stephen.smalley.work@gmail.com>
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

Check file identity and permissions on save.

Reference: ANT-2026-RAW8PF0H
Reference: ANT-2026-Z8HLVF4E
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index d3d45654..1d775b6b 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -231,13 +231,16 @@ def savefile(new, orig, X_ind):
         # new is a descriptor of the regular file that open_nofollow() found
         with open(open_nofollow(orig, os.O_WRONLY | os.O_CREAT), "wb") as dst, \
                 open(new, "rb", closefd=False) as src:
-            if not stat.S_ISREG(os.fstat(dst.fileno()).st_mode):
-                raise OSError(_("not a regular file"))
+            dst_st = os.fstat(dst.fileno())
             st = os.fstat(new)
+            if not stat.S_ISREG(dst_st.st_mode):
+                raise OSError(_("not a regular file"))
+            if os.path.samestat(st, dst_st):
+                raise OSError(_("the copy and the original are the same file"))
             dst.truncate(0)
             shutil.copyfileobj(src, dst)
             dst.flush()
-            os.fchmod(dst.fileno(), stat.S_IMODE(st.st_mode))
+            os.fchmod(dst.fileno(), st.st_mode & 0o777)
             os.utime(dst.fileno(), ns=(st.st_atime_ns, st.st_mtime_ns))
 
 
@@ -624,9 +627,14 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                 (dest, mtime) = SAVE_FILES[i]
                 try:
                     fd = open_nofollow(dest, os.O_RDONLY)
-                except OSError as e:
+                except FileNotFoundError as e:
+                    # the program removed its copy: nothing to save
                     sys.stderr.write(_("Could not save changes to '%s': %s\n") % (i, e))
                     continue;
+                except OSError as e:
+                    sys.stderr.write(_("Could not save changes to '%s': %s; the edited copy is kept at '%s'\n") % (i, e, dest))
+                    save_failed = True
+                    continue;
                 try:
                     try:
                         st = os.fstat(fd)
-- 
2.56.1

