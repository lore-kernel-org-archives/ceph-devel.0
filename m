Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596738;
	b=eV78Ygc5iDuUaHDEuxpUvi5Rs1hC16zFL8thy7SUwsfZbPc+b3Fbmci2RAjnlp0EtsXL
	 561wK8V45zxgSd4QOOr393RlDWDImeQYovN6QytzlB9CkMANzHdCQ0j33OiIAKx7/lM+S
	 +voQqQrHS20Y/AnKcG7PlrUVt/kuKtKklu8kVrVKAvOrdB9gEjeSGTg1475LFSqklvdGK
	 hN7cXnDWnuCfxjtoa/5l66cNabRnVTJp/HMNM5dLAwngaGSdA/nHfKYw9vjcGAVQ7XWKt
	 nukH6EnGqczBgINuu1dDSWWdS4YESGeCJTCe9Vvo6Yk6J+Fh2I3xJs71NpWWGEhx4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
	b=MiSBApVOzkju5VEbHuRvIxoDR3UIgX2SdawGmf7qJ4g1vAAwQC2PhgiooYILWIt4L60I
	 ErWrXtV+o50nrSA7w3rF+Bg+ccIrD1QY0DLBD8N2ebPch8O8OxX34gGEi1XonWWSjKAAb
	 AK1mE8er41698/2wSspo/QxOFCospaWFoN4zCLCTCT9Nt/xSPdGRNvGY2tgZZEIE8RDYQ
	 59GqmA30Mc7qxZJaudr75Zply8Eo/MjCzUy0aZoRHEQYPoByg08a5pL4O9YdIy5MTyuX3
	 3/LDfVMxWy6KuTEV2YnA0z+NfPatjgeihHiV1Vm4Hm7k4itszHJxrZ/SEwY3DlNbTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R8AbIiZt;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78AB606A6B3
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78AB606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R8AbIiZt
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so15537675e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596736; x=1798201536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=R8AbIiZtTUI8OeyjNd2zKIxrqaopBrDfokzYcV+s29Uon5s2ef5vzOREuzMx+A/fQf
         7VYMrCmnUS9eKU/dIKTWqGLcJDZ8wgLfgIMSOhHxbW4u29IhTukwNgsXS7OG1QOG2Lwi
         eJw/HUgaQ+Y42fflkVcM49RKwhBdKx/6puPPz5oX2IWx/h4bwj/9+VY7HdNXAaAbxheZ
         IQ09ZEV8a14W2Ipr2WahOJUGuFPECoHivE82+dDPCwn7aQIMFxPumyKdW0pkfD4s5uRO
         EsWNBXzMG7a5MZOlfgrUIBaNP/Fks0UlTkjP/bJO6fq7RWFTvtBA9EY4ExYjN7AMGh2u
         43ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596736; x=1798201536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=zeTaJziiCYZ9z75Om4inRd+6I7HxUtkrWqNYhe8JOt3thbMcj96N4tRMkIASTpupCb
         PIvMM6EKN6ub+AJI+djLWisR3LWdiTjrkelpOe7UbvpXOLNY+lPH6g+uELtc06yAhFvl
         ydr5y3/aeIFQWC/x8VAHs7GKwFvVcZSOYQthUBhcbQyxrEVs7PVKjq/c/9907dNa2BI9
         fSFwY9GoxPToXBG7CqF80KX9mr3S7PlyF+6huWChCyMMPMgaKGXCCY0pSY7CRHNGSsm8
         DcbC8VMbQOiuuuTFQWcdKE0JyF//Dp6H8Pg1QhyXNc6EB6oErDvVE3upjWSrADXVEELU
         eZ6A==
X-Forwarded-Encrypted: i=1; AL+hErF5VfaL9dlxZgpQjh2g1omM2OXhKYH4Awxsxy37dOqnzekSJZOla/qlzn0l8xH0MZSfry2mx3rFF6JV@vger.kernel.org
X-Gm-Message-State: AB4q+uFTeKPySd1b8YUOgxZZtUaZHbjxuXeSXFx3LK0kjH/rKUC/C0jh
	shML3ZojVioxAREEBk8vdUYhUa8SNy4dEEw+ZYX0gVSvmNyRq0j3yKlOcIDWWq04ab4=
X-Gm-Gg: AZFdTZcTdcrOvojd7IpXsGWpCCB8ZKmBHYiBUJ6JinOFdUq/yejOp8BcGYeDP48h/5L
	oPJBvTBl22h/tuxOXajDfJmVRiooymMf5+JB8zAP42GeMaZRYFuM24gZQh2vjs21jibUCBXexIb
	tgD5gkvzHOwDtCafrNwPPueHaDwJGhav/gM17paWfuuMWTcRXSZj9u7O5xI7Ry1LByc6TjAQGbP
	3M+ubiAoNrB4phJGpEDRA86gl2LYYM4Y7ZcLO6Oy8lDZEr/IA1qdzhUNfnTo3X7pIJsX1MDIvto
	FLdBCioErwtCBa1hJci7gDEVIiQYds0wkq+xMuz856LEUuAKGw4LP5hNsDqAnAcWfhVMVYZvgOt
	IrdfvSE4ZT9/ancba08ukS5HLR85ggzDkdD4stAhQtJvcfuqF7rLgYZIK5QIv+ObGI6+okoePSm
	weoEwMt8HnxNA/ROGkJvCXo+2sC90sg93g2sKBVfPtJAXk11q+Xxy8X2xseO6qmcfZTNAmZtSxW
	C4OsFpV8gK3AHAObU8YZM4Z/qZFGaAaG7Sc2Pmpjebun8Nk/Wgi8XJ9HVk55S7odeC4uBZliivP
	ddplieMJ/+Efjvz1N5YDtX4hNLYsdtBwpDqFugMRnXNtxSzSE3sfInMpCNOQp3fwTNPSFFeFXM+
	h9R/Mp3ZD+b6pWe4LnQ1QF0hHwwdBmySMKW3K93XKXpBSIpczu5U=
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr88423705e9.9.1797596736269;
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 04/51] ceph: don't link the unsafe target of an unregistered request
Date: Fri, 18 Dec 2026 13:24:38 +0100
Message-ID: <20261218122526.3429257-5-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 63cfdc9a9846..49df651408d8 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1376,8 +1376,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4376,10 +4375,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0

