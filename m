Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815830;
	b=lKXjZ4LrkHY0TM7q8/7+FJEMoktJdSwp98B6R9XxUS/qkjd8aBtb35+ViUGSRQVnpUCh
	 8lZDl2jp0z6yFNiftfGeUYQjexsVN1dJKDt4OVpIEWDLEWgKP09lopTsEPZjEK8dn0j1B
	 4ATI/qkoaAsKK8gbo8RiQRCMUfRqkKA/MaAHIJiB/M49R3R81QvoIBa4I42VyhI6jJcms
	 EoAS63nniwqW1J6ttVcmXygToVWwrnOWYW/O4P0PTmrZbKYhvkQVOuddsFZTLLxUnbMp8
	 lH0ZIeArn0Nc1WidK30s8rv4NYqlFm89VRXG88Qe3KO9w2o2XctHAveZrHtfPAleZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yz7votqOK298KZyztYXU/QJoY6XCO8kVAl2wd37ziOo=;
	b=oRC4veIeREAiIspOVDk2wLDzRq7j1RK7hHqGn4shMn1+YsGHjSOxgDpMDD0yy5fR3iyR
	 eKMKYyQ+sX7/kOV+dzihX+Ck0UyXned94VK3EnwuUS5FkTr+AfmaL4BzHQ/A4MEphQsvq
	 zpoy2Ir6rTQ/fADRDmBGilX4RhSLXOYZHUY78hkbUYwSlgSxGV/tujVBxLjjSyKQSqdSM
	 FuuWmnFiU95JIcPUHHht55Gbtz0CcV/IJJG6ziic/TMkP/fBCbD3Sai20w87Yb+ZyHKOM
	 SukuNX2qXgJnYmOGSLiDUTpXN7qQzYW+grkDig3qawp/YMPv/8FKsx82W3Z7AXuwp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWWXUTKX;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC5C606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 01:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWWXUTKX
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso2289202e0c.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 17:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815829; x=1798420629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yz7votqOK298KZyztYXU/QJoY6XCO8kVAl2wd37ziOo=;
        b=ZWWXUTKXA8XA9jpYjKeHEqcGxdTPIkQP7FcWmPXFU2H+joN0nrFwFuUDt74A1g+YFW
         fftMUkdsgIbc0vTt6dQ6QKoVwdPW9gUi24LUfrrip2SYJBzkZFreGxVux9uTcjMqqR12
         9uG2E5m5VgNoC58FUYfzhAc7Gji3rGE0LHwtJj5JuaeXKKlG0tGAEQviUA8/vZae9xSC
         M9aYsnBGaOiMGVbozTCkFO9b4/FkErR0gxef/dg83J8vV7auAe7nrHOrX9jcnGrANs8z
         9W+Ho4MD1EilI4QIMBPBE3zp1gMXuBXeK3rwikmH5Lxb6uN0hPCzOKkeTtwRAq/HLbCW
         +7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815829; x=1798420629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz7votqOK298KZyztYXU/QJoY6XCO8kVAl2wd37ziOo=;
        b=02OFrFcQCsf9x0YFGmkZVIbutLlp4GcxcqJFtkVn+2oTgi6rKo43kvY4gEDnIIdhAB
         bQs8IT1iyn85v5Tq3Eou23bC3BONND0gUTzFbPJQF/7Dw5fh7pgwKxob1RuuDWFiVPA2
         h8S9CtwlYHIWA27d0wgT3SFGqc+fh0Xwywg4BFVZOV/TIDNBFP0/B2L99IPGlxDbdT9m
         GP/O1TCN1V5L65kWiIj1MzBDItmhRaezHLNm0lLZY9d3uQqi2/mVipK5ejSrXaHfhjt2
         yHeVkWLifUa5u/HQC8tRXfwzkkgYTGOaptNZ+Nh50tJtY3jhem+KclA8bl4gzQtWUQZI
         UXdA==
X-Forwarded-Encrypted: i=1; AL+hErFBkBRJL6HNJwSMs0nWaWvIbFKXL12mRwu+A5uUByKxQ0vUkSH3dyyIKvc1OJiRc0raGUAF1xbyw4Oo@vger.kernel.org
X-Gm-Message-State: AB4q+uEh9Wtad55orQGN1jlL0v4FQ4E7i2+fC+dzbprF4pj2PtmwzJyN
	vE4fFbcoPNYOb+VxnVbnGuDNWIqQFmgIx0v4bR0CDzN3Ou0CZvgCrQ8K
X-Gm-Gg: AZFdTZc3gnPc4ggL3jpVjx67XJleonkxzYMxkWi3c6bYyOmq2yc3nuTXc6eE1YRhmqm
	phG8rZU2Y7v2C7BUXwpRZnzQExJEQCd2U7pcUfo6JymMyDWsd7Cwgh/1/mucsdBR68aXsprzVl+
	N6Y0gpl+nyCzZRCys+v0TtX19yBlr1k0H1oFNtMyWhphagMosICuk5EL1wWsGjl2hMoe5jVHdDK
	MNX896lZwkaYl+xDFAra55SGWXw0BHIrxdJHL8MSHFrW/bKxZv4Ve0+2TPiYPGLy6AVSHO5xO89
	yLYuldjgSnGR1nyrumfPtbcxV+7SJkm3Y5KXETblFxzM5XwhnMCfZl4chYM/3567xpAriOwVXav
	4uWBLI+l4UUy6Ncaw8IzHC6hOfAJTb3J7zRKDlmsdrDWfz3gz4oBGCnfNFNt2bnxuQdgBoA3gRq
	UXBGxPOJNiT8urG0LiFDG4kWufem99oBLDxJMEbl/d7efNmcNTwLkQ9MjeeqKkofv4r/ixiYMoD
	Eg5KTAkop/iZK1A2PNK+BBjq3RXz5hSqEssu1dq7Rr27Lhn6QvkomI+fRqIgrzeqFUQ3XauHzqF
	5QXRPLyAyGFnxcZx4yr5ZxGJW7QvVyLQ+VmTn+UlK5BZ48BnVs3MbsM14QneA6RdmDx2XDJRlAv
	EBxjMb3Y6PSM7w/nl7izmQL9uzclwvmhVEKSiR6a/1GKDizAaIbQ19RMSrtmppVSKE+pWzD7TSf
	sL58UAFSn22ilYvTBBkc5sPw==
X-Received: by 2002:a05:6122:4907:b0:5f0:31b5:2d9e with SMTP id 71dfb90a1353d-5f1d8950625mr1641004e0c.12.1797815828840;
        Sun, 20 Dec 2026 17:17:08 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm1466200e0c.10.2026.12.20.17.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:08 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com
Cc: slava@dubeyko.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] libceph: allocate osd_primary_affinity before updating osdmap
Date: Mon, 21 Dec 2026 01:16:45 +0000
Message-ID: <20261221011645.62913-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
kvmalloc() for the resized affinity array fails, the function returns
-ENOMEM after having already freed and replaced map->osd_state,
map->osd_weight, and map->osd_addr with arrays of size max, without
updating map->max_osd.

When called from osdmap_apply_incremental(), this leaves the live
ceph_osdmap in an inconsistent state where those arrays do not match
map->max_osd (and are smaller than map->max_osd if max < map->max_osd).

Allocate the new affinity array up front alongside state, weight, and
addr before mutating or freeing any fields of map.

Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Add Fixes tag suggested by Xiubo Li.
- Add Reviewed-by and Tested-by tags from Xiubo Li.

 fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index b8d68209f..8ef270fa3 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -150,6 +150,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	if (new_node) {
+		struct hfs_bnode *parent;
+
 		/* get index key */
 		res = hfs_bnode_read_key(new_node, fd->search_key,
 					 HFS_BNODE_FIRST_REC_OFF,
@@ -159,19 +161,28 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 			return res;
 		}
 
-		hfs_bnode_put(fd->bnode);
 		if (!new_node->parent) {
 			hfs_btree_inc_height(tree);
 			new_node->parent = tree->root;
 		}
-		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		parent = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(parent)) {
+			hfs_bnode_put(new_node);
+			return PTR_ERR(parent);
+		}
+		hfs_bnode_put(fd->bnode);
+		fd->bnode = parent;
 
 		/* create index data entry */
 		cnid = cpu_to_be32(new_node->this);
 		entry = &cnid;
 		entry_len = sizeof(cnid);
 
-		__hfs_brec_find(fd->bnode, fd);
+		res = __hfs_brec_find(fd->bnode, fd);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 
 		hfs_bnode_put(new_node);
 		new_node = NULL;
@@ -482,9 +493,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			res = PTR_ERR(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		cnid = cpu_to_be32(new_node->this);
 
-		__hfs_brec_find(fd->bnode, fd);
+		res = __hfs_brec_find(fd->bnode, fd);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
-- 
2.43.0

