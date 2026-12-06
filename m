Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590559;
	b=yh36qWq5mU4xkb47zNPU04Ah1jfu9/Ljx2sEaBq8FnGg3mKQYz4w7hAQgS1Shw14ff6d
	 +lChCt+vNrnxta4m/Ts5QzbucuPAzagFUJpfEpXEuhYwmfdfnvBhenNP0m17RusQlOmXV
	 zn4vf+utb0y2GOGsxIGhvN6NnaS+IlT4nhIJ5wChmRnwisGQb+w8J6Keh7IMnoIhh3ABj
	 dj3fOIFpKuxK0Ge81oYKTX6ASZu6ZepEnvBiWHhw01kO/h65LptZoPjJpTQY9XNj+XRQa
	 HGs51jhDBFXIkPJrkuwU5OsfmiP+z7P+7qIgciEebybQTUCOzUXk0QeSV4QMDF7w5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BpIkpiCiq8wk+cOidMv0c0UzEQApxmOTeRBDeUyRjHM=;
	b=ZaJpQvvLarO4YviciE/+Zscan1h8EUqVQy544Pg6+NeETeqUN0F5kI+7BE8yKdKRqdm6
	 i3xIafkENrs0hNaYeMkIGyQ2zULMwFNlGim5Y9xzr9HIk5S2fZCFs2C13075sSeK2sX4U
	 MbLX0FY+pBxbPa72hdxhVEIiijy8YDKKsP8sTP6POdjJ7ZeHH+fWrT95Nq+oCmraQ1IJk
	 y8rVR1y+7rwT1A1SAN76xKUFTVRBtZKZ1nKVOGm9ijTP34Q2X8xYWIgIjAevLHnZmI/Ij
	 1YFIUQlJXKb/UU+eO2aaswyKdeia9wFpdD/D9ggoP1uw5PViL2O4Vmrm6DMhWucN0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oULZM+rc;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68D8606A31F
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oULZM+rc
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5960373eec.0
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590558; x=1797195358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BpIkpiCiq8wk+cOidMv0c0UzEQApxmOTeRBDeUyRjHM=;
        b=oULZM+rc9PMlL26asehMKogIfZEKwnmv/I4oSkhRGBpP9VXifEtYnDoLbzigriB5Wg
         l3GMJ/ZGAQ1j1PKkrQje6Z6zxa7aE2TjVBrQJ6qtEUFy2ipyDoIk5zhQ9sGYpkq/GAml
         S6menNyJn+OToAM6EowKIjtywycqRSXTaR7jLYu0plZu10i3wVD29ql80EMKbf6YC1xd
         9jF6TuLV3/OqrQx+LYSM/zwPndNdm2ttXlBZ6fnj1JElEFvBgv4Dis1GlP32GdPDiOz8
         BwjHFmgZDVmk3ttH01KxtNwz7r2Pewl1Bt5cGNPCPlW5e0waE3nrHheqpN5fTSRVFI2C
         0Iww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590558; x=1797195358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BpIkpiCiq8wk+cOidMv0c0UzEQApxmOTeRBDeUyRjHM=;
        b=FnyJm9NZmLO6Bg2OjZQ4vdeeXsbLVe/thKRWM33Nz8YeGCce9XPlN7ynCFC9RFiN+Z
         5SOm5sw10dITlBPXUIkvKWECbgreSvaR0g1FWfZMUKkhvEQE9tNm5WfnHnsRH9Nv+s2+
         vPAuFoRwX/9A25u2MEMYsfYgCvr9aZFghq6dW0vmWEFeqGsNEwOeSNM73x53GXLSFLJe
         EmIm3dITs9wGiBsxhteMH5WQIICt3uU1B/+T5cP+NhxlsKdRSLMXrm4NWKvlf7dHiJb6
         fbMaiJIXjQ1UtTapsSNlIZU7Z4a+1f9dLKEOAh1WdFwXQiymcmLA6MvlHIRdWLBgq3Ml
         xW4Q==
X-Forwarded-Encrypted: i=1; AL+hErHDVfnTZgn8Oh5lx1d5EoFkmpHrUkmk9XMAAk6zzynulPbD7Ldv/4ji+HN2eRZjr9uVVEH+tH+ZNxyu@vger.kernel.org
X-Gm-Message-State: APuU4Z+Db6Rz1SNqSdRCawRWkmaJYmwB2eiXNgq34ScpSAM0acHnFz/M
	b81TEYvRW7/ntcLlhyagBOyiZiyyhtiI16ZlML2vOwLDL0WSat/QJvk0
X-Gm-Gg: AZFdTZcIhGmNVtaB2YY7KMX1o/ozJT8hN5aqpZf/0DvLr1LTqfd+RsnqiP08CeP/Y1c
	9lvsHZLc2Odnnv5VXLai6/lUY7XDigkIOXA5xm1n+4CVfm2wKwxzNbQo/QDICkrS6Gjan9j6mx8
	DrQschvKcHOYYkjfhOctdPzNSf7B0xo9xuTe6DQT6sTlH7AX6NzqnKJ9eeGwWcUJ0FACqfVAiKL
	KaTW+a/oWx7kYwIQi4YMz8f4gTyQ/iC8iceeRkpH/CWEVjkHOUqGycHlwog0NrZtw4UtvSiolJn
	lDxOAgnRNwvBsXJ2IkvGcwlgw/baenmaR7h8058o+GKj8Dc9ohpNSvhldy3JTfvU3WlnSGELaCS
	iZuGM6PTS0JqDZpTEHR5sUbdrA8cgxzFaC0ZOYJk/Oz/uinBPcGp9enpZRVKIOMMwHF569Hv1MY
	FOo/NJGtj3dg2+53+gr2AJ5uu7l9Yp+QsSjeYV5jM/DREZ3YLYUUUfMGWcMMN7bjZ7Sj0O+A6UB
	p/b77O/ulcBf68LyL3WMZeZrzxzECB5q3RdKiHLAJ/uPa/4mjgbjPStEgjGaKzqxm7sYPehAra/
	abNMiybX1r0gep52/bApqUNRB56H/a0poyQxe5j/IC55UJM9+w+M9MI=
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr8637320eec.5.1796590557916;
        Sun, 06 Dec 2026 12:55:57 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm38011848eec.14.2026.12.06.12.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:55:57 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/4] ceph: reject malformed LOOKUPNAME replies instead of hitting BUG_ON
Date: Mon,  7 Dec 2026 04:55:47 +0800
Message-ID: <20261206205549.1573571-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205549.1573571-1-zong.carry@gmail.com>
References: <20261206205549.1573571-1-zong.carry@gmail.com>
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

In ceph_fill_trace(), the CEPH_MDS_OP_LOOKUPNAME branch assumes that
any MDS reply with head->is_dentry set also sets head->is_target and
that parent_dir always has a dentry alias, asserting both with
BUG_ON(!rinfo->head->is_target) and BUG_ON(!parent).

Because head->is_target comes straight from the MDS reply header, a
malicious or corrupt MDS replying with is_dentry=1 and is_target=0 to a
LOOKUPNAME request (e.g. via NFS re-export or open_by_handle_at())
crashes the client with an invalid-opcode Oops.

Reproduced against an unpatched v7.4-rc5-gd14d00a5fea1 (KASAN;
Tainted: G W from the preceding ceph_get_reply_dir() WARN_ONCE in the
test fixture):

  kernel BUG at fs/ceph/inode.c:1720!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ceph_fill_trace+0x27fe/0x2f00
  Call Trace:
   mds_dispatch+0x2057/0x77e0
   ceph_con_process_message+0x1f4/0x270
   ceph_con_v1_try_read+0x2b60/0x6000
   ceph_con_workfn+0xa21/0x1340

Return -EIO when !rinfo->head->is_target and -ESTALE when no alias is
found for parent_dir, instead of crashing the kernel.

Compile-tested on v7.4-rc5-gd14d00a5fea1 (the reproducer fixture also
carried a mismatched directory snapid, which the preceding patch in this
series now rejects before reaching this branch).

An AI assistant was used to help draft this patch and changelog.

Fixes: 19913b4eac4a ("ceph: add get_name() NFS export callback")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/inode.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 71bed072026a..f9ac15f6c3ea 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1742,11 +1742,17 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 						    .name_len	= rinfo->dname_len,
 						    .ctext_len	= rinfo->altname_len };
 
-			BUG_ON(!rinfo->head->is_target);
+			if (unlikely(!rinfo->head->is_target)) {
+				err = -EIO;
+				goto done;
+			}
 			BUG_ON(req->r_dentry);
 
 			parent = d_find_any_alias(parent_dir);
-			BUG_ON(!parent);
+			if (unlikely(!parent)) {
+				err = -ESTALE;
+				goto done;
+			}
 
 			err = ceph_fname_alloc_buffer(parent_dir, &oname);
 			if (err < 0) {
-- 
2.49.0

