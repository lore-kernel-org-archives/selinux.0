Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563956;
	b=FkwG5bd6TXiEsUKMXDLoNMXJqHfreIlC3DLau2Tk/C4Takwb3UFJosiebbWQNKSrM6EP
	 v49ezMIZceWNgimz8YTJIT+fvoL/spT/Uxo6sR11oPMtmhsaTNffUjzNUo6vryLZUcYrD
	 WKGPnMTW0yLTBTAdaM5OJFJun4UjX+7VMROFxFj4ZPOntAIwOvTG6giQS/0ffabP85pen
	 iuIbBWZOAwx0w168dcb9IwAmcJZ/e5duz/ye2C3vI/dVVokOdwNvYzQN+ohf9CL4tREeZ
	 3SSxYRqq7RYMXjx0NAFoWxxV/LECyLkpeyAvtm0+aMnExD7rD6Td8umjVaM68fnUmmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wpNOep4Hp31fN+/4XLlafIx1eaPzDUaBkb6W1WwfFAQ=;
	b=xWnD7PNtH7X/MM8SVMxuUsZSHBktfnduXc4mnikbD8Pz3CpnIGuqXwBBJwje4hFCPLee
	 +9WbOtvnvpplYD42Jt6bO+6+tQlyxUDMrZJzpa3KDmKuYAUAp47nHQaUFfaqsk9sfOuNI
	 TUCC5YokYWqFBpsy9cyB32jB8Nqd2NPQr730I0K35AZwKMNuTYQJrvaIou5wu5Sf11Xv3
	 rIrxMdYguVXw0CJi0e7U2OPON3r5kb/dOhAkkvvyCHSDnbcutD1y1uljAbDLMelWbt5SK
	 Qh2i1alBqXz12lwTOBU4GmLKM+7gNAMReaVNIRx+xIlSoQjxtbnqcuYzFRliWFBKfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAgO9RjF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BA1606A31F;
	Tue, 29 Dec 2026 17:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAgO9RjF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5AC31F000D9;
	Tue, 29 Dec 2026 17:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563956;
	bh=wpNOep4Hp31fN+/4XLlafIx1eaPzDUaBkb6W1WwfFAQ=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=kAgO9RjFK/C6a7R1l6GnfR9ZjwoxRbLP7+vKQv0d4Y6rn22R4jfHjviYxN7doksNd
	 8wVGppkDr92k28rwVSiZRJA5oVgtl7GQpAM76LRCZJ434LOuZQC5e2kYM79tR0KZ8o
	 q3X0wrmqd/iYFhIsbT/3kYiObSSxm2dqC2ck1ZmBUnl8M4gKG3MeBB624UsT7IN+m7
	 G+OuWxxEtpqY3NVDqBE0ye5kZGV7K/xvH/Wxo2thnw3oSxJJjcrZR4BpVz/SASn7Zt
	 dLw9a1P4i9NXxabHKJofH2lsJ+GAv8sxlyKrSohdt5BbVjGDa4q4FBjE+B9V2mLXY4
	 TrRxBne3PRqnA==
Message-ID: <sashiko-outbox-291877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/14] Documentation: Describe Full Mode Labeled NFS on
 the client
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-14-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-14-ronniesahlberg@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:05:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nfs: nfs4_proc_write_setup() and commit strip gss3label via
  SP4_MACH_CRED
- [Low] Documentation: nfs: nfs-labeled-nfs.rst omits unlabeled
  machine-cred ops
--

commit d1caa4a4cc24d5bdcfd2dc669b380816369fb373
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

Documentation: Describe Full Mode Labeled NFS on the client

This commit adds admin-guide documentation for Full Mode Labeled NFS on the
client, covering the gss3label mount option, rpc.gssd requirements, policy
interaction, caching, and limitations.

> diff --git a/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst b/Document=
ation/admin-guide/nfs/nfs-labeled-nfs.rst
> new file mode 100644
> index 0000000000000..72029ff1d3009
> --- /dev/null
> +++ b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst

[ ... ]

> +- Writeback and other requests made for an open file carry the label of
> +  the process that opened the file, at the time it opened it.

[Severity: Medium]
Can nfs4_proc_write_setup() and nfs4_proc_commit_setup() strip the opener's
gss3label assertion when a server grants SP4_MACH_CRED for writes?

nfs4_sp4_mach_cred_request asks for OP_WRITE and OP_COMMIT, and
nfs4_sp4_select_mode() enables them when granted.  Both setup functions call
_nfs4_state_protect() without checking server->gss3_label, switching
msg->rpc_cred and *clntp to rpc_machine_cred() and unlabeled cl_rpcclient.

Current Linux nfsd strips OP_WRITE and OP_COMMIT from spo_must_allow, but an
RFC 5661 server that grants them receives unlabeled writes and commits.
That either bypasses server MAC re-validation under a permissive default
label or fails writeback with EACCES.

Skipping SP4_MACH_CRED write and commit protection when
server->gss3_label !=3D RPC_GSS3_LABEL_NONE would keep the opener's label.

[ ... ]

> +- Requests made with the client's machine credential carry no label:
> +  setting up the client ID and session, lease renewal, and, when the
> +  server grants ``SP4_MACH_CRED`` state protection, the cleanup
> +  operations CLOSE, OPEN_DOWNGRADE, LOCKU, DELEGRETURN, TEST_STATEID and
> +  FREE_STATEID, with any GETATTR in the same compound.

[Severity: Low]
Does this list omit other operations that the client sends with the
unlabeled machine credential?

Even against Linux nfsd, nfs4_proc_secinfo() and
nfs41_proc_secinfo_no_name() use clp->cl_rpcclient and
nfs4_get_clid_cred(clp) whenever _nfs4_is_integrity_protected() is true,
which holds for the krb5i and krb5p flavors required by gss3label.

nfs4_sp4_mach_cred_request also requests OP_WRITE and OP_COMMIT, so unless
state protection is skipped for labeled mounts, servers granting them also
receive unlabeled WRITE and COMMIT requests.  Listing these operations helps
administrators account for them in server-side default_label rules.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D13
