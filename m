Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297850;
	b=fgoumm9auF6ptG1LkAIAim0gCg224HHRRmOMAgnyhzuL0amt0aLSDdKRjs3qx5o8aDI5
	 VaAP8nO1YgsZjm7pxWtMnTs1I8+s4Y1/2wSwp3xVnhVi+dXYymzSB2QGcr0yt6ySuwJTs
	 9wxpnxO8w3Mg7ESXGQ/+fy1cbsUvcn+bf9olQr5t+jcvsyOoAgi+E2Nh/PlJL+HJwwMJe
	 f/Lgc/7u+jQgYF6FbPF/4SxQZ8/lsiAELXFCBjHSL9MfCLtKrLIPDqwaBbxgEUPgFGGKe
	 nXKiCxyvAA1W4feXWb5EFJhImDct3gFsfEuMNQssVjiMjB5/8B2Xkyuaa1g8jeyr2tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
	b=KlV5aVGrhbtKnRJwjsR+PUezjlpNQPSEjg5tFAOhnsj8Q4UfTUjZ3bGpQSFHxdUd8ZHk
	 0WiM98D4YlrXfbI0upRoKNFjnOfCCVGexjQwjBek8cvtEuLsTDkMA3zmLfjYzwnWj3a+f
	 9sUi6QJziSlMLNPYiEDzeqWwazccjYB70nn+uOf+LXpw/Z0e9IbwqTriG9HfA8G6zqvf4
	 T8WIfgxikpQR7nmbObT4TUIFMwFyaJnvoOs9lTykszMDOh5WBOUvgsURTvqUGUf2C1LBN
	 +pPRHX9kGbzVECiVBEpnyisCxak2Df543AkvSOo9bgGs17EeRo/9TfF2WNRj3Af5ffA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WsbgkkVv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B142606A321
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B142606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WsbgkkVv
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55abbe80d3so46690866b.3
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:24:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297848; cv=none;
        d=google.com; s=arc-20260327;
        b=VZ73L9G+ZIluNGrxoKrwoqSPf0vRfCs8Vb+CSVPDSkFsq5Fy9MpSsl0oNd2+qrknr4
         MG9UQDGFiZ47NFE7fKhKkwYtSPSWKg/9ySFfb+NcgQg5x6BooSaqqMBaYAksnlOxeCT4
         oRKjdZJOOwZ6m67KNXBFkgbpiBJ2IFr5I0T4EspWjgkQ1qBnedjiRjGvRkEiXC7uYSRP
         z5VMY4Ex2ncboQwN2ezeJSI3CWFf2WDtmFbIzxpzexELVN51jWgwLHGOLFdLcmiu2xTE
         e0iMQA3FVDTkMdFAl4gjjui0pZNg4O4ME+rpOV9szITS61pNJHwIFTc5S//9rDDjwYcL
         IgHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        fh=EOslalVFssPTgkh6JzUsflG33u/X2x0UhM5vXTN/UvQ=;
        b=DpIQCWAaoyQPRVR4zGBDjdE0mtQ28DbKkulBRGfA8AARvFqH2UpPA8xDLEn5jj+Naf
         zBa91np3qnoQL5eRBfKpA4gNc9RO0n0G+TDhj91HRfLX6U98ZfeT4UocwDb0CiQkwp7F
         YLXe53ueGpi9eS1oOlx9/dzAY7uP7G26EN0LiH9vyciuhoGktrdG3RxhtNq1ChRms+p6
         l/G3NRzfY3amCyxjMdU6TuMjijT1ZldGAE6tSjZDL51XwC2Y849WM1cA1EtfJ2FNC1iH
         nRm+edXLJpPmXIsf9NQlgpLOQt2YHV4tulAwVCjBmB50XDgXOElGDgSaiXOsd+JHQBBc
         1+Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797297848; x=1797902648; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        b=WsbgkkVvUAZb68p96J08SM+5CqIHQbfBSGmdLDEXdi1q1bhjByW9OYPJGo6R2ZMR3O
         pUOQ5WydtjDrS62Bf2ODEX5Mobjy5vD/S0NhELqhUyN5W/LdzQI3kAvbHWgk9dbjtABE
         6sSuRF6/6AQrcYI9Ehr0vJf602srt2WOWeHfO7Njt5PAgXQIy4ioAzsVkBVfMrw3JwXZ
         yc/mzZJA3tv48+aeeIPUeaL2euAaFl+RLxtREjO7Yxn2HhcM6CaIQBYBa5d/C8eYGYRN
         SwH4jqWGS7z8SFLjg6VIJ4FXV0GptgT2UYv+BrIdPPy3U7F9ysCuheiZAuFjkBIMYdwo
         0xMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297848; x=1797902648;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        b=ziit/7qNetLJ1HEjYOAINUYF5RBhWBgP/hGm0UQbpvIS/WHOrI8FEcHpnFRM9jDn6j
         5YinylRtlBrFD7pYWR9krhaloIDtyRmfiJmNu89bVVmgeAGy+dr4IMztsnnc9SbR9I/F
         xl89YWK9AD7EIy94TLuyP2rVM1/Zj++8ZHG7ZZbvQxiYYP6ze5WLe6qz4sbe71hCxQ8L
         Zt66QAKlbpK/8dQgegEk6pwZjjKS6hT7WB0Wbe+bTdW79I7x8BeRnYNAHJTQPBf9adEe
         rJbC7uuQnTkrvRtEPjNwIyf2vgzY3+tp8bOwfoeR1jEoM8xpfenmwAXR9AnThB31D/91
         Vp6A==
X-Forwarded-Encrypted: i=1; AL+hErFNhEuv5pzpZ3q84k0SRBa2f7nx8NzzFl7r2qjXyqp//6GrSIL6qDdaXnMLEa/rrkf2O7t8d4Qee969@vger.kernel.org
X-Gm-Message-State: AB4q+uEBDQWkM9BY5KzvwnrSur9yKeWsJcbju1t22MuxK1/l83ra4lZc
	rorMqkaLbbpabSeCAmBBPMMfSarLaNyzqGprAYck2nJ0cALTUSwP7Z2KOmuDyjNt+6z2f+4kcGa
	FDFjdQS2G10sT/MDIkOh6Blq5lOCGhNpEr3rPpXCfzQ==
X-Gm-Gg: AZFdTZevt2UH1aXTzZlM4jOf+F2UWXdSDSCf94yy2w7VTnXwgTKvlvgyEAPG5zTkTrd
	XxlHYuIPdE76RpAHV5h364/FWiYuvNfBTYd34cEXd+eL9gQSGGVRPq9ywakcDcBg8vExxWN7U4v
	Q+fzL2m16k+3dRDG78IukxfT7YIHtgz8t1Tz1bT5ZYuNfCCvT1f5LbYaw+x7RUYFOuVnrtsxUyN
	yDfJdU7LhkVkmQLX4YPlMTaiVYJFOTol69BPymukMQeMOezUc9KMnThFjBChjym2qJMn+VTHPjr
	Ox8x7BrJdMwMAYlRAZ0LOYRB5ODlfxWkjRSHU/avhAgaljRhxtt/MzTaeENI+UIrBFO2TdW2wUt
	ZALGywhMwHpOiuZz0FExpYM98y2Er6yoGNHUh/EoIC1FEN/LIqJNDZMoPw/A46EPgyExmfTe3BA
	PjLmO14PKY5PkG3LYoNOJmGDHZLG0=
X-Received: by 2002:a17:907:3da2:b0:c55:45b4:e7b4 with SMTP id
 a640c23a62f3a-c564b35bcacmr54198166b.48.1797297848538; Mon, 14 Dec 2026
 17:24:08 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
 <20261210192834.3124437-1-amarkuze@redhat.com>
In-Reply-To: <20261210192834.3124437-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 15 Dec 2026 02:23:57 +0100
X-Gm-Features: Aa3M54phWEl-4Xmmeo1i0BeJUyZvc4YCCayn2SHx8dVUdLIQn4aWT08z8EjJPRY
Message-ID: <CAOJNxRJL3aqBRyjMcqQa=43=P2D5Fkn7RjhQ+sBX4pb=UHj7XQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: remove a closed session's caps before unregistering it
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the review.  All three points reproduced here (KASAN
kernel, two active MDSs, a delay injected into the handler); v2
fixes them.

> The new CLOSED fallback in handle_cap_export() drops the source cap as
> if the export had no peer. If that's the auth cap, the inode can
> still have dirty metadata but no cap to flush it. fsync() can then
> return success without flushing those changes. Please preserve dirty
> and flushing metadata across the handoff, or report a writeback error
> if any of it must be discarded.

Right: with a dirty chmod and the target session evicted, v1 lost the
chmod, fsync() returned 0 and the umount spun forever.  Retrying with
a new session doesn't work (the MDS-side cap went away with the old
session; fsync() hung), so v2 purges the cap like remove_session_caps()
does: the dirty state is dropped with a writeback error, fdatasync()
returns -EIO and cap flush waiters are woken.

fsync() still returned 0 there, because ceph_fsync() overwrites the
already consumed wb_err result with ceph_wait_on_async_create()'s.
That is an existing bug, independent of this series.

> Closing the connection doesn't drain an import already in progress.
> Please prevent it from attaching a cap after the final removal pass.

Right, an IMPORT or a LOOKUP reply waiting for s_mutex attached a cap
to the dead session in v1 (KASAN use-after-free).  v2 marks the
session CLOSED before the removal pass, and ceph_handle_caps(),
handle_reply(), handle_session() and handle_cap_export() check for it
once they hold s_mutex.  The same tests are clean now.

> The map handler also needs to hold its session reference through its
> last use and recheck that the session is still registered and not
> CLOSED before moving it to RESTARTING.

Right, a reset in that window got a closed, unregistered session moved
to RESTARTING.  Fixed in a separate patch, since the early put predates
the reset code.  I couldn't make the use-after-free itself show.

The original stress test (15 minutes of resets, failovers and fsstress)
is clean as well.

Thanks,
Xiubo
