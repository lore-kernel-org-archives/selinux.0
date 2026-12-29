Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562020;
	b=x/FeACjOFGmvMR2wxOEw0BC87Tzh1BszGIPyivvzX8BS8SKTpsav+X4+lXOFmqOYTOpb
	 2169Yrqp5LzB+JIeoVyveLeaRbbA2g3EXmtN80turOUEMGifgH0b3GASngwnoqDXas/8w
	 VKL9QKjjKETxcn3zo433/huU5Ln727f63B2NbeSX45QvWO9RUwj6Oz19y1OlA2MZq4ZKS
	 /aZffKT6YaXmYV6nkQE04Qx9JLoTePi7MWvpLnfDbTX+XAdxRO5e6XByt41lIiCQR5qFh
	 Cw5oFc4fdhcN9vfoG8er6trHdrLCcI2BSyVpON61K6/p+JSR1sDW/2vzmKZieVKATbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aKVoHai3rQvA2mkdc3Wbf4T3q4s/rstCELYIn65R8Xs=;
	b=OsJZcQE/8fEGS7nJIJUGcRsm5XyWe290+ssCJWW12K1/SjANIJX++xIoz9JhoisJl2cu
	 wbNKVp50m2dtvBGQLCD555lWtIGArvT59KfCinffxKCMD9e76de0FEBbEYe97jlX9/B2Z
	 WeTM78SyN3ULDYmaciomEssvbk8S8LDF7BR5yBQy9u9w7bLb3o1rK+gZpGEoDkp+GZ7IV
	 rb/5La0ynf6aN2S4WVujiFwuzqEIq8kYL6O6WnjQf15QBKs0R3vrXi2bQuDG2C8JqmyI0
	 I7lwf3H6IesFmjeXxMl9tdhcWiRahhnB8pd19fQK7V8bzKJMrHZeOU1OdsBRZkdfivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvHlOKKg;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959CB606A335
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959CB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvHlOKKg
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso3508952b3a.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562019; x=1799166819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKVoHai3rQvA2mkdc3Wbf4T3q4s/rstCELYIn65R8Xs=;
        b=WvHlOKKgkeIHSy4rStCgyJEgVXwKJIBB7jvcZ3mQscG8ioe0i/VETbA7xzSn0qEQlI
         vbTO2zM9DJoo3Ph7CjMtjr6Symn2DjMbwxuf6H0m06gDR/JuFz11FHxK6tkITXjq1vum
         92BPhkicwjS1t2dwm2TZDGlaeTYJwaT0dzSwDgNIYLJ/7uXlZt4BTRVEDLlHMey6YJoE
         NznnAuHgkXErR62Dk4w/AsAPA7hc/EPr77isvcAhznt/a0AGPuu/9jkR3RW3LsfGv7s5
         x0XBs5pvcEh4T0MeRG7ap96ELnhnsGyvrDlzXiPKtww7DWJ5NEn891Id1MAw68Y5Leeu
         zDLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562019; x=1799166819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aKVoHai3rQvA2mkdc3Wbf4T3q4s/rstCELYIn65R8Xs=;
        b=nw94ZOAkLAFOkyzipUh2Qi+C+D8+DVMk7pKpEbxAPzOmCCtomffdIj05YAOU+89f4S
         qy0femFvbtCdtnAAwzcKLV/k6uDReuvvhb1yTJI1jEzrkOQVmmdtU3fMmtpR0pAah6NG
         L5m/ABWskASuvTq/Gcw2GnlB5c3IOm5a+hrxtHjo8rzl7jqyLDC4DZx47mL26VyQ2zd1
         6dEz8FG44f8icXWF0JI4l1ctIvxry9m2NjTFA6+xWADtCLVmRdFnxeCguy8zDnbrKph1
         XVfem4dEKd3Aw91yrRYp6CGSGHANj5W1SuXnij1lM/JmxHjDJpJXfd/YlnvicZwvUtM1
         iDMw==
X-Forwarded-Encrypted: i=1; AL+hErEwwxZKuH+qEaCEsUTKk9Rl7Tx7SCQqccI3AnVB/bYwJ1xTX2qHoYeppZ9Sep+q6P4/VHoJu9Gc@vger.kernel.org
X-Gm-Message-State: AB4q+uHdguXQsDVY+dEkxyznPErG2k+f7WuTtKMF5Ip5XyhNhlmawd5P
	rAaet74mjr9id7Fm03DTnIhiPdOXZiMrfZlw0WLf8zz00CVk5d0KsBN0
X-Gm-Gg: AZFdTZeIrfm6didmcc8gHCcfOKpZh05QxLdqeIPhdRN9HXDueSakpYq8mg18SIK5ZgA
	09HMTkg2myQj6lvU0xDOEYFOfnOrfd+VcwaU28SijJGeguW/ZY+aiDxeRjQy40X4IfnbIEr+dcQ
	EnFBA43OGNX7AlC9+HJc6ekGMhG4tl2nTZRiiNqnbN/zC9JLA4Bpgkbirm+E/9BHq1LWs9ZtRuA
	b3uHZMCUgBIrwKylO4hd7sAajX90qlLXlhlnHy4fNWaXLixfgo5z0rX46BR3RA7rb7S7WLHvQhc
	e1lVt2KmmVuADUr7XbZR5aHavGKNaQUQk+fc6QgILwYryzBNYl76QEp3A55rb2c2O3UB72mVDRS
	dMxaCrokaqCPMVVjecB8qHfbjlwW/d01xYcShG3YQYi8/21w1YoZ/VrdWNUHpvpqlz8ZKhReY3g
	aZd0uoX9w0TDm82EX/Z1fkIBLVIwC4vrmzouCiJhZ7XnCNTx4gVuz9VDYUMsq08tsdmG3DcMhws
	aHRYCDU0Fbn/fGO2iSNCAG6xS7JbamxT/VZEl/TMVdRcvAGiU3RNXnpR7ZOtPdR0dPNjAiiZkjD
	2868anhAjTlsE2FyyQhschCC05ymSUsDyZtGXK2TYoSM0tqmpi5wKZZw400B9nRmcXO0klw054l
	d4wQKYfEuA3uWtPd3lcWU7xF/5MMIGXG+3AaAKlKW0PaaT4Fx9bZlam3uzV4T6rqQQaC2AOM/hn
	U=
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr11616729a91.29.1798562018595;
        Tue, 29 Dec 2026 08:33:38 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:38 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 14/14] Documentation: Describe Full Mode Labeled NFS on the server
Date: Wed, 30 Dec 2026 02:32:22 +1000
Message-ID: <20261229163222.2650404-15-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

Add an admin guide page on setting up Full Mode Labeled NFS on the
server, the LSM policy it needs and its limitations.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |   2 +
 Documentation/admin-guide/nfs/index.rst       |   1 +
 .../admin-guide/nfs/nfs-labeled-nfs.rst       |   2 +-
 .../admin-guide/nfs/nfsd-labeled-nfs.rst      | 208 ++++++++++++++++++
 4 files changed, 212 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 3bc798148b98..26d4bca51bc1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -638,6 +638,7 @@ Kernel parameters
 			   label, so it is for testing only: it needs
 			   CONFIG_SUNRPC_GSS3_LABEL_TESTING and can only be
 			   set at boot or when the module loads.
+			See Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst.
 
 	auth_rpcgss.gss3_trusted_hosts=
 			[NFS] The client hosts the NFS server trusts to
@@ -4443,6 +4444,7 @@ Kernel parameters
 			module, loaded after the LSM's policy.
 			Format: <string>, an LSM context, such as
 			system_u:system_r:nfsd_unlabeled_t:s0 for SELinux
+			See Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst.
 
 	nfsd.inter_copy_offload_enable=
 			[NFSv4.2] When set to 1, the server will support
diff --git a/Documentation/admin-guide/nfs/index.rst b/Documentation/admin-guide/nfs/index.rst
index 66b93ccb6676..fc1892c19665 100644
--- a/Documentation/admin-guide/nfs/index.rst
+++ b/Documentation/admin-guide/nfs/index.rst
@@ -10,6 +10,7 @@ NFS
     nfs-rdma
     nfsd-admin-interfaces
     nfs-labeled-nfs
+    nfsd-labeled-nfs
     nfs-idmapper
     pnfs-block-server
     pnfs-scsi-server
diff --git a/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
index 72029ff1d300..304da2298157 100644
--- a/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
+++ b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
@@ -8,7 +8,7 @@ In Full Mode Labeled NFS (RFC 7204) the NFS server enforces mandatory
 access control (MAC) on each request with its own LSM policy, applied
 to the LSM subject label of the client process the request is made for.
 The client tells the server that label with an RPCSEC_GSSv3 (RFC 7861)
-label assertion.
+label assertion. See nfsd-labeled-nfs.rst for the server side.
 
 
 Mount option
diff --git a/Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst b/Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst
new file mode 100644
index 000000000000..4db7bdcf36ac
--- /dev/null
+++ b/Documentation/admin-guide/nfs/nfsd-labeled-nfs.rst
@@ -0,0 +1,208 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================================
+Full Mode Labeled NFS on the server
+====================================
+
+With Labeled NFS in "Limited Server" mode (RFC 7204), the NFS server
+stores and returns file labels (the NFSv4.2 ``sec_label`` attribute,
+enabled with the ``security_label`` export option), but only the
+client enforces mandatory access control (MAC). In "Full Mode" the
+server enforces it too: it learns the LSM subject label of the client
+process each request is made for, and performs the request as that
+subject, so its own LSM policy decides what the process may do.
+
+The client conveys the subject with an RPCSEC_GSSv3 (RFC 7861) label
+assertion: it asks the server to create a child of its RPCSEC_GSS
+context, bound to the label, and makes the process's requests with the
+child. RPCSEC_GSSv3 needs Kerberos (``sec=krb5i`` or ``sec=krb5p``).
+
+The Linux NFS client asserts labels with the ``gss3label`` mount
+option (see nfs-labeled-nfs.rst, which also covers what happens when
+the client's and the server's policies differ). libnfs supports it too.
+
+
+Which labels to believe
+=======================
+
+A label is only worth believing from a client host trusted to enforce
+it: a user must not be the one to say which subject the user is. With
+RPCSEC_GSSv3 multi-principal authentication the client host makes the
+request on its own context, authenticated with its host key, and
+proves the user's part with the user's context. The child then acts as
+the user, with the label the host asserted. Multi-principal
+authentication needs ``sec=krb5p``.
+
+The ``auth_rpcgss`` module decides which labels to believe:
+
+``gss3_label_policy``
+	0 refuses every label assertion; this is the default. 2 believes
+	a label only with multi-principal authentication from a host
+	listed in ``gss3_trusted_hosts``. 1 believes a label asserted by
+	anyone; any user who can get a Kerberos ticket can then claim any
+	label, so it is only for testing. It needs
+	``CONFIG_SUNRPC_GSS3_LABEL_TESTING``, can only be set when the
+	module loads, and logs a warning when it is.
+
+``gss3_trusted_hosts``
+	The host principals trusted to assert labels, separated by spaces
+	or ``;``. Each entry is ``principal[=label]``, both glob(7)
+	patterns: ``principal`` is matched against the host's Kerberos
+	principal (``name@REALM``) and ``label`` against the label it
+	asserts. Without ``=label`` the host may assert any label.
+
+	The principal is matched as the server's GSS daemon reports it.
+	gss-proxy, which current distributions use, reports
+	``name@REALM``. The legacy ``rpc.svcgssd`` reports a host-based
+	principal such as ``nfs/web1.example.com@EXAMPLE.COM`` as
+	``nfs@web1.example.com``, without the realm, so that a host of
+	that name in any realm the server trusts would match, and a
+	principal with no instance, such as the Active Directory machine
+	account ``WEB1$@EXAMPLE.COM``, not at all; trusting hosts needs
+	gss-proxy.
+
+For example, to let the web servers ``WEB1`` and ``WEB2`` assert only
+``httpd_t``::
+
+	options auth_rpcgss gss3_label_policy=2 gss3_trusted_hosts=WEB?$@EXAMPLE.COM=*:*:httpd_t:*
+
+A label is turned into an LSM subject with the LSM's own context
+syntax; only label format specifier 0, which carries the context
+string unchanged, is supported.
+
+Setting the parameters
+----------------------
+
+Set the parameters when the module loads, in a file in
+``/etc/modprobe.d/``::
+
+	options auth_rpcgss gss3_label_policy=2 gss3_trusted_hosts=WEB?$@EXAMPLE.COM=*:*:httpd_t:*;DB1$@EXAMPLE.COM
+
+Separate the entries with ``;`` there, or put the whole value in double
+quotes if it has spaces; ``$`` is not special. ``modprobe -c | grep
+auth_rpcgss`` shows how the options were read. If ``auth_rpcgss`` is
+loaded from an initramfs, rebuild the initramfs after changing them.
+
+An invalid value at load time, such as a policy that does not exist,
+policy 1 without ``CONFIG_SUNRPC_GSS3_LABEL_TESTING``, or a list that
+is too long, makes ``auth_rpcgss`` fail to load. nfsd depends on it and
+does not start either, and no Kerberos NFS works on the host until the
+options are fixed. The kernel log says which parameter was refused.
+
+While the module is loaded, root can change both parameters in
+``/sys/module/auth_rpcgss/parameters/`` (quote the value in the shell,
+since principals contain ``$``)::
+
+	echo 'WEB?$@EXAMPLE.COM=*:*:httpd_t:*;DB1$@EXAMPLE.COM' > /sys/module/auth_rpcgss/parameters/gss3_trusted_hosts
+
+A value that is refused leaves the old one in place. Changes made this
+way are lost when the module is reloaded or the host reboots. They
+apply to RPCSEC_GSS_CREATE calls made afterwards: a child handle already
+created keeps its label until its client destroys it or its context
+expires. To drop the existing contexts at once, flush the context
+cache; clients then set up new contexts, and new children are checked
+against the new settings::
+
+	echo $(date +%s) > /proc/net/rpc/auth.rpcsec.context/flush
+
+``gss3_label_policy`` takes a single value. ``gss3_trusted_hosts`` holds
+at most 1023 characters; a longer value is refused with ``ENOSPC`` and
+the log message ``gss3_trusted_hosts: string doesn't fit in 1023
+chars.`` Within that, there is no limit on the number of entries.
+Each entry has one principal pattern and at most one label pattern: to
+let a host assert several labels, list it once per label, or use one
+pattern that matches them all. A label is believed if any entry matches
+both the host and the label. glob(7) patterns let one entry cover many
+hosts, such as ``WEB?$@EXAMPLE.COM`` or ``*$@EXAMPLE.COM``.
+
+
+Requests without a label
+========================
+
+A request whose client asserts no label, such as one with ``sec=sys``
+or from a client without RPCSEC_GSSv3, is performed as nfsd's own
+subject. For SELinux that is ``kernel_t``, which is unconfined, so MAC
+then only applies to clients that choose it. The ``nfsd`` module
+parameter ``default_label`` enforces labels on all exports: such
+requests act as the subject it names instead::
+
+	options nfsd default_label=system_u:system_r:nfsd_unlabeled_t:s0
+
+It applies to every export, every security flavor and every NFS
+version, and to local clients using LOCALIO, where the local process's
+own subject also needs the LSM's permission to act as it; without it,
+the client's I/O goes to nfsd over the network protocol instead. If the
+LSM does not recognize the subject, or it is nfsd's own, nfsd does not
+load. SELinux recognizes no label until its policy is loaded, so nfsd
+has to be a module that loads after that, not built into the kernel.
+When it loads, it logs::
+
+	nfsd: labels enforced on all exports: requests without an RPCSEC_GSSv3 label assertion act as system_u:system_r:nfsd_unlabeled_t:s0
+
+
+LSM policy
+==========
+
+nfsd must be allowed to act as each subject. For SELinux, nfsd runs as
+``kernel_t`` and needs the ``kernel_service use_as_override``
+permission on each domain clients may assert, and on the
+``default_label`` domain::
+
+	allow kernel_t httpd_t:kernel_service use_as_override;
+
+The policy for the asserted domains then governs what their requests
+may do: opening, reading and writing files, creating files and the
+labels they get, relabelling with ``sec_label``, and taking byte-range
+locks (the ``file lock`` permission).
+
+Denials are logged as usual, with ``comm="nfsd"`` and the asserted
+domain as the source context.
+
+The LSM has to check what nfsd, a kernel thread, does as another
+subject. Of the LSMs in the kernel only SELinux does: Smack does not
+restrict kernel threads, and AppArmor cannot make them act as another
+subject. Without SELinux, nfsd does not load with a ``default_label``,
+and it refuses every request that asserts a label, rather than perform
+it with nothing enforced, and logs once::
+
+	nfsd: labels are only enforced with SELinux: refusing requests that assert one
+
+A client asserting nfsd's own subject is refused too, and that is logged
+once as well.
+
+
+Limitations
+===========
+
+- A client holding a delegation opens the file for its processes
+  without an OPEN. The server only answers the ACCESS calls the client
+  makes with each process's label, which check reading, writing and
+  executing, but not SELinux's separate ``open`` permission. With a
+  directory delegation the server sends the client the names,
+  filehandles and attributes of entries added to the directory without
+  checking ``getattr`` as any subject, and the client answers ``stat()``
+  from them. Data the client caches is not checked by the server at
+  all. The client host is trusted to enforce its processes' labels for
+  what it caches. ``sysctl fs.leases-enable=0`` stops nfsd granting
+  delegations.
+
+- The client caches the server's ACCESS answers for as long as it holds
+  a delegation. So that a change of policy reaches new opens, nfsd
+  recalls every delegation when the LSM reports a policy change, once a
+  request has acted as an asserted subject or as ``default_label``'s.
+  SELinux reports one when policy is loaded, a boolean changes or
+  enforcing mode is switched.
+
+- With a pNFS layout, clients read and write the storage or the data
+  servers directly, and this server's LSM sees none of it. A change of
+  policy does not recall layouts. Do not export with the ``pnfs`` option
+  where labels must be enforced.
+
+- While processes with different labels have the same file open over
+  NFSv4, the server opens and closes the file for each read or write of
+  all but the first of them.
+
+- ``gss3_trusted_hosts`` is a single module parameter of at most 1023
+  characters (see "Setting the parameters" above). Glob patterns keep
+  the list short; a site whose trusted hosts and labels do not fit in
+  it cannot list them all.
-- 
2.56.0

