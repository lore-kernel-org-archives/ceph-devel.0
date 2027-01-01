Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798846840;
	b=mZPUmYmcYu4VR+Lzh+WVHKZk1Pamz1p0EemMFipVpPLx8qxDTjOhqiEzBJ1toUKcxPKc
	 Mn9Sc3KohVymZBCv14lCkxPy9/sdnUV5UMN+ROPjO2pKvmy8D+nVXdd38rnlHPK/SbUBZ
	 UIgUSY2aQvnTQsUTFmDl9/jAURL93QHONK3nsDA/wmltC74pM1A6IE/x3jDt+ThL/1WGM
	 Sv4RhqPcrpe/qAvrFPCGQJhVJbFWHpE/KpCc0v+luIPG9xDMh9k/0MRQP8TujavRFbqjQ
	 0HcMNg2I26I0OjSyPJJRPWI2CkNTUmQtXmWlBbqO1bKsoHX5mL205glS2CBguVv8Bbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kXFGhxFNY0by27xpb2Yk4JdHeX5re6mvpKqo1cKkp9Q=;
	b=bFtFgyEORgMhJ5FSdTaQ+kycsaYvLqs9gQF4GJO5btJZTnBPvMih8T3hvN9mgEN/Fg7d
	 cXq1ExASB2yKZar2VbZBkelIBVkDfgRz4VpbJxVK6qPWBd3kEZDqUd873FXHlPYYUsiqP
	 ItRJJKdHKjyIUiOTegTWIFC7x8tDrS0FZRyBhAE7rpSlN1CD55kI6mARBP5UN41vCe5FF
	 Y6J5qETMgQrFmpQeXHIpCmmpUh3qmXKQgKZOwfUIs3JswULqgg/wPBk+/pdHbI2dlIo1S
	 me5e+1oWCoKo+KUgVwp1zDufagn0Zal6wQ8EF34Xph3e/gFz7e91k06eRK5FJp+XgSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gie/6lD4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E72D606A691;
	Fri,  1 Jan 2027 23:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gie/6lD4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798846839;
	b=tkrTTAFJTNRnY1ILs+EZfuEeg+otrxCUIOhDtlISImSyuE2+YrOG+Zje2Zjvf4ocIRdG
	 EPmiepjR91J+L9I3ytGF+tb+72IaC1+AiMYwjRm79Krag9mjMnqJGAEdjiZudO9/RiNDO
	 VevnSY/aX6pMKlSjleSVXEvApp67N0Vs3HCKDurbxj3yxpkKopQFXCIDbjzs0OxIbbZ1I
	 /UZbVD9T0FX9zzd20jK6t/spQJUvJ/nbixxMdUqXYirWFz4fv8mq0t6oKe0tmHMkKbwyb
	 EIxXAGLaCdkgbGs7kPgTR5hVxx4dorTowm8/PiXiPRdaMH1SwsK66wCQKF+TvcFtXEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kXFGhxFNY0by27xpb2Yk4JdHeX5re6mvpKqo1cKkp9Q=;
	b=CAeyAG5M5MX7Em9OnGOLC13WNKVLoKA4hq+pMCAYR/bO+ptHa8eVQ3+LGynuW3aluzan
	 JZzFs04HAHnvq/zF1o88CrOpagbc66avhKhtVmCgSXOC8sJ8boAAHG23ti/uvM7v6mNeS
	 sppm54j9zRZ5o6y+K4JEdhDi6r59RhlAcybVbG3ul/ostpK61w/OtQNNQHsNksbnNEgap
	 2uHI2lCPKdarGQenBOjxloanOKa+LpiuNUqigJn5YJKMrgA7AX4E5uHz3eCe+zi7G1iiV
	 BRmyDXJ4BMlaqV2QPQLI82xx3n6zHP4M/5qd4GX1BrvIvFwXF6nKAv8o7raX279TlgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72C611F000D0;
	Fri,  1 Jan 2027 23:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798846839;
	bh=kXFGhxFNY0by27xpb2Yk4JdHeX5re6mvpKqo1cKkp9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gie/6lD4kFyXzoOOMNTFbOSHa33uksCFD+eUqvcJUXOsw+A1bMsBgYdGM1kWUCnZ0
	 ii6bnzL1xmRC5vyAOKO8B2hH1sph6HIx+ovV8q37EotezGLvZjjn0i8Uxm5QZvTZ+Y
	 74zHaRC7v8Aw29w3DSf27wPgLdQjIhOljHP8x5tyIkhypwI8f7GYtfCweGWE0/v1r1
	 hmZ9W+Qf9/v0lF+28kP6js426LaByuHmYEXCDCRBUDjSHemz1jMWsWbXxIAxxex8VU
	 Mi0T3PLWc84XFzPqTK55oUhr7qEXak+zDmL+q945ZMmt7gCnhQt7m2gLKjZkZFLI8o
	 /fVja21Z/u1VQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F02F159384;
	Fri,  1 Jan 2027 23:40:38 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 23:40:26 +0000
Subject: [PATCH 2/6] libceph: decode CRUSH MSR tunables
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
Message-Id: <20270101-libceph-crush-msr-v1-2-6ac953081b7b@uk.ibm.com>
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798846836; l=1536;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=g4isIxDlqxpKF4pEgvEYXZutUo8NvK6B50a8feMFot0=;
 b=rjRig4Y6sMBLNVPiYpTIqQPm81L6U4EV7uUmiD0RdY/YCoGsNlpEHIM0Fs5vpgKRhSKW3bMwR
 dEKZ6ZYNxqsCHp5SmbIWLz+5nZsFRJavBTpF4p3S4oJvNZsvnpoD9xs
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

For a client with CRUSH_MSR, the CRUSH map carries two more tunables
after the choose_args: msr_descents and msr_collision_tries.  Decode
them, and default both to 100, as Ceph does, for maps without them.
MSR rules and their step opcodes already decode through the generic
rule path; the next patches map them.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osdmap.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 1b1d62e71462..67b1c9c782a3 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -479,6 +479,8 @@ static struct crush_map *crush_decode(void *pbyval, void *end)
         c->choose_local_fallback_tries = 5;
         c->choose_total_tries = 19;
 	c->chooseleaf_descend_once = 0;
+	c->msr_descents = 100;
+	c->msr_collision_tries = 100;
 
 	ceph_decode_need(p, end, 4*sizeof(u32), bad);
 	magic = ceph_decode_32(p);
@@ -692,6 +694,16 @@ static struct crush_map *crush_decode(void *pbyval, void *end)
 			goto fail;
 	}
 
+	if (*p != end) {
+		ceph_decode_need(p, end, 2 * sizeof(u32), bad);
+		c->msr_descents = ceph_decode_32(p);
+		c->msr_collision_tries = ceph_decode_32(p);
+		dout("crush decode tunable msr_descents = %d\n",
+		     c->msr_descents);
+		dout("crush decode tunable msr_collision_tries = %d\n",
+		     c->msr_collision_tries);
+	}
+
 done:
 	crush_finalize(c);
 	dout("crush_decode success\n");

-- 
Git-155)


