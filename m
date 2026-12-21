Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861007;
	b=OecwVUt5jQ8XdbCkY8jGCkTFKWj9L/RJ/bIAw09vaatEwnKS9aMwmYMpdJw35Ltqju6g
	 hslMYCUUwuNRzZBcobZe+zJuM8bAm/lMBsqsdH09LpVJK/5JAvUGLsvRAb4Oe/9dMwxq7
	 jc0MNwXKaBg0TReRV1U0J4y3bELvwtX3P5hbVfqQqispn1nIk1chQ801bKMhzMko2gNdq
	 FH2vA1N+zE+pZ/T7IsbvaVGQYu8eZZOC2IvOZnLY9Yte7R/W7yOGjPTnrwuLfynP4Nqm9
	 1Ofo7euUN+KpG0BDHuUxFj0pNF5DE10gqyTKNYqPTI6jKrQQ8Mj8zQlOu/EBCX+9Gfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
	b=V9IEkh5IBzcfkdjAdX1ZOPghyLr+JEt+Qp+8F80gzQWuuBjvvmCQW3IpXRoi9SWzDhED
	 IvkxtVKh5N6iypT91H14M3clumBge8NY60+HR2f93Z7t6q5VLXnpwyIkQ2Snp0kDfO6gP
	 cwBraKaf2JeDTOuxRIe5IWLcyzhxpBbXw3+gJvcBNfAfB2aeSlSagbRcg0YspSr6+soxp
	 KSvJ+qnYSRz9J/t+QZTX5AVJQMe1ZvKwK/3UkOrp5Lk/LzDcqDziAoqeQFqwXXk6/CwaT
	 bxkyCVOHgZWh7g88Z5pb6ao+aHGOJ4Wf5LnvAvV6riYgHzUP6gXk9oj64mtCvX8Z+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MIikGjrn;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4BE606A337
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4BE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MIikGjrn
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so5392195e9.3
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861005; x=1798465805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
        b=MIikGjrn+5b5odYmbDPgz0z3pfAmd8eCwnuDESn6tRUv5prnI7UiIurm0dL03tR49y
         A5Qde/SB0kGdfbP5HxhpKgFvYQuXzfv0DtCRaLjk7fjhrAAl8/OKQFrnh7F/qQUmv4wa
         GvmxoT6UXMWza52XSwhA034F2W4UVOdywNAMigt1HXABNLR6pGUuZfucDzKn2QEfd4QQ
         o+1QFsK7EMTqJrCeaooO/nnpqI0lIP4smCLCAtdvcm0ukR5LmZHidNfSn2aSo/IlkSCH
         Q1i2p3DmMJVxr2TmyjqDJDyGp/0hPxXIWejM8p4s31HpIUpF3LI6OSIOq+feoBsNlv5k
         hJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861005; x=1798465805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fUrvQEiD4qDmdrASTUZjM+Vj7McP+0Bt5yxNGOcstGU=;
        b=xYYC/ZTY31GfCVInESTk/IPus40O/dLzcyFYSJypDEXxjwyoQCC7hM/cEWUNqAJovW
         IYjbNlTXaPkOUpXdmega57kxj47JF+TfFfc88oNWFGAy+hvsZYXqRX46aEmcNq9SvzqE
         mC/kzWFyGYfn/Zjl8Fmy7aipINcKM/enbk9t2IKCL/cj6tF7itOoHXQBDbQ6xDZacDqz
         /+UFNWlXbU+vlWIRL2GbIy+vY5gNd6DdTfkstj1DHetx0ZRpiBaLMgK96bWXsDvUm6k3
         ny80NGJlQocU4OM7Cp6H6TL/WotdwFh/G4MunqwRD2C0m79UwG5CRE1oOxIKN7Xxs3kJ
         XVvg==
X-Forwarded-Encrypted: i=1; AL+hErHFnkQAjSrE9CS6fTlzFpe6aGp522+rmuhGLWVH4PYHjhAqCSAqbNsEdmaRaK4ACWATfMSH5Rhd4afU@vger.kernel.org
X-Gm-Message-State: AB4q+uHpRVGVnpEMUJKMKpcOR6f0NVJ4E6PFi2s198r77kWJO0SbOjcs
	+ptfBchunwIVu/8P2nBZgGFd5uWskEQ4kJcTLDcANVRwIz9mQHlnXbcYaEsrE2QN9FU=
X-Gm-Gg: AZFdTZe/FFKOzSDFAg/ZKXqmu5U5lGyOZmQhWFo8c4jSjagmgVM/FjeC1JJKZAW8w8p
	BNGGUVyOnl9W+UoupF3n+F75hSCrqEN5rBC1Ps+3AzyQo3LN0yPorPtKamii9/yo07ig5eLxQkS
	ktT3Q+aip3zWn7R1nhPGVbR8WkrXTRsxRyBluqIRZsQkkiw1b+59dYgzJSQbDfbXPMVCwyKP/h5
	LCrc5TNwEPp+vn41iscGFkT2ySZERHXB0R3XGosutjoyuypTDiVSaGpzAOItyLN9Hi9t9LDLmqW
	BlR05s6JoAUMqjmmEGAHhgazmk5b+eIxR5oqR9+ZxCQdO9xFTQQpMiTK49xMgN4tQ//mPcx2woU
	QQ7E7z713vtSR5/gZfcqW0zyUMEVSIpWVVP/yq68ZJuKMCTDbNVFO9jQvA4cZw/bLOSPRwxlE1n
	QLHBh6MLv6/+98/5aliusl8KyU+A931NpSKLIU6d2HGkO8B/FeHt6s/uBCkTAEBunSRi37mzIFV
	P45lzQjo8/OGserrH+ooq+Dp6sIm+YktM7vS4KctafnwLFouwSSGwK2Odg5DovNrfGF2R9C/y6Y
	JcxIT9+bEDfeeEPVPOrGGqusOuyXEfJ/XOkH2YWs3JzWDrmhTzzSj7HUT/SBhi7ArSOZ3uReoAF
	9VKHzhycGiJ4Sjw/LLuITrJN5s8utERaBoEW0pTwx4f9kmwRHGm4=
X-Received: by 2002:a05:600c:3b01:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdb256f2a8mr128817065e9.26.1797861005220;
        Mon, 21 Dec 2026 05:50:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ceph: move the MDS reply result clamp to a helper
Date: Mon, 21 Dec 2026 14:49:56 +0100
Message-ID: <20261221134958.810317-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

Since commit ec8d583469ed ("ceph: clamp MDS reply result code to the
errno range"), ceph_mdsc_wait_request() turns a reply result outside
the errno range into -EIO.  The async create and unlink callbacks read
head->result as well and need the same check.  Move it to
ceph_mdsc_reply_result().

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 10 +---------
 fs/ceph/mds_client.h | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..0325c2a32245 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4065,15 +4065,7 @@ int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 
 	/* only abort if we didn't race with a real reply */
 	if (test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
-		err = le32_to_cpu(req->r_reply_info.head->result);
-		if (err > 0 || err < -MAX_ERRNO) {
-			/*
-			 * The result is server-controlled.  Values outside
-			 * the errno range are turned into bogus pointers by
-			 * the ERR_PTR() users among the callers.
-			 */
-			err = -EIO;
-		}
+		err = ceph_mdsc_reply_result(req);
 	} else if (err < 0) {
 		doutc(cl, "aborted request %lld with %d\n", req->r_tid, err);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..af261a4b4a3e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -654,6 +654,20 @@ extern int ceph_mdsc_do_request(struct ceph_mds_client *mdsc,
 				struct ceph_mds_request *req);
 extern void ceph_mdsc_release_dir_caps(struct ceph_mds_request *req);
 extern void ceph_mdsc_release_dir_caps_async(struct ceph_mds_request *req);
+
+/*
+ * The reply's result code.  It is server-controlled; values outside the
+ * errno range would become bogus pointers in ERR_PTR() users.
+ */
+static inline int ceph_mdsc_reply_result(const struct ceph_mds_request *req)
+{
+	int err = le32_to_cpu(req->r_reply_info.head->result);
+
+	if (err > 0 || err < -MAX_ERRNO)
+		return -EIO;
+	return err;
+}
+
 static inline void ceph_mdsc_get_request(struct ceph_mds_request *req)
 {
 	kref_get(&req->r_kref);
-- 
2.53.0

