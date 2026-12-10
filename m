Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913969;
	b=oCRuu8vmee1E2qs4EKxtrQAwIbyugVnMF2zU0bQXyRvcXLaR290y/MjPJj0rO5MSVSi4
	 vKVFCIzXF5/c6dI0UozARD2wM7P2Kc7YLuHaOgCLxq7GWS0h0Rlr/mZWlpjJh7rAByMbt
	 vDb9xgARegfoM3GNPyepybV4SPLzruTnzqmMYcxmKFi9UlIjgy9X37KVsp1XbnahTLg+E
	 2elcc8brg0Y1s//sbXxc/nqSxuxkuRZYAc5LXW1xd2T3lhG2r5jDTyg5YkzhBDksZL4vd
	 +HibR1BLY0JYhTCuLoib29sQIuxMwHBEN4dMadV9XhrQFfW99A6ctKOoDwvTDv2+v/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mhMLsCwT/lrbvEXPdtSlB6vfFVc+Tgj3XL0sXzMUuO0=;
	b=wkQGjzSZBPhUV1EEVlJlMFJbvYQkdlFCmh3uhRSu7cUtk60nyFXea3jjP9VjPkBtz23d
	 g6bj1+ceXEE52ldJhQaqzI2zTOs7yfBtMUyNdrp5HVNu0yvID7+cWQgFGBdld4l+TjVS/
	 1hvziRii9eZtEeHLPKkDIoaYG+/sDM4uAlPgpgNLmkjV5pnSh6b6L+q1wBdnmbsolod/z
	 VoRssgBYfNptl3kX2mYIg9mtgCuQd39IK4xiCo+pflfTAobfIXFGSX8+AQHmL5KEwKmce
	 Djocwxnz67iqWBhzPEE6ePGdxj+djr7rkg7sbXRVlURCxXuGYaozB15QgSkTIVZIghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZfAQgyd;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67B1606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 14:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZfAQgyd
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55ade1de0b4so22267321cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 06:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913967; x=1797518767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mhMLsCwT/lrbvEXPdtSlB6vfFVc+Tgj3XL0sXzMUuO0=;
        b=KZfAQgydRMNbQqG+pIPLXwWLYiLIUdrR1gdNqYFryCbtucI+S1/ZuTdLTdwJN4Mdic
         K6yB2bZylZeWfyn4p5J43Avdor53KVOcApQIl9JnVXQ68vP37PlCHODdZAC3b+8AXxIJ
         J1w5YeDNJYDxiweqw4dBqtGEmnoYFj3xdq+YeoGjAzncXM15shAngem9/IpZicIilLkT
         FUopB/CB0pdAKB5bxBFCTBVx7UrWJWo6GKURWI8lwL2L3dumpttjWKnf1+MoCeQHzAG1
         qNQ7FnS1UTk/WIz22eI1M7z5uIUvdhyPhGug8w6AjI8NY229Y5jgRIXiZY2y8qwYcr9M
         s+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913967; x=1797518767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhMLsCwT/lrbvEXPdtSlB6vfFVc+Tgj3XL0sXzMUuO0=;
        b=NMi3qFOiNxmC+sRYx9pyPW/ZTFYd14idpxMl74XuB/uxG8i5/F7vGk+XD9RHW17Jv3
         mAEGdG35p4ACDshnXUWvPy7blUrhnU+TyEnOUU8+l4Qo3k+zpV6N7slrRqyWfGAg5Gmx
         sPr3k4MJDCklvlg/JHVndaKYk8Rc20Tl7bhIMrF2xM+qBgkVxdjcH12lI+eYWlaQek9l
         9ZyLv2okatqQTaPSBjrfX0+ZM/SbTm4U6sqXcOTr0iIyJ5PpkvfEwHOGpwEj8UWpgMUk
         0VZSUEuiLT8RSKfhBJ/F22UXvtfjBQ0Z0LPyjM4PdmA0d1XW8HYYqskHxRUTt5Ob5alJ
         mSJA==
X-Gm-Message-State: APuU4Z+bxgntNWTtqYvY5ieLf/cElrnL6+HxBRkN097stJGwNuo2+FqB
	kbKkQog4DGouYn5gGNoQVAdaGbUpXsWk2Q9gyuTJHD8A/n5pR3jwPJ4c8nmDuEP6
X-Gm-Gg: AZFdTZfVlas6C6IfLmRTk9kzeDmZhZOgKNOwrm8jlXOKc1HUjeiwxB+3xkM0vwRsZb7
	tK/e7PcKVb7IfI0zgU0l8gg2e+fE/poBi5LKVGbaOgbObLuazfKP5ZtW5m2/MHAks47xv49BOij
	m5MNKnNAvfd7+NJPzVCvU096WiaajeP/qycXrDyQoqEqM1fnkWvkj5K3hPdClgi9j5w1LIa9sqr
	y4DDb9WNRzUuMlb2fobmVTIdjafui5YH+5dzjPUvwe//wiHbJ9XoDKuWB6eFc/wyvkpLdmFP43k
	MoafYMAKEh5nrGmrHRfM1BvWFhgcGcWQPvyXJU36mZTMMh9j/3wKFbFas/6sDvC2FkBbpo0ZdYt
	3Tmh9LrOJpy1FJwd3g7DQUGP8p5RGWDC/ZyAboihQj9/fXQRYekqTxV81uvvWDozxGtfDg3zRcc
	ZChPsFBXylhe4wLzt/AK/onofPMhzTx14AWXWzmugx4Sc4xax/NhjkFsxypYya9QkCsaEtPx8DA
	1w/JDVzmLomwX2o1uT+BOReL5itjC8aTb9AyfclLp/5JkFDwAwrrDUNxtySjWncw0GoCu1zI1fr
	Mif1e1LDcp3flLHb4ydd4c5FmNR1GDmACGMyzyXuslZLbJQ9Lb40n6i3fwo3sc7n+5PG9yFmzEZ
	wuDwq0TvLit/dWhmowaWjfvyNIt/sWU12ZZkbcXLyPNSm+hjBSCcuTGFZr5Gh0i3lcwIDo+4EZN
	aXGPBbZyH7dUhAgh1ThY3xGuLprQkwD1Tj4s0nIT4x5XN4aQ==
X-Received: by 2002:a05:622a:514c:b0:535:23ee:eb7f with SMTP id d75a77b69052e-55e7d8ca44dmr87810781cf.1.1796913967646;
        Thu, 10 Dec 2026 06:46:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac432af54sm451105185a.3.2026.12.10.06.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:46:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] python/sepolicy: put the relabel_files macro after the spec header again and do not leave an empty spec on error
Date: Thu, 10 Dec 2026 09:45:52 -0500
Message-ID: <20261210144552.23792-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since f03b248da3d4 the macro was prepended to the spec, so its last
continuation line took in the vim modeline. Insert it between the
header and the base section, whose leading blank line ends the macro.

Generate the spec before opening the file so that a path that cannot
be represented does not leave an empty spec file behind.

Fixes: f03b248da3d4 ("sepolicy: keep relabel paths literal in generated scripts")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/generate.py | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index 4a4faac8..3165ad05 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -1189,7 +1189,6 @@ allow %s_t %s_t:%s_socket name_%s;
         else:
             selinux_policyver = selinux_policynvr[1]
 
-        newspec += spec.header_comment_section
         newspec += re.sub("VERSION", selinux_policyver, spec.base_section)
         newspec = re.sub("MODULENAME", self.file_name, newspec)
         newspec = re.sub("DOMAINNAME", self.name, newspec)
@@ -1208,6 +1207,9 @@ allow %s_t %s_t:%s_socket name_%s;
         # Remove user context file from non users spec file
         if self.type not in (TUSER, XUSER, AUSER, LUSER, RUSER):
             newspec = re.sub(".*%s_u.*" % self.name, "", newspec)
+        # The relabel macro goes between the header and the base section, whose
+        # leading blank line ends the macro's last continuation line.
+        relabel = ""
         if self.type in APPLICATIONS:
             relabel = spec.define_relabel_files_begin
             for path in self.relabel_paths():
@@ -1216,13 +1218,14 @@ allow %s_t %s_t:%s_socket name_%s;
                 if any(c in path for c in "%\r\n\\"):
                     raise ValueError(_("Cannot represent path in RPM spec: %r") % path)
                 relabel += spec.define_relabel_files_end.replace("FILENAME", shlex.quote(path))
-            newspec = relabel + newspec
-        return newspec
+        return spec.header_comment_section + relabel + newspec
 
     def write_spec(self, out_dir):
         specfile = "%s/%s_selinux.spec" % (out_dir, self.file_name)
+        # Generate first: do not leave an empty spec file behind on failure.
+        newspec = self.generate_spec()
         fd = open(specfile, "w")
-        fd.write(self.generate_spec())
+        fd.write(newspec)
         fd.close()
 
         return specfile
-- 
2.56.1

