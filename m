Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526818;
	b=rGkDq5zlGDt0zYsT9b1ZWngdIpuHc3SA3fXaX+MgQoUwveuheLkft/HpBuaAYnRk2CJB
	 0IkuZWbTyHyk774RofKW2tCgTPFLg9hhkUpPZbE5Y2rXe2iQyOh++AWPxpXQXbFh2uzsh
	 eYkPfwOX2KIi0FKvin5J1s57wRlQVbpIALwsOj6D4nnmUIXz7w+cRzsBKB449ZqzYxnW6
	 WQkqIh0ginPvnrnEDnZMbGzud0bvegA0koyLASIcwhcsyciOhGTN2yJqBYmw1WgLfPCvo
	 0Umk0EMIAi05s2iNnoCfHYoaPEHj/ZKds/kypeLmS4Id+sMBuSwL2PCfes+ycCZ8Rlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
	b=lZvCi5GD/MWmcwJQt0nnueJDKF78EzwjTWzlx2xbS4/TJ00pNxymxeoUcy5DfFy7mn0v
	 sE15PGjMvjG99uWO+A1v4SpttzDtCB+uTnmw7ORNAb4SK/Rwg/sB/L1eeNrzZk6SZ+RE7
	 b0XLkru84jlWfHCbFxYcpManraQuZ3z1I8plf+pGfABXVF5zAEA8GhPUkDervkBZQjuuh
	 1vbTJV6RGwRUHfTYToc9JOQ/rCAu+884Ao6DWypkcTMfKT012H8ZBLx0keidSpFQsv0EP
	 F51AV2u3fAFBVspkh1exkxOpnmpiar7WfaHh6p4zz5+Xr25J9OQL4f34f7A1Zol4z2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="GRjpte9/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E834E606CE6D
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E834E606CE6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GRjpte9/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso578862f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526816; x=1798131616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=GRjpte9/K6SvvGtJk070ITWQcEOLPkaaPtmMUkRT4Gwcl75fHfsrS3eyl1C/qDyvwC
         mU4gjaqxH06Uzs/U4N/RxZFEuBuyLGELDuwrHerrgKVJ7Ael8o/H2jr8Xw+Fd9RaQwUH
         8GYzWdOUa1pAYHy9UhBg1jTdBTFl/Ly+4YKJMno4c3WYgQ5tDpfjLY4X1HKB0ToiPnax
         AQiaMOMUjBILn0b+sG2bD+IbhfgMd8VY+sG0MYjYArrY9G3+ajQVVgdHscGSE7Fb5THK
         OldftliD8kx0aQd8Xo+B22vtSo8AEgQ4q9SyTyes0ZyYQ0F9Af1wce5OnqhXyB9i6hY4
         g58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526816; x=1798131616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=kVALYdUXU4ORaauY9VIGEQrazijoceOTWmZ4Eb/c2JMpwstK0cBCsxHIQVevQOVYBr
         Ofd4Z9atc2aFbtSRk8/NJCTPXh1yk7lWRGh4feJhMsg/8LSF6kQNOb0cqnS6P0lB0Mj5
         7cnrVC2O+bDVVwgStkwbQQfKJiXmzRahGOVo83p1iyqpbY7yBOkHUWy8S5PK8KIzO1jy
         1ZTbCSp+EV/XjGUHUjVnz8Hn+jZpVelw0tW7iDRAqL/OpLVnkpQpPGHRN3um10JXpHeM
         DdcmxGqvEePEie4NiKc5X3J/KfkuX4s8VCHLQo5i82+JXa97cievNorwa7c4Pb4gRTcf
         o9xw==
X-Forwarded-Encrypted: i=1; AL+hErGWhu9M4UemiFoYGFOMR9GRG3dSKfQGP+4tzJxtzcDE6xvq3WD0YgGYiLvXZBZNDmMUiSe71PB9ITOz@vger.kernel.org
X-Gm-Message-State: AB4q+uEa1ycZSROxE+gIQ19MmERrOr77YhMb/FN60r1YarbIbDR1phhM
	XjjGECMLs/vM1WMgcB5h2fF+YZ3VPYs+LXgIDpeNB/JeI7OdBAvgCnnAnC07MSdbxU4=
X-Gm-Gg: AZFdTZfCVrgN8E9q37vIuntdCPLLSMcN5boaNAJI59cEUZQ2qoApJ5qx2bJINNpd4DT
	XG+8LBGY/1bflSm9yLaYPJB2TCDieEtDqnpZMlBaMSlbA1PivzpafWhoFqLBrGMAa6fZGzeVJ1R
	rWNMrOiKf92bU97CTImi0nCnQ+5o5oGa2GmDoupOMknzyu0ISehDrWWOTwgbwQJLxCq0DUcqhAP
	yy6PtFGtRXmMnkiwg6iwoRjw2T2LOyhnUrOfrKgpYJ/AhQqsNBfpADLOFmg+IvFYYFitRHnKPjw
	G35KjEKMYTFNXyJef7J03wt6shdvEkdj3fa1ilhdWp2zWJU81IwNEU94pu7ATvvh1x7vNoPdmWC
	l+dlrzfzQ9R+0eJS4zopfpzkaJ14IXn78gBRGe9tpn7SS83YkQiZ2a0KzmasECy/Szb8DW9nPtk
	daPQGTZriDQkG6YD1mlg3jQdyG0fDffDVFeGt9Ur8e5+M61tr5c1ryYigVH0Ih4PkavkT0JbSAZ
	llFOLDKewX4DEZbrNoETnd3ICp67wLCAwfKcd6hKpKNoYl9HikvGwp7vG3zNUnUOYnESGh/xfk7
	Dj5Ebx0Iye3ST3MJamjCJ1TbZOTWlhfXjFdIjkS9ivaO/b3jHWrR1UlADkuHIvctBRcKxCKutN3
	loXKi4EyCC2H4MnXy/fLXkmJahpFrzBtsajhZthX5CoA/HGPgzl8=
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr5454073f8f.39.1797526816335;
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 16/43] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Thu, 17 Dec 2026 17:59:28 +0100
Message-ID: <20261217165956.2732454-17-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7e32e35092e9 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

