Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955801;
	b=NKcjsnYo4/5UmqQxOexdA7WcW2yUvoN2g9+ycJHy3V7AnLno8e2bB57zPCBqYi7Tiht5
	 uZn5UcspTfRZYYnim3xHD5pnLt+X1kLqUqfJPhj/NCBIsdhThXOt4Ghi58ZmqqkTVEzWf
	 EA8vjkg6gpTclu+6TWqrj2lkguZneoEjKbhy5sahxGMMqtsicrJFlrqBQjkQb1anhmxHe
	 DKrbS4OSHWiD1hfr1nVAWSC+zxoKclIbkStn2xypcXdsHBV0MwdJsLG0Kdo03FwaUpuVl
	 rYOB5UQzV32yrUUERIUbRs1ZJR3GaHHC3GoJp7xZnhOhNaU2aHDyFFKdO6W0nSBIW2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TkHS4Brgk5SV44JTuEVWoysjKiZcz0USseU6SEfavgc=;
	b=GxSpbbUzwplXL82xnvV51Mv9XI0UwLIgRcLrzsnJcgAcCabpdJ9a+fW2x9lAOgmuUolQ
	 FqUTKDR/ApiAC5b6AHOvbwbg9LEfXKnydrmvsB9UaAhIA6QtofRY+2sgCiYPAU/F/dlA9
	 a8syTRx0iA8DvhH/1U/GDQJs9yhR/6HtxNZ1lpKH6Szr0aX9oLRI23tvhU/crmILa0p9T
	 sAkRai2+GExDEVPgUvWCih6Qp0V1YeIkk5ABxtQGFtfKExRcllz9aT5ZSLbZvgkbzizX5
	 PvPt8lNnTHUn8FYLAKKMtyNhS6cYvO4m2pAoHRimOo0Lxfe0u1QfWlPma03SnfWQRrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krHHIjrT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C966860A260E;
	Tue, 22 Dec 2026 16:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krHHIjrT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955801;
	b=W3hZ1XEHqmjipY6wJlK//mSkrfbxxRPZO392HAo1kWPSAnPUs6BORrDrQhwuwDZNsF/Q
	 7QQZyWQHQMqzitBy5Gm1U7eYmKuolulY8NyAVlkagifpWHkF3q59EvuBIwydIYtSBvfxG
	 8bFyHkGksYKfKeaxsyREZXyE4byA5VYL65r7UUo8gnzDezJErBR+qF78LgS5FAfAR+q4u
	 +Y4sxqAFSHxsbBKolbmGCH8Lka4D5x8Qn7s8+5k5lBc/mc8QHYc6wScYkE5XwrugX/Bga
	 ddCqPvIX0aAWd8zMbIfJSNKFssCQ8r65dTifKu9J2ATUrNMMAdAXV4iHhpScrbCnzUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TkHS4Brgk5SV44JTuEVWoysjKiZcz0USseU6SEfavgc=;
	b=MC7mSvNATV8yS1MyZ4ZPPjCOz/ozb9157T7lShP+TY029sISe1LNA5LzYN+1N6YSjNYD
	 q/D73LEim2yqPD/HDdMgN4tX2O+GFKNzP7FCs7FD/oajZOm2fhHEmi3EECXkBrq0ZuqQp
	 Fzf4YOitbs7vxsLZvUElaM4FZmM0m28wX5qKiIfUzcca0RN/9qP7JT8m8yYvJxFhR8ZTY
	 Y08KXuqUkBQ4geOLo4TiTDRmBVbF2Be1oz/uh8uIdyKvB/Bg5ps7mihuSZf9cQzJb60Ne
	 S48fmYz+C5D9JQRGCPOlF8HmCv+v62KpMEG4723N5A7SpUey+sYHqB3TXTrh5hS5eXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A61251F00AE7;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955801;
	bh=TkHS4Brgk5SV44JTuEVWoysjKiZcz0USseU6SEfavgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=krHHIjrTY4Vqr7+rEak8BvDwVkoorw6N0LMjad/rlWCMT7bl99AxEABHLYjjB44cW
	 PFEIUwq09G+Uu8nIO7ryWDeqWIFeM3KEky+jhAtm5Cw/eY+f5BWsYZlLwvWBFr+26R
	 PWgoDK1fHZewYR0zOx/SU4xDNTVyygpNXLzxvBFsPl9gdXEYLRKRks4Cq4ciOuVdHU
	 ulNtP5eQIAnR30YwhOhsAnwmIVJ/bQ2A869x0TUogMRmk6QFoZ7WkR3GtssUDnxfL5
	 9gFUqAQyEgVNlfTRqgBPEt4Yo31DQba/qJGvwvUhnbPgYinT2nXuXHmXa04xRTbvbp
	 bg4mjckolQdjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3592A5688E;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:07 +0000
Subject: [PATCH v3 06/30] libceph: define SERVER_OCTOPUS through
 SERVER_UMBRELLA feature bits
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-6-a0d2eba46bc1@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=3172;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=b1UggSh1piOGnDn+OOuPr5oHj68nl9qgcGvADpR0htg=;
 b=2/lbB3PciZJi5OXNib4GGSu0QIQkP40OsWVaWcWNCSSuFwjJQuDzVsGsEdP/iefYz3LXqNGc/
 Lv3mNhMWqKzCn7/Y3EKDGKYt3MMZPOz3RH76lDEa242doz9NWuQFOlz
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Mirror ceph.git: add the server feature bits from Octopus through
Umbrella and retire the old meanings of bits 31, 50, 52, 53 and 54, as
ceph.git did.  None of these bits is advertised yet.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/ceph_features.h | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/include/linux/ceph/ceph_features.h b/include/linux/ceph/ceph_features.h
index 1e4dce93a8a1..69b655543b8a 100644
--- a/include/linux/ceph/ceph_features.h
+++ b/include/linux/ceph/ceph_features.h
@@ -92,6 +92,7 @@ DEFINE_CEPH_FEATURE_RETIRED(14, 1, OMAP, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(14, 2, SERVER_KRAKEN)
 DEFINE_CEPH_FEATURE(15, 1, MONENC)
 DEFINE_CEPH_FEATURE_RETIRED(16, 1, QUERY_T, JEWEL, LUMINOUS)
+DEFINE_CEPH_FEATURE(16, 3, SERVER_OCTOPUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(17, 1, INDEP_PG_MAP, JEWEL, LUMINOUS)
 
@@ -99,6 +100,7 @@ DEFINE_CEPH_FEATURE(18, 1, CRUSH_TUNABLES)
 DEFINE_CEPH_FEATURE_RETIRED(19, 1, CHUNKY_SCRUB, JEWEL, LUMINOUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(20, 1, MON_NULLROUTE, JEWEL, LUMINOUS)
+DEFINE_CEPH_FEATURE(20, 3, SERVER_PACIFIC)
 
 DEFINE_CEPH_FEATURE_RETIRED(21, 1, MON_GV, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(21, 2, SERVER_LUMINOUS)
@@ -118,10 +120,12 @@ DEFINE_CEPH_FEATURE_RETIRED(28, 1, OSD_HBMSGS, HAMMER, JEWEL)
 DEFINE_CEPH_FEATURE(28, 2, SERVER_MIMIC)
 DEFINE_CEPH_FEATURE(29, 1, MDSENC)
 DEFINE_CEPH_FEATURE(30, 1, OSDHASHPSPOOL)
-DEFINE_CEPH_FEATURE(31, 1, MON_SINGLE_PAXOS)  // deprecate me
+DEFINE_CEPH_FEATURE_RETIRED(31, 1, MON_SINGLE_PAXOS, NAUTILUS, PACIFIC)
+DEFINE_CEPH_FEATURE(31, 3, SERVER_REEF)
 DEFINE_CEPH_FEATURE_RETIRED(32, 1, OSD_SNAPMAPPER, JEWEL, LUMINOUS)
 
 DEFINE_CEPH_FEATURE_RETIRED(33, 1, MON_SCRUB, JEWEL, LUMINOUS)
+DEFINE_CEPH_FEATURE(33, 3, SERVER_QUINCY)
 
 DEFINE_CEPH_FEATURE_RETIRED(34, 1, OSD_PACKED_RECOVERY, JEWEL, LUMINOUS)
 
@@ -148,12 +152,15 @@ DEFINE_CEPH_FEATURE(47, 1, MDS_QUOTA)
 DEFINE_CEPH_FEATURE(48, 1, CRUSH_V4)
 DEFINE_CEPH_FEATURE_RETIRED(49, 1, OSD_MIN_SIZE_RECOVERY, JEWEL, LUMINOUS)
 DEFINE_CEPH_FEATURE_RETIRED(49, 1, OSD_PROXY_FEATURES, JEWEL, LUMINOUS) // overlap
+DEFINE_CEPH_FEATURE(49, 2, SERVER_SQUID)
 
-DEFINE_CEPH_FEATURE(50, 1, MON_METADATA)
+DEFINE_CEPH_FEATURE_RETIRED(50, 1, MON_METADATA, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE(50, 2, SERVER_TENTACLE)
 DEFINE_CEPH_FEATURE(51, 1, OSD_BITWISE_HOBJ_SORT)
-DEFINE_CEPH_FEATURE(52, 1, OSD_PROXY_WRITE_FEATURES)
-DEFINE_CEPH_FEATURE(53, 1, ERASURE_CODE_PLUGINS_V3)
-DEFINE_CEPH_FEATURE(54, 1, OSD_HITSET_GMT)
+DEFINE_CEPH_FEATURE_RETIRED(52, 1, OSD_PROXY_WRITE_FEATURES, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE(52, 2, SERVER_UMBRELLA)
+DEFINE_CEPH_FEATURE_RETIRED(53, 1, ERASURE_CODE_PLUGINS_V3, MIMIC, OCTOPUS)
+DEFINE_CEPH_FEATURE_RETIRED(54, 1, OSD_HITSET_GMT, MIMIC, OCTOPUS)
 DEFINE_CEPH_FEATURE(55, 1, HAMMER_0_94_4)
 DEFINE_CEPH_FEATURE(56, 1, NEW_OSDOP_ENCODING)
 DEFINE_CEPH_FEATURE(57, 1, MON_STATEFUL_SUB)

-- 
Git-155)


