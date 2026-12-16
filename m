Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=zrERRK/MRJ5Ek5OVsu8IVDhLXN6DJPM5bWdVk0tZlZMtIOEDgftTu55/KFHY2kkHN0vx
	 48ufpz/KGkMW5/M6tMzWsfkQNZ8cAIDaJYJJ7O7xnBrZpM9sMU6kIHFEydG1Dn19VvPID
	 kJ+BYxfFl978xQEiPp9C7xdwjf7zLGAUiEPIja0mnAzWXV4pt/eYXVfEkiMWQVdk9eivR
	 PqxG9kAzYOM3Xz1Y4IxMb4kzDDAuLdKblAoOcDXDwpuSAxKs//6EseIJuo063wsENp9gM
	 +ouaMVldxOwmPRJSoHz8MbFYrEuI8oF+RXzKOaGRq9Hyim0CXpfwnT6SggPGMAqn7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
	b=RUWrx/LszcBONs6HaKaxZMlEbE0dG1M7rB/e3mSfVf9U4orVIsYqOVDbhaiuxbIolsRJ
	 SOuOUycg+QZbv2xn7MBDElhx88VNHOjkFjpL5yKU4I+osXoF2ah6hAcz4ZErSPEuEnPjp
	 E7e30AEcYPXo2jcK9vMhQTNX7gOj4koNZe97We3X81xhsGdkGIfBbVoeJuNsBt2OJMkPr
	 ZWmgIwaPiuhAwoN7DRHNh65sClZpFtf5Nll9tDII9bFdp3BziIS/jnDC8ofc4G9WaRe6Q
	 tjiZer0UA8NLAfP+TtvMV7836MovU6PHVBNqEXMIsmsqbsXwq+6dEyQZT7j7BdSV2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=eKLQlFti;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A675606A6A6
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A675606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=eKLQlFti
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1639463f8f.3
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441164; x=1798045964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
        b=eKLQlFtiAPqP0sH34j0Yrq3T+U7Mgzcuvdk6sE6wHDfwW7Ho6mhvTln6Gqw3S4Um1u
         ljWTFlj0B+cyk/oZOxdK26XqaTHbfGtX/j0s5NqS6OyA7dWkqKf4UddxxrNYFKG0yYjH
         vI/cU/F0DGT66nE7Yx578MlW14WggeR47Hs3P9exEVAsKOWHi64pqjXXtrLImhabLtXe
         j5wT0X3j61GWm5b9UpDHhnaQ/n9c2VQFdBfrsF9WQsNIPWcF4b5siAeFoyaEbGjZA0lV
         qNm8cnEnux9tTFKCf1ZL0D7ScfhbBUvc9qFjH12SXTnIeBGPhW7zt1R+C5xXJL+SpD5l
         92Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441164; x=1798045964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
        b=c1c8FWWMk82LMocMOTQbWV7zI2PP+VuHCBoDvkVsIyB+zqWaFjN2zbBNAA1ucotIFS
         LUxp0EGalLJaaYhShzxYSm8+ref6YwmMQ3+MivPWeFGC5QTIglCZLUaiPhp4wnhNA6YP
         McrMmJHOYCjHWx9fOoPou7QNwvdlCHq3K9KIWAL9CQR2sMuX5K5SVaR1soKfmrvGmvmY
         3vDkg5/49en4NED9w4OE7FU6ul2f4IdFmHHrYQdndwf/jAqDHTiPnV2TdhtFL2c83qI7
         BT9sS9C48OzOIBO+p6xFopUBbJg2ptPX2UxTxaoxlIpavzzyaap/1+loTbPZQtgGH2PB
         5fuw==
X-Forwarded-Encrypted: i=1; AL+hErEAHtyIAQkdXmwnW0LX389X05DArrI4LEQnPdFMcG+f3CPJUky2L90BvLGporwxYYdUhF9VDsL+5oH3@vger.kernel.org
X-Gm-Message-State: AB4q+uGIbLNros/etbS6aOgk06H+VOwQy5V6C69rtWx4FVEQXxg0LoPu
	uWfjRGMJLWqAgop2a9MnX8f63EOPbxfvx3k1bWwrZsPgNfaRQcKNs7/tlmpvcUtn3Y8=
X-Gm-Gg: AZFdTZeFg4JZXdmeYABbSXA7UZIBxqifPLojYVyKziyd4ExNapmLdv1R1UAY1oK1FQG
	otf2YC8fOi1QUHY2Ggg3A4q/iL3yPa0l2y4XgjcdlF6UDlzEfQE6umkrx+OQoG6VaBz/xKOkWVg
	KQqFbTke/EKWzhT+mZDazH/DgOIWEX25Fr/h9qVN69CTkK+Ss+ou+2wsHElG/b4LqbxxJY0kyNR
	jM3U6KEhNHm9xU4bp2Qp0N/xPAGVH4pRsHbnFe5tEWeWLyFLI1wyao+Df/OnBtwSI27fqZ0F6bT
	J2l/+nBjLpF5VkYURqGwUovmmtW2TYrYeybHPa2L3HdFLL7kWNa0ZQoZVPL5sltNmEQUVVo1Gne
	hzLvGYw/5ootud8dO/b4vgOTbbfs65P/qFm8YnIqIYV1h56VjsoD+RnV7CYe88UKzp0HC9Xy16a
	HGNQayN6b/EIf6PrXYBRJGSLMcGj57BYivqV1ajW8Z47wmB8tMEjLT3eSUExA16v7pu94UJCNuY
	6ZL9PntFG3MYU2LCzWsfeXn6KeE7YRNwQPcEKo/mZlGGZwetgGb50CMyQpRFMWAQ2XX1XmMcOge
	h2HNacajP/2KknvKish2KRFnkY6He+3EFSjRcxNZAKIV/2pOxBDfa9YQ1XKV2mqgEvG7Tg6HqMb
	T7mi3OoWqEbyxL27mTD6hk0VoSH9PlrvdIWZvByBttv8kN/eoR2cvvBr6bgNKd5bncQBzkLE=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd95114e9emr38423305e9.9.1797441163692;
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 12/16] ceph: fence the client if a snap message is cut short
Date: Wed, 16 Dec 2026 18:12:20 +0100
Message-ID: <20261216171224.1546604-13-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 2352e83f1389..7374ae8d70f4 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1054,7 +1054,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1092,7 +1092,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

