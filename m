Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526838;
	b=eRKgiDaPPxQamjcmS+epheAfRIE238HK9qHZUwFJUoovQmej4YoA3aBH+3fD2xkHdqPX
	 uVEQLERCu1VIHOUpaIbFrG80hEzgvCNI6UW+NSKbQHVtAYI+HUxL+J8f5ecz9KO3Xn8Ah
	 1OuKPuc+IoDeykZB1FW7lxftmUos3vrsPYT6onQtb6+xKKJ9ZAheSdc4OTletvBC4YV16
	 6rETitENEt++2OBI4bOW0tM9ze2L9B1j4OsQ9a6wVNGCbkI1xLjgKZGDnWhwqEtmo3mm2
	 MKGskRmXD9pMOXOlmgLNLF55iAg/CDYh2/mu7hQNqV8U2grf/4hup/Z/1t9X1UB8DcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
	b=iIbPctFyY+lKmW05Drts2igXYLIj/FC6nR8fDxjC0UIdcdJYK8zEgvvGyVw3r64TDhL0
	 qkLPcvez2w776u0cOL0I07+ucBD9Pg67rDFpSvJEYHvgxdheTcyYHbweg+WOONn06pKbt
	 N6eENO0DB6RtmIeSaQz+PkPIukRdfjIEKOgkkxdaOcC1h8o0BHJYThE8BHZqrxVwBzN0G
	 empdi59O/3RwiGO85u40LjR+mIdbPSa0TbPJg5Wk+8oQ/7Td2fLmLZMbvP8AcYuVxKWL/
	 ISb+TaGfSetXaI38/w0zQ0RKoJXjsHEtadjRCxhd2c2lQNrOPv/aExuKeX51aBRhQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CU9SXNmY;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D786071D12
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D786071D12
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CU9SXNmY
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so801824f8f.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526836; x=1798131636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=CU9SXNmYxRpIyH18kEcCqpI58vtBQlIBY8pEosFQLMfRoEMU3p2yB83omlDB++OAfG
         RhAavbhm/zSanVAi8uOTmGv7+0tj8NOwHtuBdqgWgZCbusi/hGGb0uTs6ke17peRjA1H
         i51zp1vXlPKojlR1I/3hy3zg5RoNFg0VuJWSCs4JM+c5DocD7blUfKeLO6SSsxU+fkud
         hs9qFOvth7kCxcDRalWnMqstPDoDece5Dsbowhoq9ZCbk1GZcNbxi1maRFe3SHWvebyZ
         Mommf3EFBNvYZIQdBvXulUPJeJUhDtqzcQeHUtA64bXIYjRfxdxrubfm+qGqEvx85oxc
         fI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526836; x=1798131636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=bWF9GGdIu2bHNPWeMzRreBXi2GiaEfBwz76EeafqW75M7SnYGHTcNe9aqykNyzfqgL
         aAv8SJK92fBcZnEdi4ZLFGA0t/qAtJuhHENKW3ExpGRLg+rmseeoZ64tWy/jbC+skdxD
         0Xt51NrN33ogiV/AKaxlU7xBYmn+cbTA/K0314E0KymRY4NfbKp0i/o1HJLtOmMcDtWx
         f4s1BYoiXTg31kES8VHegcWuiDRZpSChQMe3GWJN6/+DTdOO+pZ7NrTYVBzh890txuIp
         xb3fM0cbtIfTuddoYOCsrCb136+Ylq7AEoby7T5kxmpRKpayaLGV4i4MLjECTx9ExW/s
         mKUQ==
X-Forwarded-Encrypted: i=1; AL+hErE56NRBhudWLBJDzSqqLkSjcZIH6brB06JNMObG7UzxZsK1bwJOef851wGeO7WFQ9lz4GpS06BOXPnK@vger.kernel.org
X-Gm-Message-State: AB4q+uEqsZrUVQVbvDzP+wGZHRcIiCYMyeHXLUf/ZZLfKOIualIM+rAC
	alDsgHh4p68M6AzqrY3ICGBt/gMTwMEpENArPSGDSOTgay3Zf56caBZklYqScdQkw+g=
X-Gm-Gg: AZFdTZcubPdo5THcQPtUOsLo6kn8qjryrZZ4yWAT1Ta2y9Z4id2tN4QJmWdhSTtgw7U
	Fi3QzkYQqbGJ0qwrlXeaK08LaeazLGEKNvJLj/9NyfN4G6KX82FkdavouEtegBSg3PNaWZGh3Cf
	P8F+vmkli9Tt0jXGeOnVZt++/e+y4nVrQDFU8oDXJRjxEaNxEBVl9ATBLk2j0e1UqBOJ3vObf+m
	5GJvuk9ilTT3C+RBGXahCSx2fmeGoRPiO4CQ3a8NxWf2e10Dk9jFegAk8ALl8FEh/IYmD1S0hSw
	CxUCffci3nhtzzX+QfpPxZbYK1cTEjJXgRJvEwQW69XL4F1NEcO13bbIzEaxLotTLxTUksiKdtO
	x5BMRmtWniv9g2NdTqJennvNQwLrqDtRXg2jzF++KoW6LvTCF8RJGWA6ApyOkA5kX6m0O04WBg2
	aFrvwIj4iw6a7XFCZy7g6iNdkQihSnWO3KaA9xtjzHWEC7Yp8WAy6ZelUk9pO3fIpd7pg0qmqY8
	cnjHsK/Qqs90gc6A/RsNY097Nsv3zmQnmrvy2P3FFXoEAdTToUUIZOtZ7xb0eECsCxzhNc4zFhl
	fYbcQOLNbYZWLfDYec6IMl8UiAhVRybs9CxSUMlEuvkqSrwC3dJskrZm6KOVQJVhtaSMEaxsRWi
	tj3xs67jVW2yrnnH+G4oEut+Pu88FNLS6HvDB0jj3INFBDa9n/5c=
X-Received: by 2002:a5d:5d02:0:b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4ec1f584454mr4355692f8f.15.1797526836183;
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 41/43] ceph: fence the client if a split realm cannot be created
Date: Thu, 17 Dec 2026 17:59:53 +0100
Message-ID: <20261217165956.2732454-42-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9df597f16bf2..ce9e6597a47d 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1111,8 +1111,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

