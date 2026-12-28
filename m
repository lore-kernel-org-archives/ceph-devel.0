Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420718;
	b=mJSvXvn36/+FWHoxHqvc2LRHzE487W3V0/WFXKkuB54efbwKGjycnZTGl0b2eclhhVjp
	 dDE1WaTVDGQyF4k3A0t2vEf/vOONmtcnIcbL6d64lq7fqAcSn/a+1+WHM6Mvz0IIdEbME
	 FtZuYjO4dUD3MQbh4S6pumgWNKISCPE79E5Ib6jbbWaVzxWIERXWvuFyhxpZGTu+G8Kfj
	 G97GkoG/em5gsPnZV7koVdlT/AUnSzx2AOFooC6ymWsTOW3UgupOUgMY17hrQHgv9V5K7
	 nFgFY2W1BM63Aocnvqe3/Zk+M3MNmF6qqFKdW1aiTnCfWm965fMHACFmnLgMOr2upZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420718;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=cZASyI35/6g4xYTmm4IVHTAPjX1aSo0jJ7nrAW8ZzIU=;
	b=mf1h1SokeQFoQFkPQWNBns6+I62PP0ebPZvFX6eNPquRw5CXah2mYF1NbFrMbUqBCHcy
	 oDuhWa0QwhyuyPH5ldSxy0Ka9WBccj/frm5oYS/D0kBmcc+9Jke5oPKTZyhVrNP2F8eqd
	 59YxCUEeUEnuWF9Pzb/WsN+qS+7HFHb/hSEZpL56HGpBur+XwQnWUVHnyj3qYZRpRmqby
	 D4N7zIAtuVz1S0Karl2maG3R9xPVQ22gQDSwV7LdyRVoErVBLBRXms04zu/pAqY5B/1fM
	 Ep32IJ0RvmW9Z1Dq4XFbL1UKXmJs5zA+cqsUKi24ekWvMSXjZteVPC9D5XtKraX2oWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8E8606A31F;
	Mon, 28 Dec 2026 01:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyJPj6tq8z3jxQ;
	Mon, 28 Dec 2026 09:18:33 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] ceph: invalidate fscache on writeback failure
Date: Mon, 28 Dec 2026 09:18:33 +0800
X-Mailer: git-send-email 2.48.1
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 09:18:34 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31B8E9.005 by FangMail milter!
X-FangMail-Envelope: 1798420714/4jyJPj6tq8z3jxQ/6B31B8E9.005/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798420714.6B31B8E9.005
X-FangMail-Outinfo: 1798420714/6B31B8E9.005/4jyJPj6tq8z3jxQ/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31B8E9.005/4jyJPj6tq8z3jxQ

Both ceph_submit_write() and write_folio_nounlock() copy dirty folios to
the local fscache via ceph_fscache_write_to_cache() before the OSD write
request completes.

If the OSD write subsequently fails (e.g., with -ENOSPC or -EIO), the
local fscache retains the unwritten data and continues serving it on
subsequent reads, even across page cache eviction or close()/open(),
while other clients read the old on-OSD contents.

Invalidate the fscache cookie via ceph_fscache_invalidate(inode, false)
in the error paths of writepages_finish() and write_folio_nounlock().

Fixes: 1702e7973410 ("ceph: add fscache writeback support")
Suggested-by: Peng Yong <ppyy@pubyun.com>
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 fs/ceph/addr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 7ded6c7d5bc8..6d1142265836 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1246,6 +1246,7 @@ static int write_folio_nounlock(struct folio *folio,
 		doutc(cl, "%llx.%llx setting mapping error %d %p\n",
 		      ceph_vinop(inode), err, folio);
 		mapping_set_error(&inode->i_data, err);
+		ceph_fscache_invalidate(inode, false);
 		wbc->pages_skipped++;
 	} else {
 		doutc(cl, "%llx.%llx cleaned page %p\n",
@@ -1297,6 +1298,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 	if (rc < 0) {
 		mapping_set_error(mapping, rc);
 		ceph_set_error_write(ci);
+		ceph_fscache_invalidate(inode, false);
 		if (rc == -EBLOCKLISTED)
 			fsc->blocklisted = true;
 	} else {
-- 
2.48.1

