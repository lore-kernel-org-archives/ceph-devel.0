Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871084;
	b=weRwRhNkcNHAhFGmCqOFfDjzOiUVLFli1R/fmAwOtSz4pablNGXcsDwezApnwYmxfKsy
	 2C0avqcaebeIy2vUR0b2oNN2jVw5ZzhHw6zJhl0hSTVVqHTCbHwyJqpHhZGWjGKymQcw9
	 TjeMRQqXLeXbKoyQpMomrUUcuYzGyEtl9PMBuKCpKDTMclFlwDzGAIvf1HsJrjJSPgMPh
	 OE8/q3wXumXhnZ28F8yskrnaePWUwDn2i9yTDEuwCOqrCXa2p6kdMCYFuvky2NhZCCdyT
	 xUVereQ8ApWt4xz6bbzfrEYkOlezTYvvMSYMgVOZwnMnD5ZzetwLGZkpIpiavndqOug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871084;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mv5Bx+k/jNFYWidoBM/gc7F3mAy52HoqnmFAehLt5gE=;
	b=umvsKVZYgufNmmT4ONCadmzvxO59E5CeQbBviDsnNe8+mNcmTKUbGKuVBzaEv9mI1/hf
	 gd3fq6sWNwIXYWF4UEHdIZGDbfCTz0ukT2o827JM9PgfZVyAXvoH9TRk6YBskuCg3fIFE
	 Od1kk5+50z9fKjt/PqNET4ubbpFc2tyPKxe3u3DJzLzMy27rcZftdpNyGkLboswOlimiE
	 +fW/uzArcpYrf0I0thELiT2KVovfrXD1Kdyj9XHQVU621Zaanvya0h0HxGYsPOw2pNqQk
	 6lPMdoqnL2feRsvGPMiBNJuphcKvT2jnDP/Bo3J8An0+V4C1hSQlvwuvA/YG46vm7Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeOoOc+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA9860A2604;
	Mon, 21 Dec 2026 16:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeOoOc+t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871084;
	b=dqFz1q+XyZFlZoUkn5k2B3sx1FzIbdxf/GvxJJxLQPqvmYQJDfQxqSprR1euauxg+Ygm
	 T7uc/iupkb5tYRSfX6PsVHyh8a+/whp9TjmfD5L0kwCb+mVfPmWXg/mEnYYYeT3FhTB4t
	 7kBGmoFhbs61a8SWT9sBBoLEKKqaIkva+fwPnUkajb8EZI7SUPncB5uckx2vDllq5ET8o
	 RoX3AstgoQHfP2i/JMpiaTGisbLu2zLS/xn4ED0rcXi1i/0h4X3XJngC4DIbmhEQpOTjP
	 bPDDvXk1P2FH4Bxs82ec65Hkq1Cc9/V4PeGfrKLHVXuLcl+Zown9nsKT7NILM5t64Hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mv5Bx+k/jNFYWidoBM/gc7F3mAy52HoqnmFAehLt5gE=;
	b=1BjNDna/weTxdEvM/zoQx6RAcWBA7DUsBA9dhJm5speXV9W1T4jwkXrxfSM1ejmroE/D
	 ZXHFjU2WseQuWVCh6Uy+E1ltzgyWqKObLEPdOMIQ1+BAeD6eD4MFX7P65A5L7Ki1CgdYA
	 DvfHyKY9ZKpCkBYNUI08vsTIICh7bjtjWIxlb3ryBpEw6QOakmEQeF9s6zEI35iPHPz/T
	 L2y0THAu1uBu6geADnyN3ykrBbXMfCOHnJo9+Xob9TcB4TZT9GsjevzP9+QAWhiUY3wCS
	 ovf/sXjcqojn3g8yaMX+ExQWg2ZagpgwrrQsUCCugQ+/v/Q7oYtrHs50Or6T4vADfhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 116CA1F000DE;
	Mon, 21 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871084;
	bh=Mv5Bx+k/jNFYWidoBM/gc7F3mAy52HoqnmFAehLt5gE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VeOoOc+t7N2DcfXY1P8P689nfkkOFWtCjmMvazVLBwwdlEXZ0riJZ+DTg0YVEvR97
	 VNMh4lShh6hxl6jA9T7V0UwjakzLQa8G8IXFz4K/YzCQi4kpt9WZ5efqrHsjkCaCOM
	 nD+emM9VohsrVrYt1YEZK2qvRm8q35Od0hymWGjQNarz1JI1XYKjiIGTdHX+rT85Sq
	 VEuSXdWKdu2+ubJwyx+x8EtjKPcp3/aZP4aP1SOUE01FIIIQjJcnQxKmBm5qTeg6oC
	 9+cG9BA5tGXz0/MmyAtsPVZat1ktoCjH404wdKJI0rhZ1Z2SGUO+EhqqdZRm52IL3h
	 aA3UwE4fqhJXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90B965636C;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:09 +0000
Subject: [PATCH v2 11/30] libceph: decode the migration watermark of a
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-11-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=2795;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=GJG9M51tIyriwMLK8LsDHVaEEwdI0gaKlfY64Oxklv4=;
 b=8aib40hxgfi0mQzLcZv12hX1u1D/kSyc/x7JUg2aqEgQy6YyekWyfHe4MlOphHiVXiJzVYPMF
 rIZSD+hTDI0BV82+X/LSWWDsXWCMVbvbWgvXo4Ih7CRkGxH8USs27zp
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

Tested-by: Xiubo Li <xiubo.li@clyso.com>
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
index 953c3c722b49..545af7a2c660 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3791,6 +3791,28 @@ static int ceph_redirect_decode(void **p, void *end,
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
@@ -3907,6 +3929,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 
 	dout("%s msg %p tid %llu\n", __func__, msg, tid);
 
+	m.redirect.migration_wm = NULL;
 	down_read(&osdc->lock);
 	if (!osd_registered(osd)) {
 		dout("%s osd%d unknown\n", __func__, osd->o_osd);
@@ -4017,6 +4040,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 	up_read(&osdc->lock);
 
 	__complete_request(req);
+	free_hoid(m.redirect.migration_wm);
 	return;
 
 fail_request:
@@ -4025,6 +4049,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 	mutex_unlock(&osd->lock);
 out_unlock_osdc:
 	up_read(&osdc->lock);
+	free_hoid(m.redirect.migration_wm);
 }
 
 static void set_pool_was_full(struct ceph_osd_client *osdc)

-- 
Git-155)


