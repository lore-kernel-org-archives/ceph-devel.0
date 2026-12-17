Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467887;
	b=nZhz8ZXnkn8hlxN+VlLE+TpjZqCOvCDrmnA3T8cF3mpY9yTXiuxkVLpoAqgM/ukRRcjZ
	 55k+oNIFHWIZcGG03RJJvvGVHm1hdIZXv+k5aun6opcST1ZwMwseaGaz+eaarmoedE0ab
	 9zv/lQfg/jQ6PGOHzKkVpx0NZ9ppwanbGrTzL1Q+GD1J1uSHX9n/oteQeVe441UaRRTBk
	 c+0U7zz2iC0kQsAH7Pzi6PttolMNynK5dY8oLCPSNk7fB3Ok8EIA6GIYjyRaRpUqTkxx6
	 p6UoKs/0ORrgh3dsGDxTKTLeH7fKolNzkwgo89eoWmolxI8lrzPHBiy7cp42IhB+iEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467887;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2mdHfg9H4UIYcmzLnN8ND5WHkoS16S5VMQ7OK+Dvjio=;
	b=iG7te2DXkjNI2AFb1TbXINJYBmvEm4fLk38z8onjqI78VLepFJazKvFQj7lltwo06iGq
	 j2zj+AozXK6h7xmMjjW6Mm58eWCYsx5jTE4gLVjXF5idw6qbW9JRHZ3pps3oAJZqGuMJi
	 oGY+72l+w8p1CSjcaR39LfyO9jHQL5zTMKHbsgAX6pe8y71xtGdNiHq93cZaDObgQGm0j
	 IV4zSzS9llzVwsoekLCFluAkIoH3Uwbo6KMLV3r97J8um4qpXHrf9d7X5qrxhCTbmvsq6
	 eWvOfi8I7usvlOIOPLTQfAvnr0XB4uiU6YSZRF0XeUrr4NrleXqzPEsKgW542cRFoRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc5tzQvY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549C7606A32F;
	Thu, 17 Dec 2026 00:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc5tzQvY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797467887;
	b=y2ce3Ej7pSBP6k/IQwMZeImciWE342IU3ux1x5ovWWSV88W7v+xO9YED6Ob6KQpjYGNe
	 TIQL5nqHiKS3BtbsHqRetSn2C9i7LNu4U0rgrtzR6vU9CRkoY0W7MyzwgNp2brXIKtuon
	 zkqnSiXjZRwoWqZXFuvSykuNZetPqqqms4jW0tdVnCttUlfZJNURvQmWnLlBwqIex46RD
	 95rundCjwPgVe/g74TloQFHCxZZ9lALdWkIF63Hx6X8KyAl+xy2xNUEZ0ZAAX/fRTEqxi
	 t9bUcSmWvTPibGox3jP6JG6k04fPlAeIJO620SeovJioRqnKfUmPfdh1fTRfGVqS04Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797467887;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2mdHfg9H4UIYcmzLnN8ND5WHkoS16S5VMQ7OK+Dvjio=;
	b=AWcNiH/AyctXShcP+oNxseA5Gqhk/AFCoKbrsonBODWAm4s94Zvztmj7DsEuN2bMvHTj
	 CAKq42ub0rxdGIHGqhrPPIkWq3ZI8JGBtVtn/6Gt96qGSTuax5o7IR89J5RW0RK26CJJP
	 W9MQ7JSRTTN8Vl/Bl9K+K6q9lnUB8iKeYXoO0Vs17WI398EGYe/dD8rWXtDBF24Bs2gaI
	 u8j3IalmYeOAGj4a4j7HuoYYXWeiUDvjzrZmVXMN88X6d8SImDcpuTAEKfrh3N23jdKW6
	 NLeO1oq35uqz2+LdDTCuqrLXS+UPZw2lSB94/QWKhAWd9CstgqPiG17MGn9sRyCUsNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 735711F01566;
	Thu, 17 Dec 2026 00:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467887;
	bh=2mdHfg9H4UIYcmzLnN8ND5WHkoS16S5VMQ7OK+Dvjio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lc5tzQvYl5PvvX2LtAQjB51/6i6hhFmiwb/riVTATZbZdCBqADhdni75EAUTyy4Qy
	 CRVbXAaMxvgzFvNq4bWUYjP0VEpZCz4xWUJfzxuNXFT2BvRVGlRumMwi7GgknuAvWX
	 5kjcFpw8O5rH69y2gIGBTUp1DY/4G3vEdwNj9rnxpz/2YFYSKye4XP4cdYdI1pJV1y
	 bT17IiXK5r/U1g6n78M9T93TXft6GzIr7xFqVWsBRPA5q0YPQbWp9smaY4lfvXyZww
	 5eQ4EPSeWID5WdbxsJS7orrWaSM/eeL0GoTEBmH+O+QsapXQSAY/57y2QorkIWYlmO
	 252eZdfxX1BEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1796549C2;
	Thu, 17 Dec 2026 00:38:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 17 Dec 2026 01:37:59 +0100
Subject: [PATCH v4 2/3] libceph: add the CMPEXT OSD op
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
Message-Id: <20261217-ceph-mmap-no-overwrite-v4-2-a672de671598@clyso.com>
References: <20261217-ceph-mmap-no-overwrite-v4-0-a672de671598@clyso.com>
In-Reply-To: <20261217-ceph-mmap-no-overwrite-v4-0-a672de671598@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797467882; l=3629;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=/quUh6HRMLfqYixs++21G8QHjtlyJ7Up18RABklAUPU=;
 b=nOaYakp8rVxzHQ0Nlgoe+VB6E+359HQOOXd6S3nOy/YvbwCdcJAw/hvc9I9s1t13EanGW3Nla
 QGPyaYo/TS9A9hvBJV0kFGFD24KNR8oXqTujFevS92JKCeIAqUcjqhX
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

CMPEXT compares an extent of an object with the data it carries and
fails, with -MAX_ERRNO - <offset of the first mismatch>, if they differ.
Bytes beyond the end of the object compare as zeros.  Placed before a
WRITE in the same request, it makes that write conditional: the OSD
applies the request as a whole or not at all.

Add the op code, and let osd_req_op_extent_init() set it up as an
extent op whose data goes out with the request, like a WRITE.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/rados.h |  1 +
 net/ceph/osd_client.c      | 10 ++++++++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/linux/ceph/rados.h b/include/linux/ceph/rados.h
index 5b5c33845301..697e98270108 100644
--- a/include/linux/ceph/rados.h
+++ b/include/linux/ceph/rados.h
@@ -268,6 +268,7 @@ extern const char *ceph_osd_state_name(int s);
 	f(UNDIRTY,	__CEPH_OSD_OP(WR, DATA, 28),	"undirty")	    \
 	f(ISDIRTY,	__CEPH_OSD_OP(RD, DATA, 29),	"isdirty")	    \
 	f(COPY_GET,	__CEPH_OSD_OP(RD, DATA, 30),	"copy-get")	    \
+	f(CMPEXT,	__CEPH_OSD_OP(RD, DATA, 32),	"cmpext")	    \
 	f(CACHE_FLUSH,	__CEPH_OSD_OP(CACHE, DATA, 31),	"cache-flush")	    \
 	f(CACHE_EVICT,	__CEPH_OSD_OP(CACHE, DATA, 32),	"cache-evict")	    \
 	f(CACHE_TRY_FLUSH, __CEPH_OSD_OP(CACHE, DATA, 33), "cache-try-flush") \
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 683695e38ffb..d520ef49f2a8 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -383,6 +383,7 @@ static void osd_req_op_data_release(struct ceph_osd_request *osd_req,
 	case CEPH_OSD_OP_SPARSE_READ:
 	case CEPH_OSD_OP_WRITE:
 	case CEPH_OSD_OP_WRITEFULL:
+	case CEPH_OSD_OP_CMPEXT:
 		kfree(op->extent.sparse_ext);
 		op->extent.sparse_ext = NULL;
 		ceph_osd_data_release(&op->extent.osd_data);
@@ -667,6 +668,7 @@ static void get_num_data_items(struct ceph_osd_request *req,
 		/* request */
 		case CEPH_OSD_OP_WRITE:
 		case CEPH_OSD_OP_WRITEFULL:
+		case CEPH_OSD_OP_CMPEXT:
 		case CEPH_OSD_OP_SETXATTR:
 		case CEPH_OSD_OP_CMPXATTR:
 		case CEPH_OSD_OP_NOTIFY_ACK:
@@ -747,13 +749,15 @@ void osd_req_op_extent_init(struct ceph_osd_request *osd_req,
 
 	BUG_ON(opcode != CEPH_OSD_OP_READ && opcode != CEPH_OSD_OP_WRITE &&
 	       opcode != CEPH_OSD_OP_WRITEFULL && opcode != CEPH_OSD_OP_ZERO &&
-	       opcode != CEPH_OSD_OP_TRUNCATE && opcode != CEPH_OSD_OP_SPARSE_READ);
+	       opcode != CEPH_OSD_OP_TRUNCATE && opcode != CEPH_OSD_OP_SPARSE_READ &&
+	       opcode != CEPH_OSD_OP_CMPEXT);
 
 	op->extent.offset = offset;
 	op->extent.length = length;
 	op->extent.truncate_size = truncate_size;
 	op->extent.truncate_seq = truncate_seq;
-	if (opcode == CEPH_OSD_OP_WRITE || opcode == CEPH_OSD_OP_WRITEFULL)
+	if (opcode == CEPH_OSD_OP_WRITE || opcode == CEPH_OSD_OP_WRITEFULL ||
+	    opcode == CEPH_OSD_OP_CMPEXT)
 		payload_len += length;
 
 	op->indata_len = payload_len;
@@ -979,6 +983,7 @@ static u32 osd_req_encode_op(struct ceph_osd_op *dst,
 	case CEPH_OSD_OP_WRITEFULL:
 	case CEPH_OSD_OP_ZERO:
 	case CEPH_OSD_OP_TRUNCATE:
+	case CEPH_OSD_OP_CMPEXT:
 		dst->extent.offset = cpu_to_le64(src->extent.offset);
 		dst->extent.length = cpu_to_le64(src->extent.length);
 		dst->extent.truncate_size =
@@ -2098,6 +2103,7 @@ static void setup_request_data(struct ceph_osd_request *req)
 		/* request */
 		case CEPH_OSD_OP_WRITE:
 		case CEPH_OSD_OP_WRITEFULL:
+		case CEPH_OSD_OP_CMPEXT:
 			WARN_ON(op->indata_len != op->extent.length);
 			ceph_osdc_msg_data_add(request_msg,
 					       &op->extent.osd_data);

-- 
2.53.0


