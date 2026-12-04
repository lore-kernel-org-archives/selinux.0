Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.217.192.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385717;
	b=GotOnLtzi9N5TuTp7jCUBqSUxd5nojrSl9m/TdIg+aTW95tcb9OWBdjEBsvrZoTe1c6Z
	 mkzLE6fgPTvCBRT15padbS7e0m5/2O55/coYoFgkbmkwlcOK2FcDmL+cKmjzroUJxDFhJ
	 XwXXAEmlZ1IFb3E9YfbkPt8ElRhldopaQzOiLfBxsbnDaJO1skOuruowEp7ht6Iv5esYf
	 6+c1W72/GU5D5mra6Gla2LWJhaFF0z1E0107+sfEK02JKyMXwokTVrI8HextHPO60CaCG
	 AU+EVPX47lxnDXUto2rMPMXixm1E3Yy2+AGXlHna8Dw5PvkZqNmBoFYeZKPrOupkc2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385717;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Hostingpalvelu-MailScanner-Information:
	 X-Hostingpalvelu-MailScanner-ID:X-Hostingpalvelu-MailScanner:
	 X-WePanel-MailScanner-SpamCheck:X-Hostingpalvelu-MailScanner-From:
	 X-Spam-Status:X-Spam-Flag:X-AntiAbuse;
	bh=dzqDVajVikU4AJVFoxJQmFMvLAQov8N0hI/4uCfZ+i0=;
	b=VEpkTA1DNa1hh/fIPnQaYIWnh3iv3L5SA/v0EKQkHX05jZT2wY41P5OihCZ+lLuFJAut
	 8/qac8jM8JQk9Yc2jQxsaGVvBWqn3xW0TeYbOhQOpvyB5xNVM9oUB/YaTA6LMZKQ5lMJv
	 uAKCXm8zNy69UcwZvW+agzqLo0ewaC9xWiFK6hVGAp9ADJ/MOgTqDln61BJ1Ytr/Bcn5J
	 gN/PVIcTmkCLx576ePucY9yq2ng9e1yq/F0VES9NJ90OJh+T8kHtd6V3QyVQ6VlrTNllz
	 p3lCIgNbjF6vAA3ixt3QfDg18FpKXAMINDRMXbmKwFLeh5qA1LJuDMEL2Eb+g7OFPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kolttonen.fi;
	spf=pass smtp.mailfrom=kolttonen.fi;
	dkim=pass header.d=kolttonen.fi header.i=@kolttonen.fi header.a=rsa-sha256 header.s=default header.b=Np65dE5L;
	arc=none smtp.remote-ip=31.217.192.49
Received: from mail35.hostingpalvelu.fi (mail35.hostingpalvelu.fi [31.217.192.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7DD606A336
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 12:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kolttonen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kolttonen.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kolttonen.fi header.i=@kolttonen.fi header.a=rsa-sha256 header.s=default header.b=Np65dE5L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kolttonen.fi; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dzqDVajVikU4AJVFoxJQmFMvLAQov8N0hI/4uCfZ+i0=; b=Np65dE5LThH7szycAx90fgI6fM
	HXENowOkbSD0CJTcMkQKjC8R9UfRPPMR0bhil3Ri8Idhs+w4bodP1z03da2P3RN98PmbWb47BqBFf
	lnTHrmE0RXBhcAny0gJcz/mhGfIkiUlIci93Juo0aU7aUe4aoN6dJeKK74RhxqenM6VR8qcj2apBE
	1rK2xY8Y14Xw7ovv2BZrKFpnCcgaCRsouKFFOxqprWd+QxcoM6ybAQ6jY86NITjRyA/MZek+4CygW
	JP8Q3WQpgPe2/g7BL1zEYR8Cko7KDVhc1aTATp3aD3+AhKfQoRPVCikjMLF+iBP6U4Vh+yzcO4nO8
	/ESlOi5w==;
Received: from 84-253-200-213.bb.dnainternet.fi ([84.253.200.213]:2526 helo=00-E0-4C-68-00-17)
	by cloud35.hostingpalvelu.fi with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.97.1)
	(envelope-from <kalevi@kolttonen.fi>)
	id 1xZRyy-0000000EGaz-3z2E;
	Fri, 04 Dec 2026 13:01:45 +0100
Date: Fri, 4 Dec 2026 14:01:42 +0200
From: Kalevi Kolttonen <kalevi@kolttonen.fi>
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, plautrba@redhat.com, omosnacek@gmail.com,
	jason@perfinion.com, jwcart2@gmail.com, cahu@suse.de,
	jsegitz@suse.de, tweek@google.com
Subject: Re: [PATCH 01/19] newrole: re-open the tty via /proc/self/fd
Message-ID: <axKrpnVB8EM5CuAp@00-E0-4C-68-00-17>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
X-Hostingpalvelu-MailScanner-Information: Please contact the ISP for more information
X-Hostingpalvelu-MailScanner-ID: 1xZRyy-0000000EGaz-3z2E
X-Hostingpalvelu-MailScanner: Found to be clean
X-WePanel-MailScanner-SpamCheck: not spam, SpamAssassin (score=-0.739,
	required 5, ALL_TRUSTED -1.00, KAM_DMARC_NONE 0.25,
	KAM_DMARC_STATUS 0.01, TVD_RCVD_IP 0.00)
X-Hostingpalvelu-MailScanner-From: kalevi@kolttonen.fi
X-Spam-Flag: NO
X-AntiAbuse: Primary Hostname - cloud35.hostingpalvelu.fi ; Original Domain - vger.kernel.org ; Sender Address Domain - kolttonen.fi

On Wed, Dec 02, 2026 at 08:25:30AM -0500, Stephen Smalley wrote:
>  	/* Re-open TTY descriptor */
> -	fd = open(ttyn, O_RDWR | O_NONBLOCK);
> +	fd = open("/proc/self/fd/0", O_RDWR | O_NONBLOCK);
>  	if (fd < 0) {
>  		fprintf(stderr, _("Error!  Could not open %s.\n"), ttyn);

The error message on failure still refers to ttyn.

br,
KK
