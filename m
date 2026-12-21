Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839590;
	b=SWPriR3HJISbCfQNU6DG1emwcmTwMvIUDeEI35xDQCGRwoMTIUcx1E0A5pZCsPbOiKl/
	 aOMgcx4fwEzE6laKyU3pMC0dxELXjH43xOh4z+mKTdKy4zZOBgDUSsuahDR71KETyatW4
	 1H3kC0xF0xj0ziZgL9GFuVTEQzu3i1+pW9yA1osw5IjvfXdRiu0n/vULia2tUOjdAiSnj
	 pPAygyO4OM/99I6yDjmG40ZSlpNyvRoXCrrXHq1+V/tvbNpwRyop424jgqqi5reHD95UD
	 fmzYCQCu+f6ubbE2UZ4vDE9l3ErmaCoHzRWV4kKpllOtrP7EPZqA8p5453v78lSm2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
	b=UphW54kGqd9BWGc29OfFtaaSs5cq27e/Ntvm/U3Ir7ODy8XPJ63kN5xXMOFsAcDXB8BP
	 IJVUqzJgvC32dgQZzAIpz3BaLKdIknxrNZRbhyCoAaQqOo4cZkdXjNdPZ6Np0Race1kam
	 BZ43sM5WOWp0zRfy69KYO0qKuCSJn/Rpt0dMGabEsu44iye/lQNFzl3WXWVj6N5TECd0h
	 2RaYkf2f3ZaePfatZQ+/bEafreA27YdG/gyxM09tHmQ0O4mvOj+dJwYwuw1a8juoGPrQi
	 15gy9TlbFv23sjCYO7I7gGs+RMIgfk3iOA820m1zUgeef24Pqy8fYsUYs4F7f5UdZcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DBH+r8ov;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5476075F2A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5476075F2A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DBH+r8ov
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso62044f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839588; x=1798444388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
        b=DBH+r8ov5uC/upYEaciLRyATMKGaET3Ap+o9chX9velty9iQ6OYNGN/1MUfFibvqwC
         LjZ1h0h03nGPkbtzHDYTUNqtW1b+IA5auO6BwNUvm8X554kBI9YZPsHhox/fr1+863MI
         hPILNjdhdPPyBE5L4FEuv9ITvJgfwOPlMhxif5O0A/HTculKKbRviiBUe3Ip8epLi7Vy
         dtQbApqt2Oq+3pOtlug69XsXxq65BIEehoFo8Mqo5Irl1pAY+uIfJMeq+nFHEgv/y2Lw
         cV3oHOoSkJu0fJcckK9Mf5/7PsXFsAj/sJmj6H1bZ7h2hL0ywPN4idkgd/zIaIEuxXjn
         tp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839588; x=1798444388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
        b=QXeCTSyQGIkOWH9n3VCzsrT1Er6lp1f800bxJOa6P2tviKLLLmf5piw5gXqxp5tSVo
         pN88zsVocE5V/uqvWqo6erjlTQqxj07bL4VIk/Q3zKeU9JPyaGL3P5r5TCJXcsuTXWYG
         81BMuJ31cJ5VP3QrUEUF50P2E/EKnpb+Sffnft7Dp4hqPZAnTn0YxOTMkijbGJ+170Bl
         hTUG93p23y3M4XuPpPJ8crDC4sZXfhvjzVlp9LKP7IS82osQZPrOzT5a489EWhOT8Dhc
         /f7i6mQFZk7bXp29KfIHrUDMU3/1jedEaYKnCoS72oqP+ueJ3B9ffEL6Fp3qzEGWNez6
         RhqQ==
X-Forwarded-Encrypted: i=1; AL+hErH61E3Qz98jFDC9cwrJiA9+J1kAsPO79kxexybr2lHDqvjgCaVni0+czpfh17Y/rND+yrydVTJbGV3P@vger.kernel.org
X-Gm-Message-State: AB4q+uENDH+39H/YldyAcXq2K8qs6RLmiuEW6PlL0lYkdE6kB7ExrUWK
	BwaJqzam5MFk/qTXpFimGqbfgDAPFAs0viFNTcVT4Dp9kTpRKMovUfnVyFNkSmEKOl0=
X-Gm-Gg: AZFdTZckeIXacnpIyZ/6+Pje55cl24iREdZqFDC1SH1jjbL9zESyiGm2/GzvQ1V/AFv
	TO0wsr3wKz3DHZAlyI3SxIW8tA1X9993yoKi04kzI5O1czE1bEiiMC75czHqAbuXxH7Iwi24Q0n
	lNjMVlBZadGCE9sjg1IbsiRqblrHyFw8+jjH2WVOeH5qjeM456eINrsejHHRmAxWTJJ+HzUAAPM
	RG075F7rEPbHZVEbXbMF+ZLOVFcs2eg0NqLdaAoTB+ONuxfmEt+DSgn2KzfpypzCKolFRUaSHJV
	Jz2rmX8u+4iHlMKVtrW2EpUizQ3JtHYX+NggqhFOeKVZnx7qvfvzcol/h6CyQzsVlVgYV7Gjc46
	a34YIO/gwCxWMC8229yW6rDoa2bWPULYAVgg6pS//NlIRZuzZLn2ZbHhtiKm9jmty+vLQrBYAd3
	38g2iUnnTUQViTUI5aL8XRi0E3Qgnn/KR+7g0DeYI2H5bI6bNF91zVIkEeaYVSGEbHUNKMiQvyW
	KRC83IqnveEi7dVCy0MQ5zb0i2UbC9OMr803m3Ok+R0DNmQFzRkTGcHZm5N4WQwUKbrA0yPLMWS
	VJxiIXyfMMiC3qR1DEpSy1vDx1ILbfknX5UwxSYVRerHOTR7jOG0SXSpRiEyUoDpZKZ4mOVWuqb
	SoqvRmZhKdJG+rECDuPRmqnwPWCOnutOV2tXLT4PptZoocHD5Gds=
X-Received: by 2002:adf:e746:0:b0:4ef:88e1:cebd with SMTP id ffacd0b85a97d-4ef88e1d15cmr5470622f8f.19.1797839588245;
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 60/64] ceph: fence the client if a snap message is cut short
Date: Mon, 21 Dec 2026 08:52:05 +0100
Message-ID: <20261221075220.308494-61-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
or a SPLIT that is too short for the realm record after the split
lists, without fencing the client.  A dropped SPLIT leaves the inodes
in the old realm, so data written after the snapshot shows up in it.

Fence the client in both cases, like for bad split lists.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index be4bbde3239a..9287759b5c75 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1062,7 +1062,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto fence;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1100,7 +1100,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), fence);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

