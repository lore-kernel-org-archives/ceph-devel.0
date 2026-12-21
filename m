Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839591;
	b=e2eNgdEQ1ZCGeBtnskABBPyqZ4AoTY+/49Lq00+ZjCEwHYxmfhE6eFKR3U+12l6mNV+Y
	 pkHd+5qK2GSmhmlbLVKfLzZGB1TsBCevAOvCnLdDaO2dBch85kMmxHVI0fpD6ZNQN/7zB
	 76qGXNa+tgWXlD6TNmU9CoXB1DYp0UOfHjwhaP+1I8UUJWrVzSDjWnLFSkkH300/3+yMY
	 p23NvPipdxpD+rZd0MmB9BOwudmMF1vOql4F2iyLh7Q8Pwa/nJdMNmX05F2xKyRGnWlMx
	 d3wDcwVhYaYMik8dkGnr3UR6TZSGOftOsvTDkoIpCoq/AMroFy7UByt1A3wgGs5t24A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
	b=bsrhwprvSE71t64ufGsz13sRYEUDfnAL7eC9nREK6KGTt7NgWzo8QocPBMgnXGnorDlA
	 dobPynEsSVowXXIlulgznGebRUl3r8PSTrwjBCD0jaYaB5Fazuhu0Vm9/NNlcF/qkjbl1
	 ugg4g1SXSp+qGyXLtN7dI5xqhliTqdfN9L0WUki3HOQb2e3ZHlRI6pwt6Y3F9bjnBMKcX
	 pZkMwZkKjnpDHug33m6d/57lt/NDdqp1Wgzc9DxUdEXIa7epM8E5e96LffrP17ztoioyL
	 y/B5/XNqbo2VQXLq1NkQ0wiYu6xzyzPbcWLKejhf6wQdNRMlnJ8gIOb8VdfonWCXWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="XSXr/KWp";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8A1606AA72
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8A1606AA72
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XSXr/KWp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1707052f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839589; x=1798444389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
        b=XSXr/KWpP1uFYW133p5+ghy1GCo9fcV7EH9PQvEHhpuczJoux7uDD/JhxccJ3mX6ej
         4XOXC8xte2Z6ldveRY36ToCNA4jnsKu+NqLdfL2Jt+GUQCNWfhFxLHTVihW2IkwfUPTA
         aF4cGqXApGxcfu8gQthWTXd5bGNd7vUUoqLlLQqTM2mwP5/rcGArAkVei2JxsPfjyAuU
         VDR+QDKjZKy74eXt/hCOMjO4RJHr6A4hWYCtKRWQVgLioyZ++hxr93OMbvZztjtI9jyT
         L7QNwdfv297RbcaKGl88Ya/t9jGeSQ4I62XrNz5An/7/08zGwdLV2AyKlonUHwZDzMoX
         Q+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839589; x=1798444389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
        b=ggS8iMb2Ub7H/uAOh3tcaB1LiBlKJrbpenjcx0x6HnGY9Ec0Zu1nZVE8c1LQuCUI9Y
         ZXNltYzQHC2kGko1ce/Rk+UbQhCfjKokb7r0LaqmT9kU7Jdmgq7MWmI8tWLYG0pMsRTN
         tMtZgnDgf9cbhOBQCoenjJOz2e3ZWWmNxgSrbrc9IxyfvoUkqtEfXQ/bUYQ+TR7K5jrN
         S6sgzay3GLnPfzlMmIMFoMlYk5kDgQlc6Mkz82OJiEJiJ1tXUOM0MpIVrCEn3R6kUvWi
         ypq89wZMMHHVYdXMJX+dYeYg1tVcgOAHYPYBq0DiOOGHAW+8a6fTF/wr7a2JfuJBXcqm
         n+8w==
X-Forwarded-Encrypted: i=1; AL+hErEH107JnyxgQqvxAqx+tEpwrFGFWK7wTSm/g8CdyhwEfPDdXOoLLKXBUCV9z8ygsXhf89UXWUsxXTm3@vger.kernel.org
X-Gm-Message-State: AB4q+uFpGterg5ZHTRmOZ12nI9p9Ei55ZVc/V+Q3ZxoFuyw21JShQE0p
	cNYKcGl+JLgCSDLt4pB5PwBt5HW4dZPWoXJKaQ6Dz7C90BS+agsVRIwVy5oEAFRgKM4=
X-Gm-Gg: AZFdTZej95KB1+ArZjTUaQKnXHnT2IimBnkQPdU+0nRwXF/PhKO65m8gJzPWGpPPxuk
	qNNxsJ2/GUmuW7stWogzTfjHQY20o/F8kDDpLX8QzwhdyzTvFcingwyQEMvPR3hYYE1XRgjFyRW
	Z7WQSDhLnFRn4PymAsE+XKzFO72VvLBCQBt7ucS0NX73jpBSKruyr0ULsoiBTCsKLEHmLZ+9RTs
	c0g2ITUZKCfT9WON0IZzh/Ckqh7OQXG0JbYZt827Q89Gx7RBXTmsy/pBSff88oTeM7/SA16D0o+
	dR4nhOfjby9V9DHrcJMMXbk1JpSt3KoijtPBE87pVKZhgRrkHTlfhLUVT0WaUppVMdI365KTvgX
	d3pGW8LpZ+nUkttWmm0tMQ8hNpq/qJnCQ57fgnOSDfpcttLShCYlUeqVA39/QgwCAl72KmEdFeB
	QQz2Hyc2rdwonRo7IDm9gl0xVm1RfXvUPh6oq3uj/MUV/p0+77x3fMyPNPHgcSICc93NHuru0Ga
	9AKZEjQ1fve6eCt+MT0LdylLFz23ZYK5CiTfTNTgU/Cu9rl47A/F98qED9ivbKlcaCvE1hm4LCe
	c+r54K6u1frKFoExJ+fPw/227GPWOuSQjc3dY4BUMG6bGfd+Ty0oKBHAqwqEeiIo5Ce1j1sRZRx
	zn4I4ssv2+yBzd2sBbHm4dNA3SGV66AONAiCcYDHcQl8c64j2yuY=
X-Received: by 2002:a5d:5d11:0:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4eee3f6db0emr10116906f8f.53.1797839588902;
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.08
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
Subject: [PATCH v6 61/64] ceph: check the trace length of snap messages
Date: Mon, 21 Dec 2026 08:52:06 +0100
Message-ID: <20261221075220.308494-62-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9287759b5c75..2f1e5ed4a9d7 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1046,7 +1046,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1072,7 +1072,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1088,6 +1088,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   fence);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto fence;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

