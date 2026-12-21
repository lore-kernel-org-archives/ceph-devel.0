Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839551;
	b=cq7jH5VWpPjCap+UC8ELaUOueJyKBfXRiHQo4YRa7ahXG3IEW5AvIhhiI/K5Ux4cj5E9
	 xCtpjHdKpzAsDJQRYq/0zpSDGoG/oJqoC4DaRFL4FaExCLMFC33BTqeBmBZcezW8RnlZj
	 rYtpRgapGaLA3ddlKnUOI1Ncafv532F9fjaFd8P/UuqOL/ioW7lfEjmpLAsv29Vz7Fg1E
	 1QL0a4Lci/RatZ9HzFc/z9si4CA2vb77HSS5Z3tV4Lz7D9FyBPRUaPlWS2wVTmxeh5LyU
	 bHxw+ZlYzAoax7X4wC1EMpHmmFHdXAM8+6zAyivdf+QCDxHBaYzYLJFwvWOcf3483jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
	b=KBh3DvFHEjZEXTT52DGBExZL4WdQCE7jD7JkNbe7CPtpamOiNCD+TKnLQ/dbVbih80e1
	 Vrmh/TybhE5JNDFtbW7pzxvLnx3ZgXkl/f0+7xlv4BbKwDhKVTOfY24AJYHZriS/uRdI5
	 a75A0vXMPrve7aYhi2Ll6krzItFkfSvWxdT3IbX/jyG36BsVasLB9d02GlBpZqNWc4dMH
	 lMyVnnggIKUpiKrhupl8udCO/2Gz+Y09+MifeAu4Z/RuQLw10ozE1rBGLav9o5izyWZUu
	 Vj1SB8Fz1J7s/Y40x85IpP3E9diKnUU/1eQgaf9pD9sOSwuZU94svz3QImk9gocpDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AwLxjqdU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6777606A6B4
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6777606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AwLxjqdU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so664791f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839549; x=1798444349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
        b=AwLxjqdUilPEsX4AvHfyN2q/GqNkjwgskxMpq1Czv6MnPgcosm3UooVaNcHxY9mpmt
         3pZ1pU/bz4UU2Ftq3KqiLne4VtsDZ4wkJ5PoVGJkFFkzl2BWCPzELPC4EoLmeukJKNqJ
         tT1QvuCIdmvNWw28BkUXrSQ/oUvpwKhzGgHoZECdkD2/2Ful8ZwwjwQIfjENrNh+unaQ
         Ihp83xBlFMiNc6P6lIjFObPgOAA/nu+TQ+Uzguk+mLWAf3TL3X4B4tRDLo/oiLAnQ6OG
         Tc0pW/nhwdGtRxAVys4PJxHRQjgdAMrwpZXFCqIKwOzIRCW7nZhcFSIZJmw+Liln9vMP
         vZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839549; x=1798444349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
        b=PuQjjrsqobF9SE4GBohwhk97B5aP8j4HSIrlIbO9NhGa9IdP2fiKuQDwApgWPOBymc
         Ji5IH34rLVZKiysJPHvlhbFGZDJOCYICCQhQNndL9Z4IFDGAPdk/UEitAV8dThmuKecZ
         a5QL/H0uaA5ZSysd+Ozp64JQm4nLecVQjrF24kCS4aO11K7iB4/hIdOJnPOGNnQ4W3en
         v9QemfFq8noGq6wpetKZw9LX8i+uqN0m0vFzXDs8HJ3nLOCBuBcNvK58RhcZiN1PPtYx
         wtNnNUmfrf1UUa0tokgRaS+mQ2MmZJg1QmOGZ6C+2Nzv2z0L4isQ+KzqyNIWNg1b6hyN
         M/CA==
X-Forwarded-Encrypted: i=1; AL+hErFc55kDvcYQE0tpnIEXE2Cz86xfWA4ZJO6jeU3/ckDiWA5xgXt89oERAN6WzGnKSrS6n4YLSi8BRgpI@vger.kernel.org
X-Gm-Message-State: AB4q+uGwmqkcS7ZEu5VRd6lK/cD4JzlOWIfSqlzGc6WYBe7FYCLW7xpi
	8mRwmlug1s9ziSVn3Jzu5LLEmdsbIlBOhjmOdlRS+VurfudAbpi7zfxOWUNaAwJJN0o=
X-Gm-Gg: AZFdTZeZfBD7GKD3AxfImpMSwV7pTOgTLl/PHyMPQ+lYuq9I0RDhZeyG46ZyMFviRCz
	zAJ/S8gFUmgbAGJ3JtWM3GINp4jahL1ChtfDkGwp7lGWduPXp5H9YqQNGV+jeXJkQsen7AaDi/4
	oQ+OhVvYcq+S/PrJX4gW2qP05tu7Fwyf4+fTI4oJsBrUP4NNkHhNY1A91ypBJH8W3C90wcFcSht
	ckTPwO1M9N82Ltgsr0YF0dVjskrSUabxY5FU6GU5qmSFBZFySsQ7FjliGwVRGJB796g2YqCjwKS
	GzfOmCBYI7gC9dFpg9rpfUcvWxYkkT9YS2qI0H8eaqya6Qg3MajQo3w+njcL3q5bUpUalyH5YIa
	1uADWKYJBJvYfpySsaWxs9DC5xWWkhI7pbSsE7U+acaV9q4vpcvDrUDQBPFLMpsw74c3OiltfFD
	fvKzvTOKmvEwNWEG9x9Bu/DQ3R2hc0d3KAdOJ7zm+6QIvTxvyuvMrcMc527OUJFCE1B+rabCm35
	vdzUvxOu6zZnuozbcMZtiSh0xCLP3I1vqhoZHp/fD1kOkqPfyrzehC33niXyoTRejLCrwPdVnGG
	6rGz6ErLAJqC1EWI5qqtaZh4BjAiGNWuo85vMfAdsKu6Kb6ZH9TBcYfnPwKMN4tQJlj3YXWPsUd
	8RhDspqcRNgVWgL0NjoczQl2SUut4sBtUNFIDHUYR1ToyYzpwUw==
X-Received: by 2002:a05:6000:4555:b0:4ef:e7b2:e045 with SMTP id ffacd0b85a97d-4efe7b2f138mr1192544f8f.0.1797839549319;
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 05/64] ceph: wake unmount when the last request is unregistered
Date: Mon, 21 Dec 2026 08:51:10 +0100
Message-ID: <20261221075220.308494-6-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. aborted requests that get forwarded, the unsafe
requests of a closed session or requests that fail when they are
kicked, empty the request tree without waking unmount, which then
waits for mount_timeout, or forever with mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 2a8e5e3637e2 ("ceph: clean up on forwarded aborted mds request")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- Fixes: the commit that unregistered aborted forwarded requests
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index bcce96444cf5..0ec37d065be4 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

