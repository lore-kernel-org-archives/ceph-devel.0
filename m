Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725771;
	b=NDHKokZbNQG9bKVH1On4JlxWnd20TVapONFWrABXF3qSRvB17MFfxOyPKT3Eo3J4b3d/
	 v9KbxdweAr1sDrrWqWfvAGHVjYW57lSLhG2iEUegNtx4nvNtJXHl8xDH6xHqv4WwZTZJI
	 yL00B3cCt/cOfEv0vUNxzh2XlSJw2TBLeFuC9sILd8v7ci6sBZu9Gl/xVjO4KhzWJkZO3
	 FD9ZC/fVnlu4VdM+RcSx0WQCQOgLoKyB2zkWiJRbB9WI7hHrsNlCRK64rtdNyV0yi0Awr
	 1lplb6YmQTEZzDvo6Yy+4tYYw5DEBqvxdHu6gmc2YXlKSqQ/fKLnx9sOWZynkk00hbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kI1Ypq1i0/S2w9nXJ+RdebzWw9PspddnxWhlrd9iE+w=;
	b=zgPV2XxBulRIbH3xV2aZOI9sPW0+vLAHGwi/QvlRx9txeyDpCV4uU3qgHFfGf95Nxc6u
	 L8UH0tui10AOQXzla0RTIduHvcZ7eDwfPVAWqoW2FsAUpSSniiE1vESccjZRTmU0aB2ZP
	 2c2XO8YKjHFukdDnzUbFZNSkbj1P5/CMIY3y9MbP7oQasTyQ7oxcFQ8wyv7HwmcYXGEk3
	 LxSrO6Q948Nje6x/FoNXIa7PeU9d9LusrTOaofeCCcPlOoYU3DMYTaM7Qu1LeSDH+MKBS
	 zcoMmwpmbGr4dfadVl+NTQ77FC7Gz6xvAiiDcNz8zAtfKgip72Ewgp19WutjPBhGRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVZb3aeb;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14318606A688
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14318606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVZb3aeb
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1978699a12.0
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725768; x=1797330568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kI1Ypq1i0/S2w9nXJ+RdebzWw9PspddnxWhlrd9iE+w=;
        b=TVZb3aebuDRKf0OZhE7XT+gsH37CEufOfCMsN4zyNg4TqmroIGTwkSJ93GvqHTrsuH
         LTcwezjhxhXIFCXhyj+K+r2KE2EXanhJoMuOGB04CrFDHNavKchhUW0qI7AjqDb2/AFp
         GK8cuCO+Zw2eB1Mpkj2FUud3nSqN8wZejqvaZpXueP5PJfGaWjXQfvW4FBc6eaCGTn9D
         ZbO6XPJNd4ovi9ek5+eKuspwjBIMVL4zRkTftUjnYkuJIvBRD7yRgdpQHVzxbHWLIUOL
         92OZak1NACc1w6LM+6I8qBEE8+enZFSjejJE4QwRr48DDlk+3leqjeiaHhFeeZnuOiOw
         dTcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725768; x=1797330568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kI1Ypq1i0/S2w9nXJ+RdebzWw9PspddnxWhlrd9iE+w=;
        b=FHbNjVr8MAikIHcq9ZJIoAemgPhulfpe1gXGDG/uAovD/5WjBy891RJogld6CBLZLM
         7kW+iPqzBgJP0RTSuWkJNasqBidBkQr5jqh5BHMmPAwTteH3QRwdhYM3S2ai9RW9NQc+
         tlYx9m1egQf2c1SPtVRkyV864Jl7EkBC5Jspog+ghPUfO9F948287qNNvnwpffFDusFb
         nn/eOM+WahE6E3aZKIyeo0REWQDbhntG3fLLVHCyeL3zqxk9MVBIo1pmDoZTQMudkw/G
         JQCl4WJKalO4xUus35Spsh8B56vZ2q7RFzISLZ03BGF6Z/g02GWqCF6+nAMk3MVHo7K/
         sWew==
X-Forwarded-Encrypted: i=1; AL+hErHdGkT70cqZqkaKSEKiJcQvzJ3S1FYxbdqmgx99UPNWmrJKwvz/8k+hRWKMIsLdsOCTFs/tGv2n9mo6@vger.kernel.org
X-Gm-Message-State: APuU4Z82F3WtriK40n9cB13BXbCj2LRL0js6T00Q0lP5ACNaajr3lrzZ
	gd4HJvdN3icMLhXTLCTWFlddeSuJRBbrbHxzvbomOBwvxomEV8mLzwMp
X-Gm-Gg: AZFdTZenwk/Txs9mmayCLpLXYau6ya/uoUiRVhBQyBdXQdJAfdhJCu+kmbwRRAAd0dD
	E45VFBulyDOoG5n5ostYgNRSfIZCXb5SCNdmiD6F+uLuCcP1fvxVsvuBZR0UJ896zvbyg08Ewst
	FiX3vvyuZLbhPcxfV/cqnAg1+gvcV5BIrGoL7bzml2TNq5DmkoSf4tzzUircVXOWmY5Bpo96Esr
	naNyjDnVsZpqf60SzYNXmeY9+nkUWFlE6/tl3XeLG6T4Ejh2n/G1dDpzo9LVsuXPjiXmJC7tl4J
	c7lm/D5Q+u4YZ/QJYFsNm5qEA+C+o+msLx3OhMaU5DAkL13V49nGo8+jjdEKOOYf1vLR6rsJYif
	3w+czhadXcnNnnCIcJBY1sBOqlbZWVj4o13rRTRJjN2bP8FDH4Ee4ZSCPoIcIel+XaXiPxoL+Mj
	ANWrZ3BbnwM7VclwiKqnvEWNy5DV2zIgXHlSOmA4/vJ9O+fh+H3in61ECmIAjUh7nZzRLkmjyYr
	TCzbPQPNCWmwP5ToCFpnjSey7l0jPKMlUuCaQo/fQPW/nZ9ZQrUNmFzwYFmvh06ccLGc+4WEqi7
	ba7zk5/HqCcsqBqn6qQQYug8kCMGPA5E87kXYW22w0+dpNdD6wOcWvI=
X-Received: by 2002:a05:6a20:a111:b0:3f9:6c37:4b3b with SMTP id adf61e73a8af0-41561f31aecmr14652340637.41.1796725768091;
        Tue, 08 Dec 2026 02:29:28 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564cc0sm6678951a12.10.2026.12.08.02.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:27 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2 2/4] ceph: reject malformed LOOKUPNAME replies instead of hitting BUG_ON
Date: Tue,  8 Dec 2026 18:29:17 +0800
Message-ID: <20261208102919.1635404-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261208102919.1635404-1-zong.carry@gmail.com>
References: <20261208102919.1635404-1-zong.carry@gmail.com>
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

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN;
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

Return -EIO when !rinfo->head->is_target, and return -ESTALE when no
alias is found for parent_dir (defence in depth once the preceding patch
rejects mismatched parents on PARENT_LOCKED LOOKUPNAME requests),
instead of crashing the kernel.

Compile-tested on v7.4-rc5+ (d14d00a5fea1) (the reproducer fixture also
carried a mismatched directory snapid, which the preceding patch in this
series now rejects before reaching this branch).

An AI assistant was used to help draft this patch and changelog.

Fixes: 19913b4eac4a ("ceph: add get_name() NFS export callback")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
v2:
  - Note in the changelog that the !parent -ESTALE branch is defence in
    depth once patch 1 rejects mismatched parents on PARENT_LOCKED
    LOOKUPNAME requests (code unchanged from v1).

 fs/ceph/inode.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 0e1f7f2..7fd1f23 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1748,11 +1748,17 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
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

