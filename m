Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758319;
	b=cA0IHFZ2eRD+coK4LnQRjeVAQNt1SYl+Kw78J0sh4RVwarS62WpfEfJFBdIj/pi2VWLJ
	 a8q3YOUA1HK0Z0eYz3UH+J5N3aF0zKd05MZqfHvVlPycnlKhr0GOCb9DOqpqQFENYb8OX
	 jQm2WZ/gNoO1NoRhlRr4hKy2g0VPEyI5kdT+2ZcQFrPafAhvz89SRdznrx4L3NV6oh5IC
	 QBWqSOTJ9oIc1sSaFP6hL/y07hKQ21zXKu96JpUN17Lu1Kdcn0SmSmfSezG88WZlZlv3p
	 MDoxqp1QZ5HbLilSXT3ImF7Kexxm9erWztIx7S6rY2UHszYj8N6CrqDd8poNESWhfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=januWW0DiCwnOBC4+6H86Eu/NvkvPTiVA8z8d/efiv8=;
	b=3IRF1RD3Jgl4sZoU47KEdfc83Nqu726aLVhwktB01JGrhke1kZTkD0IQ8Yzm4eur+ZeR
	 GSGtzinji4trtBi/Bq3ecznmo6b7TmHo9J3wk4Z7mXW8HthzwzGiTrvJuMQ1x0hBaz97U
	 brIUsswL7iIxkxvXA5vi2ZkxFHKU2AWKoGuF4tk+orvG0+FmAoaPj+pYqPh16eD75It2i
	 1VAXjWov144HfjDwIGtenpDHw6acHaQQFV4XLzpB4yHK3eAL5Cig+vge4WWiiqO0L2pxc
	 6BJ79H1XGnlNrzG+mHQqI8Jb3USIUT5KPkikTswV4xIS/WSQ44TyPzlbr2iFRRSWk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqyCga4v;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9454C606A33A
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9454C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqyCga4v
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f269e335eso21033185a.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758317; x=1797363117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=januWW0DiCwnOBC4+6H86Eu/NvkvPTiVA8z8d/efiv8=;
        b=HqyCga4vlaA6eApCywz9LQIgaX1bLPcExfM90jFpilgBkhMvQObJ6VEqfiFSpjF9B4
         21pbxLH1SPet1/PMTsq8xjWDwbELW/3lXZI3opyQceJ1a4t3AFfzx43WtmBuGrlDZWfl
         SW8Okqb0+QyeYUb9c+i6+QKOTdpyzmziXSw+m/Q9lCevbrgf22KsRK+5WQqFwjgSb61g
         bTvAg/3jq+/OICFgnfJCFEnvaEVku4upUW5OioKDvnobtf5m+ZEiybP2/dwrz4yk71Yi
         Pi1zBA81REcB1s3RlVdPPyQRT/X56USW6WMZCH8a44MuiimmAnysuCwdQuDC9ApAsHNq
         Xs9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758317; x=1797363117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=januWW0DiCwnOBC4+6H86Eu/NvkvPTiVA8z8d/efiv8=;
        b=0v7Mk7KKqMNCpz18m5LqLdXNd/YruslVHCbEoFktdy0Bgos/hewPSpTL433S4CsNtY
         SxXroIBQ+B58/pwyBxahVtoIOMCNaCgVbtgCOHe4jx7LWRxZhGAKH7EXS6IFSAs3uaHy
         pS5BOlFKQSZmALuzXwE39rCQhQhOKde+hR2fZky8XAs1pdg9blOZBg96F48fip6Q/NBc
         hi7Gg/20RCAVgRblde4ZJfa39YVAOtoP0A4YYePXYj4poLD2Ssn1ALtF3eq5himZ5iVF
         Bu+vxog7NomtDAeaF2Mpa5jONxETv2Y/kRCzoyFrFHU5dHFvkc42x85i9QJOiF+J+Gtv
         IV6w==
X-Gm-Message-State: APuU4Z/ErofQMvleuLaIMSIfqAbvE7htBopFVdd0+fcB5Qgt0BDHOBvP
	3QSolSIvvxZJCs44LuRO/rtAHKdvzIquTRPv/y2QNDq6fsV5hhp4BdpUftbsy7Ch
X-Gm-Gg: AZFdTZd/XZ/Hx5qDk736UUUV49m8nizicK0VV7C+D7/4xrBPPlxPRIGKUtb2EDow6Co
	8OiTm4ius6FiTO+VIu4gjn3ZJha43/72c/gF07wcWjqDyeaE9O3KzLtlYCIdmqCp7M5zwhjRh+a
	uvf7238Qi0U9ZmQaS2pN7kzcwWpfu0A+pND256qEXc/Rowie/b9QYi0cb1OkV3NoiH+fv6ZX3zH
	RmRijC72lr/VmWBjckJm70kGKPKdVC1D7ofa3g1MqGvrFPs8TOMnBzKHO5EZopH9SKTeO8Qf9T8
	aCmI2qB2dgRJJgHEuwgLYpiaZG2Q9xL6XCOg/TJ3mnBnoCxAlBBLVAlKMSSHl1f5hCeSE40zJJA
	ogDpMzXYAgqhlK98sIpvZV87gMWZG+xJblQiA6ZHfCRBhsk5H3VAhyjeP4Lh6w2FIjapDnrgFXk
	NFEfOBdPH96aA2ABQy3uaChdBV/7DK3/vJeoXa02S5IHs4cvciEP8jcCIUZVNH5KTj9LnOia/6+
	INeNuiAmnrh90nR66j5rfer36wqDX5cYjZbcJC8tSRWnc8aZxrV+mZZzxpklWE2RrfxZ2CJv5f0
	MHRiGCL5DopxhqEWGnNr4jFPzTQwyO0pxAQKhPavPAxLm2FA9ZRw267t12vIg8QbK1RsuTfq4w8
	dwcZVetEpa2twDkQcY50JvMcOuVbkaHZmcZbKwb1756dprb07haqjuWZihViEDqiSMrv3unKyWM
	r+ukm33ORY0EC3DdZDcDUBjFjXSRfsTRN9wGsDm4RMTzEuXw==
X-Received: by 2002:a05:620a:45a3:b0:949:6476:91db with SMTP id af79cd13be357-94ac2d4d11fmr108225385a.42.1796758317468;
        Tue, 08 Dec 2026 11:31:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289e3sm800285a.24.2026.12.08.11.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:31:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/3] sandbox/seunshare: bind the -h home directory with MS_REC and clear the unbindable mark in the new namespace so no mount below it is left out
Date: Tue,  8 Dec 2026 14:31:41 -0500
Message-ID: <20261208193142.31302-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
References: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-X1RWMNKV
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index bf56cc34..8d337916 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -1113,9 +1113,15 @@ int main(int argc, char **argv)
 			goto childerr;
 		}
 
-		/* Remount / as SLAVE so that nothing mounted in the namespace 
-		   shows up in the parent */
-		if (mount("none", "/", NULL, MS_SLAVE | MS_REC, NULL) < 0) {
+		/*
+		 * Remount / as SLAVE so that nothing mounted in the namespace
+		 * shows up in the parent. Going through SHARED first leaves
+		 * the propagation from the parent as it is, but turns the
+		 * unbindable mounts of this namespace into private ones: the
+		 * recursive binds below would silently leave them out.
+		 */
+		if (mount("none", "/", NULL, MS_SHARED | MS_REC, NULL) < 0 ||
+		    mount("none", "/", NULL, MS_SLAVE | MS_REC, NULL) < 0) {
 			goto childerr;
 		}
 
@@ -1222,14 +1228,19 @@ int main(int argc, char **argv)
 				goto childerr;
 		}
 
-		/* mount homedir, runuserdir and tmpdir, in this order */
+		/*
+		 * mount homedir, runuserdir and tmpdir, in this order.
+		 * The caller-supplied directories are bound recursively:
+		 * a plain bind would leave out the mounts below them and
+		 * expose what those mounts hide or make read-only.
+		 */
 		if (runuserdir_s &&
 		    seunshare_mount(runuserdir_s, fd_runuserdir_s, RUNTIME_DIR,
 				    fd_runtime_dir, MS_REC, 0) != 0)
 			goto childerr;
 		if (homedir_s &&
 		    seunshare_mount(homedir_s, fd_homedir_s, resolved_path,
-				    fd_curhomedir, 0, 0) != 0)
+				    fd_curhomedir, MS_REC, 0) != 0)
 			goto childerr;
 		if (tmpdir_s) {
 			fd_tmp = open("/tmp", O_RDONLY | O_DIRECTORY |
-- 
2.56.1

