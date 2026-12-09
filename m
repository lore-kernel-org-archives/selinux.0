Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828012;
	b=4/KC9MqED/53wBlofz9yY1bsMIQ+S8jZteQEPp8JOSbTROk4HlGtlCBrVO07wd7oVRVG
	 rpjdRf28ITtxXninSbzkSqxxZ0ph+c4+Hi6Zd19deyWv1lBPJ4MsgdmjeChmSoDqLAup4
	 7YK9Pb2p9UMuniCx5t3eLJvagVpsWjaCnxcwxU3De80ivghSLVV66cWyM9GsMuHIvXAbY
	 ATxSInJIifyHvXDxz8r6IHu6pX7LEvpO0P+HYdZsSmu03VhZbDccvuHAvnAXHtGzGgdp+
	 39cypZbOd46JiHFW694Q4hTIVXtM1KVpaKyfdLL4NsKOik3sRqVYTaXF/+e5KX/SqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828012;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	b=mOCKCk+zCnmKfioFogeUrLmjxVivwNY1IGqhBd7wpwUvoiUPKd8HG3h3FnbZFzzDctKq
	 X2viH3mY+3KwPYYh9QZ+HVyKhmmuF6On51XvqNhFTXCDjccRORfYJCFYdKDHW0udRV4C9
	 5Au9Wfp9T8mDwyg2bWEbkkobshveYvilr6klgWbcntNgm9GdVa+D36KGWHEE/fiOq+hL+
	 tt9uiLeakrBzLAPdaqNTwlcT76Q+IYGBBfsMOATCtCVKMCQlI3WuY9HZWrWbaQXLOgbMN
	 anrjhCYaQgV9S+M5O0YMX6pwS4Tkg3D73TYdSTXWio9Ne+9hQx888/uomOHTQ6dYR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S61t4gFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23717606D089;
	Wed,  9 Dec 2026 14:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S61t4gFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4FE21F00A18;
	Wed,  9 Dec 2026 14:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828011;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=S61t4gFVsRmgfwtj9D3oadtt4Q2NVb4vaY50COz+KsFlw0RoxjI0CCFXQRRKV78ic
	 /yDB4v55WBaHTsQlPYpfrmOmt5hKMhze+0xF3cvxCWb2QPDxanDdvT3fadNKVCsVHB
	 XlOO/l8GKma0Y/62L5zkyD9Lxg0ipmc2RL8ZcJmIBbJL+fH6ozg3S9g/HAy+6iYffV
	 mQrFIJu0Squzrt424sb1wwcNZpQqbnQ+UPa9oybtSFvOqdlc0/2pqPJm6MTNQrDB63
	 vMKAOWuzx+bp3PE14IVYfGJioyPoslM6z/9U9JFq5AuQcfytJ9h357Zm/NM1WGYNO7
	 IT7KCH9+Ck4/w==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:54 +0100
Subject: [PATCH RFC v3 11/26] bpf: mark bprm_revalidate_files as sleepable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-11-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rPPS1sDO2Bgw335yezNfrliLxDbc2OtIPZHSnEHhBrg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWskgwiqJP0zn+nFfZfZTLpdf+QAN1iDHcqsZ
 /GouPf+clCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrJAAKCRCOsFbVPuyx
 LaSlEADiYlm7cEBTYDdc3Y7cmBj8kr9oVC70xtPSmScw1PU3YytXXywtBtBXV2GL036eKnrzwJR
 6ZkxTPGODZkkKToTFbUnzcXB4YP7O/zcVjjQ0muS2ucDT+TEjrjcTYV9idvtMG0il7tSfldS7Sz
 jbtrgqgk4FWNmsIK/baxQkJRrBT/Zmbm6+1x09G+ULI7AvVOq5RnV/FTVthcSnF8CmSE8xlHTFE
 +1kXbaPMPIRcIJ0CqWemF4NmzX0qZHO2PYcPc3PArG2K+PlxO74qQWNqz8l3sdLee5sYdfeIAgp
 Om2sxIoUrteU64EoSktI0pUimIOnt4UeUKBfolkb3rs4urGgm6usEkAqO8J504L2FY0HrzHHe+W
 cHkaEUJp7ofls8/OpydgB45ja2E2pqMjEuYdALIk71G3fmBFcwx8BruyZHowvAAVQbQvHI5F10u
 n8rfHgTp+JuWqhxtxnOgCRYInI+g4/8HKXFM+PMgRxGHD1wZFP3XRqO2S6zhLD58WCCaTBTtnIo
 vU9jVteZXV8uotgBBL/G8yq50e2grFBkiIhfHnpEC8SOa8DrmOCxrxoautzB2Xiy4RUVz5MhNCt
 0D7Xtj9axZYVSAsvgEzZLD9OYWy61HkBMLUzvyZrvXI8sZH/TcWNO6GFNw5+CAXFVH81j4t9ZjH
 tV2gNk+qxfFmgDQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The bprm_revalidate_files hook is called from begin_new_exec() right
after the close-on-exec files have been closed. It only exists so that
an LSM can revoke inherited files before exec_update_lock is taken as
that may block on the filesystem. So it's always called from sleepable
context.

Add it to sleepable_lsm_hooks so that sleepable bpf lsm programs can
attach to it. All the other bprm hooks are sleepable already.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..be9a1d04ed3f 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -324,6 +324,7 @@ BTF_ID(func, bpf_lsm_bprm_committed_creds)
 BTF_ID(func, bpf_lsm_bprm_committing_creds)
 BTF_ID(func, bpf_lsm_bprm_creds_for_exec)
 BTF_ID(func, bpf_lsm_bprm_creds_from_file)
+BTF_ID(func, bpf_lsm_bprm_revalidate_files)
 BTF_ID(func, bpf_lsm_capget)
 BTF_ID(func, bpf_lsm_capset)
 BTF_ID(func, bpf_lsm_cred_prepare)

-- 
2.53.0

