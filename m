Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596763;
	b=MGMATiOJcXsc8Hpg+QNx17NKTWHvcD1wXaFQDZnfJJb+weqc/MZPpuyXOtSj92xqwuSU
	 uxXvrtF1Wv+YkNd14YYFu3j3SD4Nhz9YOFpqemacfUj3Vb/eot09GyZVLB4NAgGz74qo+
	 Bf0O0sYJMdnGGJnnSuKl8kl4rkG7aN/Tb60B/PlEheLgZmuwZtSdGEcG4zBm+vc6onCfZ
	 dOGL1SnjN15JwMeDXnGXSCVcUpBG64Y+ZUrb54MAK9jwm5gML012FXD0oHov2VFRfZsMN
	 5pZag4IZ9BdepWXeT5KLMEXhFxPlQBh1XQMlD2WL99IbIkf1Ysxxozubewbleo3Nt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
	b=mONnlZltGWVCr/ZO2FCeh+0uWVQqqe7tc6MDQhPvDp5EJKwewqttcEOxlr2ehapSK40W
	 g9wvgKGoq9bCTxQMD5w+M7f4isgudnbISInKMJMPeiUZH4cT0VYb+6kvbtHcAa3joxrg+
	 LbyHKeWbagAPNZyYcBqjcaeCItbq0OFKSurUprmsJGCIZSg3fWRy0l8JaXDFW867z9wwn
	 2/fZ65SLInwfDMHmHN79Q2fwOISIwsLupSI2NiLqwqoEB0r5ectfCfORRqmw1/kyh5jHC
	 3qmee7qA3cgziRq5EK+EEyP+M7HnfUglYPrfXOKDkKCAbPuwr0OTeAKNTIdMMYQIVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=L+OMiiBy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA81606AF4E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA81606AF4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=L+OMiiBy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso16127225e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596762; x=1798201562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
        b=L+OMiiByTlKH3ZtmZNNu+L/QTiAELXVIDas34fAeDgInqMRMMcfLm/nsyxf71tThYK
         sOAgEOU0ydFRlKXjz5an5XTLuXCwGBvb3f7PA825zz9FuQbw7H8aFbEfw2d0iQBfHwQ9
         wNlx/iMwnQVo3uqR+JJ/Q5po9pZ+hFJ/br8dJEDh7naOjVMMgBHB1sIx4f3NJ1bcH8Hj
         USy749EZbRcwtFHlo6rOqZPfYZk4Lf77mhe8DKr4QIB2ZyK8ptT5nurwkaVA8YgEanjy
         ZOgFqaYiXUrk69tG4qHjqvpHV/Z2EAAbxQDomPlDQX1mk/5p8Ezb7bjQs9YxDOzyX5Wm
         bhDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596762; x=1798201562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
        b=uYTNU0lmGGc5UTBnkmpQ1yq4jo1Kge5IdxUe0opBsAk+edcm66ySgCFWvED/NEla4v
         t6Ry41XUClJOGfbbEVh/wHp08DInMPd/6JqREzcIpewd8GDGxt3r/DsDTojMPJeQU50j
         t60mfBRkskhX6BMTy2Q6uxgwsnqa5pqqJAlywaijDr4BfrwhH2/NaSN+93VYg24uQ6ZJ
         8wxchralU93Ufn5JP7xLDwXNU0iF0TpRaGpPemkooD/i0FVwM6LYlwycDhBC/9TUfibf
         BNeWMC7Q6lWcn4JBFoBLn5xEG71ymHRUV7BfPUep5tob9rMDFswoxIF1Frt3bBYGTaT9
         P2cA==
X-Forwarded-Encrypted: i=1; AL+hErECK/DdLFAj64yVHh6OBBF4kgKtoCHyuGsZAIOTEdCGhGWrpH0LvccKV3nBP3hRDQh4Lm+FWwC2MvLR@vger.kernel.org
X-Gm-Message-State: AB4q+uEgYyRa40hmMqmFd95j6aXWwrUsdxjC707L8DlQDr3HpKgmBrWl
	EAc8J7cBMjNRdnNhlDNERbPDME/UI8UD6XH3UoRtxt0PzLpgGVO2A15XH8fUvWTYj/Q=
X-Gm-Gg: AZFdTZck1S28glnRov4VFfUqHPlB7k4AssByV5EYPMq6zI4z+Dv1lGCZMYrxsC+o1EZ
	aKmby2CAh37ek/z7f1dz3a4pZ0KcONsGDmAowCyDrLdq3+9MDnjStPkos0VD+3yCWQKUcJoeP67
	dFAvIyV75T1Ivj3sMG4440AGtx+bCJvMn4lTZR2p+nwCEgq4hIZoiNWsEFvBZy4mAjugeCsIUwx
	467VQzdwVowDuDdwBG3YLhicCxQ+K5H/bsVJ5I+XPRp+rlW3KdMGXbNYwt4oCC+fF6XMWOSVyKo
	bM9yIksDPSB+tODH07RKXwpM1CHua28QR+xnjVsa2kZZc/kHFSvZToRgKheQ2MFflhUVxT4hPzb
	5UHzWTG9VGnMTMCkHVwUULOaLV90voo9pOVFsnhBr0NJFXOrECq+fMzJ1+xnV7k4s4DkZpDTis/
	1wwJ+8++loZX8PcodbGt8n87Eg3Sgr9A6Axm1Z99B65+0d+y6rFqGDkTJyf0E1R2FawLHS9I5t/
	vUizOPqGJaprct/71jliRcyTLmxICuVfwrCWs7JEBsFQJHH28PGDN4j9RR5BcCDOVBDBa2qCohn
	Gsxy0Rup/gsx7R56YBRlR2rYnub//TiCHs7mcDZCal8j08R/iEuTrh0VRoSyh4kfMBQfkII0uOP
	h32grR42Et+V7mbnLHIRkH+T3uKcVsaE2vJ/gQClBlrLkX0koeeI=
X-Received: by 2002:a05:600c:4f0b:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bd9e0b4076mr99766745e9.11.1797596761633;
        Fri, 18 Dec 2026 04:26:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:01 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 40/51] ceph: don't wait for closing sessions when the client is fenced
Date: Fri, 18 Dec 2026 13:25:14 +0100
Message-ID: <20261218122526.3429257-41-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c49e5bec33a9..e1a606fca949 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7098,11 +7098,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
-- 
2.53.0

