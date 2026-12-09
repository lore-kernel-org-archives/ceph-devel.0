Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822818;
	b=10iVmbAIO7UIa5Y+DiLkfZYalgnl7BedZZPdjaImPeIWhcUzBz6ugEwbqSHNEyaOFItt
	 vo+kPETqXdL4zpWcu53+yyWf5fYupHqDQOORg3ZzU2h1uesvL7RIv3QpruYtDaZSpgW4R
	 Gt9Gz2tKDOjYTiNnV5EACUeILehI8uEeopL1damcbO+ntsZp1NOaEGW4uzERK+XRLZ7vN
	 bUW+UZtVcOVjWq966qoCN+eP4MpFuOzx3ZqJICOZUA4VkejuEdB+3OoKG+ofZDAgs8XEZ
	 NsG5uwxyVbZqMTMq8yukEdkBZK+qh1/AkejNDZVNk/KTsqSr/JnaEZ9MFPVQeQc+e2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822818;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vz47RAohKSFP3X4elBk1Ir+6FIbm447z+zt8/07lY2k=;
	b=2aG6o1VboZaLy++QzsDzQD+/86bUi5r2r+3xUvVET/Z4jwoM/ayEU6CrCY7wiExbjLiH
	 GF9K7/whUXbOHKA4wBfSGT03vrQ4VcPjW4huiaGhMTFuQ4IqlOH9w2QlDTun2196ssCpg
	 dFvu9Ka7marMDbjiVZL2JUnQhdywxX3wcETNulAdgYRuXIpzCaGQ97u9cvXpQlvHzNDRO
	 wh8vr5IEeK3rN9A0SHjrd/WEPuu1OATGPLD15eV0ChbOCGGvMfxsg+xx/Lom2A2SO6dGx
	 dopOaKg+RfR3bd/w7nuI4LkPCw9hcSzwEcprUG3yna4+7rI23X+5jeh/7sXn5+gAu3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b="hf/YHntL";
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=El4RiwLN;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C645F606A31D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 13:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C645F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=hf/YHntL;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=El4RiwLN
DKIM2-Signature: i=1; m=1; t=1796822817; d=alepacheco.dev; mf=PGIxYXVqNHNs
	Y2RzdWt3MzN1ZWJsc2twenp6b21pNmNhaXhid3B0b2syN2xnaWVlMjJ4b3FAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:FFvPEQ5F1xiSsAWtAFp6QKDPWkNtPsWSa8+gjw2nSQGvBiNLcNEt
	zhuvFlskntTSxAbnsptT1Sj6xD35lpUXBuVDn716W/iI05jPMXINfoFB9d1WxWNtbXlvBdUr
	HdQYY/LFL8VOysN8RJFL5NEegaq1xShqtru7VOsBaSRm9qBLVBAfnwEFTzu1J+zxx1bZFWQK
	+vCAt9WHNG6ON3P9+BoVDAoC/sjmtEVph25MGGmuFw81FTNSjtY/e+bfuEzap8mEs1m2COuW
	rIGW4g+9Q/JpCTdhzfZKQvkNsGN9ZmjHUhzpjaHSbiioQTH4S2cQRMrxX4Zn8QzwRlaLDTZg
	ug==;
Message-Instance: m=1; h=sha256:yaai99HSLl9T+SgVo7+HvlN6KTYODkHh4AUHnVKI
	ZoI=:DBcitM7WBKv6J7yZU0RceGRSXqKC6Ycj8gGGIRsryq4=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822817; x=1797427617; bh=
	Vz47RAohKSFP3X4elBk1Ir+6FIbm447z+zt8/07lY2k=; b=hf/YHntLiPg/TLBNoWoH3vhQ4Hm
	/qr0p7c6DUfyyt+BhTDRfjkWJPX1T7DlMCPeXhb5kH8IOAHZO0gfv5l2sMD/TICz+uqGid5PqGC
	pBsD1mZ3n3MQWmTmXdxgi235G9aRD1LwOqxcsIY08Bwp1f9zxcaFl5fupKYs66/WykQ/q3wwLcr
	aMpxonnswALYwIaIy5A7NJA7SwKq/59r5k9G1GUF0g7mqvR6LT+brBu8xNWIzXMtwzv2n7p6qox
	d/lvH7umLuovaSHv0PuFDMVS2YxtfafEVYRjSW/F5++iTQP6/gtueJ4zZ4jxO3jaOgbaS5jPBHK
	8NV94DplSfOL66g==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822817; x=1797427617; bh=
	Vz47RAohKSFP3X4elBk1Ir+6FIbm447z+zt8/07lY2k=; b=El4RiwLNENXV5cfFPJ53M5cT9SM
	6YBdW98OW8Xx2d/lPBW8vQqubLAFDKvLj39YDGDYubMGUWxj1GqZ1yu8FQGb7jibYDU2yMjkm9t
	TZjF/KF50hmVw9IHEFgBF/SbhSb59eKqzpy9MPDC+R9u1BFTbrykFY9UbMukmt9TNRvA+i3+hVq
	klVbaksFM3Zulh7sdqbcpC1vJCk1nf9dOdkA4/Eb6pk42Q5qje04872GnY2AdGm0EayhW4oCpH/
	VXY2Z9w1vxKa/MV7Apj2UirCZ8HzRfmmwhjdiI+v6xXT3XBMJaS9XLFCBVP//F/kV3w42VazHzy
	GIXv5WQDPZrmvjQ==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
Date: Wed, 09 Dec 2026 13:26:55 +0000
Subject: [PATCH v3 0/2] libceph: validate CRUSH tree buckets and renew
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

This v3 series addresses Alex Markuze's review of v2 [1]: rejecting a
bad CRUSH tree bucket in ceph_osdmap_decode() during a first mount would
drop the initial full OSDMap without renewing the one-shot OSDMap
subscription, leaving the mount stranded on a quiet connection even
after a corrected map is published.

Patch 1/2 fixes that in ceph_osdc_handle_map(): when an initial full
OSDMap is rejected (no map installed yet), libceph subscribes one-shot
to epoch + 1 so the monitor holds the subscription quietly until a newer
epoch is published (avoiding a tight resend loop of the same bad full
map).  When the monitor then delivers an incremental map for that newer
epoch, ceph_osdc_handle_map() sees no base map is installed, skips
ceph_monc_got_map(..., 0), and unconditionally renews the full OSDMap
subscription (epoch 0, one-shot) -- including while the one-shot
subscription is still marked wanted -- so the corrected full map is
installed on the same connection without a reconnect.

Patch 2/2 is the unchanged CRUSH tree bucket validation from v2 (keeping
Xiubo Li's Reviewed-by and Tested-by).  Placing Patch 1/2 first keeps
the series bisect-clean.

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
RZ@alepacheco.dev/ [1]

Alejandro Pacheco (2):
  libceph: renew initial OSD map subscription on rejected map
  libceph: validate CRUSH tree bucket node counts

 net/ceph/crush/mapper.c |  4 ++++
 net/ceph/osd_client.c   | 35 ++++++++++++++++++++++++++++++++++-
 net/ceph/osdmap.c       |  9 +++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)


base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
--=20
2.53.0


