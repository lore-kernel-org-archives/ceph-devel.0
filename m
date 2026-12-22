Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955797;
	b=hjEl+HnLqRXorjOWSl4uk8GXqVYWz4chwHBW9hwOMyPMb9lLPsnU0bPq/IoL1SIb60FP
	 MM1NBWYMiMpcQJFfnIB8L9olmjNxkyjBs+r17uHJtS25UgRLa2mWhPwMyk0CJ9sbZN/Ev
	 wcjTU+fKOt3ypqtP8QtzhfOsKXUuqtGR5Ou+1dQUuDmfz1jgmpP7WeH2Kr7AvjTh/z7zZ
	 KgxTbRW+FuYYUTo+Tf/tB7xekutlf+kwrkBE2gbXHj2wyB+UF2xUAxGJzGGHG4m24/G9m
	 AKCfiSlIizof6pY2iCZKeBluqQiMp+b2rZj16MVQgvpBPCDo0kRvNixET7w6XBtEAPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955797;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=REr9bhPZ1DTHPZZrqLQVhVOFXsF4I1KimwP5kLCFslM=;
	b=Ax1xbPLv5G7RSovuT7bBK1c2D8lcIrVe3vvHsxgE/J/AcNupwyDYfxC3+YJjgxkycGrA
	 8hIjNk1Wp6U6N8McNwY0yB0yMrnBaC5bOUFk8NaanzMMNh0ZRikD64+XjaKNq4qnOHp/w
	 zNnzP7unx+Hg4u8/HIkcITDrUnZdUnfsBL/1QhjOOCSEZ8t0Qr2F80HoO3ll43WtxTqH2
	 RgB5hkm2FoCJJdQrYlkJ5y5dOI3rK2LSIyWXkOrl16AxD9sNZZ3Hy4Ze7TLeW4zSpQQ2H
	 sd4skaj5mUMORB/89Sqs9s5G6h7mZl2kmz/75sFgAqCD4pTyV9yeGNfDRVVhAC5ArvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQJxV8NS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536FA60A2608;
	Tue, 22 Dec 2026 16:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQJxV8NS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955796;
	b=c4LcRzncQdSO9f0iDwbDDDKwrGepoP5DkySnV8RE1MzY80h8qQCpbqh4Qs+McK7I6bTd
	 WBWNZAS78mWQuFjsLKHDwXy3hM+w5VmHLjKifYqcRLyCU1GBGfpT+ymZkJ4G1ZiDtgm0r
	 pl+3CxVrS1YLNhmdlj9+u+Cmp5wBNvyDnEJQ9c6KDkm8yX83kV0Gk3vLMZ/rP68Z2RgTa
	 LecO/35dGA46NrsmXvclS3S0/l4qEBp70mXxp6lOrb7MgJ3OWfZZMMWocyOIpXPAZnt60
	 la29Xr2cAcNYb6DgETfR3Hk2w2YXDCHgIfIlbiKnHM26qe5Ptbfwh1FwaxS3CPo2Czw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955796;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=REr9bhPZ1DTHPZZrqLQVhVOFXsF4I1KimwP5kLCFslM=;
	b=r1tOHXNVJwKl8P6PY5l5ND7G928mlUa9GLOLf4Tff/kF29U1cLUH6S7bFWha8447BpDk
	 Y7bCC4KR+y6d8384LtUpncOPivympzexRLIieZSVfYg9EgUkxhfOgyiC2Eo5KijCipuj7
	 j0Sb8dSeVmMaoGQzLeiIwNrZLqgjC2iflX4foNuxz28UO4U4H5TNK1Ol3rHql8ZzGX43G
	 hmqVOgZ/T4qry7WX3eyWDATzLzbuO9eL08UnGx23HsChUieb/s4H5TwcYiyG2GFTW3c4c
	 56+CMWbYZlo/mVr5OLPwoestIlhSEe1QqtQKDgB1Qo4qdN8RTyIcZua2Si8crRQ0yCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C02FE1F01541;
	Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955796;
	bh=REr9bhPZ1DTHPZZrqLQVhVOFXsF4I1KimwP5kLCFslM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dQJxV8NS4PxgVjFhsPzKDGGIwiVtyAkt3JXqDdUzalsgXU4NWF2eBRd3eUV6u2GaY
	 l2uv7IxkQE1wgWFMvAMXWgkoaevZ9ebrpjuj2MSHhWvYNhusNG+zvetwRPHKMIma6t
	 Jty6cdBlSVvZX+5iI9BpNFzMufI8N2X9XRe6FMwZRtD5Ec0/I5hv/c26cg/mT9vjT6
	 Jemird0chilytaYC1qLafUWGj3eJ4kahq4cJEjISrNFJeoyEFlgPVQB3R1DgD9qLXV
	 tWRYWrT/QG8/YBenUQxFbV2zr/Eu928720hIJP0T14xmAXGrtB8n7Y9xTsvSvYgH58
	 0HDMvasZ+zGJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78E71568A0;
	Tue, 22 Dec 2026 16:09:49 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:12 +0000
Subject: [PATCH v3 11/30] libceph: decode the migration watermark of a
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-11-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=2839;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=WZ2Btxtwz4eveA4QIzn8BNO7WzFcxg+9975ct5rrLa0=;
 b=CynYRAnYxFRrtvYgUBZwMNFv1cexnT+CV0zvnOZ68qnubRqEl4U4qdalAsmpXNBJXJFhYjY/L
 0HI+W1R7cynB9bfMjvnoIy2oPhmNaDQCKWIdeeWAPnq/OuzTKuhL1WB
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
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


