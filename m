Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827592;
	b=ct8ppTvs+o27pFwxvuIMP6GVV1JIablCJ8Za1OSQlJBoon9eh9YI9FJMrJyDl4OKyJsx
	 qFzIPYIhvJUsgq7wZKTd8qQRIUkeN5u1MQKDUTaKQkw+xw9H/KyeUjTYD2wMK5Mdt+Ks6
	 colMgcMaDubWME2Norbs0Wd9rV40BWq0LrYfxdiGEwM6N6hCdc7JlqCBZCLf4oawDWbdP
	 Ou4kqonkkgtnlqpdHRaEQpdgU/IhksAUfND6Kw5noEIdh52x0SNOWZFBpIi0XqGdFIqSD
	 kqFHss0Wcux6xF6EOoc2IDFXRbcMgzEdxrs/h7z34sJa5EW3jbr4wWHQwUMt78co3Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827592;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FZ1JIngDTWf/bQ7WAD1AZJvf62p15jbCdbsl5HMejh8=;
	b=NJ4eKU8PRTTjTR4r+yp6CX4SCBanzDsk6+NMwiFeCmAx7eEKOdojcgQEPomu3DmpWRTD
	 A1BKo2mPxc2rNmzJfFE1ztHCF1FeJnux5AbCm4meQX3oi/7vNgbG9cTg8uaGbNGx+383u
	 Zd8ZhxGO2TN+6zrRtHfWILL8lBLcdpSYxgZegI1k7AntYyk8kwxdZTG+BEtGPg/+po5x9
	 VeGCD8JwMingigj1ycPyIgI8CwPOWQAWSi2a4r9P4wIUSAWnlph3qKQBUPkO1ZUAXcuzf
	 gYdP9dfccHrjDr+n/mc5kHFKAxIiuBHbOuKQnLLgtaVYSrnt76UaFcv4po48+LoGv5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbeanB2B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4EF606A695;
	Fri,  1 Jan 2027 18:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbeanB2B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827591;
	b=eBr2Uoonsv1/uCP5xlO39ftS9gyhwCeEcXM3hUMc1nm1nmgTUhI5V3Qng68WK8asT0yw
	 6jd1fB123peF6Czi4FEU/QZinwMtrcG1HO+AocU1QmHAw3t+tbW0o90NmtyTaZMTHMUSg
	 MwsjQsNFAS3lkW6N3CgTKLSp+pI7EbyKujwECQfPT2omo40dXaDa2u3SGmMZU2KecDph3
	 uCtnfFtsoWbnRZ2To/Zf9QBaaSX42/Gp5KE0lQ4CTK9S37ZG5mP2mj1OPRCvPBXInfeH1
	 gt2qHxLGJufrdPilKnz4wMCbqGfu7rjX78okcotQKbMjhyH59M3ADFf9EI1KE6EWUWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827591;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FZ1JIngDTWf/bQ7WAD1AZJvf62p15jbCdbsl5HMejh8=;
	b=obsyAJxkGiVTmliLha3h/p3+ynP0kix0qnFgRARI+v5ULqgFj1Pu8DyD8Twu/YkBpixW
	 7sMtABkI2jgFpA5TIFXLWN4sqwLelePoSXusLjdhO7OHc9On+FgveMbQX3n8yn/9FcHXT
	 1MfqAQnaLGBGBVsADVI9pS6+LnEqMScbEwhwLrVAlsgWsEDQry7MmN7WyGG5GBkFqYDQz
	 m8q+dNZggK4e6lU8ggl6+L0SzqS3wufYH2S/HPxLD/syYxuDgdNobbD9Rq0WEjk2EiUzq
	 SJ82FRXdK7dKJ6gksVLKobjKO9tya8bnj2LqNmOj9u3C1kREyZmkztDGKuDep/uYxjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D9DA1F000CA;
	Fri,  1 Jan 2027 18:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827591;
	bh=FZ1JIngDTWf/bQ7WAD1AZJvf62p15jbCdbsl5HMejh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XbeanB2BaH/Y6kJZmdEBvn320wv6zCMQEFL/iBS5+KzkcFP9DWJ6DrOj6M/duVYOG
	 adh9TKKJAG4b+qW81+AnplFrAjHdgieEJbyQiEKYsDRx5sl8w1BskVkLwKBEo5r0j2
	 TXzHydpbZonSfafJCya0BiQg31tFOxwaTAENuL/jvr4YeZHHwohDcP2nbK7H5ViXXR
	 8WOXkwr2AdsGJhCXtluoZFVCeaU8IMRHkLFhWaTl4uc6UGKDU3bjW+LgUiQWyHSOqv
	 9yYoTNR2t1R5piAgc6qiLbD/0Ir8XO43B3225W7OnMR4HGAkDOHPeF5cm55dvshovK
	 651IStFyLaU1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0F195511A;
	Fri,  1 Jan 2027 18:19:50 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:28 +0000
Subject: [PATCH v4 01/30] libceph: check for a new interval for a read sent
 to a replica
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=1474;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=ZRDiPbAyc/DbMNL1bYEa4BkZLX24AsHiZ3El/i+4n6w=;
 b=zMkX2wFiGF2dXIU4e+AEuQMRSSvwrKRr6Ax+neBg5a53I6V5RJQtFWEtpmWisnrJV1DuGtl73
 2dPpzFm2KTGANgum0PPDlGqPls+m0H+rioF+wNdwUspn8umboowPYON
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

An OSD drops a read that it got as a replica in an earlier interval, and
the client has to send it again.  calc_target() looked for a new
interval only for linger requests; any other request was resent when its
acting set changed.  A read in flight to a replica when, say, the pool's
min_size changed under the same acting set was never resent, and waited
for a reply that would not come.

Check for a new interval for every request that was sent to a replica.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 0170e5a08df3..fd587dbb6c0a 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1692,7 +1692,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	if (any_change &&
+	/* an OSD drops a read that it got as a replica in an earlier interval */
+	if ((any_change || t->used_replica) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,

-- 
Git-155)


