Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898415;
	b=Xn0oYPtAV3ECR3IEUVNK+OgvLqmyZKvg3h5ynKfCZeVqqyX6DxvJvR1uOejVCa8l71A6
	 AwAEuJzYJ9P4sFhS/c0nSiIFukj8LRphOa9A0gL8hXpjlv00jyXmCPrTJZxGqnn+Mu4C9
	 GCjuHTx1s71Oud2WT+trJIf+iWmee5HifRvOchQtE5/G0m20mBXRUGlktINEMMgaNJYc/
	 RZ/EBcw8/T4gpy5Iy13nBhDUHDrNZLUAyI9R/GtRRV2oxjOk9XUIOqChjcU87CkcNjKak
	 QYG92cse3fawz+hU51ffLwajhf+5q9MOm5DO4l9UB/VEupaIbez/PPlmBgjrlNIDsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898415;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aQ0QzZ7qFXAtZZj9lJE7qOb/b+ueSY6NWozLusBuA68=;
	b=lmHKMqU/TDvkZeiT4GmhMqtyoI9XjbMvVJy6L/RkdDBxtuwbdf8NjhJp6ZDkOOmk08rz
	 N8tdme05veAW0Hg3sMRJmcb3pCwHh5yDXQqQZh+RbrddWQbGl4D8GeJ//RsldL4ByBo9q
	 gUqAFbCm72pKzv4dLYqm+VbryFgC5hDrHVZXmOJWUCIxg5wdd8GwD4X7USNMHFX1eDYoI
	 QPwr2CYF4If+jfcYTHpI4skdQv/HhaKWypkDrNqRTZLTWY5hk/KQ5EPoBS0WsGAAIMkc6
	 TsYKrpt8hUQ/qZSJ+ULFKWwSvgPg0RlcA0Qd0MXXF8HAsuTPouIKsxq1iEg4DAcwcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=DBEgDxlu;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=RljhzCgR;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB95C606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 10:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB95C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=DBEgDxlu;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=RljhzCgR
DKIM2-Signature: i=1; m=1; t=1796898414; d=alepacheco.dev; mf=PGIxYXVqNXJx
	b3JvdXhlZDZxcWM0cmM2Y3BiM3B5cTJpdWR3Zm51dWtpcWxsejI0am5hZXFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:BOIzGlSqJVZnn6Gg1n9jjB26dUPR1Pm9Omx/1FUwv46qRAKMKsaO
	wBGiEYRcZ5jF85Wf+OWZxbFXrAe5isOisjgbSb7CJrhsCJ5hVtJ5W0E/QVwcCyMRe8fX56L+
	40h8ZXz15aePqW2KepkUsSIAvYG6XvStMXx9nBs9u6tbVJgPkjiEjG5QGWEDPUaLmwUq9Fo9
	YXc0YFPqXjew1fsO/5kTkeys7d18dX5mi4JCmkjcV2WqtYvza+akTViwV8mxNuGB/+3gxI9d
	zF+T8KomcGxzkcwOH0tZSmt9XG6lR8jPM+1mY7A3Miflx+9KoScgRlsnRPOAscdE8Dll4W1m
	iw==;
Message-Instance: m=1; h=sha256:+k+vYCoy9Cnj/s/n9Uit8704bb+q6RiTWCYFUvr0
	08o=:I4njCVvT1+6oD+Xf7uASOgX7Wg7DBVrVlEiSN2UDTNU=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898414; x=1797503214; bh=
	aQ0QzZ7qFXAtZZj9lJE7qOb/b+ueSY6NWozLusBuA68=; b=DBEgDxlu37vyvs8wcIEfiJwfPma
	M/2Ng3T/wDbHtftqsWlkTcM53KwTyzTpv9xW1ZPeunzyhY0MV0LtubNFtMEp7/QA8p9QdlnwORY
	7Qyee8GZqpBvPpHV94CJ1RlOWZNHSdcBrtHdUfaF73i5UzMSNB0lZ6CVamMQT2Si7k1g5MMcuoW
	u72iFnES/Pzyi5Ms7YxRwfthei5fUdzVy6mM2qWc9guzWv7CemoZ4yCKSkEHtgEHy04dKeXmUV4
	D2Wn045y8Xta+cCUYlCOuXaNrRDRLoJcjzgk8RMlKoQkARMG0P//mYlqSfW/LVqPVQVVj94XX0H
	PUiX39R007a5oSA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898414; x=1797503214; bh=
	aQ0QzZ7qFXAtZZj9lJE7qOb/b+ueSY6NWozLusBuA68=; b=RljhzCgRtGxM1F/cL07YwqjQCp6
	gt17xjZPbEdX9K23/3l0+ZgNQ1EQsgabmDMHylnWfZdMwN4fPBdmoIewLdf65yy7dTiRDmhEuGV
	z2dEg+eLrFxMEXj7f/dVT+J8ETLSeyJXe61hPCkRJqX5YvfQ4P3f3lF9BiQMpenZ8xiPb3bfbsr
	bcRgxJ/+HlzaG8IUJyfqGR6m6rHOXoGjdLvSBPWT6EPeb/L5FV123Zqx1btDW+n7mrr/ND+DgBB
	wgtb0eIWvGSJWUsrUr7n8E0r1aZHZ8ehNyGViaCMCfmRgczbhfgPqgx/EvjVPODk9Kyv4QtN6oy
	BgnwBFQ/Z49TSKQ==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
Date: Thu, 10 Dec 2026 10:26:48 +0000
Subject: [PATCH v4 0/2] libceph: validate CRUSH tree buckets and renew
 rejected initial OSDMap
To: "Ilya Dryomov" <idryomov@gmail.com>, "Alex Markuze" <amarkuze@redhat.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This v4 series addresses Alex Markuze's review of v3 [1]: when decoding
the initial full OSDMap fails with -ENOMEM, the current map can still be
valid, so advancing the initial OSDMap subscription to epoch + 1 could
leave the mount timing out on an unchanged cluster even after memory
pressure clears and the monitor reconnects.

Patch 1/2 now leaves the initial OSDMap subscription at epoch 0 on
-ENOMEM (without an immediate retry from the error handler) so a monitor
reconnect can retry the same full map, while non--ENOMEM decode errors
still subscribe one-shot to epoch + 1 and renew epoch 0 once an
incremental update for a newer epoch arrives without a base map.

Patch 2/2 is the unchanged CRUSH tree bucket validation from v2/v3
(keeping Xiubo Li's Reviewed-by and Tested-by).

Changes in v4:
- Rebased on ceph-client testing (27102e1331bc).
- Patch 1/2: on -ENOMEM during initial full OSDMap decode, leave the
  initial OSDMap subscription at epoch 0 without an immediate retry so a
  monitor reconnect retries the same map, per Alex Markuze's review.
- Patch 2/2: no code or changelog change from v2/v3; keeps Xiubo Li's
  Reviewed-by and Tested-by.

Changes in v3:
- Split into a 2-patch series based on ceph-client testing (3f90412e989c).
- Patch 1/2 (new): renew initial OSDMap subscription when the initial
  full map is rejected, per Alex Markuze's review.
- Patch 2/2: no code or changelog change from v2; keeps Xiubo Li's
  Reviewed-by and Tested-by.

Links:
- v1: https://lore.kernel.org/ceph-devel/pd0tifl4cmVsJYvhLtXKDQAUwW7f3ntTg3=
E4@alepacheco.dev/
- v2: https://lore.kernel.org/ceph-devel/HOS7shEqZmYFywmmpraekk264lIViqxNtV=
RZ@alepacheco.dev/
- v3: https://lore.kernel.org/ceph-devel/aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8EL=
ce@alepacheco.dev/ [1]

Alejandro Pacheco (2):
  libceph: renew initial OSD map subscription on rejected map
  libceph: validate CRUSH tree bucket node counts

 net/ceph/crush/mapper.c |  4 ++++
 net/ceph/osd_client.c   | 45 +++++++++++++++++++++++++++++++++++++++--
 net/ceph/osdmap.c       |  9 +++++++++
 3 files changed, 56 insertions(+), 2 deletions(-)


base-commit: 27102e1331bc102fb241ecd79091024b605a566d
--=20
2.53.0


