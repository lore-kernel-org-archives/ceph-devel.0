Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910414;
	b=co51dmKSd9B/4JW9VPJ0cCAvhpilSaIf7pvVOM/YHLpRAPk0/a98DtuLyzJd6J+vmuMU
	 qZcYj8WOeCr5Alstp8M3vUGLFHqH4kevVzZMgAH9buq+dxBAcY/EZANZbuzbO5cUH2/Wd
	 3mYKIxN/RrSdgR9xLG0wkCLP8/g5k3ZlaqtQ88K++BrGHLoOxUYKMb8SkQFSJSEQXIrKt
	 UmLFQh8qIo842pfH3+2HhMPa7nK2613Slorunclehqm80RSnZTOc2pUtOAzEImRYNnKEe
	 ieSeuA8TznS+G+G6gY/EOse5bWgt6ISB/KXBsfSUd4ChY3gjnpK3sHcKFsoJ1DDL6GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
	b=tu/4Ae8pIu5jw+wRD+fDIUOfjn2YlAjyyD5fSrVCvo3sNy9u3rxfr3Q9jlcb25JxwEfw
	 TTQVJTbbw2dLcu00hY6+XxeEugo9QvCECng0uS4ikiUOU2AFzo0D8FP1Jrbrz0a8+aGlk
	 53rldkLuBTpmnMsW/1lNyk0JwN/oR8pzNcVxnN1yUe57+zxfTEl8N6ODq3ox2cZmiRZN0
	 IDxY+u3516UiOgMnOLQWuOlDHEkDedr8TdM5aJMdBtAFDDfmzxetxo+p/IInamnVSCp+j
	 vn2gy7rwJTO9izaJ0iuAQAXLHQ3Y9qQrS9GAh74LVD1GJICXvPbvIvcHGcZgGt72+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ExAeXtff;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634A0606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 13:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ExAeXtff
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so16503665e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 05:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1796910411; x=1797515211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
        b=ExAeXtffCtNvbUI6jewyc8EzD8MkNSeJhKkYwIQpwhTeXLhKgDRK+TQ6M/o/UW29zO
         0cLBo3MMONykPcRJdfhcwK+4yABvyFWOlQtvZZpoXtMQr4pcEJkiCdFwMgE3d7q1gZd0
         6ppQmH87NAEYoS8m3emZv5xhUs+l+nBQgf4ZkmWdPkR5X5QuDawV32uNLIw2nhE87EdV
         1jvBedUI6up5MtNXQFyeAOnGcgGA1SNsui9LN1Hw1EH9udYpUi6J1EURM+avXdcgtZOv
         eKi4FjJtAzlaIn9d8LmNPEq81Kmg2c0ptOPWsrs5aAQaYe1Ai8J4MQXYQJaWV46eD2EK
         Gmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910411; x=1797515211;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
        b=l4t1TKLP/ac4fSvK6RGxrs9etEvx2F2f5UAZJWBE57YVUCLwjzM6p+TT3VbIQ8Ysb9
         1FIBqo+icwQgDQax3q0HwNy5JLzsl6HTRORo/2H9ye4idOGWjokwmVw8w2OiahWTzilH
         aum5TNA35j9O/5hrlLI1fVWYIMe2fzXoyixRMtvm/RcsHHUwSmeIAC2EiOjwClILuBGK
         BTUm5tLhYznfKjNys3hDUk9lo4Zklg6/VxJ5eFebjdOirjL0XYzL7Yf8atyMXRTq2t+H
         nwhPAh6Xf7BQUXbRB5lr+ON4T4r06FDM4C5FSOXGknXM6jCRHKdZ6mA0K0+FqlKmxGWN
         qnzQ==
X-Forwarded-Encrypted: i=1; AL+hErEG4U3mnRMwcD0Kfo298Gx/xbd8WVr6VzT3Re7D4O4dKLEmtyf/ISMeTHiGLwvvCRMaIkNgXhFXhCRH@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZW7IkaCeRxkq54WqFY9nmvqYAQt3rWsQ/7ocWrPCVitL/Gtm5
	Z1prERsdCQ6DTxANN06K0W30c5FuOXxhr3Kmbq74v5E9pcByFEYMW4038CTBBtc5aak=
X-Gm-Gg: AZFdTZdggih/QgWPZi/bvTzHKPrMCPCgwklUyXBSfYx8m01WUr8LIkMwnpGUsPJ1TUJ
	grwCP7DECnzauPoUQdZdeoH+ScYhrkopP5fCWQn2lUUlqpdpd3E2RebfNBjw3w4j4TJoGfsZdto
	Xiz8rVg3fq65UJ0SYpSqw7BuZQl/Z67GUExeC5oJFEZWn74fuYw/4rfdQOmDpCASOc0uWSBYFzV
	3QkB2QSW6HGE5j2rauVTn4OIS3v2Va7PMwxxPgEGmPOSnM1FAR7GjAhhdVC2IChvRqyq+V/xooY
	veZWV4sIMs2e/682iGwuKDKk7Dkf9VAK4cehM40qrQaui4YDpA+nvqjOd7XguBc4mdka3y+a3el
	SIMK6sMfGR1UbNUv+XE7lGiAUcat5dK3NVJqaHscgPVaEU1cEWPLMVG//PSr4OKLhfhhIAWHJOi
	ruO7CDdmSTVt14OuEKOT83XeD5NZ6AyqwdRD7YXEVIpLalhWKY63NZmb1XrW3+B2+Dcaclv5CUA
	dmL+xGfV4esr/RSwmyrXKH2GGPjhaVMMlrfDPlnql5EB9gwW7w0dNHFDo8lnbLGllTeda6oLZLV
	ryJaEpwbRRbaiZUaDEHbViK9yfDHRFT+kAQEGNybj0+zM4ydRZiNSXIye5ASHamnkf4Yd+eMUNK
	RBD9G4RD8YtnYu7Ehih8sq5LV1vjS
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr102581915e9.4.1796910411632;
        Thu, 10 Dec 2026 05:46:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b341sm13390628f8f.30.2026.12.10.05.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:46:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
Date: Thu, 10 Dec 2026 14:46:36 +0100
Message-ID: <20261210134637.2780469-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

num_split_inos and num_split_realms are decoded into int.  A count
with the high bit set moves p backwards, so a corrupt snap message
makes ceph_handle_snap() and ceph_update_snap_trace() read before the
message buffer.

Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
for every op, before taking snap_rwsem.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..479ee2357870 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
-	int num_split_inos, num_split_realms;
+	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)), bad);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)), bad);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		split_inos = p;
-		p += sizeof(u64) * num_split_inos;
-		split_realms = p;
-		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
@@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 				continue;
 			adjust_snap_realm_parent(mdsc, child, realm->ino);
 		}
-	} else {
-		/*
-		 * In the non-split case both 'num_split_inos' and
-		 * 'num_split_realms' should be 0, making this a no-op.
-		 * However the MDS happens to populate 'split_realms' list
-		 * in one of the UPDATE op cases by mistake.
-		 *
-		 * Skip both lists just in case to ensure that 'p' is
-		 * positioned at the start of realm info, as expected by
-		 * ceph_update_snap_trace().
-		 */
-		p += sizeof(u64) * num_split_inos;
-		p += sizeof(u64) * num_split_realms;
 	}
 
 	/*
-- 
2.53.0

