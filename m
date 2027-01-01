Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798846841;
	b=SSfu89iWphRtncrTMHph39aGDa9sT7KMTH2lmFGbC5/ZyZlijWDFWKDKj8ljoUytQawl
	 KSA5KIVZb7qxic9BigPIPyKQNDO+8/H7Qv23Mx872gWWnXrTcNQh+iJIUZ4grIA2XoXeV
	 0xVzoWn0HfU9mq/BxwlmSBcfyWRFRIQIzvfiSM5HVPwTwoQjFfYRwe5VK3Eh3BDM3GFwH
	 P8qIQv9tSc5XfJuaneUAkdqIqHteGsaPSb3WLgB+KPphtRg9Or9uGizEO3jEeL/vFhHYv
	 RQbYvAy6y4MEsR8luCk5MP1HwVLph2PL8krI3foSvMM0gCUEnS21ChoYOBGHq79QJ/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DqhsqMRtgATo3Xm8h3rM0WkJ7G8OQNHoy02JhJ+1a84=;
	b=tJ7ctq/47+6Q9wjav2Djl57afyNcmZ1lsZD1dnT91j59gNgeullyE0/u8/VtG5rEq/Pn
	 SoBFWK5e9QtENwcwCouhNt/dDXq8GH05eZa4bPsBEs/ODOdWgbYTW2imT5/rZ5X94+YNT
	 ka175oJVicPJ1mwYAb1MKkbVleC1Ieq4j3VAOWommX4pgElOIfh52PEac7lD8Tdva3Pdy
	 afSqqk9Odj8Jf6JIoc5cHMOLRlrPmPayy2k8FtHqueGTl8rdqjnzgeN+o8DO8zKzaTkyg
	 0y1oGqGgFX930kdrkfsKqb7aIJlvSX7wUQ6F8VLEj7NHaUb9+sTYmnJIN4ODiJXN6jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ac3V+/n8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A25606A6B1;
	Fri,  1 Jan 2027 23:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac3V+/n8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798846841;
	b=agIzXlfSDW806l1zpaKSTx5+c0dbVXimkS15CU0Hg9tXwxBW7m9KNZ7OHwrX3mpMUsJS
	 w1ZSho8pF8kA2ZqLZMyuZiloE3sU5cSK7lcptRLayeC22QEytNXCzDeN1ylQhB8AXZ5+Z
	 aoVg1NHk0iWiaLlT1tpbRROhXDrjY/rU6Ed5hKIIdFmtJLQI71X76PbFUbRLsM9/qA6Yc
	 ZoW4U99vTYx2CLUJ4dpl0VWFk+57CAKCkY4S4zBjT+s+iXM64fZ0OZ4tLDrj+TCHRZkJQ
	 tAepZXXGi7RX4AoFTZS1gZHgGgGFdG7wyO2FAiKXg//rZpSFQ8y+7nzlc8JKfDsIRZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DqhsqMRtgATo3Xm8h3rM0WkJ7G8OQNHoy02JhJ+1a84=;
	b=cRyXuaYDagyawE0Lofw3A7ho620EzCC1lVfvJYjnnrtqWwJrWzwUrwR8sImRDjUH+Lyn
	 QUPgDxzFAGrmlS/b/X5AWWi0VWE+ThBVMEFEUhdnczZSzWYdcXy/m7ANVetertizgK5MF
	 T8B9nVxGJdXP7Symh/bVhe0t2dii5kXlaSIXhfySYzvmoaFrnh7ZzA1clMvD4vK0QTj+7
	 I6C6jvBOwOdAo9kWEliQqPQMzJRGGPEDuPk3QRi9Rn0eR6NJU35kcQG5D+LCal6RxX+pk
	 bdbVKRau7Z/qrpo/xDCqHnhMtyeCP4fqcp7tP+KcvUCOLYiK8teFr+wAhrI/X1fu5Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91BE21F000D0;
	Fri,  1 Jan 2027 23:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798846841;
	bh=DqhsqMRtgATo3Xm8h3rM0WkJ7G8OQNHoy02JhJ+1a84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ac3V+/n8B2wzrkunCAf5a3OfoOcb8Bh4pV+oSajRM+5JUUcTpLbcpJJPr0Ym8TFM0
	 P+ZVEPK7qv+l53I7gfyu9ejiSbJCnQE72asP5TxRVt+pR+asQAUsUpnwv8IPDnnYwD
	 vzNTVFUkU9UkFtU7cpIMJjUHvCTu+K9Fa4Vv22O4w8noXL/kHRqK9HYpkXf7YfJ/2v
	 wlpHGQlau/WFeqZK+2NvXtLZRiUJmvtP+ik6dOsapIZ3v+7+wfows63avVupn+pOkR
	 WnFHCqfVCjXyII1dQ+CVHmBqsCoM3+a9Dh5HKnH2kFriAB1r6RGUU3M5zohYySmkLd
	 HWWWvrtu2Z2KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2140D59392;
	Fri,  1 Jan 2027 23:40:40 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 23:40:30 +0000
Subject: [PATCH 6/6] libceph: advertise SERVER_TENTACLE and SERVER_UMBRELLA
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-libceph-crush-msr-v1-6-6ac953081b7b@uk.ibm.com>
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798846836; l=1571;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=5PEmtoJ0pRJUTj9lmqnPvq4+D52NZKmnKzHQ9LpRFAk=;
 b=66CUR/O/y8QIPeikGHTVS7DTMHU21xSHez8aWKUTLQlbSiDyk46J82c1iXrrBe+g37qWc6UlP
 snBV0In/rFWCTZgt0EX2CehSiwO8y/GaDkjlIFuHmt6XLwH4N05bK90
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Neither adds a message or map field that the kernel doesn't handle.

They follow SERVER_SQUID and CRUSH_MSR, so that libceph advertises a
release only once it has the features of the releases before it, CRUSH
MSR rules among them.

With them, the OSDMap encodes pools in at least the Tentacle (v32) or
Umbrella (v33) format, which the kernel decodes, instead of stepping
down to the pre-Tentacle format whenever OSD_STRETCH_ZONES isn't among
the map's encoding features.  An OSD then takes the EC shard of a
request as computed the current way, with the primary-first pg_temp
order of optimized EC pools undone, as the kernel does once the pool
carries its non-primary shards, rather than correcting it as for an
older client.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/ceph_features.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index fbe9d5541dc8..51965f0c6bd7 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -214,6 +214,8 @@ DEFINE_CEPH_FEATURE_DEPRECATED(63, 1, RESERVED_BROKEN, LUMINOUS) // client-facin
 	 CEPH_FEATURE_SERVER_PACIFIC |		\
 	 CEPH_FEATURE_SERVER_QUINCY |		\
 	 CEPH_FEATURE_SERVER_SQUID |		\
+	 CEPH_FEATURE_SERVER_TENTACLE |		\
+	 CEPH_FEATURE_SERVER_UMBRELLA |		\
 	 CEPH_FEATURE_CRUSH_TUNABLES |		\
 	 CEPH_FEATURE_SERVER_LUMINOUS |		\
 	 CEPH_FEATURE_RESEND_ON_SPLIT |		\

-- 
Git-155)


