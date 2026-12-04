Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391717;
	b=129hPCZxAeoDQi2Mz705T2Z5mL/k9TkR945TSPJ9K+1LnRaYGMLtsUpcMJKagM6JX7F4
	 CHLnY9ewPB9oKz2vaYwqw6f9Wzdf31KZTIBWDtpOBeZFSGQ7NXQDiqo6+bRkq2jcm+k4p
	 wL2o3O3fNrSUjLrv8BudFOUgmNEr0+ljURludPQAjUkr2AMGT7c44zT0SrQ7Ih25S4bzP
	 crL2n+4lpLs+HoxgSmcufvEgp9wc5cpf6xro8T1N2fi3wUPMLNIyB6rTa5LgJLgViI8QS
	 0N25c3XKtvjBfN0J2BBT9fFI8sheJfsqVYSY8tv9Ow9sWJ0yxS7RqcNUKAJpJj1tbLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WkjGOfPuqAXWPzQOvmhJ+UMs2TRnnCnrKe6awoiD8dw=;
	b=dvX4+P5mb1HBwpEqq0KxR0esVrmLhZIhXufQnIHR77clovPifH0Dz4/RYFrIMOg9DSQ3
	 B3zhc4h0Rh4otbZ26Um7MJseTc8/eY5ryMBUIaZpK3yHXHyzTbiEhUJGL1F/OHG+7VIU6
	 BiJpwKUBMasEpzeqpEdcHdn1HoSPDCOvUDmKCLE0auKLTR4h1iHKLz7a7qDvh64f+CQq3
	 vN3rkEELXy97dBIOPggTNqIH9Z9hi7N/1crwWC0uYjELdMo53MF3UanvPOdl7rhIhB6O7
	 x0Map6fF8yEoaNRmeJQTbsucOWef3pC+nmL5iyZa3w4ANzrszb6OsAZY1MRw2oWOUZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/mmC8PB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9B4606A32C
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9B4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/mmC8PB
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-677bc4704cbso975867d50.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 05:41:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796391716; cv=none;
        d=google.com; s=arc-20260327;
        b=m0qE3USa5OxvQx3pTZR81WtKi7kjHAlTbdx0GollJqONt+oKE5sl+VO7CORR8OiXDi
         voLdxnXo8rtR91AYw0PJBPFMjmiIhVeKXQ3lyEkEDiAUL4Ynm46/2RslJ+y0WeNvJU4C
         aPoZo994JbSU3LtoYoCqHI4yTpYYFmDTN/dRr0k3cVpPFR8ddZ9yPn+0WBUdmUMVIZwM
         5q9Kt1YJDnX8ITEELKKIQjamCD7Wb2VL5K007edZcIH1iVQyAwd3qj1VitaDq21oJiRn
         1N2SwwYG2wmD31tPVnz4AzafqJMFrjfHEhQmv2JnFAghnSM1JGjnNFY+8DLq4vyyR/OC
         VaqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WkjGOfPuqAXWPzQOvmhJ+UMs2TRnnCnrKe6awoiD8dw=;
        fh=yHAO63+Ci49XJhVUoxEqQvlibk0SIEYI6A5A6NtzxkE=;
        b=cxX+jmS/ixjLjRTaxeqGaT6847FTbUuOLo3t6IEP43dJIL9nCN6hJPwms4a0bnLGQ2
         +CADjjrBip/pxPat3tcFwAqo+hmba66OurFdq76lQQS2FvV04xRuZEOhSi6ZGzY6nmSt
         hj7CxR/5+qPg4RU5joQIrUwQslSNNGkHfMuYHInVZljJeG1+ct8PFQIIeSUIPBhfye17
         bYer/DUUz6RkBSl8H3kywt5zQbChvX8nYGSV45oaJWgGOJ8Zbe/Q0aHF2KWyYCFgPm4w
         +9Ppnb2tdYcU086Kf9LexTjkZne1LYJHV6TE2sv3hudxaBliDvQTRYRIrobC1dGdR+wu
         pdSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391716; x=1796996516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WkjGOfPuqAXWPzQOvmhJ+UMs2TRnnCnrKe6awoiD8dw=;
        b=l/mmC8PBLSOzFF8TyZqk5X+VTXik69qp//lQrPM5rvfjC3DQ2dqjZVUrWw3Bl2M7nm
         /A6/OYUsJDcuL4NTp+gb5OSb6ISfUKDIMTObWTqLNd+HlpIEaVqXAgW8jQf5kuyrJdUP
         CPt3OLvMaptL8zHZH3JRnfGE0MuS+7X/FEmvulH9Yj8nSD/xUJv15RmFw4+r64KQsHOu
         FMEOagbRZEMS0JmuUi0Mv+57NmNZ0y4PTmdgEe0EoQWWo5oIK3EVyyfpGvE62Llw1e0E
         h2h9Gd0at9BkvZpkvtK4hXr22z6lHH/ihr41SDV0psro91QQPtteNgQpkerfyHvml+xo
         4XJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391716; x=1796996516;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkjGOfPuqAXWPzQOvmhJ+UMs2TRnnCnrKe6awoiD8dw=;
        b=h4GGsqKEhhZlP4u6jd4SxJK4mutepFdnX2W7Z3niLA6UuupB2FqoPLK251Zn6KVHDj
         nOfFsP2bdyPodX2sEv0+FmC/DrKAQP2c9ao2CdFG//PglQBalI2VVEjqs3/uhwN1pS7E
         yUauD79AnrwTDF/W0okQufdCV5mWo14DcplgD+62THETK22W4RUjjfl/QdLiv3grFxlh
         d7k6S08f/pAw3kV6p7ZX8m1mIgY+VDWmFZoo6zg6I9hz05Vao4CrEgasEeD+SqOL7zrn
         T6jADUdJBDiVCab/QXaQO4nmzoxhV4oWbjfWMgWEubyfRemBOtmmRFMpYGWMjFc1u2E4
         uBow==
X-Forwarded-Encrypted: i=1; AL+hErGmPWQ/jCgLrvFHnssrhb2jk1atYri1GX4EF6KgPsJgSJ9w2dJrOQ+gs6tOtLl0nuIQ1LC+2r8/@vger.kernel.org
X-Gm-Message-State: AB4q+uEcjlBkFKummlsly3uIjJkC1cWxkFdDa6kOTmS8HgYUI17PaptU
	cKJT7E4c/7ZsM5tQXGig1y2ahAx4DhDwOUOwXoOziGCU7+dJqbSseNW+7QZprE3qogQahgKpQJ4
	HO4RsATiH/LykrLFLjdh6LaOPQlHWX+A=
X-Gm-Gg: AZFdTZd8U6Ew3SJ8eqNJp6X7KB4FEgcI3lQf0gD/PPrNR1tro/3y6rHCZEvQLvBmMXM
	KGbuxev4bgLz7vpcppPdxsYM2H75WzAcxOsJQebIv+A0qcO5T1bEQsAe8oH616ixTiescZiL1S9
	7+6xZSBU0Eie2djwSS8Q3hnzPzQhuhV17dOk4bEXCDPyr19xDjZxnUd7OmBOvRgwVY+6Rg4q3qM
	GL8R8nQ8/5Cyu7CmLWI63zZL/Bmc8Y+dW+dEmGSXWgFlx9elN6C00UTogVw2tcSGm0xJ3txLQQP
	iP3H+0kvMp+WFXXxscvHUhCE5mk08pFtd6LlinRQd+gQSnueY+WdjQ6gr11YhceBICoq1RVswZp
	hJeeHH+MgBPLNjpkvVDIjeSR3gdi3+ordSjmQVN8jg+62FTP7dD313MZuQFfYs48gCXXymNqaVy
	rinafQM/Jm5TZA0T1xfYIEa91nPjWnzgGIKGZ8BhN4cC5NgfDKkReIoxxLWnRUR+bV4fVf0Sxp3
	cXZIaU=
X-Received: by 2002:a05:690e:1243:b0:67e:5ac:c732 with SMTP id
 956f58d0204a3-67f6f546ca6mr973391d50.82.1796391716507; Fri, 04 Dec 2026
 05:41:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204050408.1459808-1-haoxiang_li2024@163.com>
In-Reply-To: <20261204050408.1459808-1-haoxiang_li2024@163.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 08:41:45 -0500
X-Gm-Features: Aa3M54oCxbgyhTSvVe1Oy-NOZvPO_273B4rqdPTQPxfrYIxdmDw5suzBmCuewZ8
Message-ID: <CAEjxPJ6hTM_pzR=peh5_GNWU2B6z-W7YDSwOhcNq=S6itLOWew@mail.gmail.com>
Subject: Re: [PATCH] selinux: Free MLS range category bitmaps on load failure
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: paul@paul-moore.com, omosnacek@gmail.com, cgzones@googlemail.com, 
	hexlabsecurity@proton.me, jmorris@namei.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:04=E2=80=AFAM Haoxiang Li <haoxiang_li2024@163.co=
m> wrote:
>
> After mls_read_range_helper() successfully initializes an MLS range,
> range validation or hash table insertion may fail. The error paths
> free the range structure without destroying its category bitmaps,
> leaking the allocated bitmap nodes.
>
> Destroy both category bitmaps before freeing the range if validation
> or insertion fails.
>
> Fixes: 2f3e82d694d3 ("selinux: convert range transition list to a hashtab=
")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
