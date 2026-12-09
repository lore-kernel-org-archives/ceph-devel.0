Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823665;
	b=uMbyl84XL3n9tVnPz2sYDFxK/jEIgz5f8c7IY2JqzSK4ARUWpouaUvas2jcmk+yPKDYb
	 Xwtf+8voX4ppVL4i4g6cLu0gzxda6DRFx8mYZ4rw8ZIjKYT1CUpj0YW+/9bMAhbNVI7rH
	 5ikY/okJZuMkQB0gAUlmvZb/YQJ9TEdiqY9KfYs4S3ufwtfZV5LmLkoYQfTg21F68ID3J
	 2exM9lD9cPnqNEXPJzs3DxaiRSmlPu6+w+RmWL1N3TCxGjapGEie620erPUdj7hvuh68D
	 UVTaeJjgyf1i5jekt5zGv8/3gqUocIpwV+AKf6OUDw7HJQVI48ub+N6M2Tf9oRLq/Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UmbsfKCZPcUA0JeTfXkoreN4DCvcazFN2KIhce6+c/c=;
	b=gNfnHz/jTIjAyBtwGG7Jtmg161U8d3JR0Tit2xqeV+ChNuAjlYPiiajxjMgMzj9T0ezX
	 AYsLekk4kK652WxpUeCNms/93gedHYo5H9ZwhMBPokCebU/faO2bX9hbVH3QQGywdxWuo
	 NNHSUvO4G4sYxntTz/q0s3tE/ytKPLjvdow7uk+OKP40oAK4mweNRIZek7+qlY8Fow9jr
	 YziEeNPOACHFykYgXNe6xALL/lKs5Yv/ugPaaJu+7rW1gf5vcpua3vsJFDsiXkaM7gkDU
	 iYEu93vYN7PTxbHkHxZZTT7Biq1QRY0TzUdGYyhS6HF1S173yzhXorlDG7if41TqDEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="In/3IW5K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F3160A2624;
	Wed,  9 Dec 2026 13:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In/3IW5K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823665;
	b=gLjPC19MrkQbE+kh0WJwp1qwGdmLszTTsEuP/4FQnuWuiBxs6MVAa0TbUQyvJLZzXj3X
	 y7ndnudhhdH5exjEC0hxvQBQRnsuG4YypdH7xtLhl5wOul3G1CWf6uvEBeIwX3ChKq/6I
	 fQ9ckUS6/iTMRsXtv0PJ+g7RFsSwjDbkDjTLM3YjeqxYZ5TKd7oIwZnUOvVhuZ2hDIrZ1
	 oaWXTWKVYJ8Pu9p1MLFuL2G/7i+c4QxTGGl9SMs/GTHqczYo8VwAvb/jT4FpV2HwE6qFo
	 4L4VKefrqX/i0/7nihjENA0ICx1GkYrwt4XaeWNoQxeBBFwgucIEajvg3kPQKP7RLBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UmbsfKCZPcUA0JeTfXkoreN4DCvcazFN2KIhce6+c/c=;
	b=BnJB6RMyTfjawR8KMrhULnwiAbhwbZku5/UZaXgWR56guL+Ixz0vcOPwemUoYdkhUlqL
	 tFjBtIs1OwWFrTrI6oM0WfQgUSkz8MqqGNr8IJcUw6M/OsxVuTEVj7OvKjlKsgjV1RJLU
	 0h0d0VqdZ68D2RprP9MlrjQnm4rsz/+ujStYyck2lRv5LT4/47rwI7D52HROgYvxzsi3R
	 1UDDc9iUTexHmOixFjchBtWXtYFOxqnyHL8kRV/sg8Zj3nDT5B78BTK3UMbE5y2mnSg1f
	 17l+B4BmQ8vI+n+Fouf8/9RXr6ZqQxqq7xX/wX0RyLDOsdegf5VZmlgSf9Rbf7+9EBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE1851F00A06;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823665;
	bh=UmbsfKCZPcUA0JeTfXkoreN4DCvcazFN2KIhce6+c/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=In/3IW5Kj1rScNd+Q395WQVsjQIlgv+1zpGm091ukrJxiiajdWdBcr2yTlhsWoGp9
	 gWQPrD6XlwVITqyPfreJLabjGX6MV986BQLYc9k1gFzGjcO21izyQhtEOk+JRUW1G6
	 FVTIiybLvv8qpr563fpQPNP6aOI41FeB7ljNyzQiKVgjiyId4PoNxUJNtJMicB2Axa
	 PauTpzn4A7UBfwWJdn5W2f8v897E7eDojZTESOxpzPUGUtEer5zNodUkUZOcqiSNfk
	 FH/8hemJJtj3AGPrY/CxCMDxcrZS4iirAIQhTdupHb4f9TmUzJsutdG2gCBLYBK5+9
	 V0K3dpgVxZszg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CF6B51990;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:54 +0000
Subject: [PATCH 11/25] libceph: decode the migration watermark of a
 redirect reply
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-11-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=2753;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=xL+pDllHCnllTOT/68pP5258fno0kemVqVimzdY+Zl8=;
 b=s6aP5fjGuLHjQybKRyQ2WyWjv6jntC5P3tawBM7fT/tIKxv4a4rixpy8shcKbclhcTLZq1G6z
 NA+ji2DaDWXAXvyprfgqZPvyp7+TxYkm2i/VTK0Wi5n23sl44c+7/uF
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The source of a pool migration redirects an op on an object that has
already migrated to the target pool, and passes along the PG's
migration watermark in request_redirect_t v2: the current one, or with
ceph PR 72783 the one without any advance whose delete has not committed
yet.  Decode it for the next patch.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  2 ++
 net/ceph/osd_client.c           | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 7b8d3df2081f..6942ea68d169 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -19,6 +19,7 @@
 
 struct ceph_msg;
 struct ceph_snap_context;
+struct ceph_hobject_id;
 struct ceph_osd_request;
 struct ceph_osd_client;
 
@@ -287,6 +288,7 @@ struct ceph_osd_request {
 
 struct ceph_request_redirect {
 	struct ceph_object_locator oloc;
+	struct ceph_hobject_id *migration_wm;
 };
 
 /*
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 102a04f920f0..35417eec4bce 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3722,6 +3722,28 @@ static int ceph_redirect_decode(void **p, void *end,
 		goto e_inval;
 	}
 
+	if (struct_v >= 2) {
+		u8 present;
+
+		/* legacy osd_instructions */
+		ceph_decode_32_safe(p, struct_end, len, e_inval);
+		ceph_decode_skip_n(p, struct_end, len, e_inval);
+
+		ceph_decode_8_safe(p, struct_end, present, e_inval);
+		if (present) {
+			redir->migration_wm =
+			    kzalloc_obj(*redir->migration_wm, GFP_NOIO);
+			if (!redir->migration_wm) {
+				ret = -ENOMEM;
+				goto out;
+			}
+
+			ret = decode_hoid(p, struct_end, redir->migration_wm);
+			if (ret)
+				goto out;
+		}
+	}
+
 	/* skip the rest */
 	*p = struct_end;
 out:
@@ -3838,6 +3860,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 
 	dout("%s msg %p tid %llu\n", __func__, msg, tid);
 
+	m.redirect.migration_wm = NULL;
 	down_read(&osdc->lock);
 	if (!osd_registered(osd)) {
 		dout("%s osd%d unknown\n", __func__, osd->o_osd);
@@ -3948,6 +3971,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 	up_read(&osdc->lock);
 
 	__complete_request(req);
+	free_hoid(m.redirect.migration_wm);
 	return;
 
 fail_request:
@@ -3956,6 +3980,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 	mutex_unlock(&osd->lock);
 out_unlock_osdc:
 	up_read(&osdc->lock);
+	free_hoid(m.redirect.migration_wm);
 }
 
 static void set_pool_was_full(struct ceph_osd_client *osdc)

-- 
Git-155)


